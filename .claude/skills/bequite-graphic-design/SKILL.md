---
name: bequite-graphic-design
description: Designs still graphics for a brand or an event - posters, book and album covers, social posts and carousels, ads, key visuals and hero images, logos and brand marks, illustration sets - and finishes them in an image editor or a vector editor. Supplies the craft's research method, mindset cards, live styles with their AI imitations, failure modes, measured floors and the finish steps that the bequite-human-taste loop asks for. Use when the user says "make me a poster", "design a cover", "a social post design", "an Instagram ad", "a logo", "a brand mark", "an icon set", "a key visual", "the hero image looks AI", "this poster looks generic", "place this product into the photo" or "make it print-ready". Not for web pages and app screens, film or animated type, copy on its own, or Arabic lettering rules.
last_verified: 2026-12-12
sources:
  - https://pmc.ncbi.nlm.nih.gov/articles/PMC3428264  # Legge and Bigelow 2011: x-height 0.2 to 2 degrees reads at full speed; running text 0.20 to 0.28 degrees; the base of text size by viewing distance (read 2026-12-11)
  - https://git.apcacontrast.com/documentation/APCA_in_a_Nutshell.html  # APCA levels: body Lc 75 minimum and 90 preferred, headlines Lc 45, size and weight floors (read 2026-12-11)
  - https://claude.com/blog/improving-frontend-design-through-skills  # models converge on the most common choice; a ban only moves them to the next common one (read 2026-12-11)
  - https://www.itsnicethat.com/features/forward-thinking-graphic-trends-2026-graphic-design-120126  # 2026 styles: Pick and Mix, Blotch, Warning Low Ink, Visual Index, Micrographics (read 2026-12-12)
  - https://tdc.org/winner/inside-the-collapse-of-the-f-d-a/  # a juried 2026 cover where one metaphor carries the idea; one of 52 current pieces read for the current bar (read 2026-12-12)
  - https://www.nasa.gov/wp-content/uploads/2015/01/nasa_graphics_manual_nhb_1430-2_jan_1976.pdf  # one stroke width rules the mark; grid unit one third of the stroke; banned treatments (read in full 2026-12-11)
  - https://developer.spotify.com/documentation/design  # clear space as a unit of the mark, minimum sizes, when the symbol may stand alone (read 2026-12-11)
  - https://design.gitlab.com/product-foundations/illustration  # illustration constants: one stroke per asset, corner shares, size tiers (read 2026-12-11)
  - https://www.youtube.com/watch?v=xQyceKmZTR8  # Jesus Ramirez: perspective by horizon lines, brightness in Luminosity mode, colour from sampled shadow and highlight swatches (transcript read 2026-12-11)
  - https://www.youtube.com/watch?v=Da4axkDKzxQ  # Unmesh Dinda: cast, contact and coloured shadows, softness from the contact point, final global grade (transcript read 2026-12-11)
  - https://kerstenlab.psych.umn.edu/demos/shadows  # a shadow attached to the base reads as grounded, a detached one as floating (read 2026-12-11)
---

# bequite-graphic-design

The craft skill for stills. `bequite-human-taste` runs the loop (stages 0 to 8, the ladder, the judge). This skill fills each stage with what belongs to posters, covers, social graphics, ads, key visuals, marks and illustration sets. In the 2026-12 study the fundamentals alone gave work the owner called "no design at all". The method below puts the idea, the style and the route before any layout.

## When to use

- Any still made for a brand or an event: poster, cover, social post or carousel, ad, key visual, hero image, logo or mark, icon or illustration set The command is `/bq-design`.
- Finishing a generated plate or a photo: cut-out, compositing, grain, layers, print export.
- When the owner says a still looks generic, pasted, or like AI.

Not for: pages and app screens (`bequite-frontend-design-system`, `bequite-ux-ui-designer`), film and moving type (`bequite-motion-director`), copy on its own (`bequite-hooks-and-copy`, `bequite-writing-dna`). Arabic lettering, Arabic layout and bilingual type follow `bequite-localization-rtl`; this skill only places them.

**Before any size:** `.claude/skills/bequite-human-taste/references/decide-first.md` (the six decisions, the effect that asks for a stage, the mistakes caught before drawing). One read, then build.

## Procedure

Each step names the engine stage and the file to open.

1. **Stage 0, route.** Name the job family from the table below and write it on the job card in `brief.md`: medium and size, viewing distance, the smallest text, and for social or ad work the family (image-led or offer-led). Open `references/method.md`, section 1.
2. **Stage 1, references.** Follow the family's section in `references/method.md`: juried sources first, the counts to collect and keep, what to measure, the time budget. Measure with the numbers in `references/checks.md`. Write `references.md`.
3. **Stage 2, directions.** For each direction take the style and its AI imitation from `references/styles.md` and the card from `references/mindsets.md` (picker table at its top). Test each idea sentence against the cliches in `references/failure-modes.md`, section 7. A mark or logo also opens `references/marks.md`, section 1, before any shape.
4. **Stage 3, system.** Write the constants before building: sizes and their ratio, faces with a job each, hues and the accent share, grid and axes. For marks the module and clear-space unit (`references/marks.md`, sections 3 and 5). For illustration sets the constants in `references/marks.md`, section 7.
5. **Stage 4, build by route.** Generated plates follow the image-direction skill (`bequite-image-direction`); this skill never generates a mark, exact text or facts. Finish every plate or photo with `references/production.md`: the ordered integration steps, layers, grain, export.
6. **Stage 5, look.** Render at real size, at feed size and on a phone. Run the floors in `references/checks.md` and the tell sweep in `references/failure-modes.md`, counted per piece. A mark runs the four tests in `references/marks.md`, section 4.
7. **Stage 6, judge.** Hand the judge `references/failure-modes.md`, `references/checks.md` and `references/ladder.md` with the piece and the five references.
8. **Stages 7 and 8.** Show the owner the raw board early and the finished piece beside its references in context (wall, feed grid, phone, app icon). The owner's corrections become rules through `/bq-pack taste review`.

