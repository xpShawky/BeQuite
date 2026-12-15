# The BeQuite pipeline

The one description of how work flows. Every action command is an entry point into this pipeline: `/bq-auto` runs all of it for an intent, `/bq-auto feature`, `/bq-fix`, `/bq-motion` and `/bq-content` are routes that preset the stages, and the phase commands (`/bq-plan clarify`, `/bq-plan`, `/bq-auto implement`, `/bq-check verify` ...) run one stage by hand. The short contract block at the top of each command points here; when the plugin's SessionStart hook is on, the state this pipeline needs is injected at the start of every session.

## Size first

Every request is sized before anything else, typed as a command or in plain words. The owner's words in the conversation outrank this page.

| Size | When | Path |
|---|---|---|
| Quick | the change is small and clear (the owner named it, or the cause is known) and easy to undo: an edit, a flag, a small fix | do it, run the one check that proves it, say what changed. No update check, no skill block, no work folder, no gates, no log |
| Standard | a feature with several parts, a bug with an unknown cause, a new piece people will see | only the skills the task needs, a plan of a few lines in the reply, build all of it, verify, one line in `.bequite/logs/AGENT_LOG.md` |
| Deep | the owner says deep, or the work is new ground, or it touches auth, data, money or production, or a check failed twice | the stages below, in a work folder |

Go up a size when the work turns out bigger, and say so in one line. The stage table describes deep work; "never" in its last column means never in deep work. Standard work is stage 1 in short, 7, 9 and the one-line write-back. Quick work is stage 7 and one check.

## The stages

| # | Stage | Does | Writes | Sets | Skills (usual) | Skipped when |
|---|---|---|---|---|---|---|
| 0 | **Up to date** | `bash .claude/bequite/bin/bq-update.sh`: hourly check; installs a new official GitHub Release (or the pinned tag) by itself, backup first, restore on failure, memory untouched, never blocks offline | `.bequite/state/UPDATE_CHECK.md` | - | updater | never |
| 1 | **Orient** | read `ACTIVE.md`, the work folder, `LAST_RUN.md`, the top `MISTAKE_MEMORY.md` lessons, `CAPABILITIES.md`; decide active work or new work; restate the goal and what done means | `work/<id>/brief.md` (new work) | `BEQUITE_INITIALIZED` if missing | orchestrator, context-engineer | never |
| 2 | **References** (creative work only) | study real human references before any creative output: sites, films, posts, decks; measure them | `work/<id>/references.md` | `REFERENCES_STUDIED` | human-taste, video-intel, frontend-design-system | code-only work |
| 3 | **Research** | facts that change (versions, prices, platform rules, competitors) from primary sources, dated; a subagent when the reading is wider than five sources | `work/<id>/research.md` | `RESEARCH_COMPLETE` | researcher (`bq-researcher` subagent) | fast mode on a known stack; the facts are already in memory and under 120 days old |
| 4 | **Options board** | two to four real options built from `CAPABILITIES.md` (what this machine and this user actually have), each with cost, risk and the ten decision questions; for creative work, the directions that are truly different and good, never padded or cut to a number (`bequite-human-taste`) | `work/<id>/plan.md` § Options; creative: `directions.md` | - | project-architect, orchestrator | a one-line fix |
| 5 | **Plan** | the chosen option as a plan: files, steps, tests, rollback, the gates it will need | `work/<id>/plan.md`, `tasks.md` | `PLAN_APPROVED` after stage 6 | project-architect, delegation (large work) | a one-line fix (the plan is the commit message) |
| 6 | **Approval** | the user approves the plan; creative work stops for the owner's pick of a direction (`DIRECTION_SELECTED`), and a film also for script, style and render plan; hard human gates always stop here | the decision in `work/<id>/log.md` | `PLAN_APPROVED` | - | auto mode on safe, scoped, non-creative work (it states the plan and continues) |
| 7 | **Build** | one task at a time, smallest change, tests written with the change | code, assets | `IMPLEMENTATION_DONE` (per work) | the domain specialists | read-only commands |
| 8 | **Guard** | an independent second pass for the failure modes generated work shows | `audits/GUARD_PASS_REPORT.md` or the work's `review.md` | - | guard-pass, security-reviewer (risky domains), `bq-red-team` subagent (high stakes) | read-only commands |
| 9 | **Verify** | re-run every check the way a user would (browser for UI, the real command for a CLI); creative work is also judged beside its references by a context that did not build it, then passes the human test | `work/<id>/evidence.md`, `verify.md`, `verdict.md` | `VERIFY_PASSED` (`JUDGE_DONE` and `HUMAN_TEST_PASSED` for creative) | testing-gate, anti-hallucination, `bq-verifier` subagent, `bq-judge` subagent (creative) | never |
| 10 | **Write back** | the work log, `LAST_RUN.md`, `AGENT_LOG.md`, `SKILL_USAGE_LOG.md`, `MISTAKE_MEMORY.md` when a lesson surfaced, `CHANGELOG.md` when behaviour changed; then the next-command recommendations | the files named | - | context-engineer | never |

