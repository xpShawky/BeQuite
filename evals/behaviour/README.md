# Behaviour evals: is this version faster and still right?

Plain-language tasks run headless against a small seed project, once per arm: no pack, an older release, the working tree. The scripts record time, turns, tool calls, the skills that fired and whether the task was really finished.

```bash
git archive v5.5.1 | (mkdir -p /tmp/bq551 && tar -x -C /tmp/bq551)
bash evals/behaviour/make_arm.sh none none
bash evals/behaviour/make_arm.sh old /tmp/bq551
bash evals/behaviour/make_arm.sh new "$(pwd)"
bash evals/behaviour/run_all.sh evals/behaviour/cases.txt 4     # edit the arm names in cases.txt first
python evals/behaviour/parse_run.py evals/behaviour/runs
```

A case line is `arm|case|model|effort|variant|prompt`. Hold the model, the effort and the plugins the same across arms; one run per case swings by about fifteen seconds, so repeat a case before trusting a small difference. First measured on 2026-12-15 (Sonnet 5.5, medium effort): a bug fix through `/bq-fix` took 115 to 134 s on 5.0.0 and 5.5.1 and 32 to 51 s on this version; plain requests took 25 to 53 s on every arm. `arms/` and `runs/` are scratch output.

## The busy-project check (run it before every release)

A small seed project hides one failure: in a project with long notes of its own, the session reads those first and opens the skills late or never. So also run two requests, in a copy of a real project with a long status file, for the first eight turns only: "what would you decide before drawing the home page? build nothing" and "finish this site so I can hand it over". Both must call the Skill tool as the first or second action, and open the gold and habits files. Measured on 2026-12-22: before the "First action" line at the top of the installed block, the second request opened its skill at step 14; after it, at step 1, in both requests (one run each).

Run it in a normal folder. The app's temporary and scratchpad folders do not load a project's `CLAUDE.md`, so a test there runs without the pack and says nothing about it. Ask "what do your project instructions say your first action is?" once, before trusting a run.
