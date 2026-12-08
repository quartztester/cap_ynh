# cap — documentation administrateur (YunoHost)

### Clé d'administration

La clé d'administration de l'instance est stockée dans les paramètres de
l'application YunoHost :

```bash
yunohost app setting cap admin_key
```

Elle sert à authentifier les appels à l'API de gestion des clés
(`/server/*`) et à se connecter au tableau de bord sur `https://<domaine>/`
(soumission via `/auth/login`, protégé par le portail).

### Protection par le portail

- `/server/*`, `/auth/*`, `/public/*` → portail YunoHost, groupe `admins`.
- Tout le reste (challenge/redeem/siteverify, `/health`, assets du widget)
  reste public — nécessaire pour que les visiteurs anonymes résolvent les
  défis.

### Services

- `cap.service` : serveur HTTP Bun (nginx → `127.0.0.1:3853`)
- `cap-redis.service` : instance Redis privée sur `127.0.0.1:3854`

Journaux : `journalctl -u cap -f`, `journalctl -u cap-redis -f`.
