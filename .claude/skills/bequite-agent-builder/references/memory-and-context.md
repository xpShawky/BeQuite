# Memory and context (load on demand)

An agent sees only what is in its window at that moment. Context is the smallest set of high-signal tokens the job needs (Anthropic, effective context engineering, 2025); everything else either costs money on every step or pushes the important line out of attention. This file covers what goes in, in what order, what survives a compaction, and how to tell whether stored knowledge is ever used.

## Compaction drops rules

Two lectures of one course tell the same story: an agent was told "confirm before deleting"; its context was compacted; the summary lost the rule; it deleted mail (CS329Z L09, L10). A compaction that scored well on benchmarks still repeated work and dropped user instructions in real use (CMU L03, L14). Summaries are lossy, and a summary of a summary drifts further.

Design rules:

1. **The non-negotiable lines sit at the top of every role file and every brief,** never only in a long instruction file or a conversation. A file reloaded from disk survives; a sentence typed early in a session may not.
2. **Know what your harness reloads.** In Claude Code (docs read by the study, 2026-11-26): after compaction, the system prompt, the project-root `CLAUDE.md`, unscoped rules, auto memory and skill descriptions are re-injected from disk; each invoked skill keeps its first 5,000 tokens within a shared 25,000-token budget; path-scoped rules, nested `CLAUDE.md` files and earlier hook context are summarized away. So a must-survive rule never lives in a path-scoped rule. Re-check this list when the harness changes.
3. **A state file after every step:** task, step done, step next, files written, open decisions, the non-negotiable lines, points spent. After a compaction the agent re-reads it first. After a second compaction, start a fresh session from it: a new window that re-reads its notes can beat a compacted one (Anthropic; CMU L03).
4. **Context is advice; hooks are enforcement.** The Claude Code docs say `CLAUDE.md` is treated as context, not enforced configuration. A rule that must hold (never post, never read secrets, never finish before the check passes) belongs in a hook or a permission rule, with the prompt line as the explanation.

## Order: stable text first

- Build every prompt so the start is byte-identical across runs: the non-negotiable lines, the role, the recipe and at most two gold examples, the long material, then the job-specific fields and the question last.
- Cached input costs about a tenth of uncached; a 90 to 95% hit rate is normal for a well-built agent; anything that changes (the time, the ticket, the state) goes at the end (CMU L03, speaker's figures). All three labs put the question after the long material; Anthropic reports up to 30% better answers that way in its tests.
- **Never switch the model inside a job or a long session:** a different model starts a cold cache. Escalation starts a fresh job on the stronger model with the facts so far (CMU L03).
- How a subscription limit weighs cached tokens is not published; the study saw three million fast-model tokens barely move one weekly limit, which fits a heavy discount but does not measure it.

## Keep the window small

- **Long context rots.** Performance is highest when the relevant text sits at the start or end and falls in the middle (Liu et al., 2023). In a vector-database vendor's own study of 18 models, a focused prompt of about 300 tokens beat a full prompt of about 113k on a memory benchmark, and each added distractor lowered scores (Chroma, 2025-07-14; vendor's own data).
- **Subagents for clean context:** each explores in its own window and returns a condensed summary of about 1,000 to 2,000 tokens (Anthropic). They do not reduce total tokens; they protect the main thread (a practitioner's measured demo showed about 1% quality difference and more tokens in total).
- **Load only the tools and skills the job needs.** Every enabled tool, skill and connector is re-sent on every step, used or not (CS193T L01). In one run, connected servers' instructions reached even lean workers; check your harness before promising a subagent can turn them off.
- **Save big outputs to files and leave a pointer.** Masking old tool output did about as well as summarizing it in one paper a practitioner cited (lecture by a university researcher; single source).

## What goes in memory

| Layer | What | Rule |
|---|---|---|
| Raw record | logs, transcripts, fetched pages | kept as written; a bad summary can only be repaired from the raw record (CS329Z L04) |
| Derived lessons | one line each: date, lesson, evidence, approved by, re-check by | points to the raw record; written only from a run with an outcome signal |
| Procedures | recipes and skills | written from a run that passed (`expert-agent.md`); loaded on demand |
| Injected context | what loads every session | small: an index, not the library (Anthropic, components of agent memory, 2026-11-06: injected context "has to stay relatively small") |

- **A memory line that says "verified" names its check:** a script, a source line, a test. Without it, the line is stored as unverified and never reused as fact. A practitioner showed an agent that trusted its own wrong note and deleted working code, file after file.
- **Lines expire.** A price, a limit, a model name or a "latest" claim older than about 30 days is re-opened at its source before use. An incorrect note can be carried into every session (Anthropic, components of agent memory).
- **Agent-written memory goes through approval;** anything that came from outside content is a claim with a source until the owner approves it (`safety.md`, stores can be poisoned).
- **Plain files before a memory service.** Keyword or file search is competitive with vector setups for a project's scale, and the published comparisons between memory products are self-reported and not comparable (study of memory systems, 2026-11-26). Add embeddings only when a recall test on your own data fails.
- **Rewrite by small additions, not whole files:** repeated full rewrites erode detail (ACE, arXiv 2510.04618, abstract and part of the paper).

## Knowledge that nothing loads is dead weight

The owner audited his own agent workspace (reported 2026-12-12): 157 knowledge files written by agents and sessions.

| Measure | Files | Share |
|---|---|---|
| Named by something an agent loads | 49 | 31% |
| Reachable only by browsing a folder | 12 | 8% |
| Not wired to anything | 96 | 61% |
| Never opened by any session after it was written | 65 | 41% |
| Neither named nor opened (dead weight) | 56 | 36% |

Study notes were written, summarized into lesson files, and then never opened again unless a person asked. Writing knowledge down did not make it used.

### The wiring test

For every file the agent is meant to use:

1. **Named?** Start from what the agent loads at start (its role file, the skill it invokes, `CLAUDE.md`). Follow file names only. Does the chain reach this file, and at the step where the decision is made? A folder name is weaker than a file name; "load on demand" with no step that demands it is not wired.
2. **Opened?** Search the session logs for reads of the file after it was written, by a session other than its writer.
3. **Used?** Did an output change because of it? The cheapest proof is a field the agent must fill from that file (a named style, a source id, a rule number) and a check that the field is filled.

A file that fails all three is merged into a file that passes, or deleted with the owner's yes. Run the test when the knowledge set grows, and in `/bq-pack skills` for skills (reach in practice).
