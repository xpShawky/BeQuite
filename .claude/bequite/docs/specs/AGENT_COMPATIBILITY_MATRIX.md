# Agent Compatibility Matrix

How BeQuite works in coding agents other than Claude Code, so one project can be continued in another agent when one runs out. Every cell below was checked on the vendor's own documentation on **2026-12-12**; a cell marked UNVERIFIED was not found on a primary page. Setup: `.claude/bequite/docs/runbooks/INSTALL_FOR_OTHER_AGENTS.md`. Day-to-day use: `.claude/bequite/docs/runbooks/USING_BEQUITE_OUTSIDE_CLAUDE_CODE.md`.

## How the pack reaches other agents

`.claude/` stays the single source. With `--agents` (bash) or `$env:BEQUITE_AGENTS` (PowerShell) the installer also runs the mirror step, `.claude/bequite/bin/bq-mirror.sh` (the PowerShell installer does the same in its own code):

- `.agents/skills/bequite-*/`: a copy of every `.claude/skills/bequite-*/` folder.
- `.agents/skills/<command>/SKILL.md`: one pointer skill per command, with the command's name and description; its body says to open `.claude/commands/<command>.md` and follow it, with what the user typed after the name as the arguments.
- `AGENTS.md`: the BeQuite block (source `templates/AGENTS.bequite.md`) between `<!-- BEQUITE -->` and `<!-- /BEQUITE -->`; text outside the markers is never touched.

The choice is saved in `.bequite/state/OTHER_AGENTS.md`, so an update repeats it.

## The matrix (checked 2026-12-12)

| Agent | Reads `.agents/skills/` | Calls a skill explicitly | Always-on instructions | Hooks (own config) |
|---|---|---|---|---|
| **Claude Code** | not listed; reads `.claude/skills/` (the source) [CC] | `/bq-auto` | `CLAUDE.md` | `.claude/settings.json` (BeQuite hooks, opt-in) |
| **Codex** (CLI, IDE extension, ChatGPT desktop app) | yes, from the working folder up to the repo root, plus `~/.agents/skills` [CX1] | CLI and IDE: `$bq-auto` or `/skills`; ChatGPT: type `@` [CX1] | `AGENTS.md`, read before any work [CX2] | `.codex/hooks.json` (trusted projects), `~/.codex/hooks.json` [CX3] |
| **Cursor** | yes, plus `.cursor/skills/`, and `.claude/skills/` and `.codex/skills/` for compatibility [CU1] | type `/` in Agent chat and pick it [CU1] | `AGENTS.md` in the root and subfolders [CU2] | `.cursor/hooks.json`, `~/.cursor/hooks.json` [CU3] |
| **Antigravity** (app, IDE, CLI) | yes in all three, up to the repo root; legacy `.agent/skills` still read [AG1] | app: `/bq-auto`; CLI: skills become slash commands; IDE: UNVERIFIED [AG1] | `AGENTS.md` or `GEMINI.md`, always on [AG2] | `.agents/hooks.json`, `~/.gemini/config/hooks.json` [AG3] |
| **Gemini CLI** | yes, `.agents/skills/` is an alias of `.gemini/skills/` [GE1] | no explicit call documented; it activates a matching skill after you approve [GE1] | `GEMINI.md` by default; `AGENTS.md` only through the `context.fileName` setting [GE2] | `hooks` in `.gemini/settings.json` [GE3] |
| **OpenCode** | yes, plus `.opencode/skills/` and `.claude/skills/` [OC1] | `@bq-auto` [OC1] | `AGENTS.md`; `CLAUDE.md` where there is no `AGENTS.md` [OC2] | plugins in `.opencode/plugins/` can add hooks; event names UNVERIFIED [OC3] |
| **GitHub Copilot CLI** | yes, plus the `skills` folder under `.github` and `.claude/skills/` [GH1] | name it in the prompt: `Use the /bq-auto skill to ...` [GH1] | `AGENTS.md` in the standard locations [GH2] | `.github/hooks/*.json`, `~/.copilot/hooks/` [GH3] |

Corrections to the earlier reader's pass: Gemini CLI has no documented explicit call (only activation on a match); Copilot CLI calls a skill by naming `/name` in the prompt; Antigravity's slash call is documented for the app and the CLI, not the IDE. Confirmed as reported: `.agents/skills/` in all six, `$name` in Codex, `/` in Cursor, `@name` in OpenCode, Codex custom prompts deprecated in favour of skills [CX4], `AGENTS.md` everywhere (Gemini CLI by a setting, Antigravity also `GEMINI.md`), hooks everywhere with their own config. Claude Code's skills page lists no `.agents/skills/` location, so the mirror does not load the pack twice there.

## What does not carry over yet

- **Hooks:** the pack's safety hooks are Claude Code hooks. Other agents have hooks of their own, but BeQuite ships none for them; there the rules are text the agent follows, not checks that stop it.
- **Subagents** (`.claude/agents/bq-*.md`) are Claude Code's. In other agents the independent judge and verifier run as a fresh session (or a second agent) that did not do the work.
- **Double listing:** Cursor, OpenCode and Copilot CLI also read `.claude/skills/`, so the `bequite-*` skills can appear twice there. How each one treats two skills with one name is UNVERIFIED.
- **Gemini CLI** reads `AGENTS.md` only after you add it to `context.fileName`; the installer prints the line and does not edit your settings.
- **Cursor's docs** pages on cursor.com redirected to docs.grok.com ("Grok Build") on 2026-12-12; the cells above come from those pages.

## Sources (opened 2026-12-12)

- [CC] https://code.claude.com/docs/en/skills
- [CX1] https://learn.chatgpt.com/docs/build-skills (redirect from developers.openai.com/codex/skills)
- [CX2] https://learn.chatgpt.com/docs/agent-configuration/agents-md.md
- [CX3] https://learn.chatgpt.com/docs/hooks.md
- [CX4] https://learn.chatgpt.com/docs/custom-prompts
- [CU1] https://docs.grok.com/build/agents-window/skills (redirect from cursor.com/docs/context/skills)
- [CU2] https://docs.grok.com/build/agents-window/rules.md (redirect from cursor.com/docs/rules.md)
- [CU3] https://docs.grok.com/build/agents-window/hooks.md
- [AG1] https://antigravity.google/docs/skills
- [AG2] https://antigravity.google/docs/rules.md
- [AG3] https://antigravity.google/docs/hooks.md
- [GE1] https://geminicli.com/docs/cli/skills/
- [GE2] https://geminicli.com/docs/cli/gemini-md/
- [GE3] https://geminicli.com/docs/hooks/
- [OC1] https://opencode.ai/docs/skills/
- [OC2] https://opencode.ai/docs/rules/
- [OC3] https://opencode.ai/docs/build/plugins/
- [GH1] https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-skills
- [GH2] https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-custom-instructions
- [GH3] https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/use-hooks

## Tested

2026-12-12, Codex CLI, `codex exec -s read-only` in a project installed with `--agents all`: Codex loaded `.agents/skills/` at session start, listed the menu, the command skills and the expert skills, and described `bq-help` as "open `.claude/bequite/playbooks/help.md` and follow it step by step". Not yet run in Cursor, Antigravity, Gemini CLI, OpenCode or Copilot CLI.
