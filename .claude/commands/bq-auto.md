---
description: Scoped autonomous runner. Parses the intent (new, existing, feature, fix, uiux, frontend, backend, database, security, testing, devops, scraping, automation, deploy, live-edit, variants, release, motion, content, design, copy, agent, remote), runs the BeQuite pipeline for that scope only, and continues until the work is verified and written back. Pauses only at hard human gates; deep creative work stops for the owner's pick of a direction.
---

# /bq-auto: the pipeline, end to end, for one intent

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it (something people see: look at it rendered), say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

## Modes with their own playbook

When the first word he typed after the command is in this table, open that playbook (in a plugin install the path starts at `${CLAUDE_PLUGIN_ROOT}/`) and follow it in place of the steps below; the words after it are its arguments (`$ARGUMENTS` in the playbook). Read the modes and options first (`fast`, `deep`, `token-saver`, `delegate`, `key=value`, as in Syntax): they apply to the playbook too.

| First word | For | Playbook |
|---|---|---|
| `feature` | add one feature, end to end | `.claude/bequite/playbooks/feature.md` |
| `implement` | build the approved tasks of a planned work, one at a time | `.claude/bequite/playbooks/implement.md` |

`/bq-auto` runs the stages of `.claude/bequite/docs/architecture/PIPELINE.md` (up to date, orient, references, research, options board, plan, approval, build, guard, verify, write back) for one intent, with minimum interruption and maximum discipline. It does not stop to ask "should I continue?", "do you approve?" or "want tests?": if the work is safe and scoped, it goes on until verified, tested and logged. Strategy and the full rules: `.claude/bequite/docs/architecture/AUTO_MODE_STRATEGY.md`, `.bequite/state/AUTO_MODE_RULES.md`.

## Syntax

```
/bq-auto [intent] [mode...] [key=value...] "<task>"
/bq-auto phase=P0..P5                     walk exactly one phase of the active work
```

Intent: one keyword below, or inferred from the task (ambiguous: one question, then go on). Modes: `fast`, `deep`, `token-saver` (`lean`), `delegate`; they compose (`deep delegate`). Options: `variants=N`, `max-cost-usd=N`, `--manual-approval`.

## Intents

| Intent | Scope | Route / skills |
|---|---|---|
| `new` | the full lifecycle P0-P5 | project-architect + discovery's specialists |
| `existing` | P0 audit: init, discover, doctor, audit, report | researcher, security-reviewer, frontend-quality |
| `feature` | add-feature cycle | `/bq-auto feature` (feature-type router) |
| `fix` | fix cycle | `/bq-fix` (fix-type router) + problem-solver |
| `uiux` / `frontend` | UI work only (`variants=N` routes to `/bq-ui variants`) | frontend-design-system and its members |
| `backend` / `database` / `security` / `testing` / `devops` | that domain only, scoped audit + fix + verify | the domain's specialist |
| `scraping` / `automation` | blueprint first (`/bq-knowledge automation`), then build | automation (+ backend-architect) |
| `deploy` | verify, plan the deploy, stop at every production touch | devops-cloud, release-gate |
| `live-edit` / `variants` | `/bq-ui edit` / `/bq-ui variants` | live-edit / ux-ui-designer |
| `release` | verify, changelog, print the release commands, stop for the user's push and tag | release-gate |
| `motion` | `/bq-motion`: M0 brief and M1 references, then stops at the plan (script, style, render plan) unless the owner gave them or said to go straight through | motion-director, kinetic-type, sound-voice, render-pipeline |
| `content` | `/bq-content`: radar to a packaged draft; stops at the approval per post | trend-radar, format-dna, hooks-and-copy, publish-prep |
| `design` | `/bq-design`: a poster, cover, social graphic, ad, key visual, mark or illustration set; sized by `bequite-human-taste`; only the deep loop stops at `DIRECTION_SELECTED` | human-taste, graphic-design, image-direction, localization-rtl |
| `copy` | page and product copy (hero, headings, items, buttons, words on an image) sized by `bequite-human-taste`; only the deep loop stops at `DIRECTION_SELECTED` | hooks-and-copy, human-taste, localization-rtl |
| `agent` | `/bq-agent design`: study the domain, the spec, a pilot; stops at the spec's approval | agent-builder, researcher, delegation |
| `remote` | `/bq-ship remote`: status, logs and diff run; every change on a server stops for a yes | devops-cloud |

Creative work (motion, content, design, copy, variants, presentations, brand work) is sized like any other work (`bequite-human-taste`): quick when the owner gave the idea, the words or a reference (follow it and build); standard for a new piece (build the whole piece in the strongest direction and show it; built variants when he asks for options); deep on his word (the full loop, which stops at `DIRECTION_SELECTED`). Paid credit, a final render and anything published wait for a yes at every size.

**Learn, then plan (deep work).** Before a job of a kind this project has not done, study how people who do it well work (who does it well this year, how they think, what they check, what goes wrong) and write a short "how experts do this" note in the work's `research.md` before the plan. For creative work this is stage 1 of the loop (`bequite-human-taste`).

