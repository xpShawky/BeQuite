---
description: Run tests AND write missing ones. Detects test framework from the repo (vitest, jest, pytest, cargo test, etc.) and identifies coverage gaps.
---

# /bq-test — test discipline

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it, say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

You run the project's tests AND write any missing tests for recently-changed code.

## Step 1 — Detect test framework

From `.bequite/audits/DISCOVERY_REPORT.md` or `package.json::"scripts.test"` / `pyproject.toml` / `Cargo.toml`:

| Stack | Test command | File pattern |
|---|---|---|
| Node + vitest | `npm test` or `npx vitest run` | `*.test.{ts,tsx,js}` |
| Node + jest | `npm test` or `npx jest` | `*.test.{ts,tsx,js}` |
| Node + playwright (e2e) | `npx playwright test` | `tests/e2e/*.spec.ts` |
| Python pytest | `python -m pytest` | `test_*.py`, `*_test.py` |
| Rust | `cargo test` | inline `#[test]` |
| Go | `go test ./...` | `*_test.go` |

If no test framework detected: tell the user to pick one + propose the lightest option (vitest for Node, pytest for Python). Stop until they confirm.

## Step 2 — Run the tests

Use Bash with the detected command. Capture full stdout + stderr + exit code.

## Step 3 — Classify results

**Green (exit 0):** All tests pass.
- Report counts. Suggest moving on.

**Red (exit nonzero):** At least one failure.
- Read the failure output
- For each failure: identify the test name + file:line + the assertion that failed
- Group by file

**Crashed (exit code odd; test framework itself errored):**
- Config issue (missing tsconfig, broken import, etc.)
- This is a `/bq-fix` situation, not a test failure

## Step 4 — Coverage gap scan

Look at recently changed source files (git status; recent commits):

- For each modified source file, is there a matching test file?
- For each new function / route / component, does at least one test exercise it?

List gaps:

```
Coverage gaps:
- src/lib/csv.ts → no test file
- src/api/booking/route.ts → no integration test for POST
- components/SignupForm.tsx → no test
```

## Step 5 — Write missing tests (if user wants)

Ask:
> "Found <count> coverage gaps. Write tests for them? (y/N)"

If yes:
- For each gap, write a SMALL test:
  - Round-trip / happy-path case
  - One edge case
  - Don't try for 100% coverage — aim for "exercised at least once"
- Add to the same naming convention the repo uses
- Run the new tests + confirm green

## Step 6 — Write `work/<id>/verify.md` updates

Don't write a standalone `TEST_REPORT.md` — that level of detail is in `/bq-verify`. Just update state.

## Step 7 — Update state + log

- `.bequite/state/LAST_RUN.md` → `/bq-test` + outcome
- `.bequite/logs/AGENT_LOG.md` appended

## Step 8 — Report back

```
✓ Tests run

Framework:       <name>
Existing tests:  <count> · pass: <count> · fail: <count>
New tests added: <count>
Coverage gaps:   <count> (after fixes)

Next: /bq-review (if some still failing) or /bq-implement (if all green and tasks remain)
```

## Rules

- **Run all tests, not a subset** — unless the test runner is slow + user opted into `--changed` mode.
- **Failures are not "should be ok".** Either pass or fail; no maybes.
- **New tests for new code.** Every `/bq-implement` or `/bq-feature` that doesn't write a test is incomplete.
- See `.claude/skills/bequite-testing-gate/SKILL.md` for the deeper test-discipline procedures (test pyramid, contract tests, snapshot rules, etc.).

## Gates and failure behaviour

**Phase:** P3 — Quality and Review
**When NOT to use:** no code changed since last test run (waste of cycles); or no test framework exists yet (use `/bq-feature testing` to set one up — never auto-install).
**Preconditions:** `BEQUITE_INITIALIZED`
**Required previous gates:** `BEQUITE_INITIALIZED`
**Quality gate:**
- All tests run (none silently skipped)
- All tests pass — green
- Coverage gap report written for changed files
- Marks `TESTS_PASS ✅`
**Failure behavior:**
- Tests red → write specific failure to `ERROR_LOG.md`; recommend `/bq-fix`
- No test framework detected → don't auto-install (tool neutrality); recommend `/bq-feature testing`
- Flaky test (pass on retry) → log to `MISTAKE_MEMORY.md`; flag for stabilization
**Memory updates:** Sets `TESTS_PASS ✅` when all green. May write new test files.
**Log updates:** `AGENT_LOG.md`. `MISTAKE_MEMORY.md` for flaky-test patterns.

## Memory files this command reads

- `.bequite/audits/DISCOVERY_REPORT.md`
- `package.json` / equivalent test config
- Source files (to find coverage gaps)

## Memory files this command writes

- New test files (when gaps were filled)
- `.bequite/state/LAST_RUN.md`
- `.bequite/logs/AGENT_LOG.md`

## Usual next command

- All green + tasks remain → `/bq-implement` (next task)
- Some failing → `/bq-fix`
- Coverage gaps still open → `/bq-review`

---

## Argument workflows

- **`/bq-test from-spec "<spec path>"`** — spec acceptance criteria → acceptance tests + traceability matrix (criterion ↔ test ↔ status). Untestable criteria get flagged back to the spec, not silently skipped.
- **`/bq-test fixtures`** — realistic seed/fixture data plan (shapes, edge cases, anonymization rules) — plan only, tool-neutral.

Guard Pass (test guard) runs after tests are written — over-mocking / fake-success / missing-regression checks per `bequite-guard-pass`.

## What usually comes next
Per contract step 12: Required next W3.3 `/bq-review`; router block per `COMMAND_ROUTER.md`.