A later stage never starts while an earlier stage's gate is open; the command names the missing gate and stops. Hard human gates (`CLAUDE.md`) stop any stage.

## How the entry points preset the stages

| Entry point | Stages | Notes |
|---|---|---|
| `/bq-auto <intent>` | 0-10 for the intent's scope | creative intents stop at stage 6; see `/bq-auto` for intents and modes |
| `/bq-auto feature` | 0, 1, 3 (scoped), 4, 5, 6, 7, 8, 9, 10 | the feature-type router: `FEATURE_AND_FIX_WORKFLOWS.md` |
| `/bq-fix` | 0, 1, reproduce (inside 3), 5 (root cause and the smallest patch), 7, 8, 9 (the regression test fails before, passes after), 10 | the fix-type router: `FEATURE_AND_FIX_WORKFLOWS.md` |
| `/bq-motion` | 0, 1, 2, 3, 4, 5, 6 (script, style, render plan), 7 (animatic, build rounds), 9 (human test, QC), 10 | M-phases in `bequite-motion-director` |
| `/bq-content` | 0, 1, 2 (radar and study), 5 (script), 6 (per post), 7 (produce, package), 9 (human test, package check), 10 | nothing is posted without a yes per post |
| `/bq-design` | 0, 1, 2, 4 (directions), 6 (the owner picks a direction), 7 (build by route), 9 (judge, human test), 10 | the creative loop in `bequite-human-taste`; stops before any paid credit |
| `/bq-agent` | 0, 1, 3 (how experts do the job), 5 (the spec), 6, 7 (one pilot), 9 (regression set), 10 | nothing is scheduled, posted or connected without a yes |
| `/bq-ship remote` | 0, 1, 9 (local verification first), 6 (a yes per change on the server), 7 (apply), 10 | reading runs without a yes; the local folder stays the working copy |
| phase commands | the one stage they name, plus 0, 1 and 10 | e.g. `/bq-plan` = 4 + 5, `/bq-check verify` = 9 |

## Subagents (when they pay)

Allowed when the reading is wider than five sources, when a check must be independent of the builder, or when the output would flood the main context; otherwise the stage runs inline. Shipped definitions (`agents/` in the plugin; `.claude/agents/` after a script install): `bq-researcher` (stage 3), `bq-red-team` (stage 8), `bq-verifier` (stage 9), `bq-judge` (stage 9, creative work), `bq-scout` (fast sweeps for stages 2 and 3 on the fast model), and two lean workers for delegated jobs: `bq-reader` (web reading, five to seven items per job) and `bq-worker` (text work on the files a job names). Never more readers than distinct questions, and at most three at once. The full doctrine (the cast, the three scales, the brief, the estimate, the retro) is `.claude/bequite/docs/architecture/ORCHESTRA.md`.

## Modes

`fast` shortens stages 3 and 4; `deep` widens 3 and adds `bq-red-team` at 8; `token-saver` reuses cached research and summaries; `delegate` splits 5 (strong model) from 7 (cheaper model) with a task pack and a strong-model review at 8; `delegate teach` trains a cheaper model on a recipe from a run that passed (teach, shadow, promote, watch; `bequite-delegation`). Both `delegate teach` and `study` are not built yet as `/bq-auto` modes; the study method itself is in `bequite-researcher` (`references/study-method.md`). `study` turns a course, a long document or a batch of sources into lessons with the study method (triage, a pilot, lean readers in batches of five to seven, three spot-checks per item, a filter table); nothing counts as learned until a file the agent loads changed. Modes never skip 0, 6 (hard gates), 9 or 10.

## Evidence rule

Stage 9 is the only place "done" is earned: the command, its exit code and the decisive output in `evidence.md`, or `UNVERIFIED:` with the reason. Banned in a completion report: should, probably, seems to, appears to, I think it works, might, hopefully, in theory.
