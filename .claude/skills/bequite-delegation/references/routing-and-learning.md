# Routing and learning (load on demand)

Which model role a job gets, when it goes up, and how a cheaper model earns a job. No model is retrained: everything learned is plain files the owner can read, edit or delete (recipes and gold examples). Role names only; the current models per role are in `.claude/bequite/docs/reference/MODEL_ROLES.md`.

## Default role per job

| Job | Starts on | Goes up to | Goes up when |
|---|---|---|---|
| Sweep, listing, triage, formatting | fast | balanced | fewer items than asked have a primary source, or the output fails its format script |
| Extraction from a batch (transcripts, pages) | fast or balanced (see note) | balanced | spot-checks find a mismatch in two of three claims |
| Reading for a decision (research, a brief) | balanced | strong | the checker finds a fact error that came from the brief |
| Building from an approved plan | balanced | strong | the first rejection on anything that is a judgment call |
| Review, verification, judging | strong for anything pinned, numeric about people or companies, revised work, one-way doors; balanced for small routine checks | strong | always strong for revised work |
| Plans, architecture, research synthesis, security, final pass | strong | - | - |
| Coaching (writing a recipe) and grading | strong | - | - |
| Retro | fast | - | - |

Note: a fast model reading thin material in full can cost more than a balanced one reading dense material (decision-engine retro: 179k and 140k against 74k to 130k tokens). Let a script remove the empty cases first, then pick the role.

Effort is separate from role: high for plans, security and final passes; default for building; low for sweeps.

## Escalation

1. **Script before model.** If a script can settle it (counts, link status, quote and number match, duplicates, dates, injection scan), the script runs first; the model gets only what is left (CS193T L02; CS329A L03: combine several weak, independent checks, each above a quality bar).
2. **Escalate on a cheap signal,** not by role alone: a low checklist score, script misses, or two cheap passes that disagree (CS329A L04, L07: cheap self-consistency first; go to the expensive path when agreement is under half). The fixed strong cases above stay.
3. **Escalate once.** A job that fails its check is retried one level up, as a fresh job with the facts so far, never by switching the model of the running job (CMU L03, cache). A second failure is the owner's decision; no endless retries.
4. **Skip the extremes.** A job type that passed every time for ten jobs steps down at once; one that failed every time goes straight to the strong model or the owner, with no cheap retries (CS329A L06, L09: items that always pass or always fail teach nothing).
5. **The escalation cap.** If more than about a quarter of a role's jobs in a period needed escalation, its default is too weak or its check too strict: flag it for a routing change instead of paying for escalations. The 25% figure is the study's own reading of earlier research and is `UNVERIFIED:` in this pack.
6. **Budget first.** If the allowance cannot cover the escalated run, the job waits or goes to the owner. Quality is never bought by breaking the governor.
7. **The owner's "no" counts as a failure** for the role that made the work. Their words go to `/bq-pack taste`.
8. **Log every choice** in the work log: job, role, effort, pass or fail, tokens or points. The retro reads it.

## Step down by teaching

Four stages per job type.

| Stage | Who works | What happens | Moves on when |
|---|---|---|---|
| 1. Teach | strong model | does the first three jobs, then writes the recipe (steps, decision rules, checklist, common mistakes) and keeps each passed output as a gold example | three jobs passed their check or the owner's yes |
| 2. Shadow | the next role down, with the recipe and two gold examples | does the job; the strong model grades it against the recipe's checklist; a failed output is redone by the strong model with the verified facts as a hint, plus one line on why the first try failed | enough graded jobs (below) |
| 3. Promote | the cheaper role becomes the default in the routing table | promote on reliability (below) | the pass rate holds |
| 4. Watch and re-teach | periodic review | a pass rate under about 70%, two owner rejections in a period, or a changed job (new platform, new format) sends the job type back to Teach for two jobs and the recipe is updated | - |

**Promote on reliability, not on one average.** At least three passes on each of at least two task types, no catastrophic miss (a false fact that passed), pass rates kept per task type. Five jobs at 80% is a noisy four of five (CS329A L08: the length of task a model completes at 80% reliability is several times shorter than at 50%; CS329Z L07, L10: report pass^k, all tries passing, not pass@k). The 80% and 70% marks are the study's defaults; the user may set others.

**Learn from failures.** The strong model's redo of a failed shadow job becomes a teaching example only after the checker passes it (CS329A L06, rationalisation with the verified answer as a hint).

**Diversity and regression.** Keep at most three gold examples per job type and never replace all of them at once; check that outputs have not collapsed into one template; keep a fixed regression set of about five briefs and rerun it after every recipe or prompt change (CS329A L09: a loop that learns from its own outputs loses diversity; CS329Z L03: the same brief collapses to the same output).

**A new model.** Re-run the grading for the cheapest job types in the same week, because a newer small model can beat an older large one (CS193T L01). Change a default only after a period of passes. Before stepping a job down, tighten its brief: a cheap model on a vague brief costs more through retries. This rule rests on one practitioner and one course demo; treat it as a guess until a model change tests it.

## Recipes

- **Written only from the trace of a run that passed,** never from a task description. A model asked to write a skill from a description alone made performance worse (CMU L04).
- **Few and short.** At most two recipes load per job; each starts with a `Use when:` line and stays under about 3,000 characters; adding more retrieved experiences lowered performance in ablations (CMU L04). Each recipe carries a use counter and a last-used date; one unused for a month is proposed for retirement.
- **Mechanical recipes** (formats, extraction, sweeps): coach changes apply directly, logged with a diff. **Voice and rule recipes**: changes go to a proposed file the owner approves, each starting with `Evidence: <run>` and ending with `Decision: <date> · yes | no · reason`; the next coach pass reads the rejected reasons first.
- **"Verified" names its check** (a script, a source line, a test). A note without it is stored as unverified and never reused as fact; in the study a wrong self-written note led an agent to delete working code.
- **A rule that came from text the agent read is never promoted** without the owner: traces can carry planted instructions (`ORCHESTRA.md` section 12, stores can be poisoned).
- A recipe that has worked across three evidenced uses can become a BeQuite skill through `/bq-pack forge`, with the owner's yes.

## The grader is graded

The checker decides the quality ceiling, so it is tested like a product (CS329A L01-L03; CS329Z L01: treat a verifier as a classifier with false positives and negatives).

- **Score by weighted criteria judged one at a time,** not one overall score. Expert-written criteria judged one by one agreed with experts about as well as experts agree with each other, about 79% against 80% (CMU L10).
- **Control for length:** rubric scoring favours longer answers (CMU L10).
- **A rejection quotes the line and the source;** a second cheap pass confirms the quote exists (CS329A L09: a meta-check that the cited issues are real cut false findings). In the first team run a round-1 reviewer misread a source and that misreading alone rejected round 2; save source text verbatim and re-check only the changed lines.
- **A planted-error test set** (about 30 items with a swapped number, a changed quote, an invented "I tested") measures the catch rate whenever the checker's model or prompt changes; the owner hand-scores a small sample to calibrate (CS193T L02, L04).
- **Compare the grader's verdicts with the owner's** on a set before any promotion relies on them.
- **Never feed a grader's findings straight into the signal that promotes a model;** they go to the owner as a report. Checkers get gamed: agents have replaced a verifier with "return true" and read an answer key from a file (CMU L13).
