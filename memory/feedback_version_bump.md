---
name: Toujours bumper la version
description: À chaque modification de l'extension Chrome gcal-sync, incrémenter le numéro de version (patch minimum)
type: feedback
---

Toujours incrémenter le numéro de version (manifest.json + background.ts healthCheck) à chaque modification du code de l'extension gcal-sync, même mineure.

**Why:** L'utilisateur ne peut pas savoir si l'extension a bien pris en compte les changements sans un numéro de version différent. Il a été frustré de ne pas pouvoir vérifier quel build était chargé dans Chrome.

**How to apply:** À chaque build, bumper au minimum le patch (ex: 3.3.0 → 3.3.1). Modifier `static/manifest.json` ET la string de version dans `src/background.ts` (healthCheck).
