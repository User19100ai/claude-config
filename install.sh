#!/bin/bash
# Installation de la config Claude sur une nouvelle machine
# Usage : git clone https://github.com/User19100ai/claude-config.git && cd claude-config && bash install.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
HOME_DIR="$HOME"
CLAUDE_DIR="$HOME_DIR/.claude"

echo "=== Installation config Claude - Cabinet Médical Harang ==="

# 1. CLAUDE.md → home directory
cp "$SCRIPT_DIR/CLAUDE.md" "$HOME_DIR/CLAUDE.md"
echo "✓ CLAUDE.md installé dans $HOME_DIR/"

# 2. Skills (commands)
mkdir -p "$CLAUDE_DIR/commands"
cp "$SCRIPT_DIR/commands/"*.md "$CLAUDE_DIR/commands/"
echo "✓ Skills installés dans $CLAUDE_DIR/commands/"

# 3. Mémoire — déterminer le chemin projet selon la machine
# Le chemin mémoire dépend du home directory encodé
ENCODED_HOME=$(echo "$HOME_DIR" | sed 's|/|-|g')
MEMORY_DIR="$CLAUDE_DIR/projects/${ENCODED_HOME}/memory"
mkdir -p "$MEMORY_DIR"
cp "$SCRIPT_DIR/memory/"*.md "$MEMORY_DIR/"
echo "✓ Mémoire installée dans $MEMORY_DIR/"

# 4. Vérifier gh CLI
if command -v gh &> /dev/null; then
    echo "✓ gh CLI détecté"
    if gh auth status &> /dev/null; then
        echo "✓ gh authentifié"
    else
        echo "⚠ gh pas authentifié — lance : gh auth login"
    fi
else
    echo "⚠ gh CLI absent — installe-le : brew install gh (Mac) ou apt install gh (Linux)"
fi

echo ""
echo "=== Installation terminée ==="
echo "Lance 'claude' et tout sera en place."
