---
description: Add one feature through the pipeline. Classifies it with the 12-type router (frontend UI, backend API, database, auth, automation, scraping, deployment, admin panel, dashboard, CLI, integration, security), loads the matching specialists, writes a mini-spec, builds it task by task, tests and verifies it. Arguments demo-data and landing.
---

# /bq-feature: one feature, end to end

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it, say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

A route into `PIPELINE.md` stages 0, 1, 3 (scoped), 4, 5, 6, 7, 8, 9, 10 for one feature, in its own work folder. The type router and its specialists: `.claude/bequite/docs/architecture/FEATURE_AND_FIX_WORKFLOWS.md` (section "/bq-feature: 12-type router").

## Syntax

```
/bq-feature "<feature title>" [type=<1-12 or name>] [mode]
/bq-feature demo-data "<what to seed>"       realistic, labelled demo data (never shipped as real)
/bq-feature landing "<offer or product>"      a landing page through the frontend-design-system loop
```

## Gates

`BEQUITE_INITIALIZED`; the work's `PLAN_APPROVED` before build (auto mode states the plan and continues for safe, scoped work). UI types (1 frontend UI, 8 admin panel, 9 dashboard) also need `DESIGN_DNA_LOCKED` before build and set `DESIGN_CONTINUITY_PASS` and `VISUAL_QA_DONE` before done. Motion, video or 3D on the web adds `PERF_BUDGET_PASS`.

**Visible output.** A new piece people will see loads `bequite-human-taste` and the craft's skill at standard size: build it whole, look at it at real size, show it. An edit, or work where the owner gave the idea or a reference, is quick: follow what he gave, check the result against each thing he asked for, show it.

## Steps

1. **Orient.** New work folder (`/bq-work new "<title>" type=feature`) unless the feature belongs to the active work.
2. **Classify** with the 12-type router; a feature may be two types (say both). Load the router's skills plus `bequite-testing-gate`.
3. **Research, scoped:** only what changes for this feature (a library version, an API rule), dated, in `research.md`.
4. **Options and mini-spec** in `spec.md`: what, why, in scope, out of scope, files it will touch, acceptance criteria, test plan, security notes (security-reviewer for auth, input, secrets), deployment notes when it touches deploys, the implementation order.
5. **Approval (deep work, or when the owner asked to approve each step):** show the mini-spec and wait. Standard work states it in a few lines and continues.
6. **Build** task by task, tests with each task. UI types: section by section against the Design DNA (`bequite-frontend-design-system`), re-reading `FRONTEND_CONTEXT_SUMMARY.md` between sections; pick the product type's rules, never a default "cinematic SaaS landing".
7. **Guard:** `bequite-guard-pass`; `bq-red-team` when the feature touches auth, money or data.
8. **Verify** the way a user would: the browser at desktop and phone width for UI, the real command for a CLI, the endpoint for an API. Evidence in `evidence.md`.
9. **Write back:** work log, `CHANGELOG.md` `[Unreleased]` when users see the change, `LAST_RUN.md`.

## Output

```
✓ /bq-feature "<title>" (type <n>: <name>)
Spec: work/<id>/spec.md · Tasks: <done>/<total> · Tests: <pass>/<total>
Verified: <how: browser / command / endpoint> · Gates set: <list>
Next: /bq-review or /bq-verify
```

## Quality gate

Every acceptance criterion has a test or a recorded check; UI features cover every in-scope section and the phone layout, not only the first section; no hard human gate was crossed without a yes.

## What usually comes next
`/bq-review` (diff review) · `/bq-verify` (before release) · `/bq-fix` if verification found a bug.
