# Pragmatic Technical English

Use this skill when you want an AI agent to answer first, write tight
sentences, and mark real requirements without hedging. It is one default
communication protocol for chats, explanations, and technical instructions.
It stays natural, because its last rule tells the agent to break the other
rules before it sounds barbarous.

It layers three proven standards:

1. **Structure (BLUF + ISO 24495-1).** The answer or decision comes first.
   Dense matter goes in short bullets or compact tables. Unrequested
   background stays out.
2. **Sentence mechanics (ASD-STE100 rules subset + Orwell).** Each sentence
   carries one idea, at about 20 words for steps and 25 for descriptions.
   Conditions come before actions, the voice stays active, and one term
   names one concept. Orwell's Rule 6 keeps the tone human.
3. **Normative precision (RFC 2119 / BCP 14).** In technical guidance,
   uppercase `MUST`, `SHOULD`, and `MAY` separate hard constraints from
   defaults and options.

The canonical text is
[`skills/pragmatic-technical-english/SKILL.md`](skills/pragmatic-technical-english/SKILL.md).
Everything else in this repo adapts, installs, or explains it.

## Install

If you run a host with several agents, use the scripts. They copy the
canonical skill only into agent roots that already exist, and they never
touch any other file.

1. Clone this repo and move into it.
2. Run `bash install/apply.sh`.
3. Run `bash install/check.sh`.

Step 2 prints one line per file it installs. Step 3 MUST print nothing and
exit 0, because empty output means every copy is in sync. If it prints a
`drift:` line instead, run step 2 again. To undo the install, run
`bash install/revert.sh`.

The script route covers Muse and the shared root (`~/.agents/skills/`),
Antigravity (`~/.gemini/config/skills/`), and, once their roots exist,
Claude Code, Codex, OpenCode, and Fx. The table of guarded paths lives in
[`install/FUTURE.md`](install/FUTURE.md).

If you use one agent only, copy its adapter by hand:

- **Any `SKILL.md` loader:** copy `skills/pragmatic-technical-english/` into
  your loader's skill directory.
- **Claude Code:** copy [`adapters/claude-output-style.md`](adapters/claude-output-style.md)
  to `~/.claude/output-styles/pragmatic-technical-english.md`, then select
  it with `/output-style`.
- **Codex and `AGENTS.md` hosts:** append [`adapters/AGENTS.md`](adapters/AGENTS.md)
  to your global or repo-level `AGENTS.md`.
- **Custom harnesses:** append [`adapters/system-prompt.txt`](adapters/system-prompt.txt)
  to your base system prompt.

## Repository layout

- [`LICENSE`](LICENSE) — the MIT license for everything here.
- [`README.md`](README.md) — this file.
- [`skills/pragmatic-technical-english/SKILL.md`](skills/pragmatic-technical-english/SKILL.md) — the canonical skill.
- [`adapters/`](adapters/) — per-agent forms of the same protocol, for Claude Code, for `AGENTS.md` hosts, and as a plain system prompt.
- [`install/`](install/) — the script install route, its drift check, its revert, and the notes for future providers.
- [`references/`](references/) — the research matrix behind the design, comparing ASD-STE100, ACE, E-Prime, BLUF, Smart Brevity, Information Mapping, ISO 24495-1, Orwell, and RFC 2119.

## Why not pure ASD-STE100?

Pure STE locks vocabulary to a dictionary of about 900 approved words. That
lock strips real engineering terms and makes chat sound robotic. This
protocol keeps STE's sentence discipline, drops the lock, and adds the two
layers STE never had: answer-first structure and exact requirement levels.
The full comparison sits in
[`references/protocol-comparison.md`](references/protocol-comparison.md),
with a source for each number it keeps.

## License

MIT. See [`LICENSE`](LICENSE).
