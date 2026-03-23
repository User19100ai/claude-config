Synchroniser l'environnement local avec les dernières versions. Exécuter :

1. **Pour chaque repo git connu** :
   - `~/soon-expertise-v3/` → `git pull origin main`
   - `~/Documents/soon-extension/` → `git pull origin main`
   - Tout autre repo git dans le répertoire de travail courant → `git pull`

2. **VPS doctools.fr** : vérifier que le serveur est accessible
   - `ssh root@212.227.22.212 "cd /var/www/doctools && git log --oneline -3"`

3. **Résumé** : afficher l'état de chaque repo (à jour / changements récupérés / erreur).
