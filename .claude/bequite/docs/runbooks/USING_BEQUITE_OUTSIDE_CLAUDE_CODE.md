# Using BeQuite outside Claude Code

BeQuite's commands are markdown playbooks and its memory is plain files, so any agent that reads files can run it. With the agents install option (`INSTALL_FOR_OTHER_AGENTS.md`) Codex, Cursor, Antigravity, Gemini CLI, OpenCode and GitHub Copilot CLI see every command as a skill of the same name and read the BeQuite rules from `AGENTS.md`. Per-agent facts with sources (checked 2026-12-12): `.claude/bequite/docs/specs/AGENT_COMPATIBILITY_MATRIX.md`.

## Running a command

| Agent | Example |
|---|---|
| Codex CLI / IDE extension | `$bq-fix login breaks on mobile` |
| ChatGPT desktop app | type `@`, pick `bq-fix`, then the task |
| Cursor | `/` in Agent chat, pick `bq-fix`, then the task |
| Antigravity (app, CLI) | `/bq-fix login breaks on mobile` |
| OpenCode | `@bq-fix login breaks on mobile` |
| Copilot CLI | `Use the /bq-fix skill: login breaks on mobile` |
| Gemini CLI | "Use the bq-fix skill: login breaks on mobile", then approve the activation |
| Anything else | "Open `.claude/commands/bq-fix.md` and follow it exactly. Where it says $ARGUMENTS, use: login breaks on mobile." |

The skill is a pointer: it sends the agent to the command file, which is the procedure. Expert skills are `.agents/skills/bequite-*/`; the command says which ones to load.

## Continuing after another agent

When a session is cut (a usage limit, a closed window), start the next one, in the same agent or another, with:

> Read the BeQuite block in `AGENTS.md`, then `.bequite/ACTIVE.md`, the last entries of the active work's `log.md` and `.bequite/state/LAST_RUN.md`. Continue from the Next step line.

This works only if every agent keeps the habit the block asks for: write the next step in `.bequite/ACTIVE.md` before a long step and after every finished step. Claude Code's block in `CLAUDE.md` asks for the same.

## Writing back

End every working session with: append what you did to `.bequite/logs/AGENT_LOG.md` and the work's `log.md`, update `.bequite/state/LAST_RUN.md` and the Next step line, tick any gates. Evidence (command, exit code, output) or `UNVERIFIED:`; the banned-word rule applies in every agent.

## What you lose outside Claude Code

| Lost | What to do |
|---|---|
| The pack's safety hooks (destructive operations, secrets, banned words) | the rules are in the `AGENTS.md` block as text; review the agent's work more carefully |
| Subagents (`.claude/agents/`) | run the independent judge or verifier as a fresh session, or in a second agent, that did not do the work |
| An explicit call in Gemini CLI | ask for the skill by name; it activates after your approval |
| `AGENTS.md` in Gemini CLI by default | add it to `context.fileName` in `.gemini/settings.json` |

## What stays the same

The memory contract (`.bequite/`), work folders, gates, phases, catalog IDs, the evidence rules and every command's procedure. They are plain markdown, so every agent follows the same steps.
