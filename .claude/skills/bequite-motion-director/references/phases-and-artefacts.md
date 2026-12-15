# Phase playbook and artefact templates (M0 to M9)

Most important first: **each phase ends with a file in the active work folder, and every field in that file is filled from a named reference file.** A field that could have been written without opening its file is redone. This is the fix for the known failure: in 2026-11 this skill's motion knowledge was "load on demand" and was not open when a film was made. The ✋ phases end with the owner's explicit yes recorded in `gates.md`. A session can stop at any moment; the files are the memory. Keep `log.md` current so the next session resumes from the last line.

Studios run the same order every time: brief, script, moodboard, style frames, storyboard, animatic with scratch voice, lock, rough pass, polish, sound, reviews, delivery (School of Motion project guide; Giant Ant; Ordinary Folk: boards timed with the voice and approved before style frames). M0 to M9 is that order mapped onto the `bequite-human-taste` loop:

| Phase | Engine stage | Writes | Fields come from | Gate |
|---|---|---|---|---|
| M0 Brief | 0 Route | `brief.md` job card | `motion-method.md` section 1 | the four creative gates set to pending |
| M1 References | 1 Research the job | `references.md`, `assets/refs/` | `motion-method.md` for the job type; `film-index.md` | `REFERENCES_STUDIED` |
| M2 Directions, then script | 2 Directions | `directions.md`, then `spec.md` script and beats | `motion-styles.md`, `motion-mindsets.md`, `references.md`, `motion-failure-modes.md` section 7 | ✋ `DIRECTION_SELECTED`, ✋ `SCRIPT_APPROVED` |
| M3 System | 3 System | `spec.md` Motion DNA, `assets/styleframes/` | `references.md` numbers, `motion-grammar.md`, `motion-checks.md` | ✋ `STYLE_LOCKED` |
| M4 Route and render plan | 4 Build by route (plan) | `plan.md`, `tasks.md` | `bequite-render-pipeline` | ✋ `RENDER_PLAN_APPROVED` |
| M5 Animatic and first real frame | 4 Build (a real frame early) | `outputs/animatic/` | the Motion DNA | owner sees it |
| M6 Build, look, judge | 4, 5 Look, 6 Judge | `outputs/previews/`, `evidence.md`, `verdict.md`, `review.md` | `motion-checks.md`, `motion-failure-modes.md`, `motion-ladder.md` | `JUDGE_DONE`, ✋ `PICTURE_LOCKED` |
| M7 Voice and sound | 4 (sound route) | `outputs/audio/` | `bequite-sound-voice` | ✋ paid credits, ✋ `AUDIO_APPROVED` |
| M8 Render and QC, owner | 5 and 7 Owner | `outputs/final/`, `evidence.md` | `bequite-render-pipeline` QC | `FINAL_QC_PASS`, ✋ `HUMAN_TEST_PASSED` |
| M9 Delivery and learn | 8 Learn | `outputs/delivery/`, `.bequite/state/TASTE_INBOX.md` | `delivery-and-social.md` | ✋ `DELIVERY_APPROVED` |

---

## M0 Brief: `brief.md` (stage 0)

Ask only what you cannot infer. One page.

```markdown
# Brief: <film title>
- Job type:                     (motion-method.md section 3: product film / UI promo / opener / explainer / social cut / logo close / kinetic type)
- Product / subject:            (one sentence)
- What it really does today:    (features that ship NOW; anything else is off-limits on screen)
- Audience:
- The one thing to remember:
- The one feeling:
- Approved reference(s):        (the owner's own, with what they like in it, in their words; studied first)
- Platforms + formats:          (16:9 master? 9:16 recut? cut-downs?)
- Length:
- Voice:                        (none / scratch only / final VO: language, register)
- Deadline, budget, credit ceiling:
- Assets supplied:              (logo files, UI captures, footage, fonts, brand guide)
- Privacy list (never show):
- Loop size:                    (quick / standard / flagship, from bequite-human-taste)
- Tools on this machine:        (from bequite-render-pipeline detection)
- Assumptions made:             (auto mode: every guess logged here)
```

## M1 References: `references.md` (stage 1)

Method per job type: `motion-method.md`. Read `film-index.md` first; then collect current juried work (2025 or later) and the owner's approved reference. Keep five (three on a quick loop) plus one low anchor. Each kept reference uses the block in `motion-method.md` section 6: measured numbers, seen apart from guessed, what is taken with a number, rank. Tick `REFERENCES_STUDIED` when the file holds numbers, not adjectives.

