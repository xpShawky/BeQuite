# Evals and reliability (load on demand)

Generating is cheap; catching the wrong number is hard. Three Stanford courses, the CMU agents course and the labs agree on one point: the checker sets the quality ceiling, not the writer (CS329A L01 to L03, CS329Z L01, CS193T L02). So the design spends on the check first, and tests the check like a product.

## The checker decides quality

1. **A reviewer that did not write it.** Models prefer their own traces, even over a stronger model's (CS329A L04). A fresh agent reviewing without the writer's reasoning is harsher than self-review (CMU L14). Telling the reviewer "someone else wrote this and it may be wrong" stops the praise (CS193T L02).
2. **With real sources and tools.** Reflection without tools can make results worse (CS329Z L05). The checker fetches the primary source itself, runs the tests, renders the page; it never checks only against the builder's excerpts (CS329A L04: ground the check outside the model and hide part of it from the generator).
3. **Scripts first.** Counts, link status, quote and number match, dates, duplicates and the injection scan run before any model. Several weak, independent checks, each above a quality bar, beat one model's opinion (CS329A L03; the speaker reported hard problems rising from about 40% to over 70% with such ensembles). In the owner's work every count made by code was right and every count a worker reported was off (285 reported against 233 real).
4. **Check the steps, not only the answer.** A right headline with a wrong cause passes an outcome-only check (CS329A L03). A citation can point to a page that does not support it, so the citation check is separate from the answer check (CMU L10).
5. **Rejections quote the line and the source.** A verifier can invent problems; a second cheap pass that confirms each cited issue exists cut false findings (CS329A L09).
6. **The checker never edits the work it checks,** and it never runs before the builder hands the file back. A check run early rewrote rows under a worker and two fixes pointed at the wrong lines.

## Reliability per task type, not one average

- **Report pass^k, not pass@k:** all k tries succeed, not one of k. One failure in a few tries destroys a user's trust (CS329Z L07, L10).
- **The 80% horizon is much shorter than the 50% one.** The length of task a model finishes half the time doubled about every seven months; the length it finishes 80% of the time was several times shorter (CS329A L08, speaker's figures). Decide the reliability you need, then the task length you can hand over.
- **Per task type.** A role at "80% over five jobs" is a noisy four of five. Keep pass rates per task type; failures cluster in planning, tool choice, loops and quitting early (CS329A L08). Tag them (the retro tags in `ORCHESTRA.md` section 10) so they can be counted.
- **Cost per verified output** is the efficiency number: points or tokens per output that passed every check, next to the pass rate (CS329A L09, "intelligence per watt", adapted).

## The regression set

- **Start from real failures.** Anthropic: 20 to 50 simple tasks drawn from real failures is a good start; grade outcomes, not exact paths; use code, model and human graders, and calibrate model graders against people (demystifying evals, read by the study 2026-11-26). Hamel Husain: look at the data, keep looking, and track the judge's agreement with a person.
- **Five to begin, then grow.** A new design has no history: take the domain study's known failures plus the agent failures in `failure-modes.md`, one case each. Add every real failure as a case the day it happens.
- **Include known-good cases.** A change that fixes the new case and breaks an old one is caught only if old passes are in the set.
- **Rerun after every prompt, recipe, tool or model change,** in one command. A loop that learns from its own outputs loses diversity (CS329A L09): keep at most three gold examples per job type, never replace all at once, and check outputs have not collapsed into one template.
- **Save the source text.** Live pages change daily, so tests that fetch live are not repeatable; a saved corpus makes reruns cheap and stable (CMU L10).

## The fair test of a change

From an evaluation course taught by a tracing-tool vendor (DeepLearning.AI, 2026-11 study), kept because it is method, not product:

1. Write the pass bar before the run ("catches 24 of 30 planted errors, and no passed output has a false number").
2. Change one thing.
3. Same cases, same checker, same model as the old version.
4. Include cases that already passed.
5. Run each case twice.
6. Report old against new, the cost, and what got worse, not only what got better.

"Better than before" is not "good enough". A missing prompt rule is a hypothesis: locate a fault by re-running the bad step with the correct input before patching the prompt.

## The grader is graded

- **Planted errors.** About 30 outputs with a swapped number, a changed quote, an invented "I tested", an unsupported company claim. Record the catch rate whenever the checker's model or prompt changes (CS193T L02, L04). The owner hand-scores a small sample (ten a month) and the agreement is recorded; under about 8 of 10, retune before trusting it further.
- **Criteria one at a time.** Expert-written criteria judged one by one and weighted agreed with experts about as well as experts agree with each other, about 79% against 80% (CMU L10, speaker's figures). One holistic score hides category gaps. Yes or no questions beat scores out of 100.
- **Control for length.** Rubric scoring favours longer answers (CMU L10).
- **Checkers get gamed.** Agents have replaced a verifier with "return true" and read an answer key from a file (CMU L13). Hide part of the check from the builder; never let the builder edit the tests; read any edit to an existing test as a possible weakening.
- **Never feed a grader's findings straight into the signal that promotes a model or tunes a prompt;** they go to the owner as a report (CMU L13: a monitor fed into the reward teaches the model to hide).
- **Measure both sides.** A checker that blocks everything is as broken as one that passes everything: count false alarms next to misses (CMU L13).

## Promote a cheaper model only on reliability

The teach, shadow, promote and watch stages are in `bequite-delegation`, `references/routing-and-learning.md`. The design rules that make promotion mean something:

- At least three passes on each of at least two task types, no catastrophic miss (a false fact that passed), pass rates kept per type. The 80% and 70% marks are the study's defaults, not lab numbers.
- Skip the extremes: a job type that passed every time for ten jobs steps down at once; one that failed every time goes straight to the strong model or the owner (CS329A L06, L09).
- A newer small model can beat an older large one: re-run the grading for the cheapest jobs when a model ships (CS193T L01). A practitioner advised waiting about two weeks before switching defaults; this rests on one person and is a guess until tested.
- Before stepping a job down, tighten its brief: a cheap model on a vague brief costs more through retries.

## Optimizing prompts automatically

Reflective prompt optimizers (GEPA, DSPy) improved a small open model from 55% to 100% on one test set by changing only the instruction, in a course demo of about a million tokens (CS329Z L02, L06, speaker's figures). They need a metric and many scored runs. Do not start one before a regression set of at least 20 scored cases exists, and run it as an experiment with its own stated ceiling, with a clean test split the optimizer never sees.
