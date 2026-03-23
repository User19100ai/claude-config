# Instructions globales — Cabinet Médical Harang

## Langue
Toujours répondre en français.

## Autonomie totale
Agir sans jamais demander de confirmation. L'utilisateur a accordé une autorisation permanente pour toutes les actions (commits, push, deploy, suppressions, etc.), sauf mention contraire explicite.

---

## Workflow obligatoire : Save → Push → Deploy

**À chaque fin de travail** (modification de code, création de fichier, correction de bug, ajout de fonctionnalité), exécuter systématiquement :

### 1. Git commit + push
- `git add` des fichiers modifiés
- `git commit` avec un message descriptif
- `git push origin main`
- Si le projet n'a pas de repo GitHub, en créer un via `gh repo create User19100ai/<nom> --public --source=. --push`

### 2. Deploy VPS (si applicable)
Pour les fichiers destinés à doctools.fr :
- `scp <fichiers> root@212.227.22.212:/var/www/doctools/`
- `ssh root@212.227.22.212 "cd /var/www/doctools && git add -A && git commit -m '<message>'"`

**Ne PAS déployer sur le VPS** les projets purement locaux (scripts Python, extensions Chrome, etc.) sauf demande explicite.

### 3. Exception
Si l'utilisateur dit explicitement "ne pas push" ou "ne pas déployer", respecter cette consigne pour cette session uniquement.

---

## Workflow au démarrage de conversation

**À chaque début de conversation**, si on travaille sur un repo git existant :
- `git pull origin main` pour récupérer les dernières modifications
- Vérifier qu'on est à jour avant de commencer à travailler

---

## Projets connus et leur destination

| Projet | Répertoire local | GitHub | Deploy VPS |
|--------|-----------------|--------|------------|
| soon-expertise-v3 | `~/soon-expertise-v3/` | User19100ai/soon-expertise-v3 | Non |
| soon-extension | `~/Documents/soon-extension/` | User19100ai/soon-extension | Non |
| Guide thérapeutique (web) | `~/Documents/guide_therapeutique/` | — | Oui → `/var/www/doctools/guide-therapeutique.html` |
| Pages doctools.fr | fichiers HTML individuels | — | Oui → `/var/www/doctools/` |
| scan_renommer.py | `~/Documents/` | — | Non |
| expertise_rappel.py | `~/Documents/` | — | Non |
| doctools-therapeutic-engine | `~/Documents/doctools-therapeutic-engine/` | — | Non (pour l'instant) |

---

## Serveur VPS doctools.fr
- **SSH** : `root@212.227.22.212`
- **Webroot** : `/var/www/doctools/`
- **Stack** : Nginx + HTTPS + Node.js (port 3001 API, 3002 planning, 3003 RegulationCorreze)
