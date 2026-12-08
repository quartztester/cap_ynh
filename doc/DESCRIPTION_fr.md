# cap pour YunoHost

Captcha auto-hébergé respectueux de la vie privée : défis à preuve de
travail, sans énigme ni pistage. Les visiteurs résolvent une petite preuve
de travail dans leur navigateur ; aucune donnée personnelle n'est collectée
ni stockée.

**Version embarquée :** 3.1.13

### Fonctionnalités

- Défis à preuve de travail (SHA-3), sans scripts tiers ni cookies
- Widget + API serveur pour vos propres sites (`/<siteKey>/challenge`,
  `/<siteKey>/redeem`, `/siteverify`)
- Tableau de bord d'administration pour la gestion des clés, protégé par le
  portail YunoHost
- Instance Redis privée par app (bouclage uniquement, jamais exposée)

### Intégration YunoHost

- La surface d'administration (`/server/*`, `/auth/*`, `/public/*`) est
  protégée par le portail YunoHost (groupe `admins`). Les endpoints captcha
  restent publics pour que les visiteurs anonymes puissent résoudre les
  défis.
- Installation à la racine d'un domaine uniquement (`path=/`).
