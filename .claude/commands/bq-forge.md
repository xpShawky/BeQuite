---
description: When a work closes, find the procedure that worked and propose it as a new skill or an improvement to an existing one. A candidate lives in .bequite/skills/forge/ with a use counter; it is promoted into the pack only after three evidenced uses and the user's yes. Modes - propose, use, status, promote.
---

# /bq-forge: the pack learns from the owner's own work, with proof

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it, say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

Skills written from imagination rot; skills distilled from work that passed its checks do not. This command reads a closing work's `evidence.md` and `log.md`, finds a procedure that worked (and the lessons that shaped it), and drafts it to the v1 skill rubric. Nothing reaches `.claude/skills/` until it has worked three times. Skills: `bequite-skill-auditor` (rubric, overlap), `bequite-orchestrator` (does a skill or command already cover it?).

## Syntax

```
/bq-forge propose [<work-id>]          draft candidates from a closing work (default: the active work)
/bq-forge use <candidate> <work-id>    record one more evidenced use (link to the evidence entry)
/bq-forge status                       candidates, their uses (n/3), last use
/bq-forge promote <candidate>          after 3 uses and the user's yes: install into .claude/skills/, update the registries
```

## Steps (propose)

1. Read the work's evidence and log. List procedures that ran more than once or that ended a struggle (three failures then a fix that held).
2. For each, check the pack first: an existing skill that should gain a step is an **improvement** proposal (a diff), not a new skill. Duplicates are refused.
3. Draft the candidate in `.bequite/skills/forge/<name>/SKILL.md` to the skill rubric (`bequite-skill-auditor`) (trigger-style description, numbered procedure, one worked example with the real values from this work, quality gate, boundaries) plus `forge.md`: `uses: 1/3`, the evidence link, the date, what would make it fail.
4. Show the user the candidate list; nothing else changes.

**Safety check when saved.** A candidate, an improvement or a promoted skill is checked before it is saved: it is refused if it would relax a safety gate (a hard human gate, an approval, a budget stop, a security boundary) or contradicts a hard rule in `CLAUDE.md`. The refusal names the line and the rule, and goes in the work log.

## Promotion rule

Three uses, each with an evidence link from a different work or a different day, and the user's yes. Promotion follows `CLAUDE.md` rule 6 for a new skill (registry, router, orchestration map, README, CHANGELOG in the same commit) and `bq_check.py` must stay green.

## Quality gate

Every candidate cites the evidence it came from; no candidate duplicates an existing skill; promotion never skips the three uses.

## What usually comes next
`/bq-work close` after `propose` · `/bq-skill-audit` after `promote`.
