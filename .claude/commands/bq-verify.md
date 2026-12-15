---
description: Full verification before shipping. Runs every gate the project has (install, lint, typecheck, tests, build, smoke, frontend and visual checks, secret scan), converges the work's acceptance criteria against its evidence, and writes an honest PASS or FAIL to work/<id>/verify.md. Arguments - regressions, drift, --strict.
---

# /bq-verify: prove it the way a user would

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it, say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

Stage 9 of `PIPELINE.md`: the only place "done" is earned. Procedure: `bequite-release-gate` (CI parity, ship or not), `bequite-testing-gate` (evidence format), `bequite-anti-hallucination`. For an independent run, hand the checks to the `bq-verifier` subagent, which did not build the work.

## Syntax

```
/bq-verify [--strict] [regressions | drift] [council=on]
```

`--strict` stops at the first red gate. `regressions` re-runs only the guard records in `.bequite/state/REGRESSION_LEDGER.md`. `drift` only compares the counts and paths the docs claim with the files that exist. `council=on` adds an after-task second opinion: the done-report and the diff or document go, read-only, to each available lane as a council seat (`bequite-delegation`, `references/lanes-and-council.md`) with the question "what is missing, what is wrong"; our own verdict is written first, each reply is saved in `work/<id>/delegation/` and every point is accepted, dismissed with a reason or deferred in `MERGE.md`. Off by default, because it costs.

## Gates

Needs `BEQUITE_INITIALIZED`, `TESTS_PASS`, `REVIEW_APPROVED`. Sets `VERIFY_PASSED` and `CONVERGED` on PASS only.

## Steps

1. **Find the real commands** in the manifest and `.bequite/audits/DISCOVERY_REPORT.md`; never guess a script name.
2. **Build the gate matrix** from what the project has, and run each gate:

| Gate | When | Run |
|---|---|---|
| Clean install | always | the lockfile install (`npm ci`, `pnpm install --frozen-lockfile`, `pip install -e .`) |
| Lint, typecheck | configured | the project's own scripts |
| Unit and integration tests | tests exist | the project's test command |
| Build | a build script exists | the project's build |
| Smoke | a server, API or CLI | start it and call it (`curl` the health route, `<cli> --version`) |
| Frontend e2e | Playwright or similar is installed | the e2e command |
| Design continuity | a frontend with more than one section | `.bequite/design/DESIGN_CONTINUITY_REPORT.md` with no BLOCKER or HIGH drift (`DESIGN_CONTINUITY_PASS`) |
| Visual QA | a frontend | a real browser at desktop and phone width into `.bequite/audits/VISUAL_QA_REPORT.md` (`VISUAL_QA_DONE`); without a browser tool, say so and mark it `UNVERIFIED:` |
| Web performance | motion, video or 3D on the page | the budget in `.claude/skills/bequite-frontend-design-system/references/web-motion.md` (`PERF_BUDGET_PASS`) |
| Judge | creative work | the `bq-judge` subagent, in its own context, compares the delivered piece with its kept references: line-up, ranking, checks, proposed level (`JUDGE_DONE`); `verdict.md` must be for the delivered version |
| Human test | creative work | the tell sweep and the blind pick from `bequite-human-taste`, then the owner's verdict (`HUMAN_TEST_PASSED`) |
| Secret scan | always | search the diff and the tree for key patterns; never print a value |
| Lockfile sanity | a manifest exists | exactly one lockfile |
| Regressions | the ledger exists | every guard record still passes |
| Risk tests | the plan has a System Design Risk Check | each named risk has a test that ran |

3. **Record each gate** in `work/<id>/evidence.md`: the command, the exit code, the decisive output lines. A gate that could not run is `UNVERIFIED:` with the reason, never green.
4. **Definition of done:** runnable, typecheck and tests green, no stub, TODO or placeholder in changed files, docs and memory updated.
5. **Converge:** compare `spec.md` acceptance criteria and `tasks.md` with `evidence.md`. Every criterion without evidence becomes a new task, and the verdict is FAIL until it has one.
6. **Write `work/<id>/verify.md`:** date, mode, the matrix with status and one-line output per gate, failures, warnings, verdict. State a confidence with its evidence level (`CONFIDENCE_CALIBRATION_STRATEGY.md`).

## Output

```
Verify: PASS | FAIL    gates: <green> ok, <yellow> warn, <red> failed, <n> skipped, <n> UNVERIFIED
Report: .bequite/work/<id>/verify.md
Next: /bq-release (PASS) or /bq-fix "<first failing gate>" (FAIL)
```

## Quality gate

Every status has a command and an exit code behind it; skipped gates say why; a required gate that is red or unverified means FAIL; a previously fixed bug that returns is FAIL plus a `MISTAKE_MEMORY.md` entry; a difference between CI and local results is fixed in the script, not waved through.

## What usually comes next
PASS: `/bq-changelog` then `/bq-release`. FAIL: `/bq-fix` with the failing evidence.
