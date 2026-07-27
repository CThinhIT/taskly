# Discord ↔ GitHub cho taskly

Hai tính năng:

1. **Thông báo PR vào Discord** — `.github/workflows/pr-notify.yml` (bắn khi PR mở
   mới / được đánh dấu ready / có yêu cầu review). Kết quả build preview vẫn do
   `deploy-web-preview.yml` lo.
2. **Merge PR từ Discord** bằng slash command `/merge` — luồng:
   `Discord /merge → Cloudflare Worker (verify chữ ký) → repository_dispatch →
   .github/workflows/discord-merge.yml (mint GitHub App token → check quyền →
   merge → báo kết quả về Discord)`.

> Mẹo: các lệnh cần đăng nhập tương tác (vd `wrangler login`) bạn gõ thẳng trong
> phiên Claude Code với tiền tố `!`, ví dụ `! npx wrangler login`.

---

## Phần 1 — Thông báo PR (chạy được ngay)

Chỉ cần secret **`DISCORD_WEBHOOK`** (đã dùng cho preview). Nếu chưa có:

1. Discord: **Server Settings → Integrations → Webhooks → New Webhook**, chọn
   kênh, **Copy Webhook URL**.
2. GitHub repo: **Settings → Secrets and variables → Actions → New repository
   secret**: tên `DISCORD_WEBHOOK`, dán URL.

Push 2 file workflow lên nhánh `main`/`develop` là xong. Mở thử 1 PR để kiểm tra.

---

## Phần 2 — Merge từ Discord

### Bước 1. Tạo GitHub App

**GitHub → Settings → Developer settings → GitHub Apps → New GitHub App**

- **Homepage URL**: bất kỳ (vd URL repo).
- **Webhook**: bỏ chọn *Active*.
- **Repository permissions**:
  - **Contents**: Read and write
  - **Pull requests**: Read and write
- **Where can this GitHub App be installed?**: Only on this account.
- Bấm **Create GitHub App**. Ghi lại **App ID**.
- **Generate a private key** → tải file `.pem` về.
- Tab **Install App** → cài lên repo **CThinhIT/taskly**.

### Bước 2. Secrets & variables trên GitHub repo

**Settings → Secrets and variables → Actions**

| Loại | Tên | Giá trị |
|------|-----|---------|
| Secret | `GH_APP_ID` | App ID ở bước 1 |
| Secret | `GH_APP_PRIVATE_KEY` | Toàn bộ nội dung file `.pem` |
| Secret | `DISCORD_WEBHOOK` | (đã có) — dùng để báo kết quả merge |
| Variable | `DISCORD_MERGE_ALLOWLIST` | *(tuỳ chọn)* Discord user ID được phép merge, cách nhau bởi dấu phẩy. Để trống = cho phép tất cả ai gọi được lệnh |

> Lấy Discord user ID: bật **Developer Mode** (User Settings → Advanced) rồi
> chuột phải vào user → **Copy User ID**.

### Bước 3. Tạo Discord Application

**https://discord.com/developers/applications → New Application**

- Ghi lại **Application ID** và **Public Key** (tab *General Information*).
- Tab **Bot → Reset Token** → copy **bot token** (dùng để đăng ký lệnh ở bước 6).
- Thêm app vào server: tab **OAuth2 → URL Generator**, chọn scope
  `applications.commands` (và `bot`), mở URL sinh ra để add vào server.

### Bước 4. Deploy Cloudflare Worker

```bash
cd tooling/discord
npm install
! npx wrangler login              # đăng nhập Cloudflare (tương tác)

# đặt secrets cho Worker
! npx wrangler secret put DISCORD_PUBLIC_KEY --config worker/wrangler.toml   # dán Public Key (bước 3)
! npx wrangler secret put GH_APP_ID --config worker/wrangler.toml            # dán App ID
! npx wrangler secret put GH_APP_PRIVATE_KEY --config worker/wrangler.toml   # dán nội dung .pem

npm run deploy                    # in ra URL dạng https://taskly-discord-relay.<subdomain>.workers.dev
```

Nếu `GH_REPO` khác `CThinhIT/taskly`, sửa trong `worker/wrangler.toml`.

### Bước 5. Trỏ Interactions Endpoint

Discord Developer Portal → app của bạn → **General Information →
Interactions Endpoint URL** = URL Worker ở bước 4 → **Save**.
Discord sẽ gửi 1 PING để kiểm tra; Worker phải đã deploy kèm `DISCORD_PUBLIC_KEY`
thì mới lưu được.

### Bước 6. Đăng ký slash command `/merge`

```bash
cd tooling/discord
# DISCORD_GUILD_ID: tuỳ chọn — đăng ký riêng cho 1 server, có hiệu lực ngay
DISCORD_APP_ID=... DISCORD_TOKEN=... DISCORD_GUILD_ID=... npm run register
```

(Bỏ `DISCORD_GUILD_ID` để đăng ký global — có thể mất tới ~1 giờ để hiện.)

### Bước 7. Push workflow & dùng thử

Push `.github/workflows/discord-merge.yml` lên `main`. Trong Discord:

```
/merge pr:123
/merge pr:123 method:merge
```

Worker sẽ ACK ngay ("⏳ Đang xử lý…"), rồi workflow merge và bắn embed kết quả
(✅/❌) vào kênh `DISCORD_WEBHOOK`.

---

## Tóm tắt secrets

| Nơi lưu | Tên | Dùng cho |
|---------|-----|----------|
| GitHub Actions secret | `GH_APP_ID`, `GH_APP_PRIVATE_KEY` | mint token merge |
| GitHub Actions secret | `DISCORD_WEBHOOK` | thông báo PR + kết quả merge |
| GitHub Actions variable | `DISCORD_MERGE_ALLOWLIST` | giới hạn người merge (tuỳ chọn) |
| Cloudflare Worker secret | `DISCORD_PUBLIC_KEY`, `GH_APP_ID`, `GH_APP_PRIVATE_KEY` | verify Discord + bắn dispatch |

## Bảo mật

- Slash command `/merge` bị giới hạn theo quyền Discord (`default_member_permissions`)
  **và** allow-list trong workflow — hai lớp.
- Merge qua GitHub API **tôn trọng branch protection** (required reviews/checks).
  Nếu PR chưa đủ điều kiện, GitHub trả lỗi và bot báo ❌ kèm lý do.
- Không có token GitHub nào nằm ở Discord; Worker chỉ giữ private key của GitHub
  App (trong Cloudflare secret).
