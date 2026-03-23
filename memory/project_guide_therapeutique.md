---
name: Guide Thérapeutique
description: Application de consultation rapide des pathologies courantes — 128 fiches, déployée sur doctools.fr et en local Streamlit
type: project
---

## Guide Thérapeutique

- **URL live** : https://doctools.fr/guide-therapeutique.html
- **Version locale Streamlit** : `/Users/cabinetmedicalharang/Documents/guide_therapeutique/guide_therapeutique.py`
- **Données JSON** : `/Users/cabinetmedicalharang/Documents/guide_therapeutique/data/pathologies_*.json` (4 fichiers)

## Contenu

128 fiches réparties en 12 catégories :
ORL-Pneumo (18), Dermato (15), Douleur-Rhumato (14), Gastro (14), Gynéco (10), Cardio (10), Psy-Neuro (10), Endoc (8), Pédiatrie (8), Uro-Néphro (8), Urgences-Divers (8), Ophtalmo (5)

Chaque fiche : description, clinique (signes principaux/associés, examen), traitement 1re intention (DCI, posologies adulte/enfant, durée, voie), alternatives, "à ne pas faire", drapeaux rouges, examens complémentaires, conseils patient, orientation spécialiste, sources (HAS/Antibioclic/SPILF), code CIM-10.

## Stack technique

- **Version web** : HTML single-file avec JSON embarqué (587 Ko), utilise doctools-theme.css + doctools-nav.js, dark mode, responsive
- **Version Streamlit** : Python, dépendance unique streamlit, charge les JSON depuis data/
- **Favoris** : localStorage (web) / fichier JSON (Streamlit)

**Why:** L'utilisateur avait besoin d'un accès rapide aux recommandations thérapeutiques courantes, sans dépendre d'un site externe lent.
**How to apply:** Pour toute modification des fiches, éditer les JSON dans data/ puis régénérer le HTML embarqué et re-uploader sur doctools.fr.
