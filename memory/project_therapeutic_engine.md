---
name: Doctools Therapeutic Engine
description: Monorepo TypeScript pour le moteur clinique structuré — rules engine, clinical lint, générateurs d'ordonnance, schéma PostgreSQL
type: project
---

## Doctools Therapeutic Engine

- **Répertoire** : `/Users/cabinetmedicalharang/Documents/doctools-therapeutic-engine/`
- **But** : Transformer le guide thérapeutique d'un contenu textuel en système clinique structuré (base de connaissance + moteur de règles + personnalisation patient + génération documentaire + traçabilité)

## Architecture

```
doctools-therapeutic-engine/
├── packages/
│   ├── domain/src/          — enums.ts + types.ts (modèle métier complet)
│   ├── rules-engine/src/    — predicates.ts + evaluator.ts + decision-builder.ts
│   ├── generators/src/      — prescription-generator.ts (ordonnance + fiche patient)
│   ├── clinical-lint/src/   — validators.ts (quality control)
│   └── search/src/          — (à créer)
├── database/
│   └── schema.sql           — 25+ tables PostgreSQL
├── content/
│   ├── normalized/          — fiches JSON normalisées
│   └── vocabularies/        — global-rules.json, symptom-synonyms...
├── apps/
│   ├── web/                 — front-end (à créer)
│   └── api/                 — backend API (à créer)
```

## Données enrichies (guide_therapeutique/data/)

- `pathologies_*.json` — 128 fiches avec champs enrichis : arbre_decisionnel, scores_cliniques, surveillance, population, niveau_preuve
- `molecules.json` — 105 DCI avec CI, interactions, grossesse/allaitement, ajustements rénaux/hépatiques, ATC

## Page web live

- **URL** : https://doctools.fr/guide-therapeutique.html
- Version actuelle : v2.0 (HTML single-file avec JSON embarqué)
- Version cible : v3.0 avec moteur clinique client-side (panneau patient, filtrage CI, arbre décisionnel, ordonnance)

**Why:** L'utilisateur veut passer d'un simple guide informatif à un copilote clinique structuré (aide à la prescription, recherche par symptôme, génération d'ordonnance, traçabilité médico-légale).
**How to apply:** Toute modification doit respecter la séparation stricte données / règles / UI. Les données cliniques sont dans les JSON, la logique dans le rules engine, l'UI consomme les résultats.
