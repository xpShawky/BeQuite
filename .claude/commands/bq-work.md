---
description: 'Manage work folders (W0.8). Every feature, fix, film, course or research question gets its own .bequite/work/NNNN-slug/ folder with brief, research, spec, plan, tasks, gates, evidence and log. Subcommands: new, list, switch, status, close (converge + merge specs + archive).'
---

# /bq-work - one folder per piece of work (W0.8)

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it, say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

Spec: `.claude/bequite/docs/architecture/WORK_FOLDERS.md`. Most commands create work automatically; use this command to see, switch or close work by hand.

## Syntax

```
/bq-work new "<title>" [type=feature|fix|motion|web|design|agent|research|course|presentation|release|other]
/bq-work list                 open work items (id, title, type, phase, gates done/total)
/bq-work switch <id>          make another open item the active one
/bq-work status [<id>]        one screen: brief, phase, gates, open tasks, last log entries
/bq-work close [<id>]         converge -> merge spec deltas -> archive
```

## Skills first

Announce the `Skill Selection:` block before acting. Usually: `bequite-context-engineer` (folder hygiene, state) · `bequite-orchestrator` (deciding whether a request is new work) · `bequite-guard-pass` (close/converge).

## new

1. Read `.bequite/ACTIVE.md`, list `work/` and `archive/`. Next id = highest existing 4-digit id + 1 (never reuse).
2. Slug = short kebab-case of the title (max 5 words). Folder = `.bequite/work/<id>-<slug>/`.
3. Copy `.bequite/work/_template/` into it. Fill `README.md` (`{{ID}}`, `{{TITLE}}`, `{{TYPE}}`, `{{DATE}}`, `{{REQUEST}}`). In `gates.md`, switch the gate groups for this type from `n/a` to `pending` (fix, feature, web, motion). When the work's output is visible to a person (a page, a still, a film, a deck, a post, copy), also set the four creative gates to `pending`: `REFERENCES_STUDIED`, `DIRECTION_SELECTED`, `JUDGE_DONE`, `HUMAN_TEST_PASSED`.
4. Write `.bequite/ACTIVE.md` (id, title, type, phase = framing, folder).
5. First entry in `log.md`; one line in `.bequite/logs/AGENT_LOG.md`.
6. Say in one line: `Started work <id> - <title> (<type>) at .bequite/work/<id>-<slug>/`.

## list / status

Read only. `list`: a table of open items with id, title, type, phase, gates done/total, last activity; mark the active one. `status`: README + brief summary + gates table + open tasks + last 5 `log.md` entries + next recommended command.

## switch

Refuse unknown or archived ids. Update `ACTIVE.md`; log the switch in both work logs.

## close

1. **Converge:** for every acceptance criterion in `spec.md` and every task in `tasks.md`, find evidence in `evidence.md` / `verify.md`. Missing evidence becomes new tasks in `tasks.md` and the close stops with the list.
2. Require `VERIFY_PASSED` and `CONVERGED` in `gates.md` (or an explicit user override recorded in `README.md`).
3. **Merge specs:** apply the ADDED / MODIFIED / REMOVED deltas from `spec.md` to `.bequite/specs/<area>.md` (create the area file if needed).
4. **Retro.** Write `retro.md` in the work folder: the estimate against the actual (time and cost, in the user's limiting unit), what worked (each line with its evidence), what wasted credit, failure tags, and one change for next time. Before the first plan of the next work of the same type, read the last retro of that type and start from its change.
5. Fill `README.md` -> Outcome. Move the folder to `.bequite/archive/<YYYY-MM-DD>-<id>-<slug>/`. Clear `ACTIVE.md` (or point it at another open item if the user names one).
6. Append to `.bequite/logs/AGENT_LOG.md` and `.bequite/state/LAST_RUN.md`; add a lesson to `.bequite/state/MISTAKE_MEMORY.md` if the work taught one.

## Migration from flat files (older projects)

If `work/` does not exist but old flat files do (`.bequite/plans/SCOPE.md`, `IMPLEMENTATION_PLAN.md`, `.bequite/tasks/TASK_LIST.md`, `.bequite/audits/VERIFY_REPORT.md` ...), `new` first creates `work/0001-<inferred-title>/`, copies the old files into the new names (table in the spec), leaves the originals untouched, and logs it.

## Write back

`work/<id>/log.md` · `.bequite/ACTIVE.md` · `.bequite/logs/AGENT_LOG.md` · `.bequite/state/LAST_RUN.md` · `MISTAKE_MEMORY.md` when a lesson surfaced.

## Next Command Recommendations

After `new`: `/bq-clarify` (or `/bq-motion` / `/bq-design` / `/bq-agent` / `/bq-feature` / `/bq-fix` for their types). After `close`: `/bq-release` if a release is due, otherwise `/bequite`.
