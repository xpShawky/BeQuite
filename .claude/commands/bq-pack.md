---
description: "Look after BeQuite itself: update it, merge files an update kept beside yours, safety hooks, taste rules, skill checks, evals, budgets."
argument-hint: "[update | hooks | taste | skills | eval | budget | forge] ..."
---

# /bq-pack: the pack itself

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it (something people see: look at it rendered), say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

## Modes

When the first word he typed after the command is in this table, open that playbook (in a plugin install the path starts at `${CLAUDE_PLUGIN_ROOT}/`) and follow it in place of this page; the words after it are its arguments (`$ARGUMENTS` in the playbook). A playbook missing from the folder belongs to a pack that is not installed.

| First word | For | Playbook |
|---|---|---|
| `update` | update BeQuite by hand, or merge the `.new` files an update left beside yours | `.claude/bequite/playbooks/update.md` |
| `hooks` | turn the optional safety hooks on or off | `.claude/bequite/playbooks/hooks.md` |
| `taste` | your corrections into rules; `taste probe` finds what the current model repeats; `taste habits` shows what has become slop here | `.claude/bequite/playbooks/taste.md` |
| `skills` | check the skills; find and review an outside one | `.claude/bequite/playbooks/skills.md` |
| `eval` | test the skills against scenarios | `.claude/bequite/playbooks/eval.md` |
| `budget` | a spending ceiling for a work | `.claude/bequite/playbooks/budget.md` |
| `forge` | a proven procedure into a skill | `.claude/bequite/playbooks/forge.md` |

Examples: `/bq-pack update` or in plain words: "/bq-pack update".

## No mode given

No first word: show this table and the installed version (`.bequite/state/BEQUITE_VERSION.md`), and name any `*.new` file an update left in `.claude/`, `.agents/` or beside `CLAUDE.md`.
