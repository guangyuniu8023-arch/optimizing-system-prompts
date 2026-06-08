#!/usr/bin/env bash
# One-line installer for the optimizing-system-prompts skill.
#   curl -fsSL https://raw.githubusercontent.com/guangyuniu8023-arch/optimizing-system-prompts/main/install.sh | bash
set -euo pipefail

REPO="https://github.com/guangyuniu8023-arch/optimizing-system-prompts.git"
NAME="optimizing-system-prompts"

# Pick a skills directory: explicit override > Claude Code > Codex/others > default.
if [ -n "${CLAUDE_SKILLS_DIR:-}" ]; then
  DEST="$CLAUDE_SKILLS_DIR/$NAME"
elif [ -d "$HOME/.claude" ]; then
  DEST="$HOME/.claude/skills/$NAME"
elif [ -d "$HOME/.agents" ]; then
  DEST="$HOME/.agents/skills/$NAME"
else
  DEST="$HOME/.claude/skills/$NAME"
fi

echo "Installing $NAME -> $DEST"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
git clone --depth 1 "$REPO" "$TMP" >/dev/null 2>&1

mkdir -p "$DEST"
# Copy only the skill payload (not README / install.sh / LICENSE / .git).
cp "$TMP/SKILL.md" "$DEST/"
cp -R "$TMP/references" "$DEST/"
cp -R "$TMP/tests" "$DEST/"

echo "✅ Installed. Restart your coding agent (or reload skills),"
echo "   then just ask it to edit/fix/optimize a system prompt — the skill auto-triggers."
