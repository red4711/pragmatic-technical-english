#!/usr/bin/env bash
# Undo exactly what install/apply.sh did. Removes a managed file only when it
# still matches the repo source byte for byte; a locally modified copy is
# kept and reported. Removes the now-empty skill directory, nothing else.
set -u

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC_SKILL="$REPO_DIR/skills/pragmatic-technical-english/SKILL.md"
SRC_CLAUDE_STYLE="$REPO_DIR/adapters/claude-output-style.md"

if [ ! -r "$SRC_SKILL" ]; then
  echo "revert: cannot read $SRC_SKILL" >&2
  exit 3
fi

# remove_one SOURCE DEST
remove_one() {
  src="$1"
  dest="$2"
  if [ ! -f "$dest" ]; then
    return 0
  fi
  if cmp -s "$src" "$dest"; then
    rm "$dest"
    echo "removed: $dest"
    rmdir "$(dirname "$dest")" 2>/dev/null || true
  else
    echo "kept (modified locally): $dest"
  fi
}

remove_one "$SRC_SKILL" "$HOME/.agents/skills/pragmatic-technical-english/SKILL.md"
remove_one "$SRC_SKILL" "$HOME/.gemini/config/skills/pragmatic-technical-english/SKILL.md"
remove_one "$SRC_SKILL" "$HOME/.claude/skills/pragmatic-technical-english/SKILL.md"
if [ -r "$SRC_CLAUDE_STYLE" ]; then
  remove_one "$SRC_CLAUDE_STYLE" "$HOME/.claude/output-styles/pragmatic-technical-english.md"
fi
remove_one "$SRC_SKILL" "$HOME/.codex/skills/pragmatic-technical-english/SKILL.md"
remove_one "$SRC_SKILL" "$HOME/.config/opencode/skills/pragmatic-technical-english/SKILL.md"
remove_one "$SRC_SKILL" "$HOME/.fx/skills/pragmatic-technical-english/SKILL.md"

exit 0
