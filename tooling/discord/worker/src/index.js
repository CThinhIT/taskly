// Cloudflare Worker: Discord Interactions relay for the `/merge` command.
//
// Flow: Discord signs each request with Ed25519 -> we verify it -> for a
// `/merge` command we ACK immediately (Discord requires a reply within 3s) and,
// in the background, mint a GitHub App installation token and fire a
// `repository_dispatch` event that the discord-merge.yml workflow handles.
//
// Required secrets (wrangler secret put ...):
//   DISCORD_PUBLIC_KEY  - Discord application public key (hex)
//   GH_APP_ID           - GitHub App id
//   GH_APP_PRIVATE_KEY  - GitHub App private key (PEM, PKCS#8)
// Required var:
//   GH_REPO             - "owner/repo", e.g. "CThinhIT/taskly"

const JSON_HEADERS = { 'Content-Type': 'application/json' };

export default {
  async fetch(request, env, ctx) {
    if (request.method !== 'POST') {
      return new Response('Discord merge relay is running.', { status: 200 });
    }

    const signature = request.headers.get('x-signature-ed25519');
    const timestamp = request.headers.get('x-signature-timestamp');
    const body = await request.text();

    if (!signature || !timestamp ||
        !(await verifySignature(env.DISCORD_PUBLIC_KEY, signature, timestamp, body))) {
      return new Response('invalid request signature', { status: 401 });
    }

    const interaction = JSON.parse(body);

    // PING
    if (interaction.type === 1) return json({ type: 1 });

    // APPLICATION_COMMAND
    if (interaction.type === 2 && interaction.data?.name === 'merge') {
      const opts = Object.fromEntries(
        (interaction.data.options || []).map((o) => [o.name, o.value]),
      );
      const pr = opts.pr;
      const method = opts.method || 'squash';
      const user = interaction.member?.user || interaction.user || {};

      ctx.waitUntil(
        dispatchMerge(env, {
          pr,
          method,
          discord_user_id: user.id,
          discord_username: user.username,
          channel_id: interaction.channel_id,
        }),
      );

      return json({
        type: 4,
        data: {
          content:
            `⏳ Đang xử lý merge **PR #${pr}** (method: \`${method}\`)…\n` +
            'Kết quả sẽ được báo trong kênh này.',
        },
      });
    }

    return json({ type: 4, data: { content: 'Lệnh không được hỗ trợ.' } });
  },
};

function json(obj, status = 200) {
  return new Response(JSON.stringify(obj), { status, headers: JSON_HEADERS });
}

// --- Discord signature verification (Ed25519 via WebCrypto) ----------------

function hexToBytes(hex) {
  const bytes = new Uint8Array(hex.length / 2);
  for (let i = 0; i < bytes.length; i++) {
    bytes[i] = parseInt(hex.substr(i * 2, 2), 16);
  }
  return bytes;
}

async function verifySignature(publicKeyHex, signatureHex, timestamp, body) {
  try {
    const key = await crypto.subtle.importKey(
      'raw',
      hexToBytes(publicKeyHex),
      { name: 'Ed25519' },
      false,
      ['verify'],
    );
    return await crypto.subtle.verify(
      { name: 'Ed25519' },
      key,
      hexToBytes(signatureHex),
      new TextEncoder().encode(timestamp + body),
    );
  } catch (_) {
    return false;
  }
}

// --- GitHub App auth + repository_dispatch ---------------------------------

function b64url(input) {
  const str =
    typeof input === 'string'
      ? input
      : String.fromCharCode(...new Uint8Array(input));
  return btoa(str).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, '');
}

function pemBodyToBytes(pem) {
  const b64 = pem
    .replace(/-----BEGIN [^-]+-----/, '')
    .replace(/-----END [^-]+-----/, '')
    .replace(/\s+/g, '');
  const raw = atob(b64);
  const buf = new Uint8Array(raw.length);
  for (let i = 0; i < raw.length; i++) buf[i] = raw.charCodeAt(i);
  return buf;
}

