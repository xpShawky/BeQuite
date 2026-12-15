# /bq-pack forge: the pack learns from the owner's own work, with proof

Skills written from imagination rot; skills distilled from work that passed its checks do not. This command reads a closing work's `evidence.md` and `log.md`, finds a procedure that worked (and the lessons that shaped it), and drafts it to the v1 skill rubric. Nothing reaches `.claude/skills/` until it has worked three times. Skills: `bequite-skill-auditor` (rubric, overlap), `bequite-orchestrator` (does a skill or command already cover it?).

## Syntax

```
/bq-pack forge propose [<work-id>]          draft candidates from a closing work (default: the active work)
/bq-pack forge use <candidate> <work-id>    record one more evidenced use (link to the evidence entry)
/bq-pack forge status                       candidates, their uses (n/3), last use
/bq-pack forge promote <candidate>          after 3 uses and the user's yes: install into .claude/skills/, update the registries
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
`/bequite work close` after `propose` · `/bq-pack skills` after `promote`.
