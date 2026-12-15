---
description: Write the implementation plan for the active work - options board built from what this machine has, the chosen option as architecture, stack, file map, phases, tasks, tests, risks, security, deployment, acceptance criteria and rollback. No code. Waits for the user's approval. Arguments - from-issues, migration.
---

# /bq-plan: options, then one plan the user approves

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it (something people see: look at it rendered), say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

## Modes with their own playbook

When the first word he typed after the command is in this table, open that playbook (in a plugin install the path starts at `${CLAUDE_PLUGIN_ROOT}/`) and follow it in place of the steps below; the words after it are its arguments (`$ARGUMENTS` in the playbook).

| First word | For | Playbook |
|---|---|---|
| `clarify` | the few questions whose answers change the plan | `.claude/bequite/playbooks/clarify.md` |
| `research` | facts that change, from dated sources | `.claude/bequite/playbooks/research.md` |
| `scope` | lock what is in and what is out | `.claude/bequite/playbooks/scope.md` |
| `spec` | one page that says what done means | `.claude/bequite/playbooks/spec.md` |
| `tasks` | break an approved plan into tasks | `.claude/bequite/playbooks/tasks.md` |
| `council` | independent plans from other models, merged | `.claude/bequite/playbooks/council.md` |

Stages 4, 5 and 6 of `PIPELINE.md`. Markdown only: no code is written here. Skills: `bequite-project-architect` always; `bequite-backend-architect`, `bequite-database-architect`, `bequite-ux-ui-designer`, `bequite-frontend-quality` when the work has those parts; `bequite-security-reviewer`, `bequite-devops-cloud`, `bequite-testing-gate`; `bequite-delegation` when the build will be split between models.

## Syntax

```
/bq-plan [from-issues "<source>" | migration "<from -> to>"]
```

`from-issues` turns issues, feedback or feature requests into a Now / Next / Later roadmap (`.bequite/plans/ROADMAP.md`), each item with its source link and a stated reason for its priority. `migration` writes an upgrade blueprint: dependency diff, breaking-change map, phased plan, rollback.

## Gates

Needs `BEQUITE_INITIALIZED` and `MODE_SELECTED`. `SCOPE_LOCKED` is expected (a plan without a scope plans the wrong thing); `CLARIFY_ANSWERED` and `RESEARCH_COMPLETE` are recommended, and anything the plan assumes without them is listed as unverified. Sets `PLAN_APPROVED` only after the user's yes.

## Steps

1. **Read:** `work/<id>/brief.md`, `spec.md`, `research.md`; `.bequite/state/DECISIONS.md`, `OPEN_QUESTIONS.md`, `PROJECT_DNA.md`, `CAPABILITIES.md` (run `/bequite doctor` if it is empty); `.bequite/audits/DISCOVERY_REPORT.md`.
2. **Options board.** Two to four real options built from `CAPABILITIES.md`, never from defaults:

   | Option | Uses (from CAPABILITIES) | Cost (money, credits, time) | Risk | Cannot do | Verdict |
   |---|---|---|---|---|---|

   Each option answers the ten decision questions (`.bequite/principles/TOOL_NEUTRALITY.md`). Recommend one and say why the others lost. Every package named was checked in its registry this session.
3. **Write `work/<id>/plan.md`** for the chosen option:
   - Vision in two sentences, current context, non-goals.
   - Architecture and stack decision, with the scale tier and the reason.
   - **File-responsibility map:** each file, its one responsibility, which way it may import, its covering tests, and an explicit "do not touch" list. `/bq-plan tasks` refuses to write tasks without it.
   - Phase plan and task plan. Every task has one acceptance criterion; a task without one is too vague.
   - For each phase: the skills it needs, the model role (strong, balanced, fast per `MODEL_ROLES.md`; BeQuite recommends, it never switches), effort, and a confidence with its evidence level.
   - Test plan, risks with mitigations, security considerations, deployment and operations, acceptance criteria for shipping, rollback, open questions.
4. **System Design Risk Check.** When the work touches payments, inventory, bookings, auth, permissions or tenancy, database writes, concurrency, queues, external APIs, webhooks, uploads, admin actions or production, include the block from `.claude/bequite/docs/architecture/SYSTEM_DESIGN_REASONING_STANDARD.md`. The canonical test: one item in stock, two simultaneous buyers. A risk without a named test is an unfinished plan; a blocking unknown stops the build. Outside those domains write "Not applicable" and the reason.
5. **Present and wait.** Show the options board and the plan summary. The user approves, asks for changes, or asks for a second opinion (`/bq-plan council`). Record the answer in `work/<id>/log.md` and `DECISIONS.md`; only then set `PLAN_APPROVED`.

## Output

```
Plan: .bequite/work/<id>/plan.md    option chosen: <A/B/C> (<one-line reason>)
Phases: <n>   Tasks: <n>   Open questions: <n>   Confidence: <NN%> (<evidence level>)
Waiting for approval. Next after a yes: /bq-plan tasks
```

## Quality gate

No placeholder sections; every task has an acceptance criterion; unresolved items sit in open questions rather than being papered over; no banned weasel words; the user's approval is recorded before any code.

## What usually comes next
`/bq-plan tasks` after approval · `/bq-plan council` for a high-stakes second opinion · `/bq-check red-team` to attack the plan before building.
