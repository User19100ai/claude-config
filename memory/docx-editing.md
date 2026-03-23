# Règles édition DOCX — Trames médicales

## Principe : NE JAMAIS recréer un document
- Pas de docx-js ou python-docx pour recréer
- Méthode obligatoire : Unpack → Edit XML → Repack

## Workflow
1. Décompresser le .docx (c'est un ZIP)
2. Lire `word/document.xml` pour repérer les champs
3. Éditer chirurgicalement les `<w:t>` / `<w:r>` dans le XML
4. Recompresser en .docx

## Règles
- Cocher une case : remplacer ☐ (U+2610) par ☒ (U+2612), conserver `<w:rPr>`
- Insérer du texte : ajouter `<w:r>` APRÈS le run du label, même formatage
- TOUT le reste doit rester identique (mise en forme, styles, headers, footers, etc.)

## Pour le web (HTML tools)
- Utiliser JSZip côté client pour unpack/repack
- Embarquer le template .docx en base64 ou fetch depuis le serveur
