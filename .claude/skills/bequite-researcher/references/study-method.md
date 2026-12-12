# The study method: learn before you do (load on demand)

For any job this project has not done before (a new craft, a new kind of agent, an unfamiliar domain, a course or a long document set), find out how people who do it well work now, before the plan. The method was built and measured on the owner's own studies in 2026-11 (three Stanford courses, the CMU agents course, a DeepLearning.AI batch, 22 practitioner videos, the labs' own guidance) and is the same method as stage 1 of the creative loop in `bequite-human-taste`. Doctrine: `.claude/bequite/docs/architecture/ORCHESTRA.md` section 11.

## The dimension: expert practice

Add it to the research for any unfamiliar job (`dimensions.md` covers product and stack; this covers the job itself). Answer four questions, each with sources:

1. **Who does this well this year,** and how do we know (a jury, an award, measured results, peers who cite them)?
2. **How do they work:** the order of their steps, what they decide first, what tools they trust.
3. **What do they check** before calling it done: the floors, the tests, the numbers.
4. **What goes wrong:** the common failures, and the decision that prevents each.

Write the answer as a short "how experts do this" note in the work's `research.md`, before the plan. A plan built without it encodes the builder's guess.

## The steps

| # | Step | What | Why (measured) |
|---|---|---|---|
| 1 | Read the last retro of this kind | start from its "change for next time" | four of nine retros found the same miss again (no estimate written) |
| 2 | Find and triage | list candidates cheaply (titles, captions, abstracts, tables of contents) and mark each full, skim or skip, with one line why; check that a usable text exists (captions, transcript, full page) before picking | one course panel cost 16% of the course's tokens and gave the least; 4 of 26 picked videos had no captions and their slots were wasted |
| 3 | Pilot one item | run one reading job, then read its cost in the user's limiting unit and read the output | the pilot measured 37k tokens per item; without one, a course study ran five times over its estimate |
| 4 | Estimate the rest | write it in the work log before launching | the retro compares estimate with actual |
| 5 | Lean readers in batches | a reader with a short tool list (no skills, no extra connectors), five to seven items per job, at most three jobs at once | a general-purpose subagent cost about 110k tokens per lecture for a 10k to 22k token transcript; lean readers in batches of seven cost 17k to 23k per item |
| 6 | Notes with marks | each note keeps a locator for every claim (a timestamp, a page, a section) and quotes under 15 words | the spot-check needs the locator to find the raw line |
| 7 | Spot-check | three random claims per item against the raw source, by a script that cuts the source window and a second pass that judges it | one batch: 108 claims checked, 80 supported, 27 partly, 1 flagged (supported on a wider window); two real slips fixed. A first window of three lines was too narrow and was redone |
| 8 | Reduce from notes only | a stronger model writes the lessons file from the checked notes, not from the raw sources | the reduce step stays small and every claim traces to a note |
| 9 | The filter table | every idea gets one verdict (below) | 54 ideas from one course batch became 10 proposed changes |
| 10 | Land it | each NEW idea becomes a change to a file the workflow loads, or is rejected with a reason | see "Nothing is learned until" |
| 11 | Retro | estimate against actual, failure tags, one change for next time | `ORCHESTRA.md` section 10 |

## Weight the sources

- **Order:** official (the lab, the standards body, the platform's own page) and researchers, then practitioners, then sellers. A practice counts as real only when two independent non-seller sources agree, or an official source states it.
- **Tag every source** official, researcher, practitioner or seller, and note sponsor segments. In the practitioner study, three of 22 videos were sellers and four carried sponsor segments; weighting caught two sellers posing as sceptics and an arithmetic slip in an income headline.
- **Vendor material is doubtful until tested.** A course made by a company that sells a tool is useful for method; its numbers come from its own data and stay DOUBTFUL until reproduced on your cases. The same holds for a lab's post about its own product: rung 4 at best, "self-reported".
- **Speakers' figures stay speakers' figures.** A number said in a lecture is written as the speaker's claim, with the lecture and the time, unless the paper behind it was opened.
- **Fetch tools can summarise.** Some fetch tools return a small model's summary, not the page. Quotes taken through one are re-read on the page before they are published as exact.

## The filter table

| Idea | Source | Verdict | How we would check it |
|---|---|---|---|
| one line | lecture, page or video with locator | NEW · ALREADY (file) · NOT FOR US · DOUBTFUL | the test that would settle it |

- **NEW:** fits and is not covered; becomes a rule, a check, a case or a step, with its source.
- **ALREADY:** name the file that covers it. A study that returns mostly ALREADY confirms the current design.
- **NOT FOR US:** true but outside this job, scale or budget; one line why.
- **DOUBTFUL:** vendor-only, one run, unsourced, or in conflict with a better source; kept with its test, never used as fact.

Conflicts between sources are written as conflicts, with both sides and which is better supported (in one batch, "key facts first" from an unsourced talk lost to the lab's measured "question last").

## Nothing is learned until

**Nothing is learned until a file the workflow uses changed, or the idea was rejected with a reason.** Notes and lesson files that nothing loads are dead weight: in one audit, 41% of 157 knowledge files were never opened again after they were written. So the last step of a study is a list of changes (file, the line added or changed, the evidence), and each NEW idea is wired to the step where the decision is made. Rules that touch voice, money or safety go to the owner as proposals; mechanical ones apply at once.

## Cost rules

- Study and research have their own ceiling, stated before they start; they never borrow from build work.
- Captions, transcripts, registry calls and page text fetched by a script cost no model tokens: get the text by script first.
- Skip or skim what does not touch the job; a general-audience lecture is skim unless its title names the work.
- Do not run two heavy jobs at once when the user's short usage window is already past half.
- Never read a signed-in platform by script; read its rule page first, and leave signed-in reading to the person.
