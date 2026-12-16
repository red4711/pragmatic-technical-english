#!/usr/bin/env bash
# Materialise Pragmatic Technical English into every agent root that already
# exists on this host. Idempotent: a second run changes nothing and prints
# nothing. Creates no directory for a tool whose root is absent, and never
# touches any file other than the managed paths below.
set -u

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC_SKILL="$REPO_DIR/skills/pragmatic-technical-english/SKILL.md"
SRC_CLAUDE_STYLE="$REPO_DIR/adapters/claude-output-style.md"

if [ ! -r "$SRC_SKILL" ]; then
  echo "apply: cannot read $SRC_SKILL" >&2
  exit 3
fi

# install_one SOURCE DEST — copy only when DEST differs; print only on change.
install_one() {
  src="$1"
  dest="$2"
  if [ -f "$dest" ] && cmp -s "$src" "$dest"; then
    return 0
  fi
  mkdir -p "$(dirname "$dest")"
  cp "$src" "$dest"
  echo "installed: $dest"
}

# Muse / shared cross-agent root (root: ~/.agents)
if [ -d "$HOME/.agents" ]; then
  install_one "$SRC_SKILL" "$HOME/.agents/skills/pragmatic-technical-english/SKILL.md"
fi

# Antigravity global root (root: ~/.gemini). T3 links the profile skill
# directory to this one and also discovers skills here directly.
if [ -d "$HOME/.gemini" ]; then
  install_one "$SRC_SKILL" "$HOME/.gemini/config/skills/pragmatic-technical-english/SKILL.md"
fi

# Claude Code (root: ~/.claude) — skill plus output-style adapter.
if [ -d "$HOME/.claude" ]; then
  install_one "$SRC_SKILL" "$HOME/.claude/skills/pragmatic-technical-english/SKILL.md"
  if [ -r "$SRC_CLAUDE_STYLE" ]; then
    install_one "$SRC_CLAUDE_STYLE" "$HOME/.claude/output-styles/pragmatic-technical-english.md"
  fi
fi

# Codex (root: ~/.codex)
if [ -d "$HOME/.codex" ]; then
  install_one "$SRC_SKILL" "$HOME/.codex/skills/pragmatic-technical-english/SKILL.md"
fi

# OpenCode (root: ~/.config/opencode)
if [ -d "$HOME/.config/opencode" ]; then
  install_one "$SRC_SKILL" "$HOME/.config/opencode/skills/pragmatic-technical-english/SKILL.md"
fi

# Fx (root: ~/.fx)
if [ -d "$HOME/.fx" ]; then
  install_one "$SRC_SKILL" "$HOME/.fx/skills/pragmatic-technical-english/SKILL.md"
fi

# Cursor, Kiro, Pi, and Gemini CLI have no existing root on this host and no
# destination is created for them here. See install/FUTURE.md.

exit 0
