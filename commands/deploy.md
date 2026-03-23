Déployer le travail en cours. Exécuter dans l'ordre :

1. **Git** : identifier tous les fichiers modifiés ou créés dans le répertoire de travail courant
   - `git add` des fichiers concernés
   - `git commit -m "description des changements"`
   - `git push origin main`
   - Si pas de remote GitHub, créer le repo via `gh repo create User19100ai/<nom> --public --source=. --push`

2. **VPS doctools.fr** (uniquement si les fichiers sont destinés au site web) :
   - `scp <fichiers> root@212.227.22.212:/var/www/doctools/`
   - `ssh root@212.227.22.212 "cd /var/www/doctools && git add -A && git commit -m '<message>'"`

3. **Confirmation** : afficher un résumé de ce qui a été poussé et où.
