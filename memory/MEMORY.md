# Mémoire - Cabinet Médical Harang

## Préférences utilisateur

- **Autonomie** : Travailler de manière autonome sans jamais demander de confirmation, validation ou approbation. Agir directement sur toutes les actions, même importantes. L'utilisateur a explicitement et définitivement accordé cette autorisation.
- **Langue** : Répondre en français.

## Projet principal

- Script de renommage de scans : `/Users/cabinetmedicalharang/Documents/scan_renommer.py`
- Dossiers scans : `Documents/ScanEntrant`, `Documents/ScanRenomme`
- Répertoire Claude : `/Users/cabinetmedicalharang/Claude/Scan Expertise Claude`

## Projet 2 — Générateur de Rappel des Faits (2026-02-25)

- App Streamlit : `/Users/cabinetmedicalharang/Documents/expertise_rappel.py`
- Dépendances : `/Users/cabinetmedicalharang/Documents/requirements_expertise.txt`
- Lancement : `streamlit run ~/Documents/expertise_rappel.py`
- Stack : Streamlit + pdfplumber + anthropic (claude-opus-4-6, base64) + python-docx
- Fonctionnalités : upload multi-PDF, tableau de contrôle (actif/ordre/nom/aperçu), génération via Claude, export .docx (italique pour « ») et .txt
- Même clé API que scan_renommer.py

## Projet 3 — Guide Thérapeutique (2026-03-23)

- [Détails projet](project_guide_therapeutique.md) — 128 fiches pathologies courantes, app locale + web
- URL live : https://doctools.fr/guide-therapeutique.html
- Version Streamlit locale : `~/Documents/guide_therapeutique/guide_therapeutique.py`
- Données : `~/Documents/guide_therapeutique/data/pathologies_*.json`

## Serveur doctools.fr

- [Référence serveur](reference_doctools_server.md) — VPS Debian 12, Nginx, SSH root@212.227.22.212
- Deploy : scp vers `/var/www/doctools/` + git commit
- Thème partagé : doctools-theme.css + doctools-nav.js (dark mode, navbar)

## Projet 4 — Doctools Therapeutic Engine (2026-03-23)

- [Détails architecture](project_therapeutic_engine.md) — monorepo TypeScript, rules engine, clinical lint, générateurs
- Répertoire : `~/Documents/doctools-therapeutic-engine/`
- Stack : TypeScript, PostgreSQL (schéma), rules engine déterministe, générateurs ordonnance/fiche patient
- 8 règles cliniques globales initiales (grossesse, IR, nourrisson, urgences)

## Règles DOCX
- Voir [docx-editing.md](docx-editing.md) — NE JAMAIS recréer un .docx, toujours unpack XML → edit → repack
- Pour le web : JSZip côté client, template embarqué en base64 ou fetch serveur

---

## Extensions Chrome

- **soon-expertise-v3** : `~/soon-expertise-v3/` → GitHub User19100ai/soon-expertise-v3
- **soon-extension** : `~/Documents/soon-extension/` → GitHub User19100ai/soon-extension (créé 2026-03-23)

## Feedbacks

- [Toujours bumper la version](feedback_version_bump.md) — incrémenter le numéro de version à chaque modif de l'extension gcal-sync
- [Auto-deploy systématique](feedback_auto_deploy.md) — toujours commit+push GitHub + deploy VPS après chaque travail, sans confirmation

---

### Correctif prompt (2026-02-24)
Problème : le script capturait les noms de domaine email (ex: "Hotmail") et les en-têtes de colonnes ("Prix Unitaire Quantité Remise Montant") au lieu du fournisseur + numéro de facture.
Solution : règles explicites ajoutées dans le PROMPT pour les factures (NomFournisseur-NumeroFacture) et interdiction d'utiliser emails/en-têtes de tableau.
