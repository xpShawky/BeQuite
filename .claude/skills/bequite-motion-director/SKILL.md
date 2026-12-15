---
name: bequite-motion-director
description: 'Directs motion films end to end - product launch films, app and plugin promos, explainers, ads, reels, brand openers, logo closes, kinetic-type pieces and 3D product shots - through the /bq-motion phases M0 to M9: brief, measured references, directions for the owner to pick, script, Motion DNA, animatic, build, an independent judge before picture lock, sound, render and delivery. Supplies the film craft the bequite-human-taste loop asks for: research method per job type, mindset cards, live styles with their AI imitations, failure modes, measured ranges, the level ladder, curve families, transitions and the logo close. Use when someone says "make a video", "a promo", "an ad", "a reel", "a launch film", "animate the logo", "make it like the Apple / Starbucks / Spotify ad", "the motion looks cheap", "it looks AI-made", "it is not smooth", or only describes an idea for a film. Routes moving text to bequite-kinetic-type, voice and music to bequite-sound-voice, engines and renders to bequite-render-pipeline.'
last_verified: 2026-12-12
sources:
  - https://en.wikipedia.org/wiki/Twelve_basic_principles_of_animation  # anticipation, slow in and slow out, follow through, staging (read 2026-11-22)
  - https://support.google.com/youtube/answer/10059070  # Shorts: vertical, up to 3 minutes (read 2026-11-22)
  - https://support.google.com/youtube/answer/1722171  # upload encoding: MP4, H.264, AAC-LC or Opus (read 2026-11-22)
  - https://www.w3.org/WAI/WCAG22/Understanding/three-flashes-or-below-threshold.html  # nothing flashes more than three times a second (read 2026-11-22)
  - https://partnerhelp.netflixstudios.com/hc/en-us/articles/217350977-English-Timed-Text-Style-Guide  # on-screen text reading speed, 20 characters per second (read 2026-11-22)
  - https://helpx.adobe.com/after-effects/desktop/animate-in-after-effects/speed-between-keyframes/speed.html  # Easy Ease = speed 0 and 33.33% influence on either side (read by the study lead in a browser, 2026-12-12)
  - https://m1.material.io/motion/duration-easing.html  # AE velocity pairs (decelerate 0/80, standard 40/80), 225 ms in / 195 ms out, longer for larger travel (read 2026-11-26 and 2026-12-11)
  - https://www.schoolofmotion.com/blog/animation-tricks-follow-through-after-effects  # Korenman: overshoot about 3 frames on a 12-frame move, offsets of linked parts (read 2026-12-11)
  - https://www.youtube.com/watch?v=AG19fyRcOkA  # School of Motion curves lesson: cascades 3-4 frames, 2 frames too tight, at 34:42 (transcript read 2026-12-11)
  - https://www.youtube.com/watch?v=6zrEKEuJGKs  # Jake Bartlett: shape from Easy Ease, third key at the fastest point (transcript checked 2026-12-12)
  - https://www.youtube.com/watch?v=ylXeuDp_8XM  # Ben Marriott, best motion of 2026: texture planned not filtered, stillness against action, no AI (transcript read 2026-12-11)
  - https://motionawards.com/winners-2025.html  # 2025 winners: titles, Tendril's luxury CG, one AI-category winner of 30 (read 2026-12-11)
  - https://www.dandad.org/work/d-ad-awards-archive/die-ballons  # D&AD 2026 animation pencil for in-camera balloon animation (read 2026-12-11)
  - https://www.red-dot.org/siegerprofile/manvsmachine/2026  # mixed-media software launch film, Best of the Best 2026 (read 2026-12-11)
allowed-tools: Read, Glob, Grep, Edit, Write, Bash, WebFetch, WebSearch
---

# bequite-motion-director: direct the film, report honestly

The craft skill for film. `bequite-human-taste` runs the loop (stages 0 to 8, the ladder, the judge); this skill fills each stage with what belongs to film and adds the film's own gates. The known failure it answers: in 2026-11 this skill held about 25,000 words of motion knowledge marked "load on demand", and it was not applied when a film was made. So every phase now writes a file whose fields can only be filled from a named reference file, and the judge checks that the fields are visible in the film.

| Need | Skill |
|---|---|
| Text that moves (treatment per line, reading time, sync, Arabic) | `bequite-kinetic-type` |
| Voice-over, music, SFX, mix levels, loudness, licences | `bequite-sound-voice` |
| Engine choice, adapters, render plan, banding and encode settings, QC | `bequite-render-pipeline` |
| Script wording in the user's voice | `bequite-writing-dna` |
| Arabic or RTL deliverables | `bequite-localization-rtl` |
| A new logo or mark (not its animation) | `bequite-graphic-design` |

## When to use