## Hard human gates (the only pauses)

Destructive deletion · migrations on shared or production databases · production server, VPS, Nginx or SSL changes · secret or key handling · auth or security-model changes · architecture changes · deleting an implementation with live callers · a scope contradiction · `--manual-approval` · the cost ceiling (default $20 per session) or wall-clock ceiling (default 6 h) · three failures in a row on one task · a UI variant winner · release push or tag · paid services or credits · for creative work, the script, style and render plan. The full list and wording: `CLAUDE.md` and `AUTO_MODE_RULES.md`.

## Steps

1. **Parse** the intent, modes, options and task. Size the task. Deep work names the work: the active work or a new one (`/bequite work new`); quick and standard work need no work folder.
2. **Run the pipeline stages for the scope** (`PIPELINE.md`, "How the entry points preset the stages"). Set `.bequite/state/CURRENT_MODE.md` and `CURRENT_PHASE.md` as phases complete.
3. **Between stages:** success and no gate: continue. A hard gate: pause with the resume hint below. A recoverable failure (a red test): one `/bq-fix` attempt, then retry. Three failures in a row: pause.
4. **Verify before claiming done:** every gate the intent needs is set; the tests for the changed surface pass; frontend work covers every in-scope section and the phone layout (not only a hero) with a passing continuity and visual QA report; creative work passed the human test; no banned words.
5. **Write back** and report.

## Phase mode (`/bq-auto phase=P0..P5`)

| Phase | Walk | Done when |
|---|---|---|
| P0 Setup | `/bequite init` → `/bequite mode` (user picks) → `/bequite discover` → `/bequite doctor` (new project in an empty folder skips discover) | `BEQUITE_INITIALIZED`, `MODE_SELECTED`, `DISCOVERY_COMPLETE` (or n/a), `DOCTOR_COMPLETE` |
| P1 Framing | `/bq-plan clarify` (answers) → `/bq-plan research` → `/bq-plan scope` (approve) → optional `/bq-plan council` → `/bq-plan` (approve) | `CLARIFY_ANSWERED`, `RESEARCH_COMPLETE`, `SCOPE_LOCKED`, `PLAN_APPROVED` |
| P2 Build | new project: `/bq-plan tasks` → `/bq-auto implement` loop · feature: `/bq-auto feature` · fix: `/bq-fix` | `TASKS_ASSIGNED` + `IMPLEMENTATION_DONE`, or the feature/fix gates |
| P3 Quality | `/bq-check test` → `/bq-check audit` (when asked or for audits) → `/bq-check review` → optional `/bq-check red-team` | `TESTS_PASS`, `REVIEW_APPROVED` (+ `RED_TEAM_RESOLVED`) |
| P4 Release | `/bq-check verify` (fail: back to P2/P3) → `/bq-ship changelog` → `/bq-ship release` (the user pushes and tags) | `VERIFY_PASSED`, `CONVERGED`, `CHANGELOG_UPDATED`, `RELEASE_PREPPED` |
| P5 Memory | `/bequite memory snapshot` → optional `/bq-ship handoff` → `/bequite work close` | `MEMORY_SNAPSHOT` (+ `HANDOFF_GENERATED`); work archived |

After each phase: set the next phase, print what ran, the gates set and the next phase; a phase with a missing gate stops and names it.

## Modes

| Mode | Optimizes | Behaviour |
|---|---|---|
| balanced (default) | sane defaults | as the pipeline says |
| `fast` | speed | short discovery, three research dimensions, existing stack, no multi-plan or red-team; still tests, verifies and logs |
| `deep` | quality | full research beyond the obvious sources, multi-plan offered, red-team at phase ends, full verify and audit |
| `token-saver` (`lean`) | tokens | core memory only, summaries before files, cached research, compact reports |
| `delegate` | cost | strong model writes the task pack (`bequite-delegation`), a cheaper model implements, the strong model reviews |

Conflicts: `fast` with `deep` asks one question and defaults to deep for new, security, release and deploy work; `delegate` on a tiny task suggests `fast`; `delegate` with no research adds `deep`. Every run appends one line to `.bequite/state/MODE_HISTORY.md` (mode, outcome, rough cost, tests passed/total).

## Final output

```
✓ /bq-auto <intent> — <task>
Done:           <bullets>
Files changed:  <count + paths>
Tests:          <pass / total>   Browser checks: <ran | skipped: reason>
Verification:   PASS | PARTIAL | FAIL     Remaining: <list | none>
State updated:  LAST_RUN.md · WORKFLOW_GATES.md · AGENT_LOG.md · CHANGELOG.md · work/<id>/verify.md
Next:           <command>
```

Paused at a gate:

```
⏸ Paused at hard gate: <gate>   Reason: <one line>
Required action: <what the user does>   Resume: /bq-auto <same args>
```

## Quality gate

Every stage the scope needs ran or is marked `Not applicable — reason:`; no hard gate was crossed without a yes; "done" carries evidence (command, exit code, output); the next command is named.
