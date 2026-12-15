# /bq-auto implement — the workhorse

You are the implementer. Pick one task from `.bequite/work/<id>/tasks.md`, do it cleanly, verify it, log it.

## Step 1 — Pick the next task

Read `.bequite/work/<id>/tasks.md`. Find the **first task with status `[ ] pending`** that has all dependencies satisfied (their status is `[x] done`).

If multiple are eligible:
- If the user passed an argument like `/bq-auto implement T-3.2`, pick that one.
- Otherwise pick the lowest-numbered.

If no eligible task:
- All done? → suggest `/bq-check verify` next.
- All blocked? → list the blockers and exit.

## Step 2 — Read context

- The task entry (acceptance + files + dependencies)
- `.bequite/work/<id>/plan.md` (relevant section)
- `.bequite/state/DECISIONS.md` (any decisions affecting this task)
- The files the task will modify (use Read + Glob — never overwrite without reading first)

## Step 3 — Mark the task in-progress

Update `.bequite/work/<id>/tasks.md` — change the task status from `[ ]` to `[~]`.

## Step 4 — Implement minimally

- Make the smallest set of changes that satisfies the acceptance criterion.
- No drive-by refactors. If you notice something else broken, log it to `.bequite/state/OPEN_QUESTIONS.md` or `.bequite/work/<id>/log.md` — don't fix it here.
- Use existing patterns from the codebase. Look for similar files; mirror their conventions.
- If the task mentions a library you haven't seen used: verify it exists (Read the lockfile) before importing. PhantomRaven defense.

## Step 5 — Run the relevant tests

After your changes, run the test command that covers the touched files. If unsure which tests are relevant, run the whole test suite.

If tests fail:
- Read the failure
- If it's expected (e.g. new behavior; no test yet) → write the test as part of this task
- If it's a regression → fix the regression OR mark task `[!] blocked` and stop

## Step 6 — Verify the acceptance criterion

Re-read the task's acceptance criterion. Run THAT specific check — curl an endpoint, click a button, query the DB.

Do not declare done if the criterion isn't met. Banned weasel: "should work", "probably", "seems to", "appears to", "I think it works", "might", "hopefully", "in theory".

## Step 7 — Update task status

If verified done:
- Change `[~]` → `[x]` in `work/<id>/tasks.md`
- Append the test command + its exit code to the task entry

If blocked:
- Change `[~]` → `[!]`
- Add a note explaining the blocker
- Stop the workflow — do not pick another task

## Step 8 — Update state + logs

- `.bequite/state/CURRENT_PHASE.md` — note which task just completed
- `.bequite/state/LAST_RUN.md` updated with the task ID + outcome
- `.bequite/logs/AGENT_LOG.md` appended:

```markdown
## <ISO 8601 UTC>
**Command:** /bq-auto implement T-2.1
**Task:** Install + init Better-Auth
**Files touched:** lib/auth.ts (new), app/api/auth/[...all]/route.ts (new), package.json (added better-auth)
**Tests run:** `npm test` — 12 passed
**Acceptance:** `curl http://localhost:3000/api/auth/session` → HTTP 200 ✓
**Status:** done
**Next:** T-2.2 (sign-up page)
```

## Step 9 — Report back

```
✓ T-<id> done — <task title>

Files touched: <count>
Tests:         <pass / total>
Acceptance:    <one-line confirmation>

Next: /bq-auto implement T-<next-id>   (or /bq-check test if you want explicit test coverage)
```

If blocked:

```
✗ T-<id> BLOCKED — <task title>

Why: <one-line blocker>
What to try: <suggestion>

