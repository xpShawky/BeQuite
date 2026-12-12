# AGENTS.md

Entry point for any AI coding agent working **in this repository** (Claude Code, Codex, Cursor, Gemini CLI, Copilot, Aider, Windsurf and others). Claude Code: also read `CLAUDE.md`, which has the full rules.

## What this repo is

The source of **BeQuite v5**, a markdown workflow pack: slash-command playbooks (`.claude/commands/`), skills (`.claude/skills/bequite-*/`), reference docs (`.claude/bequite/docs/`), a memory scaffold (`templates/bequite/`), the blocks the installers write into a project's `CLAUDE.md` and `AGENTS.md` (`templates/CLAUDE.bequite.md`, `templates/AGENTS.bequite.md`), and two installers (`scripts/install-bequite.{ps1,sh}`). The installers' agents option (`--agents`, `$env:BEQUITE_AGENTS`) runs `.claude/bequite/bin/bq-mirror.sh` (the PowerShell installer has its own copy of that step) so Codex, Cursor, Antigravity, Gemini CLI, OpenCode and Copilot CLI can run the same pack. There is no application to build or run; the "product" is the markdown plus the installers.

## Before you change anything

1. Read `CLAUDE.md` (layout, rules for changing the pack, hard human gates).
2. Read the files you will touch; grep for every place that references them.
3. Keep it lightweight: no new runtime dependencies, servers, databases or Docker.

## Checks (must pass before a commit or PR)

```bash
python3 scripts/bq_check.py
bash -n scripts/install-bequite.sh
bash -n .claude/bequite/bin/bq-mirror.sh
bash -n .claude/bequite/bin/bq-migrate.sh
```

When an installer or the mirror changes, test both installers end to end in a fresh folder (bash with `--from-local`, PowerShell through `[Text.Encoding]::UTF8.GetString([IO.File]::ReadAllBytes(...)) | iex`), once with the default and once with the agents option set to `all`, and run each twice to show nothing is duplicated.

`bq_check.py` checks installer safety (the PowerShell installer must stay pure ASCII with no BOM, no `param()` block and no `exit`), frontmatter, references, counts, the standard contract block in every action command, and gate names. Regenerate the contract block with `python3 scripts/bq_check.py --fix contract` instead of editing it by hand.

## Rules

- Named tools are examples; justify any tool choice (10 decision questions in `CLAUDE.md`).
- Evidence over claims: report the command, exit code and output, or say `UNVERIFIED`.
- Never commit secrets or third-party media (reference films stay in the gitignored `motion-library/inbox/`).
- Releases (tags) are the maintainer's decision.

## Using BeQuite with your agent in another project

Install with the agents option (`install-bequite.sh --agents all`, or `$env:BEQUITE_AGENTS='all'` on Windows): every command becomes a skill of the same name in `.agents/skills/` and the BeQuite rules go into the project's `AGENTS.md`. Setup per agent: `.claude/bequite/docs/runbooks/INSTALL_FOR_OTHER_AGENTS.md`. Daily use and continuing after another agent: `.claude/bequite/docs/runbooks/USING_BEQUITE_OUTSIDE_CLAUDE_CODE.md`. What each agent reads, with sources: `.claude/bequite/docs/specs/AGENT_COMPATIBILITY_MATRIX.md`.
