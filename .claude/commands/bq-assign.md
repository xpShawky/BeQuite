---
description: Break the implementation plan into atomic tasks with IDs, priorities, dependencies, acceptance criteria. Writes .bequite/work/<id>/tasks.md.
---

# /bq-assign — break plan into atomic tasks

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it, say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

You convert `.bequite/work/<id>/plan.md` into a list of **atomic tasks** the agent can pick off one at a time.

## Step 1 — Read context

- `.bequite/work/<id>/plan.md`
- `.bequite/work/<id>/spec.md`
- `.bequite/state/DECISIONS.md`

If `work/<id>/plan.md` is missing, suggest `/bq-plan` first and exit.

## Step 2 — Break the plan into tasks

For each phase in the plan, expand each item into one or more **atomic tasks**:

**Atomic** = ≤5 minutes of focused implementer work + one specific acceptance criterion + one or two file changes.

Bad: "Build the auth system" (multi-day)
Good: "T-2.1: Create `lib/auth.ts` exporting `auth` from `better-auth` with email-password provider"

## Step 3 — Order tasks

- Topological order respecting dependencies
- Group by phase (P1, P2, P3, ...)
- Number within phase (T-1.1, T-1.2, T-2.1, ...)
- Mark parallel-safe tasks with `parallel: true` (per AkitaOnRails 2026: only when applying the same change to many files, OR generating similar CRUD endpoints — N > 5 threshold)

## Step 4 — Write `work/<id>/tasks.md`

`.bequite/work/<id>/tasks.md`:

```markdown
# Task list

**Generated:** <date>
**From plan:** .bequite/work/<id>/plan.md
**Total tasks:** <count>

## Status legend

- [ ] pending — not yet started
- [~] in-progress — being worked on now
- [x] done — acceptance criterion met
- [!] blocked — see notes
- [-] skipped — see notes

---

## Phase 1 — Scaffold

- [ ] T-1.1 — Init Next.js 15 app
  - Files: `package.json`, `next.config.ts`, `tsconfig.json`
  - Depends on: none
  - Acceptance: `npm run dev` boots; `curl http://localhost:3000` returns HTTP 200
  - Estimated: 5min

- [ ] T-1.2 — Set up Drizzle + Supabase client
  - Files: `lib/db.ts`, `drizzle.config.ts`, `.env.example`
  - Depends on: T-1.1
  - Acceptance: `npm run db:migrate` succeeds against Supabase
  - Estimated: 10min

## Phase 2 — Auth

- [ ] T-2.1 — Install + init Better-Auth
  - Files: `lib/auth.ts`, `app/api/auth/[...all]/route.ts`
  - Depends on: T-1.2
  - Acceptance: `GET /api/auth/session` returns 200
  - Estimated: 5min

- [ ] T-2.2 — Sign-up page
  - Files: `app/(auth)/signup/page.tsx`, `components/SignupForm.tsx`
  - Depends on: T-2.1
  - Acceptance: form submission creates a user row; redirect to /dashboard
  - Estimated: 10min

(... full list ...)

## Parallel-safe groups

- T-3.1, T-3.2, T-3.3, T-3.4 (booking CRUD endpoints) can run in parallel — N=4 below threshold; recommend serial.
- T-4.1, T-4.2, ..., T-4.6 (six similar admin-table cells) — parallel: true (N=6, above threshold)

## Next safe task

T-1.1 — Init Next.js 15 app
```

## Step 5 — Update state

- `.bequite/state/CURRENT_PHASE.md` → "Phase 2 — Build → tasks assigned"
- `.bequite/state/LAST_RUN.md` updated
- `.bequite/logs/AGENT_LOG.md` appended

## Step 6 — Report back

```
✓ Tasks assigned

Phases:   <count>
Tasks:    <count> total
Parallel: <count> tasks marked parallel-safe

Task list: .bequite/work/<id>/tasks.md

Next: /bq-implement — pick off T-1.1
```

## Rules

- **Atomic ≤5 min per task.** If a task feels bigger, split it.
- **Every task must have an acceptance criterion.**
- **Mark dependencies explicitly.** "T-2.2 depends on T-2.1" is part of the task entry.
- **Only mark parallel: true when N > 5 + truly independent.** Otherwise, serial is safer (AkitaOnRails 2026).
- **Require the File-Responsibility Map first.** Refuse to write tasks if `.bequite/work/<id>/plan.md` is missing — it defines each file's single responsibility + allowed import direction.
- **Each task carries an embedded validation command + expected output and ends at a commit.** Reject any task containing "TBD", "implement later", or "similar to Task N" — every step has the content an engineer with zero context needs.
- **Logic tasks are failing-test-first.** Write + confirm the failing test, then implement until green. Never edit/delete tests to pass.

## Gates and failure behaviour

**Phase:** P2 — Planning and Build
**When NOT to use:** no plan exists yet (run `/bq-plan` first); or you're in Add Feature / Fix Problem mode (use `/bq-feature` / `/bq-fix` instead — those are self-contained).
**Preconditions:** `BEQUITE_INITIALIZED`, `MODE_SELECTED`, `PLAN_APPROVED`
**Required previous gates:** `BEQUITE_INITIALIZED`, `MODE_SELECTED`, `PLAN_APPROVED`
**Quality gate:**
- `work/<id>/tasks.md` exists
- Every task is ≤5 minutes of focused work
- Every task has ONE acceptance criterion
- Tasks are dependency-ordered
- Marks `TASKS_ASSIGNED ✅`
**Failure behavior:**
- Plan is too vague to extract atomic tasks → return to `/bq-plan` for clarification; do not advance
- Tasks accumulate dependencies (T-2.1 needs T-1.3 needs T-2.7) → flag circular dep; re-order or split
**Memory updates:** Sets `TASKS_ASSIGNED ✅`. Writes `work/<id>/tasks.md`.
**Log updates:** `AGENT_LOG.md`.

## Memory files this command reads

- `.bequite/work/<id>/plan.md`
- `.bequite/work/<id>/spec.md`
- `.bequite/state/DECISIONS.md`

## Memory files this command writes

- `.bequite/work/<id>/tasks.md` (new)
- `.bequite/state/CURRENT_PHASE.md`
- `.bequite/state/LAST_RUN.md`
- `.bequite/logs/AGENT_LOG.md`

## Usual next command

`/bq-implement` — pick off the first task

---

## Per-task Execution Profile

Each task in `work/<id>/tasks.md` carries skills-first selection AND an Execution Profile (`.claude/bequite/docs/architecture/TASK_EXECUTION_PROFILE.md`):

```
T<n>  <task>   skills: <registry skills> · recommended: <model id> (tier A|B|C) · effort: <quick|standard|high|max> · confidence: <band % + evidence>
```
Example: `T2 Payment + idempotency · skills: backend-architect, security-reviewer · recommended: claude-opus-4-8 · effort: max · confidence: 78% (inferred — concurrency)`. Model names are examples + tool-neutral (opus-4-8 frontier / sonnet-4-6 mid / haiku-4-5 small / fable-5); pick per task, not by habit. BeQuite recommends — it does not switch models (reports any reroute). Confidence trajectory also written to `TASK_CONFIDENCE.md`. Delegate mode consumes the per-task model recommendation (tier-A plans → recommended tier executes → tier-A reviews).
