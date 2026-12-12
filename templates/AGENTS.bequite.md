<!-- BEQUITE -->

## BeQuite {{VERSION}}

This project uses **BeQuite**, a workflow pack in plain markdown: commands (playbooks), skills, a `.bequite/` memory and gates. It was written for Claude Code and works in any agent that reads files. The same project can be continued in another agent when one runs out.

- Commands live in `.claude/commands/` and are the single source. Each one also has a skill of the same name in `.agents/skills/<command>/` that points at it.
- Expert skills: `.agents/skills/bequite-*/` (a copy of `.claude/skills/bequite-*/`). Memory: `.bequite/`. Full reference: `commands.md`.

### Calling a BeQuite command

| Agent | How to call `bq-auto` (any command works the same way) |
|---|---|
| Codex CLI and IDE extension | type `$bq-auto` and the task, or pick it from `/skills` |
| ChatGPT desktop app | type `@` and pick `bq-auto` |
| Cursor | type `/` in Agent chat and pick `bq-auto` |
| Antigravity (app and CLI) | `/bq-auto` and the task |
| OpenCode | `@bq-auto` and the task |
| Copilot CLI | name it in the prompt: `Use the /bq-auto skill to ...` |
| Gemini CLI | no explicit call is documented: ask for it by name ("use the bq-auto skill to ...") and approve the activation |
| Any other agent | "Open `.claude/commands/bq-auto.md` and follow it exactly; my task is: ..." |

Start with `bequite` (menu and next steps) or `bq-help` (every command).

### Continuing after another agent

A session can be cut at any time (a usage limit, a closed window). Before doing anything else in a new session:

1. Read `.bequite/ACTIVE.md` (the active work and its **Next step** line).
2. Read the last entries of that work's `log.md` (`.bequite/work/<id>/log.md`) and `.bequite/state/LAST_RUN.md`.
3. Continue from the Next step line. If it is empty or stale, say what you found and ask.

**Habit (every agent, every session):** write the next step in `.bequite/ACTIVE.md` before a long step and after every finished step, so that any agent can pick the work up where it stopped.

### Core rules

1. **Learn, then plan:** for non-trivial work, research first (how people who do this job well work, and the web when no reference is given), then plan, wait for approval, then produce.
2. **Skills first:** before acting on a command, pick the suitable skills from `.agents/skills/bequite-*/` and say which ones you use (the `Skill Selection:` block).
3. **Evidence over claims:** never say "done" without the command, exit code and output; otherwise write `UNVERIFIED:`. Banned in completion reports: should, probably, seems to, appears to, I think it works, might, hopefully, in theory.
4. **Verify each phase** with tests or QA before starting the next; failures go to the `bq-fix` command.
5. **Write back:** after real actions, update `.bequite/logs/AGENT_LOG.md`, `.bequite/state/LAST_RUN.md`, the work's `log.md`, the Next step line in `.bequite/ACTIVE.md`, and `.bequite/state/MISTAKE_MEMORY.md` when a lesson was learned.
6. **Tool neutrality:** named tools are examples; pick per project with reasons.
7. **Gates:** refuse out-of-order commands; hard human gates (destructive operations, production, secrets, paid services, releases) always wait for an explicit yes.
8. **Creative loop:** before anything a person will look at, read or watch, load the `bequite-human-taste` skill and the craft's skill. Offer directions and wait for the owner's pick before a final output; a judge that did not build the piece compares it with real references before delivery; never call your own work premium.
9. **Independent judge and verifier:** where a command asks for a subagent, run that step as a fresh session (or a second agent) that did not do the work, and give it only the files it needs.
10. **Up to date:** every BeQuite command first runs `bash .claude/bequite/bin/bq-update.sh` when bash is available.

What does not carry over: the pack's safety hooks run only in Claude Code, so in other agents these rules are text you follow, not checks that stop you.

<!-- /BEQUITE -->
