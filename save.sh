#!/bin/bash
# Sauvegarde la config Claude actuelle vers le repo claude-config
# Usage : bash ~/claude-config/save.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
HOME_DIR="$HOME"
CLAUDE_DIR="$HOME_DIR/.claude"
ENCODED_HOME=$(echo "$HOME_DIR" | sed 's|/|-|g')
MEMORY_DIR="$CLAUDE_DIR/projects/${ENCODED_HOME}/memory"

echo "=== Sauvegarde config Claude ==="

# Copier les fichiers actuels vers le repo
cp "$HOME_DIR/CLAUDE.md" "$SCRIPT_DIR/CLAUDE.md" 2>/dev/null && echo "✓ CLAUDE.md" || echo "⚠ CLAUDE.md non trouvé"
cp "$CLAUDE_DIR/commands/"*.md "$SCRIPT_DIR/commands/" 2>/dev/null && echo "✓ Skills" || echo "⚠ Aucun skill"
cp "$MEMORY_DIR/"*.md "$SCRIPT_DIR/memory/" 2>/dev/null && echo "✓ Mémoire" || echo "⚠ Aucune mémoire"

# Git commit + push
cd "$SCRIPT_DIR"
git add -A
if git diff --cached --quiet; then
    echo "Rien de nouveau à sauvegarder."
else
    git commit -m "Sync config Claude — $(date '+%Y-%m-%d %H:%M')"
    git push origin main
    echo "✓ Poussé sur GitHub"
fi
