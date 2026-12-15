---
description: "Check work: verify it runs the way a user would use it, run or write tests, review a change, audit the whole project, or attack it. Use when the user asks to test, review, check, audit, verify or find what is broken."
argument-hint: "[verify | test | review | audit | red-team] ..."
---

# /bq-check: one door for every kind of check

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
| `verify` | prove it works the way a user would use it | `.claude/bequite/playbooks/verify.md` |
| `test` | run and write tests | `.claude/bequite/playbooks/test.md` |
| `review` | review a change: the spec first, then quality | `.claude/bequite/playbooks/review.md` |
| `audit` | the whole project, findings only | `.claude/bequite/playbooks/audit.md` |
| `red-team` | attack it and report what breaks | `.claude/bequite/playbooks/red-team.md` |

Examples: `/bq-check verify` or in plain words: "check the checkout page before I ship".

## No mode given

No first word: pick by the request. "Is it ready", "does it work" is `verify`; a diff or a pull request is `review`; failing or missing tests is `test`; a whole project he has not looked at for a while is `audit`; "try to break it" is `red-team`. Report findings with file and line, most serious first. Fixing them is `/bq-fix`, unless he asked for both.
