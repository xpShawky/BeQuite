# Mistakes and lessons (load on demand)

What went wrong in three weeks of running a real team (2026-11-22 to 2026-12-12), told as general cases, each with the fix that followed and where that fix now lives. Read the case that matches before a run of the same kind. Evidence is the owner's private retros and reviews, summarised in `.claude/bequite/docs/architecture/ORCHESTRA.md`.

## Cost and planning

### 1. Runs launched with no estimate (four of nine retros)
**What happened.** The first real team run, a parallel learning batch, a decision-engine build and a story study all started without a written estimate. Each retro had to reconstruct the cost afterwards, and in two of them the window was already high when work began.
**Fix.** The estimate is written before the first launch, in the user's limiting unit, and the retro opens with estimate against actual; a missing estimate is itself a finding. Lives in: `references/conductor-procedure.md` step 0.4, `references/learning-and-retro.md`.

### 2. An estimate five times too low, because tokens were the wrong ruler
**What happened.** A course study (28 lectures, about 31 hours of captions) was estimated at 550k to 650k tokens and used 3.08M: about 110k tokens per lecture for a 10k to 22k token transcript, because a general-purpose subagent re-sends its system prompt and tool and skill listings on every step. The same run barely moved the subscription's weekly window.
**Fix.** Govern in limit points; tokens are detail. A lean worker with a short tool list, one pilot job before the rest, batches of five to seven items. The next study ran its pilot at 37k per item and its batches at 17k to 23k. Lives in: `references/governor.md`; `bequite-delegation`, `references/brief-contract.md`.

### 3. Four heavy builders in parallel on one film
**What happened.** Four agents built parts of one film at once. Each held 600k to 900k tokens of history and re-read files on every resume; every note meant resuming one, and the joins needed messages back and forth. The episode took about 30 hours and more than a third of a week's limit, with five builds and four fix rounds.
**Fix.** At most two builders (picture; voice and assets), short-lived, a new one per round with a written brief; the direction gives a layout sketch per set so builders implement instead of compose; checks run inside each part's build; one fix round after the independent check, then only what a viewer notices at normal speed. Target set for the next episode: two working days and under 15% of the weekly limit. Lives in: `references/team-templates.md`, design studio.

### 4. Nine parallel workers with no estimate
**What happened.** A learning batch ran nine workers at once, above the three-reader rule, on independent read-only jobs; the window stayed low, but nobody had decided that in advance.
**Fix.** At most three parallel readers; a break of the rule is decided and written before launch, not discovered in the retro. Lives in: `references/conductor-procedure.md` step 3.

### 5. A fast model on thin files cost more than a balanced one on dense files
**What happened.** Fast-model workers read thin files in full to write mostly "none" rows (179k and 140k tokens, 7 and 12 minutes) while balanced workers on dense files used 74k to 130k.
**Fix.** A script writes the "none" row for every file with zero keyword hits; a model reads only the rest; then the role is chosen. Lives in: `references/conductor-procedure.md` step 2.

## Usefulness and goals

### 6. A piece that passed every check and was useless to its reader
**What happened.** The first finished post was a company's share-sale figures. Every number matched the primary source, the editor and the quote matcher agreed, the owner approved it. Read the next day as a reader, it helped no one who uses the tools. About 560k tokens for a piece that was withdrawn. Tag: `wrong-goal`.
**Fix.** Every brief opens with "Reader gets: after reading this, a <who> can <do or decide what>", or `NONE: <why>`, which stops the ticket before any draft; the editor runs the reader test as check 0, before facts; money and company news passes only with a sourced effect on users. Lives in: `references/team-templates.md` rule 3; the shipped scout and editor role templates; the ledger refusal is not built yet in the shipped script.

### 7. Five outputs written before the owner read the first
**What happened.** Five episode scripts were written in one go. If the owner changed the voice of the first, four more had to change, and their screen notes followed a visual world the owner had not chosen.
**Fix.** A gold example first: one output, one yes from the owner, then the batch. Lives in: `references/team-templates.md`, design studio; `.claude/bequite/docs/architecture/ORCHESTRA.md`, section 9.

### 8. Fourteen roles and twenty-two rule files, nothing published
**What happened.** The full team (sweep, angle finder, watcher, video scout, triage, scout, writer, editor, producer, reply desk, studio, analyst, learner) ran its first days without one piece published. What produced value was one agent with a script and the owner's eye.
**Fix.** Single agent first; the core is the conductor, one desk and one independent check; everything else is on call with a named trigger; the solo lane is the default. Lives in: `SKILL.md`, "The team in tiers".

## Facts and checks

### 9. A number from a search-result title became a ticket
**What happened.** An angle finder built "about 4.5x fewer tokens" from a search-result title it never opened. Triage, the brief and the draft all carried it; the brief's own warnings said it had no basis; the strong editor killed it twice, costing two full rounds.
**Fix.** Numbers in an angle come only from a page the agent opened; the maker writes `ANGLE CHECK:` with the source wording or `ANGLE WRONG:` with the corrected fact before drafting. A few hundred tokens at brief time against two strong-model rounds. Lives in: `references/conductor-procedure.md` step 1.

### 10. The checker's own round-1 misreading rejected round 2
**What happened.** A second rejection came only from a point the editor had misread in round 1, which sent a nearly finished piece to the owner and cost another strong review and rewrite.
**Fix.** In round 2 the checker re-opens the source for its own round-1 points; if it was wrong, it says so and passes. Source text is saved verbatim; round 2 re-checks only the changed lines. The checker never relaxes a rule to pass a piece; it reports the conflict. Lives in: the shipped editor role template.

