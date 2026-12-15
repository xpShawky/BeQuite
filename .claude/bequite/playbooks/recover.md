# /bequite recover — resume after a break

You are restarting work. A new Claude Code session, or after a long pause. Your job: get the user back to productive in 30 seconds.

## Step 1 — Detect available memory

Check existence of:

- `.bequite/state/CURRENT_PHASE.md`
- `.bequite/state/LAST_RUN.md`
- `.bequite/state/OPEN_QUESTIONS.md`
- `.bequite/state/DECISIONS.md`
- `.bequite/state/SNAPSHOT-*.md` (any snapshots? show the most recent date)
- `.bequite/work/<id>/tasks.md`
- `.bequite/work/<id>/plan.md`
- `.bequite/logs/AGENT_LOG.md`
- `.bequite/work/<id>/log.md`

If `.bequite/` doesn't exist at all → tell the user to `/bequite init` first. Exit.

## Step 2 — Restore + read

Read in this order:

1. `LAST_RUN.md` → what was the most recent command?
2. `CURRENT_PHASE.md` → what workflow phase are we in?
3. `work/<id>/tasks.md` (if present) → what's `[~] in-progress`, what's `[!] blocked`, what's `[ ] next-pending`?
4. `OPEN_QUESTIONS.md` → any unresolved blockers?
5. Last 5 entries of `AGENT_LOG.md` → recent history
6. `ERROR_LOG.md` last 3 entries → recent fixes (in case a regression matters)
7. `work/<id>/plan.md` (if present) → goal we're working toward

## Step 3 — Detect what's safe to do next

Walk this decision tree:

```
Is there a [~] in-progress task?
├── YES → that's the next thing. Likely the previous session was interrupted mid-implementation.
│         /bq-auto implement T-<id> (resume)
│
└── NO → check [!] blocked tasks
         ├── Any blocked? → /bq-fix the blocker first, OR /bq-plan clarify if it's a question
         │
         └── None blocked → look at [ ] pending tasks
                  ├── Any pending? → first pending is the next task. /bq-auto implement.
                  │
                  └── All [x] done → check verify state
                           ├── Verify passed → /bq-ship release
                           ├── Verify never run → /bq-check verify
                           └── Verify failed → /bq-fix the failing gate

(Also: any unresolved OPEN_QUESTIONS that block forward progress? Surface them.)
```

## Step 4 — Print the recovery summary

```
┌─────────────────────────────────────────────────────────────┐
│  /bequite recover — resuming where you left off                  │
└─────────────────────────────────────────────────────────────┘

Last command:    <e.g. /bq-auto implement T-2.3 (sign-up form)>
When:            <e.g. 2 days ago>
Phase:           <e.g. Phase 2 — Build>
Result:          <e.g. partial — got UI working, hit a snag on email confirmation>

Task list status:
  [x] done:        12
  [~] in-progress: 1  (T-2.3 sign-up form — partial)
  [!] blocked:     0
  [ ] pending:     7

Recent activity (last 3 entries):
  • <date> /bq-auto implement T-2.3 → partial; hit blocker on Resend API key
  • <date> /bq-fix bug-router-redirect → fixed in app/(auth)/signin/page.tsx
  • <date> /bq-check test → 47/47 passed

Open questions: 1
  Q: "Use Resend or SES for transactional email?" → unresolved

Goal (from plan):
  <one-line summary of vision from `work/<id>/plan.md`>

Recommended next step:

  Most likely: /bq-plan clarify — answer the Resend vs SES question first.
  Alternative: /bq-auto implement T-2.3 retry (if you've already decided)

Other options:
  /bequite memory show tasks   to see the full task list
  /bequite memory show state.decisions   to see what's locked
  /bequite   to see the full command menu
```

## Step 5 — Update state + log

- `.bequite/state/LAST_RUN.md` → `/bequite recover resumed`
- `.bequite/logs/AGENT_LOG.md` appended:

```markdown
## <ISO 8601 UTC>
**Command:** /bequite recover
**Resumed from:** <previous LAST_RUN.md value>
**Recommendation:** <whatever we suggested>
```

## Rules

- **Don't auto-run the next command.** Just recommend it; user types it.
- **Show recent context concisely.** If the user wants more detail, they'll ask via `/bequite memory show`.
- **Be honest if the trail is cold.** "No memory found — run `/bequite init` first" is fine.

## Gates and failure behaviour

**Phase:** P5 — Memory and Handoff (or anytime resuming)
**When NOT to use:** fresh session in a fresh repo where you remember context (run `/bequite short` for one-line orientation instead).
**Preconditions:** `BEQUITE_INITIALIZED`
**Required previous gates:** `BEQUITE_INITIALIZED`
**Quality gate:**
- All `.bequite/` files read
- Last green checkpoint identified
- Recovery summary printed: what was happening / next safe step
- `LAST_RUN.md` updated with recovery context
**Failure behavior:**
- State files corrupted / inconsistent → write `RECOVERY_REPORT.md`; print what's recoverable + what's lost; suggest manual review
- Last green checkpoint > 30 days old → flag as stale; suggest user verify the project hasn't drifted
**Memory updates:** Updates `LAST_RUN.md` with recovery summary. Does NOT mutate other state.
**Log updates:** `AGENT_LOG.md` entry "recovery completed".

## Memory files this command reads

- All `.bequite/state/*.md`
- All `.bequite/logs/*.md` (recent entries)
- `.bequite/work/<id>/tasks.md`
- `.bequite/work/<id>/plan.md`

## Memory files this command writes

- `.bequite/state/LAST_RUN.md`
- `.bequite/logs/AGENT_LOG.md`

## Usual next command

Depends on the recovery tree — usually `/bq-auto implement <task>` or `/bq-plan clarify` or `/bq-fix <issue>`.
