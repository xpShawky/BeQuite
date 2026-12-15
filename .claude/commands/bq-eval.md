---
description: Test the pack's skills and commands with scenarios. Each scenario is an input and what must (and must not) come out; scripted checks run as code, model behaviour runs on the fast model. Results land in evals/results; a regression against the last passing run blocks /bq-release. Modes - run, add, list, compare.
---

# /bq-eval: tested skills, not untested prose

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it, say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

A skill is a promise about behaviour. This command checks the promise with scenarios and keeps the results, so a change that makes a skill worse is caught before release. When BeQuite is installed as a plugin and the harness's own `claude plugin eval` is available, scenarios run through it; otherwise this command runs them itself. Skills: `bequite-testing-gate` (fail-first, evidence format), `bequite-skill-auditor`.

## Syntax

```
/bq-eval run [<skill or command> | all]      run the scenarios; scripted first, then model scenarios on the fast model
/bq-eval add <skill> "<scenario name>"       write a new scenario file
/bq-eval list                                scenarios per skill, last result
/bq-eval compare                             this run vs the last passing run; regressions are listed first
```

## Scenario files: `evals/<skill>/<name>.md`

```
kind: script | model
run: <command>                      (script: a test script, a validator, a ledger check)
prompt: <the user's message>        (model: what a user would type)
context: <files the model may read>
must: <observable outputs, each checkable>
must_not: <outputs that fail it>
```

## Steps (run)

1. **Scripted scenarios** (no tokens): the tests shipped with skills (for example `bequite-agent-team/scripts/test_heartbeat.py`, `test_operator_bridge.py`, `bequite-publish-prep/scripts/package_check.py` against a planted broken package), validators and `bq_check.py`. Record command, exit code and the decisive output.
2. **Model scenarios** on the fast model, one fresh subagent per scenario, with only the scenario's context: the routing table of `bequite-orchestrator` ("make me a reel" must route to `/bq-motion`), the team chief dropping a planted instruction in its inbox, the editor rejecting an unsourced number. Check each `must` and `must_not` literally; a model answer that is right for the wrong reason fails.
3. Write `evals/results/<date>.md`: per scenario PASS or FAIL with the evidence; the tokens the run cost.
4. **compare:** any scenario that passed in the last passing run and fails now is a regression; `/bq-release` refuses while one is open.

## Quality gate

Every scenario has at least one `must_not`; a failing scenario is never edited to pass without saying why in the result; the release gate reads the last run.

## What usually comes next
`/bq-fix` for a regression · `/bq-release` when the run is clean.