## M2 Directions, then script (stage 2)

**First, `directions.md`.** As many directions as are truly different and good (often two to five; one or ten are fine when that is the honest count). Each block:

```markdown
### Direction A: <two or three words>
Idea: <one sentence; what the film shows that only this product could; passes the swap test>
Style: <name from motion-styles.md> | its AI imitation to avoid: <from the same entry>
Mindset: <card from motion-mindsets.md> | its first rule here: <one line>
Leans on: <film from references.md or film-index.md> for <a number or a named move>; <second film> for <...>
Techniques: <rows from techniques.md with their status: proven / partly / untested (lab cost)>
Curve family: <from motion-grammar.md section 3>, because <reason>
Route: <post / 3D / code / generated plates / shoot>, with the tools on this machine
Breaks on purpose: <none | the check, why, and the reference that does the same>
Risk: <the failure-mode cluster it sits closest to, from motion-failure-modes.md>
Time and cost:
```

Then one line: the recommended direction and what would change the agent's mind. On request, a sketch per direction: three style frames or a 10-second animatic with the voice line. Stop until the owner picks: ✋ `DIRECTION_SELECTED`. Auto mode stops here.

**Then the script, in `spec.md`.**

```markdown
## Script
(real sentences, 5-9 words each; read aloud with a stopwatch)
30 s is about 65-75 spoken words, 60 s about 130-150 at a calm ad pace

## Story shape
(from story-and-pacing.md)

## Beat sheet
| # | Time | Picture | VO / on-screen text | Text treatment (bequite-kinetic-type) | Move: kind + duration | Transition out | Sound idea |
|---|---|---|---|---|---|---|---|

## Honesty check
| Claim on screen or in VO | True today? | Evidence |
|---|---|---|
```

Rules: each beat carries at most 3 s of new information; every claim has a "yes + evidence" row or is cut. ✋ `SCRIPT_APPROVED`.

## M3 System: Motion DNA and style frames (stage 3)

Make style frames of the chosen direction (two or three versions of the same key frame, side by side, one line of rationale each), checked at phone size. The owner picks. Then lock the numbers. Every line names where its value came from: a reference in `references.md`, or a file and section. A value with no source is not a decision.

```markdown
## Motion DNA                                   (value | taken from)
- Style + mindset:      from directions.md
- Curve family:         <product-glide | calm | ui-promo | brand-story> | motion-grammar.md section 3 + reference
- Arrival curve:        AE out/in influence, e.g. 0-10 / 90 | trace of <reference>
- Exit curve:           ease-in, about 15% shorter than the entrance | motion-grammar.md section 4
- Camera rule:          linear glides cut at both ends | drift 0.5-1% | deep in-out seen whole | <reference>
- Offsets:              linked parts <1-2> f; followers <~3> f; cascades <3-4> f + jitter | motion-checks.md section 4
- Overshoot budget:     products <0 | <=4% settle>; icons <6-8%>; text 0 | motion-checks.md section 5
- Holds:                result readable <s>; max frozen 0.5 s; drift <%> | motion-checks.md section 6
- Durations:            UI <f>; product moves <s>; whip 6-10 f | references.md
- Placement:            product <% H wide / hero / macro>; captions <% H>; hero type <% H> | references.md
- Transitions:          a cut on motion first; then <2-3 kinds> and what each says | motion-grammar.md section 6
- Guide element:        what it is, where it ends
- Close:                does the mark move; rest <s>; mark <% H>; sound under it | logo-animation.md
- Stage, accent, type, grid, depth, look, banned list | style-system.md
- Frame rate, motion blur, grain/texture planned from the start | motion-checks.md section 1
```

✋ `STYLE_LOCKED`. The judge later checks that these numbers are visible in the film.

## M4 Route and render plan: `plan.md`, `tasks.md` · ✋ `RENDER_PLAN_APPROVED`

Owned by `bequite-render-pipeline` (engine table, adapters, render-plan template). The director says per shot what it needs (text animators, a 3D camera, a real lens, organic simulation); the engine follows. Generated shots follow `ai-generation.md`. Price every paid credit and subscription; nothing paid runs without this gate. `tasks.md`: one task per scene, one per sound step, QC and delivery. If a script builds the film, it reads the Motion DNA numbers from a spec file; it never sets its own defaults.

## M5 Animatic and the first real frame (stage 4, a real frame early)