## Route by job family

| Family | Method | Mindset cards to start from | Checks that decide most |
|---|---|---|---|
| Poster, cover, social graphic | `method.md` 2 | Swiss grid, Scher, Bass, Hara, Bocai | two size families, text size by distance, accent share, one idea in one second |
| Mark, logo, lockup | `method.md` 3, `marks.md` | reductive modernist, systems standard, feeling-led crafter | 16 px grey share, lockup ratios, overshoot, clear space unit |
| Key visual, hero image, ad | `method.md` 4, `production.md` | product as hero, measuring compositor, painter of light | light side, peak brightness, temperature, contact shadow, grain, image-led or offer-led numbers |
| Illustration or icon set | `method.md` 5, `marks.md` 7 | illustration system builder, systems standard | one stroke weight, size tiers, palette count, contact-sheet review |

## Decision index

| The decision | Open |
|---|---|
| how big the smallest text and the title must be | `references/checks.md` sections 1 and 4 |
| which style, and what its AI imitation looks like | `references/styles.md`, the job's family |
| is this idea one everyone has | `references/failure-modes.md` section 7 |
| symbol, wordmark or monogram | `references/marks.md` section 2 |
| generate the plate or build it | `references/production.md` section 1 |
| the product looks pasted | `references/production.md` sections 2 and 3, `references/checks.md` section 7 |
| print-ready or not | `references/checks.md` section 8, `references/production.md` section 6 |
| which level is this | `references/ladder.md`, the job's section |

## Worked example (2026-12-11, a 4:5 product post with a pasted jar)

A test brief set by the study: a ceramic jar placed on a warm wooden table for a 1080 x 1350 post, the jar cut-out deliberately wrong in every usual way. The naive build pasted it; the finished build ran the integration order in `references/production.md`. Measured on the same product box:

| Test | Pasted | Finished | The set it sits in (target) |
|---|---|---|---|
| Light side (left / right luminance) | 169 / 220, lit from the right | 208 / 161 | 191 / 174, lit from the left |
| Temperature (mean R minus B) | -3.9 | 22.4 | 21.9 |
| Brightest value (99th percentile) | 228 | 216 | 214 to 215 |
| Under the base / beside it | 183 / 190 (floats) | 98 / 189 | darker under |

What the numbers missed and the eye caught: the first contact shadow was 0.96 of the jar's width and poked out as a dark lozenge; 0.80 fixed it. Grain at 3.5% read as speckle, 2.5% as texture. The stage looked more saturated beside the cool jar although its pixels were unchanged, so the stage is judged last. These became steps 8, 11 and the closing rule of the integration order.

## Quality gate

- `brief.md` names the family, the medium, the viewing distance and the smallest text before any reference is collected.
- `references.md` holds at least five kept references with measured numbers from `references/checks.md`, each with its source and year; at least one is juried and from 2025 or later.
- `directions.md` names a style from `references/styles.md` with its AI imitation, and a card from `references/mindsets.md`, for each direction.
- `evidence.md` holds captures at real size and at phone size, the floors table with pass or fail, and the tell count per cluster.
- A mark has its 16 px capture, a one-colour and a reversed version, and at least two in-use mockups.
- A composite records the light side, peak brightness, temperature and grounding numbers of product and stage.
- No measured reference value is used as a target; the report states the level from `references/ladder.md`, never "premium" or "looks human".

## Boundaries

- Never generate a logo, a mark, exact text, prices, dates or a real person's face. Arabic text is set live by a real text engine.
- Learn a manner from references; never trace or copy a piece, a mark or a studio's asset.
- Fonts, plugins and image-model credits are candidates; nothing is installed or spent without the owner's yes.
- Client photos, collected references and generated plates stay in the work folder and are never committed. Generated images are labelled as generated.
- Only the owner confirms level 4.

## References (load on demand)

- `references/method.md`: stage 1 per family, sources, counts, measuring, time, what failed.
- `references/mindsets.md`: 16 cards, the picker, where the masters disagree.
- `references/styles.md`: live styles by family with examples, fits, fails and AI imitations (dated).
- `references/failure-modes.md`: tells by cluster, tool defaults, cliches.
- `references/checks.md`: floors and ranges with source, sample and tag.
- `references/ladder.md`: levels 1 to 4 for a poster, a mark and a key visual, with the owner's verdicts.
- `references/marks.md`: words first, construction, tests, clear space, illustration constants.
- `references/production.md`: compositing order, light and colour match, shadows, grain, layers, export.
