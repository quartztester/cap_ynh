# cap — admin documentation

## Admin key

The instance admin key is stored in YunoHost app settings:

```bash
yunohost app setting cap admin_key
```

It is used to authenticate to the key-management API (`/server/*`) and to
log into the dashboard at `https://<domain>/` (submit via `/auth/login`,
which is portal-gated).

## Portal gating

- `/server/*`, `/auth/*`, `/public/*` → YunoHost portal, `admins` group.
- Everything else (challenge/redeem/siteverify, `/health`, widget assets)
  stays public — this is required for anonymous visitors to solve captchas.

## Services

| Unit | Purpose |
|---|---|
| `cap.service` | Bun HTTP server (nginx → `127.0.0.1:3853`) |
| `cap-redis.service` | Private Redis instance on `127.0.0.1:3854` |

Logs: `journalctl -u cap -f`, `journalctl -u cap-redis -f`.

## Using the captcha on your sites

Create a site key in the dashboard, then follow the upstream guide:
<https://trycap.dev/guide/standalone/usage>.

Embed the widget pinned to the version recorded in the `widget_version`
app setting:

```html
<script src="https://cdn.jsdelivr.net/npm/@cap.js/widget" defer
  data-cap-sitekey="<SITE_KEY>"
  data-cap-endpoint="https://<domain>/"
  data-cap-action="verify" data-cap-target="/path/to/form-handler"
  data-cap-method="POST" data-cap-theme="light"></script>
```

Verify server-side from your backend with the site's secret key:

```
POST https://<domain>/siteverify
{ "secret": "***", "response": "<siteKey:token:solution from the widget>" }
```

`200 {"success": true}` only for a solved, unexpired, unredeemed response
(403 wrong secret, 404 unknown/expired token, 409 already redeemed).

## Client assets

By default the widget/wasm are served to visitors from the official
jsDelivr CDN (pinned versions in the `widget_version` / `wasm_version`
settings). To serve them from your own cap instance instead, set
`assets_server=true` in the app's config panel (the `/assets/` route is
public), then point the widget's wasm resolution at
`https://<domain>/assets/`.

## Backups

The authoritative state (site keys, API keys, settings) lives in the
private Redis instance; the backup script issues a BGSAVE so the RDB
snapshot under `/home/yunohost.app/<app>/redis/` is current.

## Upgrades

`yunohost app upgrade cap` re-fetches the pinned sources per the manifest.
`bun install --frozen-lockfile` rebuilds `node_modules` from the new
lockfile; `node_modules`, the bun cache, `env` and `redis.conf` are kept
across upgrades.
