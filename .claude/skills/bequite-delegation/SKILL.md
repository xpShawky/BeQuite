---
name: bequite-delegation
description: Decides when a second agent, model or session is worth its cost, and runs it - the eight-field brief, lean reader and worker subagents, which model role each job gets and when it goes up or down, lead sessions for a work too wide for one context, other agents' command-line tools as lanes, and the council (several models asked blind for a second opinion). Use when the user says "delegate this", "split it into agents", "run this in parallel", "use a cheaper model for the typing", "ask Codex or another model too", "get a second opinion", "run a council", "too many tokens", "the subagents cost too much", "run lead sessions per track", "resume the leads", or for /bq-auto delegate, /bq-plan delegate, /bq-plan tasks delegate, /bq-check review delegate and /bq-plan council. Not for a small fix, exploratory work where the builder must make discovery calls, or taste and security trade-offs, which stay with the strong model.
last_verified: 2026-12-12
sources:
  - https://code.claude.com/docs/en/sub-agents  # subagent definitions, tool lists, model field (read 2026-11-21)
  - https://code.claude.com/docs/en/model-config  # model aliases and effort (read 2026-11-21)
  - https://code.claude.com/docs/en/agent-teams  # experimental agent teams and their token cost (read 2026-11-21)
  - https://code.claude.com/docs/en/costs  # what a session costs (read 2026-11-21)
  - https://www.anthropic.com/engineering/building-effective-agents  # simplest solution first; orchestrator-worker (read by the study 2026-11-22)
  - https://www.anthropic.com/engineering/multi-agent-research-system  # about 4x tokens for one agent, about 15x for multi-agent; vague briefs duplicated work (read by the study 2026-11-22)
  - https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents  # compaction, notes outside the window, a fresh window (read by the study 2026-11-22)
  - https://docs.cloud.google.com/architecture/choose-design-pattern-agentic-ai-system  # start with a single agent; exit conditions for loops (read by the study 2026-11-22)
  - https://arxiv.org/abs/2305.14325  # multi-agent debate improves factuality (read 2026-11-21)
  - https://github.com/amElnagdy/delegate-skills  # CLI lanes, the relay never commits, the brief is all the implementer knows (saved files read 2026-12-12)
  - https://github.com/amElnagdy/review-skills  # two-model debate review; a second implementer, read-only (saved files read 2026-12-12)
  - https://github.com/antonbabenko/deliberation  # blind host verdict first, arbiter accepts, dismisses with a reason or defers (README read 2026-12-12)
  - https://github.com/karpathy/llm-council  # first opinions, anonymised cross-review, a chairman (README read 2026-12-12)
  - .claude/bequite/docs/architecture/ORCHESTRA.md  # the doctrine this skill carries out (written 2026-12-12)
  - .claude/bequite/docs/reference/MODEL_ROLES.md  # role names, never model versions
---

# bequite-delegation

Spend the strong model on judgment and cheaper ones on reading and typing; add a second agent only when it earns its cost; get a second opinion only where a wrong call is expensive. The doctrine (cast, order, scales, profiles, budgets, run rules, retro, security) is `.claude/bequite/docs/architecture/ORCHESTRA.md`; this skill is how to carry it out. Roles, not model names (`MODEL_ROLES.md`). BeQuite recommends a role; it never switches the user's model.

## When to use

- `/bq-auto delegate`, `/bq-plan delegate`, `/bq-plan tasks delegate`, `/bq-check review delegate`, `/bq-plan council`.
- Reading wider than five sources, a batch of transcripts, a long document set.
- A feature with a clear architecture and a lot of mechanical change.
- A decision with two defensible answers (data store, auth model, a one-way door), or a finished phase the owner wants reviewed by another model.
- A work too wide for one context: several tracks over hours or days.

## Decision index

| Decision | Open |
|---|---|
| Is a second agent worth it at all? | `ORCHESTRA.md` section 1 (three reasons) |
| What goes in the brief, in what order | `references/brief-contract.md` |
| Lean reader or worker, or a general agent; how many items per job | `references/brief-contract.md`, "Lean workers" |
| Which model role a job starts on; when it goes up | `references/routing-and-learning.md`, "Default role per job", "Escalation" |
| When a cheaper model may take a job over | `references/routing-and-learning.md`, "Step down by teaching" |
| Whether a recipe may be written, and from what | `references/routing-and-learning.md`, "Recipes" |
| Plan strong, build cheaper: the task file | `references/task-pack.md` |
| Lead sessions per track, the board, pause and resume | `references/leads-protocol.md` |
| Another agent's CLI as a lane; what to install, what to paste | `references/lanes-and-council.md`, "Lanes" |
| A council: when it runs, its eight rules, how to merge replies | `references/lanes-and-council.md`, "The council" |
| How much may this spend; hard stops | `ORCHESTRA.md` section 7 |
| What each agent may reach | `ORCHESTRA.md` section 12 |

## Pick the shape

