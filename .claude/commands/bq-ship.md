---
description: "Get work out the door: prepare a release, write the changelog, hand the project to someone else, or work on a remote server. Use when the user wants to release, ship, deploy to a server, hand over, or write release notes."
argument-hint: "[release | changelog | handoff | remote] ..."
---

# /bq-ship: one door out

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
| `release` | prepare a release (the push and the tag stay yours) | `.claude/bequite/playbooks/release.md` |
| `changelog` | write the changelog entry | `.claude/bequite/playbooks/changelog.md` |
| `handoff` | a package someone else can continue from | `.claude/bequite/playbooks/handoff.md` |
| `remote` | a server: status, logs, diff, apply | `.claude/bequite/playbooks/remote.md` |

Examples: `/bq-ship release` or in plain words: "prepare the release".

## No mode given

No first word: pick by the request. A version going out is `release` (it runs the check and the changelog on the way); a server named by the user is `remote`; another person taking over is `handoff`. The push, the tag and every change on a server wait for his yes.