- Free scratch voice reading the approved script, word timings (`bequite-sound-voice`), beat times.
- Block every beat with flat cards and real text at the right times. Timing first; no polish. The owner approves the timing.
- **A real frame early:** within the first part of the build, one shot finished to the Motion DNA (the gold example: the best shot, at full look) goes to the owner before the other shots are built. A batch of shots is never built before a gold example is approved.

## M6 Build, look, judge (stages 4 to 6) · ✋ `PICTURE_LOCKED`

Loop per round: build scenes, stills, contact sheet, fix, 720p preview, the owner watches on a phone, notes, next version.

**Look (stage 5), before showing anything:** render and look at the picture, not the code. Run `motion-checks.md` on a frame strip sampled per scene (first frame, half built, settled), the graph editor of three random layers, and the cut list from `scripts/film_study.py`. Count tells per cluster from `motion-failure-modes.md`. Record in `evidence.md`.

**Judge (stage 6), before picture lock:** `bq-judge` in its own context gets the frame strip **with cut times and move durations written under it**, the five references as strips at the same size, `directions.md`, the Motion DNA, `motion-failure-modes.md`, `motion-checks.md` and `motion-ladder.md`; never the builder's notes. It writes `verdict.md` (line-up, ranking, checks, field audit, proposed level, one repair target). Below the bar: one repair target per round, two rounds at most. Tick `JUDGE_DONE`.

```markdown
## Version table
| v | Date | What changed | Judge level | Owner verdict (their words) | Lesson |
|---|---|---|---|---|---|

## Resume checklist (for the next session)
- Last good version: v_  · file:
- Open notes: 1. ... 2. ...
- Next action:
```

Translate notes before changing anything: "too fast" = the viewer cannot read or see it; "not smooth" = monotone treatment, default or linear arrivals, no blur, or shots that restart from rest; "cheap" = generic treatment, AI look, a seller recipe, low resolution; "robotic" (voice) = measure it (`bequite-sound-voice`). Keep changes inside the Motion DNA; a new direction re-opens `DIRECTION_SELECTED` and `STYLE_LOCKED`.

## M7 Voice and sound: `outputs/audio/` · ✋ paid credits · ✋ `AUDIO_APPROVED`

Run by `bequite-sound-voice`. Director's part: options as numbered, equal-loudness, audio-only files inside the full mix; record the pick and the licence of every asset.

## M8 Render, QC and the owner (stages 5 and 7) · `FINAL_QC_PASS` · ✋ `HUMAN_TEST_PASSED`

✋ Ask before the full-quality master render. QC checklist and commands: `.claude/skills/bequite-render-pipeline/references/qc-checklist.md`. Director checks: every section still meets the Motion DNA (no middle-of-film drift), every claim matches the honesty table, privacy list honoured, text readable on a phone. Then the owner watches the master at full speed with sound, on a phone, beside the references; their words go to `.bequite/state/TASTE_INBOX.md`. Tick `HUMAN_TEST_PASSED` only on the owner's yes.

## M9 Delivery and learn (stage 8) · ✋ `DELIVERY_APPROVED`

`delivery-and-social.md`. The agent prepares files and text; posting, DMs, automation and account settings are always done by the user. Then `/bq-pack taste review` turns the owner's corrections into rules with the example, the date and the conditions; the judge's level and the owner's are logged side by side in `.bequite/state/MODEL_NOTES.md`; accepted and rejected lessons go to `.bequite/state/MISTAKE_MEMORY.md`; a newly studied reference goes to the motion library. A first owner verdict on a film made with this method also goes into `motion-ladder.md` section 4.

---

## Pre-production checklist

- [ ] Job card with job type, approved reference, privacy list and "true today" features
- [ ] `references.md`: five kept references and a low anchor, each with measured numbers (`REFERENCES_STUDIED`)
- [ ] `directions.md`: every field filled from its named file; the owner picked (`DIRECTION_SELECTED`)
- [ ] Script read aloud and timed; honesty table complete (`SCRIPT_APPROVED`)
- [ ] Style frames picked; Motion DNA with a source on every line (`STYLE_LOCKED`)
- [ ] Engine per shot with reasons; render plan and costs (`RENDER_PLAN_APPROVED`)
- [ ] Animatic watched at full speed with scratch voice; the gold-example shot approved before the batch

## Licence ledger (keep in `plan.md` or `outputs/audio/`)

| Asset | Source | Licence / plan | Covers (organic / client / paid ads / broadcast) | Proof saved (file/URL + date) |
|---|---|---|---|---|
