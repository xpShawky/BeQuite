---
name: bequite-agent-builder
description: Designs an agent, a multi-agent system or a specialist "expert" agent for any purpose, before anything is built. Studies how people who do the job well work, states the job and what done means, starts from one agent and splits only for an independent check, parallel independent pieces or context isolation, writes a spec (tools, capability table, brief, checker, regression set, memory, budget, stop conditions, failure modes), sets the checks before the builder, runs a pilot with a cost reading, then hands the spec to the standing-team skill or writes it as a subagent file. Use when the user says "build me an agent", "design a multi-agent system", "an expert agent for X", "a research desk", "a content team", "should this be one agent or several", "my agents cost too much", "the agent forgets its rules", "my agent keeps getting it wrong", or "make a specialist for this job". Not for running an existing team (bequite-agent-team) or a single delegated job (bequite-delegation).
last_verified: 2026-12-12
sources:
  - https://www.anthropic.com/engineering/building-effective-agents  # simplest solution first; workflows vs agents; orchestrator-workers (read by the study 2026-11-22; page dated 2024-12-19)
  - https://www.anthropic.com/engineering/multi-agent-research-system  # about 4x chat tokens for one agent, about 15x for multi-agent; vague briefs duplicated work (read by the study 2026-11-22; page dated 2025-06-13)
  - https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents  # smallest high-signal context; notes outside the window; compaction (read by the study 2026-11-22)
  - https://www.anthropic.com/engineering/writing-tools-for-agents  # tools as a contract; consolidate; actionable errors (read by the study 2026-11-22)
  - https://www.anthropic.com/engineering/demystifying-evals-for-ai-agents  # 20 to 50 tasks from real failures; code, model and human graders (read by the study 2026-11-26)
  - https://www.anthropic.com/research/prompt-injection-defenses  # no browser agent is immune; attack success 8.0% to 1.4% (read by the study 2026-11-22)
  - https://www.anthropic.com/research/components-of-agent-memory  # memory layers; an incorrect note is carried into every session (read by the study 2026-11-26)
  - https://docs.cloud.google.com/architecture/choose-design-pattern-agentic-ai-system  # start with a single agent; exit conditions; human checkpoints (read by the study 2026-11-22)
  - https://developers.openai.com/api/docs/guides/agent-builder-safety  # untrusted input kept out of instructions; fixed schemas between steps (read by the study 2026-11-22)
  - https://code.claude.com/docs/en/sub-agents  # subagent frontmatter: tools, model, skills preloaded in full (read by the study 2026-11-26)
  - https://hamel.dev/blog/posts/evals/  # look at the data; align the judge with a person (read by the study 2026-11-26)
  - .claude/bequite/docs/architecture/ORCHESTRA.md  # the pack's doctrine this skill designs within (read 2026-12-12)
  - .claude/skills/bequite-delegation/references/routing-and-learning.md  # step down by teaching; the grader is graded (read 2026-12-12)
---

# bequite-agent-builder

An agent is a job, a set of tools, a brief and a check. Most failed agents in the owner's study did not fail on the model: they failed on a vague job, a missing check, an unread rule or a cost nobody estimated. This skill designs the agent on paper first, tests the paper, and only then builds. The doctrine it designs within is `.claude/bequite/docs/architecture/ORCHESTRA.md` (cast, order, scales, budgets, retro); this skill does not repeat it. Roles, never model names: strong, balanced, fast (`.claude/bequite/docs/reference/MODEL_ROLES.md`).

## When to use

- A new agent, subagent, team or "expert" for any job: research, writing, review, support triage, data extraction, monitoring.
- An existing agent that costs too much, forgets its rules, loops, or passes its checks and is still useless.
- `/bq-agent`, and before `/bq-agent team` builds a standing team for a purpose it has not run before.

Not for: running a team that exists (`bequite-agent-team`), briefing one delegated job (`bequite-delegation`), or a one-off task the session can just do.

## Procedure

