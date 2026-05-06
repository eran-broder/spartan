#!/usr/bin/env bash
# spartan - macOS/Linux installer
# Installs the Spartan skill to ~/.claude/skills/spartan/

set -euo pipefail

REPO_RAW="https://raw.githubusercontent.com/eran-broder/spartan/main"
SKILL_DIR="$HOME/.claude/skills/spartan"
SKILL_FILE="$SKILL_DIR/SKILL.md"

echo "Installing spartan skill to $SKILL_DIR"

mkdir -p "$SKILL_DIR"
curl -fsSL "$REPO_RAW/SKILL.md" -o "$SKILL_FILE"

echo ""
echo "Done. Trigger with /spartan or ask Claude to 'be laconic'."
echo "Molon labe."
