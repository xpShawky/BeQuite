# Failure modes (load on demand)

Ten mistakes recorded in the owner's agent team retros (2026-11-22 to 2026-12-11), told as general cases. Each has the retro tag from `ORCHESTRA.md` section 10, what happened, what it cost, and the decision made before the work that prevents it. A design review walks this list against the spec: for each case, point to the field or check that covers it, or add one.

## Summary

| # | Case | Tag | Prevented by |
|---|---|---|---|
| 1 | An unchecked angle from a search title | `fact-error` | angle check at brief time |
| 2 | Passed every check, useless to its reader | `wrong-goal` | a reader line enforced by script before drafting |
| 3 | No estimate before launch | `over-budget` | estimate written before the first job; a pilot |
| 4 | Tokens used as the ruler on a subscription | `bad-plan` | budget in the user's limiting unit |
| 5 | A platform rule read too late | `rule-read-late` | rule page before any signed-in step |
| 6 | Four heavy parallel builders | `over-budget` | at most two builders; layouts given, not composed |
| 7 | A reviewer's misreading poisons the next round | `fact-error` | verbatim source text; re-check only changed lines |
| 8 | A visual job briefed in words only | `missed-context` | the reference images in the brief; a real frame early |
| 9 | Worker-reported counts wrong, code counts right | `fact-error` | every count re-made by a script |
| 10 | Five outputs written before the owner read the first | `wrong-goal` | one gold example and one yes before any batch |

## 1. An unchecked angle from a search title

**What happened.** A reader built "about 4.5x fewer tokens" from a search-result title whose page it never opened. The triage step put the claim in the ticket's angle, the brief carried it even though the brief's own warnings said it had no stated basis, and the writer followed the ticket. The strong-model editor killed it twice. Two full rounds were spent on a claim nobody checked before the draft.

**Prevention.** Claims handed down from an earlier job are claims. The step that writes the brief reconciles every number or comparison in the angle: `ANGLE CHECK:` with the source wording that supports it, or `ANGLE UNSUPPORTED:` with what the source says instead. An unsupported angle goes back before anyone writes. Cost: a few hundred tokens at brief time against two strong-model rounds. Ask neutrally too: rewrite a loaded angle as a question that hides the wanted answer before researching it, because models mirror the asker (DeepLearning.AI prompting course).

## 2. A task that passed every check and was useless to its reader

**What happened.** A piece about a company's share sale matched every primary source; the editor and the quote script agreed; the owner approved it. The next day the owner read it as a reader and asked who gains from it: nobody who uses the product. It was withdrawn; about 560k tokens spent.

**Prevention.** Correct is the floor, useful is the job. The brief starts with "after reading this, a <who> can <do or decide what>", or `NONE: <why>`. A script refuses a brief without it, or with fewer than six words, and drops the job on `NONE` before any draft exists. The checker's first question is the reader test, before facts. Test a new pipeline's first output as its reader would, not only as a fact-checker.

## 3. No estimate before launch

**What happened.** Four of nine retros record "no estimate written". In one batch, nine workers ran at once with no written estimate, over the rule of three. In a course study the estimate that was written was five times low (550k to 650k tokens estimated, 3.08 million actual).

**Prevention.** Read the last retro of the same kind, write the estimate in the work log before the first launch, and run one pilot job when the cost is unknown. The retro compares estimate with actual; a missing estimate is itself a finding.

## 4. Tokens used as the ruler on a subscription

**What happened.** The same course study spent 3.08 million tokens, mostly on the fast model with cached prefixes, and the owner's weekly limit barely moved. The plan had been sized and judged in the wrong unit.

**Prevention.** Govern in the unit that limits this user: limit points (the usage view) on a subscription, tokens or money on an API. Tokens stay as detail for finding which part of a job costs. A fast model is not always the cheap one either: fast-model jobs that read thin files in full cost 179k and 140k tokens against 74k to 130k for balanced-model jobs on dense files, until a script removed the empty cases first.

## 5. A platform rule read too late

**What happened.** Scripted scrolling ran on a signed-in social account (about five searches and 80 posts) before that platform's automation rule was read, although the project's own access file already said "never scripted". It was stopped, the tool deleted, the rule made explicit. One read also returned rows from a private activity panel; nothing was saved.

**Prevention.** An order in the spec: the platform's own rule page is read before any signed-in step, and bulk or scripted actions on a person's account are never part of a design. A person does signed-in actions, slowly, after being told the risk.

## 6. Four heavy parallel builders

**What happened.** One film episode ran four agents in parallel; each held 600k to 900k tokens of history and together they took most of the cost. Checks were written after the build, which caused three of four fix rounds; two late rounds fixed a contrast of 4.46 against 4.5 and a one-frame overlap. The episode took about 30 hours.

**Prevention.** At most two builders on one piece; the direction gives a layout sketch per part so builders implement, not compose; checks run inside each part's build before the part reports; one fix round after the independent check, then only what a viewer notices at normal speed.

## 7. A reviewer's misreading poisons the next round

**What happened.** A round-1 reviewer misread where a footnote mark belonged. The writer fixed everything else; the round-2 review rejected the piece only for that misread mark, which sent a nearly finished piece to the owner and cost a strong-model review plus a strong rewrite.

**Prevention.** The reviewer saves the source text it checked, verbatim. Round 2 re-checks only the changed lines, by script or a cheaper pass, not a full new review. A rejection quotes the line and the source, and a cheap pass confirms the quote exists before the rejection stands.

## 8. A visual job briefed in words only

**What happened.** Builders given only a written description of a film's look invented a new world; an hour without a frame passed before the owner saw anything.

**Prevention.** The brief carries the approved reference as images (a frame sheet for motion). A real frame reaches the owner within about 15 minutes. Done means our frames beside the reference, judged by a context that did not build them; a script score is not a verdict. The creative loop for this is `bequite-human-taste`.

## 9. Worker-reported counts wrong while code counts were right

**What happened.** In a decision-engine build with 19 delegated jobs, every count made by code was right and every count a worker reported was off: 285 reported against 233 real, 73 rows with a mistyped id, 146 with 9 missing. A check script threw back 12 rows and ended at zero missing for 1,042 proved rows.

**Prevention.** Every count in a report is re-made by a script, or marked as the worker's claim. Coverage comes from counting, not from better prompts: one call per item, one row out, and a script checks rows equal items. Row ids come from a content hash so a re-run cannot shift them.

## 10. Five outputs written before the owner read the first

**What happened.** In a two-day study run by several lead sessions (2026-12-11 to 12), tracks wrote their outputs on one reading of the job before the owner had read any of them. His first verdicts ("correct but generic", "no design at all") changed the direction of every track, and the earlier outputs had to be redone. A film episode had the same shape earlier: an hour of building with no frame shown.

**Prevention.** A gold example first: one output, one yes from the owner, then batches. Verdicts go in their own dated files so every later job, and a fresh session, can find them. In design terms: the pilot (procedure step 6) ends with the owner reading the output, not only with a cost reading.

## Other recorded tags worth a line in a spec

- `invented-detail`: a worker admitted a version requirement it had made up. The brief says "mark anything you could not find `UNVERIFIED:`".
- `wrong-tool`: code patches sent through a shell heredoc broke an import twice; use the edit tool for code. A download tool picked dubbed audio tracks, so 15 "English" scripts were read in German.
- `missed-context`: 4 of 26 picked videos had no captions; check availability in the free search step before triage. A writer skipped its read-first files; ask every worker to list the files it opened.
- `bad-plan`: a sorting brief did not say what makes something an option, so add-ons became rival options. Define the categories in the brief.