| Shape | Use when | How |
|---|---|---|
| A. Plan strong, build cheaper, review strong | clear shape, much typing | strong model writes the task pack; `bq-worker` jobs or builder subagents on the balanced or fast model; the strong model reviews the diff |
| B. Independent plans, then merge | a high-stakes choice | the council (`references/lanes-and-council.md`): same neutral brief to each seat, our verdict first, merge table |
| C. Parallel tracks | independent parts, different files | one session or worktree per track (`isolation: worktree` for a subagent); one integrator; at scale 2 the leads protocol |
| D. Agent team | workers must talk to each other | experimental, off by default, about 7x the tokens of one session; only if subagents cannot do it |
| E. Wide reading | more than five sources, transcripts, a course | `bq-reader` (web) or `bq-worker` (local text) in batches of five to seven items, at most three at once, after one pilot |

## Procedure

1. **Decide whether to delegate.** Name the reason from `ORCHESTRA.md` section 1. No reason, do it in this session. House rule (`UNVERIFIED:` not measured in this pack): under about 30% saving, shape A does not pay.
2. **Classify the profile** (fast, deep, token-saver, delegate; teach and study are not built yet as modes) and read the last retro of the same kind in the work log or `.bequite/state/MISTAKE_MEMORY.md`.
3. **Estimate** in the user's limiting unit (limit points on a subscription, tokens or money on an API) and write it in the work `log.md` before the first launch. Unknown cost: one pilot job first.
4. **Write the brief** with the eight fields (`references/brief-contract.md`). Shape A: the task pack (`references/task-pack.md`). Shape B: the neutral briefing.
5. **Pick the role and the agent** (`references/routing-and-learning.md`): lean `bq-reader` or `bq-worker` before a general-purpose agent; the shipped specialists (`bq-researcher`, `bq-scout`, `bq-verifier`, `bq-judge`, `bq-red-team`) for their own jobs.
6. **Run** by the run rules: one job at a time unless the pieces are independent; at most three readers at once; never switch the model inside a job; a state file after every step; scripts before the model on every output (counts, quotes, links, injection scan).
7. **Check** with a context that did not build: `bq-verifier`, `bq-judge`, a strong-model review of the diff with `bequite-guard-pass`, or a council seat. Verdict per task: approved, approved with comments, rejected with exact fix steps. Rejected twice goes back to the planner or the owner, not to a third build.
8. **Escalate once** on a cheap signal; a second failure is the owner's decision.
9. **Retro** (`ORCHESTRA.md` section 10): estimate against actual, failure tags, one change. Report the model actually running for each phase and the cost if the harness shows it; otherwise `UNVERIFIED:`.

## Worked example (a study batch, 2026-11-22, told generically)

A team studied three university courses (28 lectures, about 31 hours) by sending each lecture's captions to a general-purpose subagent on the fast model, three at a time. Estimate: 550k to 650k tokens. Actual: 3.08M, about 110k per lecture for a 10k to 22k token transcript; the overhead of the general agent (system prompt, tool and skill listings) was re-sent on every step. Yet the weekly limit moved 0 points and the 5-hour window 5, so tokens were the wrong ruler. The retro changed three things: a lean worker with a short tool list, one pilot job before the rest, and batches. The next study that day ran a pilot at 37k per item, then batches of seven at 17k to 23k per item, about five times cheaper, with three claims per item spot-checked against the transcript. Shape E in this skill is that recipe.

## Quality gate

- Every delegated job names its reason from the three, and its brief has all eight fields.
- The estimate was written before the first launch, and the retro compares it with the actual.
- No more than three parallel readers ran, and none switched model mid-job.
- Every count in a report was re-made by a script or marked as the worker's claim.
- No builder output was accepted without its test run pasted; no agent graded its own work.
- Every web output carries a counts line, and every `INJECTION:` line was read before its content was used.
- Council and shape B prompts mention no plan of ours, and every merged point cites its ruling and reason.
- Hard gates inside delegated tasks were stopped at, and the review checked that they were.

## Boundaries

- No provider API keys handled by the agent, no driving a consumer chat app with its session cookies. Other vendors' models are reached through their own CLI on the user's sign-in, or by the user pasting.
- Third-party skills and MCP servers (delegate-skills, review-skills, deliberation) are installed only by the user after reading them; BeQuite names the install, never copies their code.
- A builder never installs a dependency the plan did not approve; no delegated job posts, signs in, buys, pushes or tags.
- Only the artifact leaves the machine for an outside seat: never secrets, env files, keys or client material.

## References

- `references/brief-contract.md`: the eight fields, cache order, lean workers and their numbers.
- `references/routing-and-learning.md`: default role per job, escalation and its cap, teach, shadow, promote, watch; recipes; the grader is graded.
- `references/task-pack.md`: the builder task file, the review block, the neutral briefing.
- `references/leads-protocol.md`: scale 2, lead sessions per track.
- `references/lanes-and-council.md`: other agents' CLIs as lanes; the council's rules and a real run.