Any film, promo, ad, reel, explainer, trailer, brand opener, logo close, social cut-down, or "how do I make this look like X". Activated by `/bq-motion`, by `/bq-auto` with a motion intent, and by the orchestrator for "make me a video about X".

Not for: scroll or 3D website motion (`bequite-frontend-design-system`), slide decks (`bequite-presentation-builder`), a caption or post with no film (`bequite-writing-dna`).

## Procedure (each phase, its engine stage, and the file whose fields it must use)

Every phase writes into the active work folder (`.bequite/ACTIVE.md`; type `motion`). ✋ = hard stop for the owner's explicit yes, even in auto mode. Templates: `references/phases-and-artefacts.md`.

1. **M0 Brief, stage 0.** Job card in `brief.md`: job type, the owner's approved reference with what they like in it, length, formats, the one feeling, privacy list, what the product does today, loop size. Set the four creative gates to pending. Open `references/motion-method.md` section 1.
2. **M1 References, stage 1.** Read `references/film-index.md` first, then the job type's row in `references/motion-method.md`: juried work from 2025 or later, keep five plus a low anchor, measure (cuts, move durations, holds, one arrival and one glide traced, placement), rank. Write `references.md`. ✋ none; tick `REFERENCES_STUDIED` when it holds numbers.
3. **M2 Directions, then script, stage 2.** `directions.md`: as many directions as are truly different and good, each with an idea sentence, a style and its AI imitation from `references/motion-styles.md`, a card from `references/motion-mindsets.md`, two references with what is taken from each (a number or a move), the techniques from `references/techniques.md` with their status, a curve family from `references/motion-grammar.md` section 3, the route. Test the idea against `references/motion-failure-modes.md` section 7. ✋ `DIRECTION_SELECTED`. Then the script and beat sheet (`references/story-and-pacing.md`) with the honesty table. ✋ `SCRIPT_APPROVED`.
4. **M3 System, stage 3.** Style frames of the chosen direction, checked at phone size. The Motion DNA, every line with its source: curve family, arrival curve, camera rule, offsets, overshoot budget, holds, durations, placement, transitions, the close (`references/logo-animation.md`), stage and type (`references/style-system.md`). ✋ `STYLE_LOCKED`.
5. **M4 Route and render plan, stage 4.** Engine per shot with `bequite-render-pipeline`; generated shots by `references/ai-generation.md`; every paid credit priced. ✋ `RENDER_PLAN_APPROVED`.
6. **M5 Animatic and a real frame early, stage 4.** Scratch voice, flat cards, timing approved; one gold-example shot finished to the Motion DNA and shown to the owner before any batch of shots is built.
7. **M6 Build, look, judge, stages 4 to 6.** Each round: contact sheet and a 720p preview on a phone. Look: `references/motion-checks.md` on a frame strip, the graph editor of three layers, the cut list; tells counted by cluster. Judge before picture lock: `bq-judge` gets the frame strip with cut times and move durations, the five references, `directions.md`, the Motion DNA and `references/motion-ladder.md`. Tick `JUDGE_DONE`. ✋ `PICTURE_LOCKED`.
8. **M7 Voice and sound.** `bequite-sound-voice`; paid voice or music only after picture lock. ✋ before any paid credit, ✋ `AUDIO_APPROVED`.
9. **M8 Render, QC, the owner, stages 5 and 7.** ✋ before the master render; QC with commands; the owner watches at full speed with sound on a phone. `FINAL_QC_PASS`; ✋ `HUMAN_TEST_PASSED` on the owner's words.
10. **M9 Delivery and learn, stage 8.** Real recuts per platform (`references/delivery-and-social.md`); posting is always user-run. ✋ `DELIVERY_APPROVED`. `/bq-pack taste review` turns corrections into rules; the judge's level and the owner's go to `.bequite/state/MODEL_NOTES.md`.

Auto mode may run M0, M1 and the M5 and M6 build rounds unattended; it always stops at M2, M3, M4 and every ✋.

## Route by job type

| Job | Method | Mindset cards | Styles | Checks that decide most |
|---|---|---|---|---|
| Product film (hardware, premium) | `motion-method.md` 3 | product holds still; purpose first | calm product grammar; luxury CG | arrival curve, glides cut at both ends, overshoot on the product, product size |
| App or SaaS promo with real UI | `motion-method.md` 3 | graph editor grammar; motion as a system | calm grammar with the `ui-promo` family; kinetic type; mixed media | click shape, offsets, real UI at native pixels, demo honesty |
| Brand opener, titles, illustrated story | `motion-method.md` 3 | design for animation; lock the look | titles; hand-drawn; collage; in-camera | onsets per moment, frozen frames, transition count |
| Explainer | `motion-method.md` 3 | lock the look | flat illustrated; collage | beat length, holds per line, monotone middle |
| Logo close or ident | `logo-animation.md` | the breakdown decides | the brand's own | rest after the move, mark height, sound under the mark |

## Decision index

