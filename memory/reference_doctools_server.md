---
name: Serveur doctools.fr
description: Architecture et déploiement du serveur doctools.fr — VPS Debian, Nginx, pages HTML statiques
type: reference
---

## Serveur doctools.fr

- **IP** : 212.227.22.212
- **Accès SSH** : `root@212.227.22.212` (clé ED25519 locale)
- **OS** : Debian 12 (bookworm)
- **Web** : Nginx + HTTPS (Let's Encrypt)
- **Webroot** : `/var/www/doctools/`
- **Git** : repo git dans `/var/www/doctools/.git` — commiter après chaque changement

## Architecture des pages

- Pages HTML statiques autonomes (pas de framework côté serveur)
- Thème partagé : `/doctools-theme.css` (CSS vars, dark mode, high-visibility)
- Navbar injectée : `/doctools-nav.js` (navbar fixe + footer + toggle thème)
- Auth : `/doctools-auth.js` (login, CSRF, token refresh, documents API)
- Backend API : Node.js sur port 3001 (`/api/`)
- Autres apps proxy : planning (port 3002), RégulationCorreze (port 3003)

## Comment déployer une nouvelle page

1. Créer un fichier HTML autonome (single-file, données embarquées)
2. Inclure `<link rel="stylesheet" href="/doctools-theme.css">` dans `<head>`
3. Inclure `<script src="/doctools-nav.js"></script>` en fin de `<body>`
4. Utiliser les CSS variables doctools (--primary, --surface, --text, --border, etc.)
5. Supporter dark mode via `[data-theme="dark"]` (les vars s'adaptent automatiquement)
6. `scp fichier.html root@212.227.22.212:/var/www/doctools/`
7. `ssh root@212.227.22.212 "cd /var/www/doctools && git add fichier.html && git commit -m 'message'"`

## Pages existantes (mars 2026)

- index.html, dashboard.html, login.html
- guide-therapeutique.html (128 fiches pathologies courantes)
- AIPP.html, Amplitudes-articulaires.html, baremes-medicaux.html
- CMC.html, NoteExpertise.html, RapportExpertise.html
- Lésions Séquelles.html, tests-orthopediques.html, tests-non-organicite.html
- urgences.html, Correction.html, Mythes médicaux.html
- auto-performance/ (SPA)
- Secure-OCR.html, OCR Expertise Orga.html, medical-exam-app.html