// GitHub App keys are PKCS#1 ("BEGIN RSA PRIVATE KEY"); WebCrypto only imports
// PKCS#8. Wrap the PKCS#1 DER in a PKCS#8 envelope so either format works.
function wrapPkcs1ToPkcs8(pkcs1) {
  const version = [0x02, 0x01, 0x00];
  const algId = [
    0x30, 0x0d, 0x06, 0x09, 0x2a, 0x86, 0x48, 0x86,
    0xf7, 0x0d, 0x01, 0x01, 0x01, 0x05, 0x00,
  ]; // AlgorithmIdentifier: rsaEncryption + NULL
  const octetHeader = [0x04, 0x82, (pkcs1.length >> 8) & 0xff, pkcs1.length & 0xff];
  const inner = [...version, ...algId, ...octetHeader];
  const innerLen = inner.length + pkcs1.length;
  const seqHeader = [0x30, 0x82, (innerLen >> 8) & 0xff, innerLen & 0xff];
  const out = new Uint8Array(seqHeader.length + inner.length + pkcs1.length);
  out.set(seqHeader, 0);
  out.set(inner, seqHeader.length);
  out.set(pkcs1, seqHeader.length + inner.length);
  return out.buffer;
}

function pemToPkcs8(pem) {
  const bytes = pemBodyToBytes(pem);
  // PKCS#8 already: "BEGIN PRIVATE KEY". PKCS#1: "BEGIN RSA PRIVATE KEY".
  return /BEGIN RSA PRIVATE KEY/.test(pem)
    ? wrapPkcs1ToPkcs8(bytes)
    : bytes.buffer;
}

async function appJwt(appId, pem) {
  const now = Math.floor(Date.now() / 1000);
  const header = { alg: 'RS256', typ: 'JWT' };
  const payload = { iat: now - 60, exp: now + 540, iss: String(appId) };
  const enc = (o) => b64url(new TextEncoder().encode(JSON.stringify(o)));
  const data = `${enc(header)}.${enc(payload)}`;
  const key = await crypto.subtle.importKey(
    'pkcs8',
    pemToPkcs8(pem),
    { name: 'RSASSA-PKCS1-v1_5', hash: 'SHA-256' },
    false,
    ['sign'],
  );
  const sig = await crypto.subtle.sign(
    'RSASSA-PKCS1-v1_5',
    key,
    new TextEncoder().encode(data),
  );
  return `${data}.${b64url(sig)}`;
}

async function gh(method, path, token, isJwt = false) {
  const res = await fetch(`https://api.github.com${path}`, {
    method,
    headers: {
      Authorization: `Bearer ${token}`,
      Accept: 'application/vnd.github+json',
      'X-GitHub-Api-Version': '2022-11-28',
      'User-Agent': 'taskly-discord-relay',
    },
  });
  if (!res.ok) {
    throw new Error(`GitHub ${method} ${path} -> ${res.status} ${await res.text()}`);
  }
  return res.json();
}

async function dispatchMerge(env, clientPayload) {
  const jwt = await appJwt(env.GH_APP_ID, env.GH_APP_PRIVATE_KEY);
  const installation = await gh('GET', `/repos/${env.GH_REPO}/installation`, jwt, true);
  const tokenRes = await gh(
    'POST',
    `/app/installations/${installation.id}/access_tokens`,
    jwt,
    true,
  );
  const res = await fetch(`https://api.github.com/repos/${env.GH_REPO}/dispatches`, {
    method: 'POST',
    headers: {
      Authorization: `Bearer ${tokenRes.token}`,
      Accept: 'application/vnd.github+json',
      'X-GitHub-Api-Version': '2022-11-28',
      'User-Agent': 'taskly-discord-relay',
      'Content-Type': 'application/json',
    },
    body: JSON.stringify({
      event_type: 'discord-merge',
      client_payload: clientPayload,
    }),
  });
  if (!res.ok) {
    console.error('dispatch failed', res.status, await res.text());
  }
}
