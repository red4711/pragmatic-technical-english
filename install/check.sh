#!/usr/bin/env bash
# Drift check for Pragmatic Technical English installs.
# Contract: empty stdout and exit 0 when every applicable target is in sync;
# one line per drifted target and still exit 0 when not (a non-zero exit is
# delivered as a job error, not as a finding); exit 3 only when it cannot
# compare because a repo source is unreadable. A target counts as applicable
# only when its agent root already exists; absent roots are pending, not drift.
set -u

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC_SKILL="$REPO_DIR/skills/pragmatic-technical-english/SKILL.md"
SRC_CLAUDE_STYLE="$REPO_DIR/adapters/claude-output-style.md"

if [ ! -r "$SRC_SKILL" ]; then
  echo "check: cannot read $SRC_SKILL" >&2
  exit 3
fi

# check_one SOURCE DEST
check_one() {
  src="$1"
  dest="$2"
  if [ ! -f "$dest" ]; then
    echo "drift: $dest is missing (run install/apply.sh)"
  elif ! cmp -s "$src" "$dest"; then
    echo "drift: $dest differs from $src (run install/apply.sh)"
  fi
}

if [ -d "$HOME/.agents" ]; then
  check_one "$SRC_SKILL" "$HOME/.agents/skills/pragmatic-technical-english/SKILL.md"
fi

if [ -d "$HOME/.gemini" ]; then
  check_one "$SRC_SKILL" "$HOME/.gemini/config/skills/pragmatic-technical-english/SKILL.md"
fi

if [ -d "$HOME/.claude" ]; then
  check_one "$SRC_SKILL" "$HOME/.claude/skills/pragmatic-technical-english/SKILL.md"
  if [ -r "$SRC_CLAUDE_STYLE" ]; then
    check_one "$SRC_CLAUDE_STYLE" "$HOME/.claude/output-styles/pragmatic-technical-english.md"
  fi
fi

if [ -d "$HOME/.codex" ]; then
  check_one "$SRC_SKILL" "$HOME/.codex/skills/pragmatic-technical-english/SKILL.md"
fi

if [ -d "$HOME/.config/opencode" ]; then
  check_one "$SRC_SKILL" "$HOME/.config/opencode/skills/pragmatic-technical-english/SKILL.md"
fi

if [ -d "$HOME/.fx" ]; then
  check_one "$SRC_SKILL" "$HOME/.fx/skills/pragmatic-technical-english/SKILL.md"
fi

exit 0
