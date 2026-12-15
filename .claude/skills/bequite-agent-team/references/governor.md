# The governor: how much of the limit the team may use (load on demand)

The governor protects the owner from their own team. It runs before and after every run, inside the conductor's procedure, and only the owner changes it. Every number below is a default the user sets, not a target. The doctrine is `.claude/bequite/docs/architecture/ORCHESTRA.md`, section 7; this file is the standing team's version of it.

## The ruler: limit points, not tokens

For a subscription user the scarce thing is the share of the weekly window and the 5-hour window that the usage view shows. Govern in those points. Tokens are detail kept beside them.

Why: in the study a course batch was estimated at 550k to 650k tokens and used 3.08M, five times the estimate. Yet the weekly window did not visibly move and the 5-hour window rose by a few points, because fast-model tokens and cached tokens weigh little against the limit. The same run told in tokens was a disaster; told in points it was cheap. A strong-model film episode, told in tokens, looked like any other job; in points it used more than a third of a week. How the limit weighs cached and fast-model tokens is not published; the measured behaviour above is the evidence, and it is `UNVERIFIED:` as a rule.

For an API user the ruler is money or tokens, from the provider's own usage page. A dollar figure from a headless run on a subscription is an estimate.

## The numbers (defaults)

| Rule | Default | Why |
|---|---|---|
| Team share of the weekly limit | set by the owner (a quarter to a third is a common start) | the rest stays for the owner's own work |
| Daily allowance | (team share minus what the team spent this week) divided by the days left until the weekly reset | spreads evenly; a quiet day leaves more for the next |
| Reserve | 20% of each day's allowance, released late in the day | a large release late in the day still gets covered |
| Hard stop (the whole account) | no team run when the weekly window is at or over 85%, or the 5-hour window at or over 70% | the owner is never locked out by their own agents |
| Per run | no single run above 40% of the day's allowance | one bad loop cannot eat the day |
| Heavy jobs at once | one, when the 5-hour window is past half | three parallel heavy jobs moved the 5-hour window by about nine points in one study run |
| Per job | a point cap in the brief; a job at its cap stops and reports | no loops |
| Study and research | their own ceiling, stated before they start, after a pilot | they never borrow from the main lane |

Worked start of a week: a share of 30 points and 7 days gives about 4.3 points a day, 0.9 of them held as the reserve, and a per-run cap of about 1.7.

## Split inside a day (default; the analyst proposes changes)

| Lane | Share | Typical jobs |
|---|---|---|
| Intake (sweep, angles) | 20% | one morning run |
| Main lane (the ledger) | 45% | two or three items |
| Quick lane (replies, on-demand asks) | 15% | two or three batches |
| Specialists on their days | 15% | watcher, studio, reference reading |
| Analysis | 5% | weekly |

## End of the week: use it or lose it (optional)

In the last 48 hours before the weekly reset, if the whole account is under half of the weekly limit, the owner may let the team raise its share so the account ends the week at no more than about 70%. The extra goes only to work that keeps: evergreen pieces queued for next week (still approved before posting), extra sweeps and studies, a re-check of the week's published facts. Never to more posts that day, never past a hard stop.

## Measuring, before and after every run

1. Before: read the usage view, write the usage line (time, weekly, 5-hour, team spent this week, today's allowance).
2. After: read it again. The difference is the run's cost in points.
3. The owner's own use in the same minutes is mixed in, so the number is an estimate; the ledger's tokens per job stay beside it as the detail.
4. Points per job type go to the routing log; the weekly analysis shows points per approved piece, per reply batch, per study, per finished second of film. The headline number is points per verified piece.

If the usage view cannot be read in this session (a headless run), the run waits or the owner reads the numbers in; tokens alone never open a run.

## Savings buy checking

When a job type steps down to a cheaper role and saves points, about a fifth of the saving goes to more checking (more verify passes, the editor test set, a second opinion on deep pieces), not to more output. Quality is never bought by breaking the governor: if the allowance cannot cover an escalated run, the job waits for tomorrow or goes to the owner.

## Study as its own lane

A course, a playlist or a research batch states its ceiling before it starts. Order: triage titles, one pilot job, read the usage view, estimate the rest, ask the conductor if the rest would pass today's allowance. Study runs after the main lane, staggered, never in parallel with it. In the study the pilot measured 37k tokens per item and batches of seven then ran at 17k to 23k per item, against about 110k per item before the lean worker and batching.

## Who changes it

Only the owner. Agents may propose a change in the weekly analysis or a retro, with the numbers behind it. The shipped `budget.json` holds token caps per role per month (warn at 80%, pause at 100%; a role at its cap files one `spend` approval). The point-based governor above is carried out by the conductor beside it; `/bq-pack budget plan` is the subscription mode: it reads the usage before and after, budgets in limit points, and runs a pilot job when the cost is unknown.

## Hard stops (all of them, in one place)

- Weekly window at or over the hard-stop mark, or the 5-hour window at or over its mark.
- Today's allowance spent (the reserve only after its release time).
- The next job would pass the per-run cap, or the usage view sits at the rounding edge of it.
- A job reached its point cap.
- The same job failed twice.
- An injection hold on the item being handed on.
- The owner said stop. A stopped session can still run messages already queued in it, so the stop is written in the state file too.
