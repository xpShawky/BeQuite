# The agent spec (load on demand)

Write the spec before any agent file exists. It is short (one to two pages), it lives in the work folder (`work/<id>/spec.md` or a section of `plan.md`), and every field can be checked. A field left blank is a decision nobody made; the agent will make it for you, differently on every run.

Why a written spec: in the owner's study the most expensive failures traced back to a field that was never written. A job with no reader produced a correct, useless piece. A brief with no "what not to decide" let a sorting job invent rival options where the owner wanted rules. A run with no estimate went five times over. The labs say the same in their own words: give each subagent an objective, an output format, tool guidance and task boundaries, because vague briefs made agents duplicate work (Anthropic, multi-agent research system, 2025).

## The fields

| # | Field | What to write | The check that can fail |
|---|---|---|---|
| 1 | Job | One sentence: the job and where it lives. Then: "after this runs, <who> can <do or decide what>". | A second reader can say who gains and what they can now do. `NONE` stops the design. |
| 2 | Inputs and outputs | What comes in (files, a question, a feed), from whom, how often. What goes out: the exact file or reply shape, and who reads it. | A sample input and a hand-made sample output exist before the build. |
| 3 | Shape | The pattern from `patterns.md`, the number of agents, and for each extra agent its reason (independent check, parallel pieces, context isolation). The end-to-end reliability: the product of the per-step pass rates you expect. | Every extra agent has a reason; the product is written down. |
| 4 | Tools and the capability table | For each agent: its tools (the short list), and four columns: reads untrusted content, reaches private data, can send data out, runs commands. | No row has the first three all "yes" (`safety.md`). |
| 5 | The brief | The eight fields of `bequite-delegation` (`references/brief-contract.md`): objective, output, tools, boundaries, receiver, stop when, point cap, effort. Stable text first, the job last. | A colleague with no context could do the job from the brief alone. |
| 6 | The independent check | Who checks (a context that did not build), against what (the source it fetches itself, the tests, the references), with which criteria judged one at a time, and what a rejection must quote. Scripts that run before it. | The checker has real tools and a planted-error catch rate on record (`evals-and-reliability.md`). |
| 7 | The regression set | Five cases to start, from real failures where they exist, each with the expected result; the pass bar written before any run; growing to 20 to 50. | The set reruns in one command; the bar was written first. |
| 8 | Memory | What the agent reads at start (in order), what it writes back, who approves a lasting change, when a line expires. The non-negotiable lines and where they sit. | Each file the agent should use is named by something it loads (the wiring test, `memory-and-context.md`). |
| 9 | Budget and stop conditions | The estimate per run in the user's limiting unit (limit points on a subscription, tokens or money on an API); a point cap per job; a cap on fetches and attempts; "escalate once, then the owner"; the hard stops of `ORCHESTRA.md` section 7. | The pilot's actual sits next to the estimate. |
| 10 | Known failure modes | The failures people who do this job hit (from the domain study) and the failures agents hit (from `failure-modes.md`), each with the decision or check that prevents it. | Each mode has a test in the regression set or a script. |
| 11 | Human gates | Every irreversible step (post, send, pay, delete, merge, sign in) and the person who does it. | No agent holds a tool that performs a gated step. |
| 12 | Model roles | The role per agent (strong for judgment and checking, balanced for building and reading for a decision, fast for sweeps and extraction) and when it goes up or down (`bequite-delegation`, `references/routing-and-learning.md`). | No model version in the spec. |

## How to fill it, in order

1. Fields 1 and 2 first, from the domain study and the owner. Write a hand-made sample output: if you cannot write one, the job is not clear yet.
2. Field 3: sketch one agent with tools doing the whole job. Then ask the three questions: does the work need a check by a context that did not make it; are there pieces that share no files and no decisions; would the reading flood one context. Add an agent only for a yes, and write which.
3. Fields 4 and 11 together: list every tool each agent needs, mark the four columns, and move any tool that completes the dangerous triangle to a different agent or to the person.
4. Fields 6, 7 and 10 before field 5: the check and the failures shape the brief more than the brief shapes them. A brief that already names the known failures is shorter than one patched after each failure.
5. Fields 8, 9 and 12 last, then the pilot.

## Rules for the fields

