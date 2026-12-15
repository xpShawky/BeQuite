---
description: Select or show the workflow mode (New Project, Existing Project Audit, Add Feature, Fix Problem, Research Only, Release Readiness). The mode decides which gates apply and what the menu recommends. `new` and `existing` also set the project up for that route.
---

# /bq-mode: say what kind of work this is

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it, say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

The mode is the workflow (which gates apply). It is separate from the operating modes of `/bq-auto` (`fast`, `deep`, `token-saver`, `delegate`), which set depth and cost.

## Syntax

```
/bq-mode                     show the current mode, or ask which one
/bq-mode new                 New Project: an empty or near-empty folder
/bq-mode existing            Existing Project Audit: a repo that already has code
/bq-mode feature | fix | research | release
```

A sentence works too ("something is broken in checkout"): one question if it is ambiguous.

## Gates

Needs `BEQUITE_INITIALIZED` (run `/bq-init` first). Sets `MODE_SELECTED`.

## Steps

1. **Read** `.bequite/state/CURRENT_MODE.md`, `PROJECT_STATE.md`, `WORKFLOW_GATES.md`. If a mode is already set and no argument was given, show it and ask whether to change it. Changing mode mid-work is allowed; say which artifacts may no longer apply, and log the change.
2. **Offer the six modes** when none was named:

   | Mode | For | Next |
   |---|---|---|
   | New Project | starting from scratch | `/bq-clarify`, or `/bq-auto new "<idea>"` |
   | Existing Project Audit | understanding or improving a repo | `/bq-discover`, `/bq-doctor`, `/bq-audit` |
   | Add Feature | one feature in an existing repo | `/bq-feature "<title>"` |
   | Fix Problem | something is broken | `/bq-fix "<symptom>"` |
   | Research Only | facts before any plan | `/bq-discover`, then `/bq-research` |
   | Release Readiness | built; verify and ship | `/bq-verify` |

3. **Check the folder against the choice.** New Project in a folder with a manifest and source: say it does not look empty and ask whether Existing was meant. Existing in an empty folder: the reverse.
4. **Set the project up for `new` and `existing`:**
   - `PROJECT_STATE.md`: the project type; the stack as "not decided (pending research and plan)" for new, "to be detected by `/bq-discover`" for existing.
   - `CURRENT_PHASE.md`: P0.
   - `OPEN_QUESTIONS.md`, three questions with recommended defaults. New: what is this project in one sentence; who is the primary user; what scale is expected. Existing: what is the goal (understand, fix, improve, add); is it in production; who owns the repo.
5. **Write** the mode with a one-line reason to `CURRENT_MODE.md`, set `MODE_SELECTED` in `WORKFLOW_GATES.md` with the gates this mode skips (table in `.claude/bequite/docs/architecture/WORKFLOW_GATES.md`), and append the decision to `DECISIONS.md`.

## Output

```
Mode: <name>   (<why>)
Folder: <empty | existing code: <stack if known>>   Phase: P0
Queued questions: <n>
Next: <the mode's first command>, or /bq-auto phase=P0
```

## Quality gate

`CURRENT_MODE.md` holds exactly one of the six modes; the gate is set; for `new` and `existing` the project state and the three questions are written.

## What usually comes next
The mode's "Next" column. `/bq-auto phase=P0` walks the rest of setup in one pass.
