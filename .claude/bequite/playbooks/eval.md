# /bq-pack eval: tested skills, not untested prose

A skill is a promise about behaviour. This command checks the promise with scenarios and keeps the results, so a change that makes a skill worse is caught before release. When BeQuite is installed as a plugin and the harness's own `claude plugin eval` is available, scenarios run through it; otherwise this command runs them itself. Skills: `bequite-testing-gate` (fail-first, evidence format), `bequite-skill-auditor`.

## Syntax

```
/bq-pack eval run [<skill or command> | all]      run the scenarios; scripted first, then model scenarios on the fast model
/bq-pack eval add <skill> "<scenario name>"       write a new scenario file
/bq-pack eval list                                scenarios per skill, last result
/bq-pack eval compare                             this run vs the last passing run; regressions are listed first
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
4. **compare:** any scenario that passed in the last passing run and fails now is a regression; `/bq-ship release` refuses while one is open.

## Quality gate

Every scenario has at least one `must_not`; a failing scenario is never edited to pass without saying why in the result; the release gate reads the last run.

## What usually comes next
`/bq-fix` for a regression · `/bq-ship release` when the run is clean.
