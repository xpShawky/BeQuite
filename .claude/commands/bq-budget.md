---
description: A credit budget for one work. Sets a ceiling (tokens or an estimated cost), assigns a model role to each pipeline stage (strong for plans, reviews and red-team; balanced for building; fast for sweeps), logs what each stage spent, warns at 80%, stops at 100% (a hard human gate), and reports cost per deliverable when the work closes. Modes - set, status, log, report.
---

# /bq-budget: what this work may spend, and what it spent

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it, say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

Credits are the real limit on agent work: one finished post from a six-role team cost about 634,000 tokens in BeQuite's first test (work 0002, 2026-11-21). This command makes the spend visible per work and stops it at a ceiling the user chose. Model roles come from `.claude/bequite/docs/reference/MODEL_ROLES.md`; BeQuite recommends models and never switches them.

## Syntax

```
/bq-budget set <N>k tokens | $<N> [stage=<role> ...]    ceiling for the active work (+ optional role overrides)
/bq-budget status                                        spent / ceiling, per stage, warnings
/bq-budget log <stage> <tokens> ["note"]                 record a spend (a subagent's reported tokens, a team heartbeat, a session's usage)
/bq-budget report                                        cost per deliverable, for the closing report
/bq-budget plan [share=<n>%] [stop-week=85] [stop-5h=70]  subscription mode: budgets in limit points, not tokens
```

## The file: `work/<id>/budget.md`

```
Ceiling: <N> tokens (≈ $<estimate>, from the plan's model roles)   Warn at: 80%   Stop at: 100%
| Stage | Model role | Planned | Spent | Notes |
| research | fast (sweeps) / balanced (judgment) | ... |
| plan, review, red-team | strong | ... |
| build | balanced | ... |
| verify | balanced; fast for re-runs | ... |
Log: <date> <stage> <tokens> <source of the number> <note>
Deliverables: <name> -> <tokens> (<share>)
```

## Steps

1. **set:** read the plan's stages; propose per-stage numbers from comparable past work (`MODE_HISTORY.md`, earlier `budget.md` files) or say there is no history; the user confirms the ceiling. A dollar figure is an estimate on a subscription: say so.
2. **log:** only numbers with a source (a subagent's usage line, a team ledger's `record --tokens`, the session's usage view). No source: `UNVERIFIED:` and the reason.
3. **status:** spent / ceiling overall and per stage; at 80% a warning in the next command's first line; at 100% every command stops before starting a new stage and asks: raise the ceiling (the user's yes, written in the log) or stop.
4. **report:** each deliverable with its tokens and share; the costliest stage and one way to make it cheaper next time (a cheaper role, a subagent that was not needed, cached research).

## Subscription mode (`plan`)

On a chat subscription the limit is the usage view (the share of the weekly and the 5-hour windows), not tokens: 3.08M tokens of small-model and cached work once moved a weekly limit by 0 points. Doctrine: `.claude/bequite/docs/architecture/ORCHESTRA.md` section 7.

1. **Read the usage before** the first job: weekly and 5-hour percentages, from the usage view the user can see. Write the line in `budget.md`. No reading: `UNVERIFIED:`, and the run stays a single job.
2. **Budget in limit points:** the share of the weekly window this work may use, a per-run cap, and a study or research ceiling of its own. The user sets them; the defaults below are proposals.
3. **Unknown cost: one pilot job** first, then read the usage again and size the rest from the difference.
4. **Hard stops the user sets** (defaults): no agent run when the weekly window is at or over 85% or the 5-hour window at or over 70%; no single run above 40% of the day's allowance; one heavy job at a time when the 5-hour window is over 50%.
5. **Read the usage after** the last job. Estimate and actual go side by side in `budget.md` and the work's retro.

At a hard stop every command stops before the next job and shows the numbers; only the user's yes, written in the log, moves a stop.

## Quality gate

Every logged number names its source; the ceiling is never raised without the user's yes in the log; the closing report has cost per deliverable.

## What usually comes next
`/bq-auto` or the next stage's command after `set` · `/bq-work close` after `report`.