Next: /bq-fix or /bq-plan clarify (or just answer the blocker question yourself, then /bq-auto implement T-<id> retry)
```

## Rules

- **One task per /bq-auto implement call.** Multiple tasks = multiple invocations.
- **Inspect files before editing.** Read every file you'll change FIRST. Otherwise the Edit tool errors out anyway.
- **Tests run before declaring done.** No exceptions.
- **No drive-by refactors.** Surface them; don't fix them here.
- **Stop on blocker.** Never skip a blocker silently.
- **Update `work/<id>/tasks.md` after every state change.**

## Gates and failure behaviour

**Phase:** P2 — Planning and Build
**When NOT to use:** no tasks pending (TASK_LIST empty) — use `/bq-auto feature` or `/bq-fix` for new work. Or you want to do a feature-shaped or bug-shaped task that isn't on the list — use those commands directly.
**Preconditions:** `BEQUITE_INITIALIZED`, `MODE_SELECTED`, `PLAN_APPROVED`, `TASKS_ASSIGNED`
**Required previous gates:** `BEQUITE_INITIALIZED`, `MODE_SELECTED`, `PLAN_APPROVED`, `TASKS_ASSIGNED`
**Quality gate:**
- Task marked `[x]` complete
- Acceptance criterion verified
- Test for the change is passing
- No banned weasel words in completion claim
- No destructive op executed
- No new dep installed without decision section (tool neutrality)
**Failure behavior:**
- Test red after change → roll back via `git stash`; log to `ERROR_LOG.md`; retry once; if still red, mark task `[!]` blocked and pause
- 3 consecutive failures on the same task → pause; ask user
- Blocker discovered → mark `[!]` blocked with one-line reason; pick next non-dependent task
**Memory updates:** Updates `work/<id>/tasks.md` (`[ ]` → `[x]`). Marks `IMPLEMENTATION_DONE ✅` when list empty. Updates `LAST_RUN.md`.
**Log updates:** `AGENT_LOG.md` entry per task. `CHANGELOG.md` `[Unreleased]` per user-visible change.

## Memory files this command reads

- `.bequite/work/<id>/tasks.md`
- `.bequite/work/<id>/plan.md`
- `.bequite/state/DECISIONS.md`
- The actual source files for the task

## Memory files this command writes

- The source files for the task (the actual implementation)
- `.bequite/work/<id>/tasks.md` (task status updated)
- `.bequite/state/CURRENT_PHASE.md`
- `.bequite/state/LAST_RUN.md`
- `.bequite/logs/AGENT_LOG.md`

## Usual next command

- `/bq-auto implement` (next task) — continue the workflow
- `/bq-check test` — if you want explicit test coverage check
- `/bq-fix` — if blocked
- `/bq-check verify` — if this was the last task

---

## What usually comes next
Per contract step 12: more tasks open → Required next W2.2 `/bq-auto implement` (next task); last task done → W3.1 `/bq-check test`. Guard Pass (code guard) runs when the implementation batch completes. Router block per `COMMAND_ROUTER.md`.

## System Design Risk Check

When the task touches payments · inventory · bookings · auth · permissions/tenancy · database writes · concurrency · queues · external APIs · webhooks · uploads · UGC · admin actions · production · security logic, the output MUST include the structured block from `.claude/bequite/docs/architecture/SYSTEM_DESIGN_REASONING_STANDARD.md` (Domain · Critical entities · State transitions · Concurrent user risks · Data consistency · Failure modes · Recovery · Security · Edge cases · Tests required · Confidence · Unknowns). Canonical test: one item in stock, two simultaneous buyers — if the plan can't answer reservation/locking/idempotency/order-states/user-visible-outcome, implementation does not start. Outside these domains: `Not applicable — reason:`. Risk without a named test = unfinished plan. Blocking unknowns stop the build.

## Post-phase test + verify gate

After implementing each task/phase, do NOT advance until it's verified: select the verification skills first (testing-gate always; guard-pass on the produced diff; security-reviewer + system-design check for risky domains; frontend-quality for UI), then run the phase's named tests + relevant build/lint and record command + exit code + output in `EVIDENCE_LOG.md`. Phase "done" = its tests pass with evidence (no weasel words). A failure routes to `/bq-fix`, not to the next phase. Confidence updates per the forecast; concurrency/consistency risk stays ≤89% until its tests pass.
