## Clé d'administration

La clé d'administration de l'instance est stockée dans les paramètres de l'application YunoHost. Elle sert à se connecter au tableau de bord capd.

```bash
yunohost app setting cap admin_key
```

### Services

- `cap.service` : serveur HTTP Bun (nginx → `127.0.0.1:3853`)
- `cap-redis.service` : instance Redis/Valkey privée sur `127.0.0.1:3854`

Journaux : `journalctl -u cap -f`, `journalctl -u cap-redis -f`.
