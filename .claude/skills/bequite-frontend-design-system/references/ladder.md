# The ladder for web work: what levels 1 to 4 look like on a page

The engine's ladder (`../../bequite-human-taste/references/ladder.md`) gives every piece two marks: checks (pass or fail) and a level (by comparison, never by points). This file says what each level looks like for a page, an app screen and web motion, and retells the owner's verdicts from the December 2026 study so the boundaries have real cases. Only the owner confirms level 4; the agent never calls its own page premium.

## 1. Web pages and app screens

| Level | What it looks like on a page | Typical evidence |
|---|---|---|
| 1 Machine-made | two or more patterns from `../../bequite-frontend-quality/references/ai-tells.md` on one page (centred hero with an eyebrow badge, identical icon cards, a gradient wash, fade-up on every section), or tool defaults left in place (the model's default font, one Bold weight, tracking 0, the library spring), or a hero image with the generated sheen | tell count 2 or more; `productPageChecks` failing; picked as the machine piece in the line-up |
| 2 Correct | passes the checks in `visual-qa-checklist.md`, 0-1 tell patterns, real states, contrast and targets right; but swap the brand and nothing else has to change; no idea visible in one second; the hero could belong to any shop of its kind | every hard check passes; fails the swap test |
| 3 Professional | one clear idea carried from the hero down; a page style and a motion style from `web-styles.md` chosen on purpose and named; type, rhythm and imagery each a decision with a reference behind it; holds beside five same-category pages of this year at the same size, desktop and phone | ranks in the line-up among the references; each difference from them is a written choice |
| 4 Premium | level 3, plus craft that rewards a second look: imagery made for this page, a signature motion that carries meaning, type that is the brand; not picked as the machine piece and in the top half of the five references | the owner's words |

Swap test for a page: replace the business name and product photos with a competitor's. If the layout, the hero composition, the palette logic and the motion all still fit, the page has no idea of its own.

## 2. Web motion

| Level | What it looks like |
|---|---|
| 1 | everything fades up on scroll; library-default overshoot; 0.6-1 s on menus; a different curve per component; a preloader hiding the headline on a product page |
| 2 | motion within the ranges in `web-motion-choices.md`, one curve family, reduced motion handled; but the motion says nothing about this product |
| 3 | the right target for the brief (`web-motion.md` section 6); one motion per screen that shows the product (product target) or one signature curve and one world (experience target); counts and durations within the top reference's range |
| 4 | a motion the visitor remembers and could describe, tied to the brand's idea, that never costs usability (the jury check passes) |

## 3. The owner's verdicts, retold (December 2026)

**An ordering page for a small food shop, version one (before).** The page avoided the famous tells: no purple, no glow, no emoji, no gradients, no shadows. It still read as a template. Measured against the strong pages: every heading at Bold 700 (sizes from 12 to 52 px, all Bold), tracking 0 at every size, line height 1.3 on the 52 px headline and 1.7 on body, headline to body ratio 2.6, the home built as one block with section padding of 0 to 48 px, 57 bordered blocks and 27 filled buttons on the home. It failed 3, 3 and 2 hard checks on its three pages (the final count; an earlier draft said 3 each). Level 1 to 2: the cause was unchosen decisions, not effects.

**The same page rebuilt with the measured rules (after).** Hard check failures went from 3, 3 and 2 to 0, 0 and 0 (home headline 88 px at weight 500, line height 1.02, tracking -0.022 em; body 17 px at 1.47; one section padding of 144 px desktop and 108 px phone; filled buttons 27 to 3, bordered blocks 57 to 7). The owner: "very professional", a big difference. But the hero still read as AI: a generated glossy 3D cup on a soft orange gradient stage, carried over from the old site's assets. Level 2 to 3 on layout, level 1 on the hero image. Lessons: imagery needs its own direction and check; the gradient-stage product became a named tell.

**Three hand-built hero directions (second verdict).** Built quickly by hand to replace the image:

| Direction | The owner's reason for rejecting it |
|---|---|
| purple headline text on a purple field with the cup | the colours do not look good together |
| the fruit's name set large in a plain font | "no design": a word in a default face is not a designed hero |
| the product in front of a big word behind it | it is what everyone does; nothing felt |

What he asked for instead: this kind of hero is made in an image editor, and only after visual feeding (collecting and ranking current references first). He allowed image generation with an art-directed prompt written from our own thinking, which can give a more professional photograph than a hand build. Those reasons became three checks at stage 2: colour pairs are tried on the real image before showing; a word used as the hero needs lettering or type chosen for it; a composition everyone uses must be named as such and beaten, not reused. The route is now `../../bequite-human-taste/references/route-by-strength.md` with `bequite-image-direction`.

**A related verdict from another craft (a typography poster):** every measurable default was removed and every check passed, and the owner said "no design at all". On the web this is the same lesson: correct is the floor, and the level comes from the idea and the comparison.

**On page length.** The owner held that a first page should be short so people do not get bored. Measured: partly right. People do not leave because a page is long; they stop when the top does not promise what is below. For food ordering he was right on the numbers (three national chains' homes run 4.5-4.7 desktop and 5.6-6.9 phone screens), while SaaS homes run about 10. Length follows the size of the decision (`web-method.md` section 5).

## 4. Who decides each boundary on a web job

| Boundary | Decided by | With |
|---|---|---|
| 1 or 2 | stage 5 checks | `visual-qa-checklist.md`, `design-continuity-checklist.md`, `tell-sweep.js`, the tell count |
| 2 or 3 | the judge at stage 6 | the page unlabeled among the five references at the same size, desktop and phone; the field audit of `directions.md` |
| 3 or 4 | the owner at stage 7 | the side-by-side board |

Delivery bar: level 3 by default; level 4 when the brief says flagship; level 2 only for utility screens (an admin table, a settings page) that the owner accepts as such in `brief.md`.

## 5. Deliberate deviations seen in strong web work

A deviation counts only when it is named in `directions.md` before the judge sees the page, serves the idea, and a reference does the same. Measured examples that would fail a product-page check and are right in their target:

- Display line height 0.81-0.90 on an all-caps award page (Site of the Year 2025): the lines lock into one block.
- Tracking 0 at 92 px on award pages (median of 28): they tighten with size and line height instead.
- Brand gradients (one payments site ships 22) and 10-22 shadows on SaaS pages that show UI mockups.
- A preloader or gated first screen on an experience site (9 of 18 read winners).
