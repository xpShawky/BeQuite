---
name: bequite-human-taste
description: Use before producing anything a person will look at, read or watch (a page, a poster, a logo, a film, a post, page copy, an image) and before delivering it, or when work came out "correct but generic" or looks machine-made. Runs the creative loop - research the job, the real directions for the owner to pick from, build by the route each tool is good at, an independent judge beside real references, the owner's verdict, and a rule learned from it. Owns the level ladder and the REFERENCES_STUDIED, DIRECTION_SELECTED, JUDGE_DONE and HUMAN_TEST_PASSED gates.
last_verified: 2026-12-12
sources:
  - https://21st.dev/blog/model-design-benchmark  # 48 generated hero sections in a live feed: the brief decided more than the model; models converged on one layout when the brief left it open (read 2026-12-12)
  - https://arxiv.org/abs/2608.24138  # one prioritised repair target per round with earlier ones kept as history; open-ended self-revision undoes earlier fixes (abstract read 2026-12-12)
  - https://arxiv.org/abs/2612.14340  # human study with the real edit hidden among unmarked renders; judges valid for ranking more than for single items (excerpt read 2026-12-12)
  - https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing  # tells by family, ineffective indicators, signs of human writing (read 2026-11-21)
  - https://github.com/blader/humanizer  # removing patterns is half the job; match the sample's own rates (read 2026-11-21)
  - https://arxiv.org/abs/2505.23276  # Arabic machine text: repetition, length, detection weakest on social media (read 2026-11-21)
  - .claude/bequite/docs/architecture/REFERENCE_FIRST.md  # the doctrine this skill enforces
  - .claude/skills/bequite-writing-dna/references/tells-ar.md  # Arabic tells measured on 47 human vs 12 model posts (2026-11-21)
---

# bequite-human-taste

The engine for creative work. Measuring references and then building gives work that is correct and has no idea of its own. This loop adds the idea, a level, and a judge that did not build the piece. This file is also the model for every BeQuite skill: a trigger-style description, a dated source list, a short procedure, one worked example, a quality gate, and nothing the agent already knows.

## When to use

- Any command whose output a person will look at, read or watch: `/bq-design`, `/bq-content`, `/bq-motion`, `/bq-presentation`, `/bq-writing-dna`, `/bq-uiux-variants`, `/bq-live-edit`, and visible work in `/bq-feature` and `/bq-auto`.
- Before delivery of that output, and when the owner says a piece is generic, has no design, or looks like AI.

Not for: code with no visible surface, logs, internal notes.

## The loop

Each stage writes a file in the work folder. A stage whose file is missing has not happened.

0. **Route.** Name the craft and the job. Set the four creative gates in `work/<id>/gates.md` to pending. Pick the loop size (table below). Write the job card in `brief.md`: the job in four words, medium and size, audience, market and language, the one action, the effect the piece must have, everyday or flagship.
1. **Research the job.** Open the craft skill's method for this job type (table below). Write the ranking criteria first, before looking at any reference, so the references do not set the bar after the fact. Collect current references, juried work first, from the last two years; keep five, plus one weaker piece of the common kind as the low anchor; measure them (numbers, not adjectives); mark what is seen apart from what is guessed about how it was made; rank. Write `references.md`. Tick `REFERENCES_STUDIED`.
2. **Directions.** Open `references/directions.md`. Write the directions that are truly different and worth showing (often two to five; one or ten are both fine when that is the honest count), each differing in the idea: idea sentence, a named style and its AI imitation to avoid, the mindset card, the two references leaned on, the route, any deliberate deviation. Show the owner; on request, one cheap sketch each, and a flagship job is offered that sketch round before the pick. Stop until the owner picks. Tick `DIRECTION_SELECTED`.
3. **System.** Turn the chosen direction into constants before building: type, colour, spacing or motion numbers from the measured references; for copy, the fact sheet, the concept line and the register. They go in the project's DNA file for the medium.
4. **Build by route.** Open `references/route-by-strength.md`. Generate what generation is good at (`bequite-image-direction` holds the method), set what must be exact by hand, and show the owner a raw board or first frame early. Save prompts with their images. A change to the chosen direction during the build goes back to the owner.
5. **Look.** Render and look at the picture, not the code: real size, phone width, in use. Run the craft's checks and the tell sweep (`REFERENCE_FIRST.md` section 7). Fix; record in `evidence.md`.
6. **Judge.** Open `references/judge-protocol.md`. Run `bq-judge` in its own context with the piece, the five references, `directions.md` and the craft's files; never with the builder's notes. It writes `verdict.md`: line-up, ranking, checks, field audit, proposed level, one repair target. Below the bar: one repair target per round, two rounds at most. Tick `JUDGE_DONE`.
7. **Owner.** Show the side-by-side board and the verdict in five lines. The owner's words go to `.bequite/state/TASTE_INBOX.md`. Tick `HUMAN_TEST_PASSED` only on the owner's yes.
8. **Learn.** `/bq-taste review` turns corrections into rules with the example, the date and the conditions they hold under (medium, job family, market), so one project's answer does not become the default for all. Log the judge's call beside the owner's in `.bequite/state/MODEL_NOTES.md`.