### 11. Counts reported by workers were wrong; counts made by code were right
**What happened.** In a decision-engine build every count a worker reported was off (285 against 233; 73 with a mistyped id; 146 with 9 missing), and every count a script made was right. A check run before the builder handed back rewrote rows under it, and two fixes pointed at the wrong lines.
**Fix.** Script before model for every count, match and partition; row ids from a content hash; no check before the hand-back. Lives in: `references/conductor-procedure.md` step 2; `references/team-templates.md`, build squad.

### 12. A detail invented by a worker
**What happened.** A worker wrote a tool version requirement that it later admitted it had made up. Tag: `invented-detail`.
**Fix.** Every version, price and limit carries its source, or is `UNVERIFIED:`; the checker treats an unsourced specific as an error. Lives in: `bequite-anti-hallucination`.

## Platforms and outside sources

### 13. A platform rule read after acting
**What happened.** Scripted scrolling ran on the owner's signed-in accounts (about 80 posts, a few profiles) before the platform's automation rule was read; the team's own web file already said "never scripted". No warning appeared on the account. The tool was deleted and the rule made explicit. Tag: `rule-read-late`.
**Fix.** Read the platform's own rule page before any automated read, and never script a site where the owner is signed in. Lives in: `references/security-drill.md`, "Platforms and the owner's accounts".

### 14. Wrong language track, missing captions, blocked pages
**What happened.** A fetch picked dubbed audio tracks, so fifteen "English" scripts were read in another language; four of 26 picked videos had no captions, so their triage slots were wasted; many pages refused the fetch tool.
**Fix.** Ask for the original audio language; check caption availability in the search step, before triage; open the few key pages by hand at a person's pace; mark secondary-only claims `UNVERIFIED:`. Lives in: `references/team-templates.md`, study desk.

### 15. The scanner cried wolf
**What happened.** The first injection scanner raised more than 20 false alarms on lecture notes about system prompts and API keys.
**Fix.** Flag requests aimed at the model, not the topic; the drill plants a harmless look-alike that must be kept. Lives in: `references/security-drill.md`.

## Visual jobs

### 16. A visual job briefed in words only
**What happened.** A motion agent given a script and words invented a new world (a dark 3D room, bespoke morphs) instead of starting from the film the owner had already approved. Nobody put the two frame sheets side by side before building; one 21-second scene took an hour; the owner saw nothing for an hour, and the checks that passed (jumps, joins) did not measure the look.
**Fix.** The brief carries the approved reference as images; a real frame reaches the owner within about 15 minutes, and an hour of silence is a failed run even if the result is good; done means our frames beside the reference, judged by a context that did not build. Lives in: `references/team-templates.md`, design studio; `references/conductor-procedure.md` step 1.

### 17. Checks written after the build
**What happened.** Overlap and contrast checks were written only after the owner and the checker found text on text and weak contrast; three of four fix rounds came from that. Late rounds then fixed things no viewer would see (a contrast of 4.46 against 4.5, a one-frame overlap). Shared colours changed late and forced two parts to rebuild.
**Fix.** Gates run inside each part's build before it reports; one fix round after the independent check; shared values are fixed and measured once before any part starts. Lives in: `references/team-templates.md`, design studio.

## Session and process

### 18. Code patches through shell heredocs broke the code
**What happened.** Two patches sent through a shell heredoc turned escaped newlines into real ones and broke an import each time; long heredocs failed twice in another run.
**Fix.** Files and code go through the edit or write tool, never a heredoc.

### 19. The prompt the ledger printed was lost
**What happened.** The ledger printed each job's prompt once and did not save it, so after a pause the conductor rebuilt a prompt by hand from the role file.
**Fix (proposed for the ledger, not built yet):** keep the prompt in the pending-job file. Until then, the conductor copies it into the state file before starting the agent.

### 20. Turning on more than was asked
**What happened.** Five alerts were switched on where the owner wanted only the important ones; three were turned off again. Tag: `overdone`.
**Fix.** Ask what "important" means before switching on any standing alert, rule or schedule.

### 21. Resumed sessions that stopped answering
**What happened.** Builder sessions full of screenshots were resumed for each round. On a slow upload line every step sent the whole history again; rounds took an hour, and one ended after 30 minutes with nothing done.
**Fix.** A new session for each round, with the state in files (brief, rules, notes for this round), pictures as half-size JPEG sheets, and five or six sessions at most. Most rounds of the same kind then took 11 to 23 minutes.

### 22. A test that found nothing, everywhere
**What happened.** A new page check reported no fault on eleven sites. It was right, but nobody could know that. The same sites, tested as plain files under a sub-address, then showed missing pictures in five.
**Fix.** Before trusting a clean result, break a copy on purpose and see the check catch it. Test at the kind of address the work will live at, not only at the root of a local server.

### 23. The owner's computer was taken over
**What happened.** Simulations and headless browsers together held the processor near 100% while the owner was working.
**Fix.** Heavy work gets half the threads at low priority, renders go one at a time, and every browser and server a session starts is closed before its last message.

## The short list (read this if nothing else)

1. Write the estimate, in points, before the first launch.
2. The core is one maker and one independent check.
3. "Reader gets" before research; correct is the floor, useful is the job.
4. Numbers come only from pages opened.
5. Counts by code, not by workers.
6. Visual jobs: reference images in the brief, a real frame in 15 minutes, one gold before the batch.
7. Read the platform's rule page before touching it.
8. Read the last retro of the same kind before you start.