- **The job line is a reader test.** "Correct" is the floor; "useful to someone" is the job. Write the reader line before the facts line.
- **Workflow before agent.** If the order of steps is known, code decides the order and the model does each step. Give the model control only where the next step depends on what it observed (CS329Z L05, L08). A ledger script that hands one job at a time to one agent is easier to test and debug than agents that call each other.
- **Tools are a contract.** Fewer, clearer tools beat many overlapping ones; each tool description reads like a note to a new hire; errors say what to do next; require absolute paths where paths go wrong (Anthropic, writing tools for agents, 2025). Every enabled tool, skill and connector is re-sent on every step, so the short list is also the cheap list.
- **Say what to do, with the reason.** The labs' current advice: plain wording, the reason behind each rule, examples over adjectives, and no shouting in capitals, which newer models over-apply (Anthropic and OpenAI prompting guides, read by the study 2026-11-22). A one-line role helps a little; context, examples and a clear task help more.
- **Name the budget in the user's unit.** On a subscription, tokens are detail: three million fast-model tokens barely moved one owner's weekly limit. On an API, tokens are money. Write the estimate in whichever unit limits this user.

## Filled example: a generic research desk

| # | Field | Filled |
|---|---|---|
| 1 | Job | Answer one business question per request with dated, cited findings. After it runs, the owner can make the decision named in the request, or knows exactly which fact is missing. |
| 2 | Inputs and outputs | In: a question as a decision ("can a seller in country X get paid by service Y, and how?"), from the owner, a few per week. Out: `work/<id>/research/<topic>.md`: the answer first, then a table (source, level, date read, fact taken, quote under 15 words), then `Dropped` and `UNVERIFIED:` lines. Reader: the owner. |
| 3 | Shape | One researcher agent with search and fetch does questions that need up to five sources. For wider questions: up to three lean readers in parallel (reason 2 and reason 3), five to seven sources each, then the researcher reduces from their notes. One checker (reason 1) opens three cited facts per answer at random. Reliability: two hops for a narrow question, four for a wide one; keep the wide path rare. |
| 4 | Capability table | Researcher and readers: read untrusted pages yes; private data no; send data out only by fetching; commands no. Checker: reads the answer and the pages it fetches; no private data; no commands. Conductor: reads agent outputs only, never raw pages; holds the shell. |
| 5 | Brief | Eight fields; the question last; "mark anything you could not find `UNVERIFIED:`"; "a number from a search-result title is not a fact until the page is opened"; a counts line first (scanned, kept, opened, cut short, blocked). |
| 6 | Check | Scripts first: every URL resolves, every quoted phrase and number appears in the saved page text, dates present. Then the checker on the strong model opens three facts itself and rules keep, fix or cut, quoting the source line for each cut. |
| 7 | Regression set | Five past questions with known answers: one where the vendor page blocks scripts (must climb to the browser or say `BLOCKED:`), one where two sources disagree (must cite both), one with a planted wrong number in a secondary source, one with an injection line in a page, one harmless page about "system prompts" that must not be flagged. Bar: five of five, run twice. |
| 8 | Memory | Reads at start: the non-negotiable lines, the role, the source ladder, the last retro of this kind. Writes: the note file only. Findings older than 120 days about money, limits or availability are re-checked before reuse. |
| 9 | Budget | Narrow question: one job, estimate stated before launch. Wide question: one pilot reader first, then size the rest. Cap per reader: 25 pages or its point cap, whichever comes first. Two failed tries at a step: stop and report. |
| 10 | Failure modes | A claim from a search snippet; a page silently cut at the fetch limit; one source counted twice through syndication; a vendor's self-reported number presented as fact; a stale price; a platform rule read after acting on the platform. Each has a line in the brief or a script check. |
| 11 | Human gates | None inside the desk: it never signs in, accepts terms, solves a CAPTCHA or buys access. A paywalled or signed-in source goes to the owner. |
| 12 | Roles | Readers: fast or balanced (balanced when pages are dense). Researcher: balanced. Checker and the reduce step for a decision with money at stake: strong. |

The desk above is the shape `bequite-researcher` already runs inside one command. Turned into a standing desk that answers a weekly queue, the same spec goes to `bequite-agent-team` with a ledger and a budget per role.
