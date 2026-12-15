---
description: Adversarial review. Attacks finished work or a plan from ten angles (security, architecture, testing, deployment, scalability, UX, token waste, hidden assumptions, supply chain, prompt injection), with a concrete scenario and severity for every finding. Writes a dated section in work/<id>/review.md.
---

# /bq-red-team: find what is actually broken

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it, say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

Stage 8 of `PIPELINE.md` for high-stakes work. The reviewer here is a skeptic, not a colleague: its job is to find the failure the builder missed. For independence, run it as the `bq-red-team` subagent, which sees the target and not the builder's reasoning. Skills: `bequite-security-reviewer`, `bequite-guard-pass`, `bequite-anti-hallucination`.

## Syntax

```
/bq-red-team [<path, diff range, or "plan">]
```

## Gates

Needs `BEQUITE_INITIALIZED`; `REVIEW_APPROVED` is recommended (this follows a normal review, it does not replace one). Sets `RED_TEAM_RESOLVED` when every BLOCKER and HIGH finding is fixed or accepted by the user with a written reason. Not for work that is still mid-build.

## Steps

1. **Read the target and its promises:** the diff or plan, `work/<id>/spec.md`, `plan.md`, `evidence.md`, `DECISIONS.md`.
2. **Attack from each angle**, running what can be run:
   1. **Security:** input that reaches a query, the DOM, a shell or a file path; auth and session gaps; secrets in code or logs. Every security finding carries an example that triggers it.
   2. **Architecture:** coupling, a single point of failure, the wrong boundary, a dependency pointing the wrong way.
   3. **Testing:** branches with no test, tests that cannot fail, mocks of the thing under test.
   4. **Deployment:** migration order, rollback, config drift between environments, a missing health check.
   5. **Scalability:** what happens at ten times the load, unbounded queries, the N+1, the hot key.
   6. **UX:** the empty, loading and error states, the phone width, the keyboard-only path, the destructive action without confirmation.
   7. **Token waste:** context loaded and never used, work repeated across sessions, a subagent where inline was enough.
   8. **Hidden assumptions:** what the plan takes for granted about data, time zones, ordering, uniqueness, the user's country.
   9. **Supply chain:** unpinned or unverified dependencies, install scripts, CI tokens with more rights than they need, an update path that runs unsigned code.
   10. **Prompt injection:** any place the system reads text it did not write (pages, files, messages, tool results) and may act on it.
3. **Tag every finding:** BLOCKER, HIGH, MEDIUM or LOW, with the scenario (what an attacker or an unlucky user does, and what happens), the evidence (`file:line` or the command and its output), and a fix. Anything not run is `UNVERIFIED:`.
4. **Kill-shot questions:** three to five specific questions the builder must be able to answer ("what happens when sign-up fires 100 times in one second from one address?").
5. **Write** a dated "Red team" section in `work/<id>/review.md`: verdict, findings by angle, angles skipped and why, kill shots, action items.

## Rules

- "Looks fine" is not a result. If nothing was found, say which attacks were tried and why each failed.
- Severity is honest; a finding is not downgraded because there are many.
- When this verdict conflicts with an earlier Approved review, this one wins and the work goes back to `/bq-fix`.
- The red team reports; it does not patch.

## Output

```
Red team: <b> blockers, <h> high, <m> medium, <l> low    angles: <covered>/10
Report: .bequite/work/<id>/review.md (Red team <date>)
Next: /bq-fix "<highest finding>"
```

## What usually comes next
`/bq-fix` on the highest finding first · `/bq-verify` when the remaining findings are accepted · BLOCKER and HIGH patterns go to `MISTAKE_MEMORY.md`.