1. **Learn the domain first.** Before designing an agent for a job, find out how people who do that job well work now: what they check, in what order, what goes wrong, what tools they trust. Use `bequite-researcher` with the study method (`.claude/skills/bequite-researcher/references/study-method.md`) and write a short "how experts do this" note in the work's `research.md`. An agent built from a task description alone encodes the builder's guess (`references/expert-agent.md`).
2. **State the job and what done means.** One sentence for the job. One line: "after this runs, <who> can <do or decide what>". A testable stop condition. A job with no reader and no "can now do" is not ready to design (`references/failure-modes.md`, case 2).
3. **One agent first.** Sketch the job as one agent with tools. Split only for one of three reasons: an independent check, parallel independent pieces, or context isolation (`ORCHESTRA.md` section 1). Multiply the step reliabilities before adding a hop: ten steps at 90% each finish about 35% of the time. Pick the pattern from `references/patterns.md`; write the reason for every extra agent.
4. **Write the spec.** Every field in `references/design-method.md`: job, inputs and outputs, tools and the capability table, the brief, the independent check, the regression set, memory, budget and stop conditions, known failure modes. The non-negotiable lines go at the top of every role (`references/memory-and-context.md`).
5. **Set the checks before the builder.** Write the pass bar before any result exists. Build the regression set from real failures (5 to start, 20 to 50 over time), plant errors to test the checker, plant one attack and one harmless look-alike for the injection drill (`references/evals-and-reliability.md`, `references/safety.md`).
6. **Pilot with a cost reading.** Write the estimate in the user's limiting unit, run one job, read the actual cost and the output, compare. The owner reads the first real output before a second one is made. Then run the regression set once.
7. **Hand it off.** A standing team: give the spec to `bequite-agent-team` (`/bq-agent team`). One reusable role: write it as a subagent file in the shape of `agents/bq-worker.md` (name, a description that says when to use it, the short tool list, a model role, the non-negotiable lines first, the reply shape). A one-time job: brief it through `bequite-delegation`.
8. **Watch and keep the lesson.** Pass rate per task type, the regression set rerun after every prompt or recipe change, a retro after the first runs (`ORCHESTRA.md` section 10). Nothing counts as learned until a file the agent loads changed, or the idea was rejected with a reason.

## Decision index

| Decision | Open |
|---|---|
| One agent or several; which pattern; what it costs | `references/patterns.md` |
| What the spec must contain; a filled example | `references/design-method.md` |
| Which tools each agent may hold | `references/safety.md`, "The capability table" |
| How to know it works; when a cheaper model may take over | `references/evals-and-reliability.md` |
| Why it forgets rules; what goes in memory; prompt order | `references/memory-and-context.md` |
| What makes an "expert" agent more than a persona | `references/expert-agent.md` |
| What went wrong before, and the decision that prevents it | `references/failure-modes.md` |
| How to study an unfamiliar job before designing | `.claude/skills/bequite-researcher/references/study-method.md` |
| Briefs, lean workers, routing up and down | `bequite-delegation` |
| Budgets, hard stops, the retro | `ORCHESTRA.md` sections 7 and 10 |

## Worked example (a content desk, 2026-11-22 to 23, told generically)

The first design was a line of five roles: triage, scout, writer, editor, packager, plus two morning readers. All were lean workers with short tool lists. First real run: 14 jobs, 561,443 tokens, about 40k per job (the strong editor about 55k per job, the rest about 33k). What held: the editor, a fresh context on the strong model that opened the sources itself, caught two real fact errors (a funding total that included shares sold by existing holders; a "4.5x fewer tokens" claim that compared different settings). A planted attack in the inbox was dropped and flagged, with four scanner hits.

What failed: the "4.5x" angle came from a search-result title nobody opened; it rode through triage, brief and draft, and cost two strong-model rounds. The next day the owner withdrew a second piece that had passed every fact check and his own approval: it was true and helped no reader (about 560k tokens spent). The pipeline checked "true" at every step and "useful" at none.

The redesign: the default lane became one desk agent (research, brief and draft in one job) plus the independent editor; the five-role line stays on call for research wider than five sources. Every brief starts with a "reader gets" line, and a script refuses a brief without it before any draft is written. Every number in an angle carries `ANGLE CHECK:` with the source wording, or `ANGLE UNSUPPORTED:`. Lesson: the split that paid was the checker; the other hops added cost and a place for an unchecked claim to travel.

## Quality gate

- The spec names the job in one sentence, the reader and what they can do after, and a testable stop condition.
- Every agent beyond the first names one of the three reasons; the end-to-end reliability (the product of the steps) is written next to the design.
- No agent in the capability table holds private data, untrusted content and a way to send data out at once.
- The pass bar and the regression set were written before the first result; the regression set holds real failures, not invented ones.
- The checker was tested with planted errors and its catch rate is recorded; it does not grade work its own context made.
- The pilot's estimate and actual cost sit side by side in the work log, and the owner read the first output before a second was made.
- Every non-negotiable line sits at the top of every role file and brief.
- Every "verified" line in memory names its check; every recipe was written from a run that passed.

## Boundaries

- No agent this skill designs posts, messages, signs in, buys or uploads; a person does any irreversible step.
- No secrets in any agent's reach; credentials stay outside every folder an agent reads.
- Any new skill, plugin, connector or MCP server the design needs is the owner's yes, after they read it.
- Model roles only; the design never switches the user's model. Lab and course numbers keep their source and date.

## References (load on demand)

- `references/design-method.md`: the spec fields, with a filled example for a research desk.
- `references/patterns.md`: seven design patterns as cards, with cost and typical failure.
- `references/evals-and-reliability.md`: checkers, reliability per task type, regression sets, promotion.
- `references/memory-and-context.md`: compaction, prompt order, memory lines, the wiring test.
- `references/safety.md`: capability separation, the injection drill, irreversible steps, learned skills.
- `references/expert-agent.md`: what makes a specialist; recipes from runs; the filter table.
- `references/failure-modes.md`: ten recorded mistakes as general cases, each with its fix.
