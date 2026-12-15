# The expert agent (load on demand)

People ask for "an expert agent for X": a contract reviewer, a tax-season organizer, a code-security reviewer, a video-script doctor. The common first draft is a persona paragraph: "You are a world-class X with 20 years of experience". That is the weakest lever available.

## A persona is not expertise

- Anthropic's prompting guide says a one-sentence role in the system prompt still makes a difference, and Gemini's guide puts role and constraints at the start; no lab says an elaborate persona is the key. The larger levers named are clear instructions, context, examples and a clear task (labs' prompting pages, read by the study 2026-11-22). Our reading, not the labs': role is minor next to context and examples.
- A persona tells the model what to sound like. It does not tell it what to check, in what order, against what source, or what goes wrong in this job. Those are what a person who does the job well actually carries.

## What makes a specialist

| Part | What it is | Where it lives | Without it |
|---|---|---|---|
| Studied knowledge with sources | how people who do the job well work now: their order of work, what they check, the numbers they trust, each with a source and a date | `references/` of the skill, read at the step that needs it | the agent's guess, which is the average of its training |
| Decision rules | "if the clause sets no cap on liability, flag it as high"; "a vendor's own benchmark is doubtful until reproduced" | the procedure, each rule with its reason | the agent decides case by case, differently each run |
| Checks | the floors and the tests a good practitioner applies before calling it done; scripts for anything countable | a checklist file and `scripts/` | "looks fine to me" |
| A regression set | five to 50 real cases with expected results, including the known traps | the eval folder, rerun on every change | no one knows whether a change helped |
| Known failure modes | the mistakes people in the job make, and the ones agents make on it | the spec, field 10 | the same failure repeats |
| A worked example | one real run with real values and its date | the skill body | the agent pattern-matches on the description only |

So the expert is mostly files and checks, not a voice. A one-line role is fine at the top.

## Where the knowledge comes from

1. **Study the job first** (`.claude/skills/bequite-researcher/references/study-method.md`): who does it well this year, how they think, what they check, what goes wrong. Write the "how experts do this" note before the design.
2. **Weight the sources.** Official lab or standards body and researchers, then practitioners, then sellers. A practice counts as real only when two independent non-seller sources agree, or an official source states it (owner's practitioner study, 2026-11-22). Tag every source official, researcher, practitioner or seller, and note sponsor segments: in that study three of 22 videos were sellers and four had sponsor segments.
3. **Vendor material teaches its product.** A course made by a company that sells a tool is useful for method and doubtful for numbers: a number from the vendor's own data stays DOUBTFUL until tested on your own cases.
4. **Run the filter.** Every idea from the study gets one verdict in a table:

| Verdict | Means | What happens |
|---|---|---|
| NEW | fits this agent and is not covered | becomes a rule, a check or a case, with its source |
| ALREADY | covered; name the file | nothing, or a sharper line in that file |
| NOT FOR US | true but outside this job or scale | one line saying why |
| DOUBTFUL | vendor-only, one run, unsourced, or contradicts a better source | not used; kept with "how we would test it" |

In one course batch, 54 ideas became 10 proposed changes; most of the rest was ALREADY, and the remainder were vendor numbers marked DOUBTFUL (DeepLearning.AI study, 2026-11-24). A filter that returns mostly ALREADY is a good sign: the design already holds the solid practice.

## Recipes come from runs that passed

- **A skill written from a task description alone made performance worse** in the CMU agents course's report (L04, speaker's account of a study). A skill written from the trace of a run that passed carries what actually worked: the order, the traps hit, the fix.
- **The teaching order:** the strong model does the first few jobs; each output that passes its independent check is kept as a gold example; then the strong model writes the recipe (steps, decision rules, checklist, common mistakes) from those traces. A cheaper model takes over only by the promotion rules in `evals-and-reliability.md`.
- **Few and short.** At most two recipes load per job, each under about 3,000 characters with a `Use when:` first line; adding more retrieved experiences lowered performance in ablations, and irrelevant skills hurt (CMU L04). Each recipe carries a use counter and a last-used date; one unused for a month is proposed for retirement.
- **Every rule earns its place.** A rule is added only with the failure it fixes (date and case). Rules that caught nothing in the last 20 jobs are listed for removal; a role file that only grows turns brittle ("prompt debt", DeepLearning.AI context engineering course).
- **Decisions keep their reason.** A proposed recipe change starts with `Evidence: <run>` and ends with `Decision: <date> · yes | no · reason`; the next pass reads rejected reasons first, so the coach learns what the owner refuses.

## Packaging the specialist

- **As a skill:** the description says what it does and when to use it, in the words a user types; only the name and description are always loaded, the body loads on use, and reference files load when the body points to them. In Claude Code, the description and its "when to use" text are cut at 1,536 characters, so the trigger words go first (Claude Code skills docs, read by the study 2026-11-26). The pack's own rubric is `bequite-skill-auditor`.
- **As a subagent:** a file with a name, a description, the short tool list and a model role (shape: `agents/bq-worker.md`). In Claude Code a subagent's `skills` list injects the full skill content at start, so a specialist worker can begin with its rules already loaded, with no retrieval step (sub-agents docs, read by the study 2026-11-26). Subagents do not inherit the parent's skills or auto memory unless named.
- **Graduation:** a recipe that has worked across three evidenced uses can become a pack skill through `/bq-pack forge`, with the owner's yes.

## A specialist card (template)

```
Job: <one sentence>; reader: <who>; after it runs they can <do what>.
Studied: <3 to 7 sources, each tagged official | researcher | practitioner | seller, with date>
Order of work: <the expert's steps, numbered>
Decision rules: <rule · reason · source>
Checks: <floor or test · script or person>
Known traps: <failure · the decision that prevents it>
Regression set: <path> (<n> cases, bar written <date>)
Role: one line. Model role: <strong | balanced | fast>. Tools: <short list>.
```
