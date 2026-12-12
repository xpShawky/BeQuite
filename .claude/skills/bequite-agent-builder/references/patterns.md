# Design patterns (load on demand)

Seven shapes, from cheapest to most expensive. Start at the top and move down only when a card's "when it pays" is true for your job. Every figure carries its source and date; lab figures are from 2025 posts and the models have changed since, so treat them as orders of size, not prices.

## Before the cards: workflow or agent

A workflow follows code paths you wrote; an agent decides its own next step (Anthropic, building effective agents, 2024). Keep the order in code wherever the steps are known, and give the model control only where the next step depends on what it saw. Predictability falls as agency rises (CS329Z L05). A script that hands one job at a time to one agent, then checks the output, is a workflow with agent steps; it is the easiest shape to test.

**Reliability multiplies.** Every step must succeed, so the chance the whole chain succeeds is the product of the steps. Ten steps at 90% each finish about 35% of the time; raising each step towards 99.9% is what makes long tasks possible (CMU L05; the 35% is our arithmetic on the speaker's example). Fewer, more reliable hops beat more checking.

**Cost scale.** One agent with tools used about 4 times the tokens of a chat, and a multi-agent system about 15 times; in one benchmark, token use explained about 80% of the difference in performance (Anthropic, multi-agent research system, 2025-06-13). Experimental agent teams that message each other cost several times a single session (Claude Code docs, as cited in `bequite-delegation`).

## 1. One agent with tools

| | |
|---|---|
| When it pays | Almost always first. Steps depend on each other, context is shared, the job fits one window. Most coding. |
| When it does not | The reading floods the window; the work needs a check by a context that did not make it; the pieces are truly independent and time matters. |
| Measured cost | About 4x a chat (lab, 2025). In one course's cited paper a single agent beat multi-agent setups on the tasks tested (CS329Z L03, speaker's figure); a fixed multi-agent pipeline lost to one capable agent with a few tools (CMU L14). |
| Typical failure | It grades its own work and passes it. Self-critique is weaker than critique from another context (CS329A L04), and reflection without tools can make results worse (CS329Z L05). Add pattern 2 before anything else. |

## 2. A builder and an independent checker

| | |
|---|---|
| When it pays | Whenever a wrong output is costly: facts, numbers about people or companies, code that ships, anything published. The one split every source in the study agreed pays. |
| When it does not | The check can be a script (counts, links, quote match, tests): then the script is the checker and no second model is needed. |
| Measured cost | In the first run of a content desk (2026-11-22), the strong-model checker cost about 55k tokens per job against about 33k for the other lean jobs, and caught two real fact errors that every earlier step had passed. |
| Typical failure | The checker re-reads the builder's notes instead of the source, so the builder's error passes as "checked". The checker must fetch its own sources and hold a different context. A checker that misreads a source in round 1 poisons round 2: save the source text verbatim and re-check only the changed lines. |

## 3. Parallel readers

| | |
|---|---|
| When it pays | Many independent items to read or measure: sources, transcripts, lectures, pages. Reasons 2 and 3 together. |
| When it does not | The items depend on each other, or the total is under about five sources (one agent is cheaper). |
| Measured cost | A general-purpose subagent cost about 110k tokens per lecture for a 10k to 22k token transcript, because its system prompt and tool and skill listings were re-sent on every step. A lean reader with a short tool list, one pilot job (37k) and batches of seven did the same kind of item for 17k to 23k (owner's study, 2026-11-22). |
| Typical failure | Too many at once with no estimate: nine workers ran in one batch with nothing written first, and four heavy builders on one film each held 600k to 900k tokens of history. Keep to three at a time, five to seven items each, a pilot first. Readers' own counts are claims: re-make them by script. |

## 4. Orchestrator and workers

| | |
|---|---|
| When it pays | The subtasks cannot be listed in advance: a multi-file change, a search across many sources (Anthropic, building effective agents). A strong lead with balanced workers beat a single strong agent by 90.2% on the lab's internal research eval (2025-06-13, research only; it does not transfer to writing or coding by default). |
| When it does not | Shared context, many dependencies, most coding (same lab post). A fixed plan where code can hold the order (use a workflow). |
| Measured cost | About 15x a chat (lab, 2025). The lead's own context grows with every worker report; ask workers for 1,000 to 2,000 token summaries (Anthropic, context engineering). |
| Typical failure | Vague briefs: workers duplicate each other or drift. Same brief to every worker: the outputs collapse to one answer, so the team is one agent paying more (CS329Z L03). Give each worker a different role, input or context, and the eight-field brief. |

## 5. An evaluator loop

| | |
|---|---|
| When it pays | A clear, checkable target: tests pass, a page renders, a rubric of yes or no questions. The loop is: make, check against the real artifact, fix, stop. |
| When it does not | No outside signal. A loop that critiques itself with no tests or sources can drift worse. Taste work with no reference to compare against. |
| Measured cost | Every round costs a full build plus a check. Draft, critique and fuse ran at about 3 to 4 times the writer's cost in a course demo (CS329A L02, speaker's figures, benchmark tasks); treat it as an experiment for flagship pieces only. |
| Typical failure | No exit: it loops, or it relaxes a check to make the output pass (a practitioner saw validation weakened to make a test go green). Set an exit condition and a round cap before starting (Google, design patterns), two rounds by default; a tight numeric threshold such as 4.8 out of 5 caused churn in one course, so use yes or no questions. |

## 6. Lead sessions (one long session per track)

| | |
|---|---|
| When it pays | A work too wide for one context that runs for hours or days, with tracks that each need their own long reading and judgment (`bequite-delegation`, `references/leads-protocol.md`). |
| When it does not | Subagents inside one command can hold the work. Leads cost the most of any shape. |
| Measured cost | In a two-day study with five strong-model leads (2026-12-11 to 12), the short usage window filled within hours; every lead was cut and resumed from its state file without loss. A conductor that handed itself off to a fresh session at about three quarters of its context ran cheaper than one that continued. |
| Typical failure | Decisions sent as messages to many sessions drift; a stopped session still runs its queued messages on its next turn. Keep one board (newest entry first) and a state file per lead, and point resumes at the board, not at old messages. |

## 7. A standing team with a ledger

| | |
|---|---|
| When it pays | Recurring work on a schedule (a content desk, a research queue) where code should decide the order, the budget and the approvals, and roles should do the content steps. Hand the spec to `bequite-agent-team`. |
| When it does not | A one-off job. A job nobody has run by hand yet: run it once with one agent first and write the recipe from that run. |
| Measured cost | One heartbeat of six roles: 7 jobs, 634,376 tokens, 8 minutes (2026-11-21). The first real run of a five-role desk: 14 jobs, 561,443 tokens, about 40k per job (2026-11-22). The redesign to one desk agent plus the checker as default cut the hops for most stories. |
| Typical failure | Roles that do not earn their cost: test every role against "one session doing the job" and merge the ones with no reason. A pipeline that checks "true" everywhere and "useful" nowhere. Roles that read the same identity files and hold the same view: the value of the editor is its different context. |

## Picking

| Your job | Start with |
|---|---|
| A task the session can finish in one context | 1, with a script check |
| Anything published, shipped or about real numbers | 1 + 2 |
| More than five independent sources or items | 3, then 1 reduces from notes |
| Unknown subtasks across many files or sources | 4, after 1 failed or would flood the window |
| A target a test or rubric can confirm | 5, capped |
| Several tracks over days | 6 |
| Recurring work on a schedule | 7, after one manual run |

Record the choice and its reason in the spec (field 3). After the pilot, re-check it: a pattern that did not pay its cost in the pilot goes back up the list.
