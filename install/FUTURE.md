# Future providers: how a newly enabled agent gets the protocol

You run one script. It writes only its managed files, and only under a root
that already exists, so it is safe to run before you know which tool you will
enable next.

## The converger

Run `install/apply.sh` from this repo after you install or enable a provider
and after that provider has created its own config root. The script copies
`skills/pragmatic-technical-english/SKILL.md` to each managed path below whose
guard root exists. It prints one `installed: <path>` line per change and
nothing when the host is already in sync, so a second run is a no-op.

| Provider | Guard root (must already exist) | Managed file it writes |
|---|---|---|
| `muse`, shared | `~/.agents` | `~/.agents/skills/pragmatic-technical-english/SKILL.md` |
| `antigravity` | `~/.gemini` | `~/.gemini/config/skills/pragmatic-technical-english/SKILL.md` |
| `claudeAgent` | `~/.claude` | `~/.claude/skills/pragmatic-technical-english/SKILL.md` and `~/.claude/output-styles/pragmatic-technical-english.md` (from `adapters/claude-output-style.md`; select it in Claude Code with `/output-style`) |
| `codex` | `~/.codex` | `~/.codex/skills/pragmatic-technical-english/SKILL.md` |
| `opencode` | `~/.config/opencode` | `~/.config/opencode/skills/pragmatic-technical-english/SKILL.md` |
| `fx` | `~/.fx` | `~/.fx/skills/pragmatic-technical-english/SKILL.md` |

Pending, with no managed path yet: `cursor`, `kiro`, `pi`, and the Gemini
CLI. Add a row here only after you confirm a real skill root from the
installed tool itself, then add one guarded block to `install/apply.sh`,
`install/check.sh`, and `install/revert.sh`. Until then the cross-agent
fallback is manual: append `adapters/AGENTS.md` to that agent's own
instructions file yourself, because the scripts never edit a shared
instructions file.

## What the scripts never touch

- They never create a guard root, so they never invent a config tree for a
  tool that is not installed.
- They never delete, rewrite, or append to any file outside the managed
  paths above. In particular they never touch an existing
  `~/.gemini/AGENTS.md` or any other instructions file.
- `install/revert.sh` removes a managed file only when it still matches the
  repo source byte for byte. It keeps and reports a locally modified copy.

## Drift check

`install/check.sh` compares each applicable managed file with the repo
source. It prints nothing and exits 0 in sync. It prints one `drift:` line
per missing or changed file and still exits 0, because a scheduler treats a
non-zero exit as a job error, not as a finding. It exits 3 only when it
cannot compare, for example when the repo source is unreadable.

## Scheduler pattern

To catch drift without watching by hand, let any scheduler run the check
script on disk at a quiet cadence, for example daily with `17 6 * * *`
(avoid `:00` and `:30`). Deliver stdout only: empty stdout at exit 0 means
in sync and should produce no message. A `drift:` line means it is time to
run `install/apply.sh` again. Reserve error delivery for exit 3, which means
the check could not run at all.