| The decision | Open |
|---|---|
| where to look and what to measure for this job | `references/motion-method.md` sections 2 to 4 |
| which style, and what its AI imitation looks like | `references/motion-styles.md` |
| which way of thinking leads | `references/motion-mindsets.md`, picker |
| which curve family; linear or eased; symmetric or not | `references/motion-grammar.md` sections 2 and 3 |
| how much overshoot, how much offset | `references/motion-checks.md` sections 4 and 5 |
| a cut or a designed transition | `references/motion-grammar.md` section 6 |
| how long to hold, how fast to cut | `references/motion-checks.md` sections 6 and 7, `references/story-and-pacing.md` |
| how the logo ends the film | `references/logo-animation.md` section 4 |
| generate a shot or build it | `references/ai-generation.md`, `references/3d-and-filmed-look.md` |
| does this read as machine-made | `references/motion-failure-modes.md`, cluster rule |
| which level is this | `references/motion-ladder.md` |

## Director rules

1. **Plan before any render.** Iterate cheap (stills, contact sheet, small preview); render the master once.
2. **Picture before paid sound.** Scratch voice until `PICTURE_LOCKED`.
3. **Honesty.** Never show a feature, result, speed or number the product does not have today. Demo order: configure, act, real result. Official logos come from the official files, never redrawn or generated.
4. **Tool-neutral.** Name the capability first; tools are adapters chosen per project with a written reason. Re-check AI video and voice lineups every run.
5. **Other AIs give inspiration, not instructions.** Keep one or two ideas; say what was dropped and why.
6. **One idea per shot, one leader per moment, one accent per film, one curve family per film.**
7. **Report faithfully.** Evidence as command and output in `evidence.md`; what was not checked is `UNVERIFIED:`. Smoothness and taste are the owner's verdict, never claimed from stills.

## Worked example (2026-12-11, measuring ten product films)

The study measured 8 product-page films of one hardware brand, a web-motion showreel and a 5 s loop. Two methods disagreed: optical flow over 116 whole moves gave a symmetric median (speed peak at 0.43 of the move); 52 frame strips read by eye said ease-out was most common. Three single elements were then traced frame by frame. A small computer pushed onto a table fit easeOutQuart (RMS 0.038), speed peak at 8% of a 0.54 s move, about 4% settle over about 4 frames. A caption riding a chip and a clock during a camera move were linear (RMS 0.000 and 0.023), cut at both ends. The "symmetric" result came from the linear glides. Also measured: 99 of 215 long moves (46%) cross a cut at speed; overshoot in 2 of 52 moves. What changed in this skill: "never linear" became "linear for glides cut at both ends"; overshoot became rare and about 4% at most on products; a one-direction glide was added beside the wobbling drift; curve families were named (`references/motion-grammar.md` sections 1 to 3). The delivered-film example with 14 client versions is `references/case-study-platemaker.md`.

## Quality gate

- `brief.md` names the job type and the approved reference before any reference is collected.
- `references.md` holds five kept films and a low anchor with measured numbers, at least one juried and from 2025 or later.
- Every `directions.md` field and every Motion DNA line names the file or reference it came from.
- A gold-example shot was approved before any batch of shots was built.
- `verdict.md` exists before `PICTURE_LOCKED`, from a judge that got the frame strip with cut times and move durations and not the builder's notes.
- No measured value is used as a target; the report states the level from `references/motion-ladder.md`, never "premium" or "looks human".

## Boundaries

Never generate logos, UI, exact text, facts or a real person's likeness. Learn a manner; never trace a studied film. Reference films, frames and client material stay local and are never committed. Posting, DMs and paid credits are the owner's. Only the owner confirms level 4.

## References (each opened at the phase that names it)

- `references/motion-method.md`, `references/motion-mindsets.md`, `references/motion-styles.md`, `references/motion-failure-modes.md`, `references/motion-checks.md`, `references/motion-ladder.md`: the craft's stage files.
- `references/motion-grammar.md` (curves, offsets, transitions, camera), `references/logo-animation.md` (the measured close), `references/story-and-pacing.md`, `references/style-system.md`, `references/phases-and-artefacts.md`.
- `references/film-index.md`, `references/techniques.md`, `references/craft-lessons.md`, `references/craft-research.md`, `references/studying-references.md`, `references/learning-orchestra.md`: the studied library (69 films, 2026-11).
- `references/3d-and-filmed-look.md`, `references/ai-generation.md`, `references/delivery-and-social.md`, `references/making-of-guide-template.html`.
- `references/case-study-platemaker.md` and `references/lessons-film-0001.md`: two real films and the owner's corrections.
- Scripts: `scripts/film_study.py` (cuts, shot lengths, pacing, camera, match candidates, sound at cuts), `scripts/transcribe.py` (timed transcript), `scripts/director_sheet.py` (picture, cuts, sound and voice in one table).
