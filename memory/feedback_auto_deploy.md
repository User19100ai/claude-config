---
name: Auto-deploy systématique
description: Toujours commit+push GitHub et deploy VPS après chaque travail, sans demander confirmation
type: feedback
---

Tout travail doit être sauvegardé automatiquement : git commit, git push GitHub, et scp/deploy VPS si applicable.

**Why:** L'utilisateur ne veut jamais avoir à rappeler de sauvegarder ou déployer. Chaque modification doit être persistée immédiatement.

**How to apply:**
- Fin de travail → git add + commit + push origin main (systématique)
- Si fichiers web doctools.fr → scp vers root@212.227.22.212:/var/www/doctools/ + git commit sur le VPS
- Si pas de repo GitHub → en créer un via gh repo create
- Exception uniquement si l'utilisateur dit explicitement "ne pas push/déployer"
- Au démarrage de conversation → git pull pour être à jour
