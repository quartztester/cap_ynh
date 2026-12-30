## Admin key

The instance admin key is stored in YunoHost app settings. Use it to log-in to the portal.

```bash
yunohost app setting cap admin_key
```

## Services

- `cap.service` : HTTP Bun server (nginx → `127.0.0.1:3853`)
- `cap-redis.service` : private Redis/Valkey instance on `127.0.0.1:3854`

Logs: `journalctl -u cap -f`, `journalctl -u cap-redis -f`.
