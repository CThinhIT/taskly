// Registers the /merge slash command with Discord.
//
// Usage:
//   DISCORD_APP_ID=... DISCORD_TOKEN=... node register-commands.mjs
// Optionally set DISCORD_GUILD_ID to register instantly in one server while
// testing (global commands can take up to ~1 hour to propagate).
//
// Requires Node 18+ (built-in fetch).

const appId = process.env.DISCORD_APP_ID;
const token = process.env.DISCORD_TOKEN;
const guildId = process.env.DISCORD_GUILD_ID;

if (!appId || !token) {
  console.error('Missing DISCORD_APP_ID or DISCORD_TOKEN env vars.');
  process.exit(1);
}

const command = {
  name: 'merge',
  description: 'Merge a pull request in the taskly repo',
  // Manage Server (0x20). Restrict who can use the command; the workflow also
  // enforces an allow-list. Set to "0" to hide from everyone except admins.
  default_member_permissions: '32',
  // Not usable in DMs.
  dm_permission: false,
  options: [
    {
      name: 'pr',
      description: 'Pull request number',
      type: 4, // INTEGER
      required: true,
    },
    {
      name: 'method',
      description: 'Merge method (default: squash)',
      type: 3, // STRING
      required: false,
      choices: [
        { name: 'squash', value: 'squash' },
        { name: 'merge', value: 'merge' },
        { name: 'rebase', value: 'rebase' },
      ],
    },
  ],
};

const url = guildId
  ? `https://discord.com/api/v10/applications/${appId}/guilds/${guildId}/commands`
  : `https://discord.com/api/v10/applications/${appId}/commands`;

const res = await fetch(url, {
  method: 'POST',
  headers: {
    Authorization: `Bot ${token}`,
    'Content-Type': 'application/json',
  },
  body: JSON.stringify(command),
});

if (res.ok) {
  console.log(`Registered /merge command (${guildId ? 'guild' : 'global'}).`);
} else {
  console.error(`Failed: ${res.status}`);
  console.error(await res.text());
  process.exit(1);
}
