<!-- BEQUITE -->

## BeQuite {{VERSION}}

This project uses **BeQuite**, a lightweight Claude Code workflow pack (slash commands + skills + `.bequite/` memory + gates).

- `/bequite`: menu with project state and the next recommended commands. `/bq-help`: full reference (also `commands.md`).
- `/bq-auto [intent] "task"`: autonomous runner; it stops only at hard human gates.
- `/bq-suggest "<situation>"`: tells you which command and mode fit the goal.
- Memory lives in `.bequite/`; commands in `.claude/commands/`; skills in `.claude/skills/bequite-*/`.

### Core rules

1. **Learn, then plan:** for non-trivial work, research first (how people who do this job well work, and the web when no reference is given), then plan, wait for approval, then produce.
2. **Skills first:** before acting on any command, select and announce the suitable skills (the `Skill Selection:` block).
3. **Evidence over claims:** never say "done" without the command + exit code + output; otherwise write `UNVERIFIED:`. Banned in completion reports: should, probably, seems to, appears to, I think it works, might, hopefully, in theory.
4. **Verify each phase** with tests/QA before starting the next; failures go to `/bq-fix`.
5. **Write back:** after real actions, update `.bequite/logs/AGENT_LOG.md`, `.bequite/state/LAST_RUN.md`, and `.bequite/state/MISTAKE_MEMORY.md` when a lesson was learned.
6. **Tool neutrality:** named tools are examples; pick per project with reasons (`.bequite/principles/TOOL_NEUTRALITY.md`).
7. **Gates:** refuse out-of-order commands; hard human gates (destructive ops, production, the pick of a creative direction, secrets, paid services, releases) always wait for a yes.
8. **Creative loop:** before anything a person will look at, read or watch, load `bequite-human-taste` and the craft's skill. A choice of directions and the owner's pick come before a final output; a judge that did not build the piece compares it with real references before delivery; never call your own work premium.
9. **Next step, always written:** write the next step in `.bequite/ACTIVE.md` (its `Next step:` line) before a long step and after every finished step, so a session that is cut can be continued by any agent, Claude Code or another (`AGENTS.md` carries the same rules for them).
10. **Up to date:** every BeQuite command first runs `bash .claude/bequite/bin/bq-update.sh`, which installs a new official BeQuite release by itself (backup first, restore on failure, memory untouched; off switch in `.bequite/state/UPDATE_SOURCE.md`).

<!-- /BEQUITE -->