The level, the two marks and deliberate deviations are in `references/ladder.md`. The nine rules every craft repeats are in `references/shared-rules.md`; read them once per work.

## Where the craft's method lives

| Job | Craft skill |
|---|---|
| a page, an app screen, web motion | `bequite-frontend-design-system` (with `bequite-ux-ui-designer`, `bequite-frontend-quality`) |
| a film, an ad, a reel, kinetic type | `bequite-motion-director`, `bequite-kinetic-type` |
| page and product copy (hero, headings, items, buttons, words on an image); hooks, titles, captions | `bequite-hooks-and-copy` |
| a voice to write in | `bequite-writing-dna` |
| Arabic, Gulf, Egyptian or bilingual work | `bequite-localization-rtl`, beside the craft's own skill |
| slides | `bequite-presentation-builder` |
| a poster, a cover, a social graphic, an ad, a mark, a key visual | `bequite-graphic-design`, with `bequite-image-direction` when a plate is generated |

## Loop size

One rule for the counts: the craft's method sets them for its own job families; this table is the default when the craft is silent. A flagship job is offered the sketch round before the owner picks.

| Size | When | References | Directions | Judge |
|---|---|---|---|---|
| quick | one post, one section, a small edit | 3 | one line per idea, in chat | line-up only |
| standard | a page, a poster, a film under a minute | 5 kept from 12 to 25 | the file, sketches on request | full protocol |
| flagship | a launch, a brand, anything the brief calls premium | 5 kept from 20 or more | the file; the sketch round offered before the pick | full protocol and a second judge |

## Worked example (2026-12-11 and 12, a poster for a typography talk)

- First try, with no directions stage: fundamentals applied as rules. Measured result: text sizes 7 to 2, faces 2 to 1, accent share 8.3% to 0.3%, every check passed. Owner: "no design at all". Level 2.
- Second try: one visual idea per version (the full stop becomes the moon; night falls across the title). Owner: better, but the two letter colours do not belong together and nothing is merged. Level 2 to 3.
- Route changed to generation: 18 plates, three concepts. One sky running through all five letters removed the colour clash; the skyline cut into the letters gave the merge. Owner: they read as pictures, not designs, because the prompts described a scene and never named the artefact.
- Folded back: the idea sentence and the route are fields in `directions.md`; "name the artefact and the medium first" is line 2 of the generation order; the line-up runs before the owner sees the piece.

## Quality gate

- `references.md` holds numbers. `directions.md` holds only ideas that pass the swap test, none added to reach a number and none dropped to fit one, each field traceable to a named file.
- `verdict.md` was written by a context that did not build the piece and contains the line-up and the ranking.
- The report states the level and the evidence. It does not say premium, professional or "looks human".
- `HUMAN_TEST_PASSED` carries the owner's words and the date.

## Boundaries

Learn a manner; never copy a piece, pose as a real page or person, or promise to pass AI detectors. Collected references, screenshots and client material stay in the work folder and are never committed. Only the owner confirms level 4.
