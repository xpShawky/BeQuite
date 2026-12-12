# Web method: stage 1 for a page, a landing page or an app screen

The `bequite-human-taste` loop asks each craft for its research method. This is the one for web jobs ("a site for a restaurant", "a SaaS landing page", "a product page", "redesign this hero"). It extends `reference-first.md` (galleries, what to measure, the first measured table) with what a web study of December 2026 added: name the job first, pick the target before measuring, rank by more than looks, and run the usability check.

Time: 60 to 90 minutes before any design, mostly measuring in a browser. Quick size (one section, a small edit): 20 minutes and 3 references.

## 1. Name the job in four words

Write these four on the job card in `brief.md` before collecting anything. They decide the hero type, the section order and the page length.

| Word | Question | Example answers |
|---|---|---|
| Product type | What is sold or shown? | food ordering, SaaS, developer tool, hardware, hotel, studio portfolio |
| Category familiarity | Does the visitor already know what this kind of product is? | known (a phone, a juice), new (a new kind of tool), unclear |
| The one action | What must the visitor do next? | order, start the free lesson, book, download, contact |
| Market and language | Who reads it, in which language and direction? | Egyptian, Arabic first, RTL; global, English |

Example card: "food ordering, known category, order ahead, Arabic and English". That card already says: product first in the hero, a short home (section 5), a menu-first page, and `bequite-localization-rtl` beside this skill.

## 2. Where to look

| Need | Source | What it gives |
|---|---|---|
| What is striking now | Awwwards Sites of the Day and Site of the Year, filtered by the category tag | jury scores; usability is 30% of the score, design 40%, creativity 20%, content 10% |
| The current craft | Godly, the Framer Gallery, studios' own case studies (Lusion, Active Theory, Studio Freight, Resn, Immersive Garden, OFF+BRAND, Obys, Locomotive, basement.studio) | how strong teams build and explain their work |
| How this product type presents itself | 3 to 5 strong live sites of the same product type | hero order, length, proof, the action |
| What helps people find and act | NN/g and Baymard articles for the page type (home, category page, product page, carousel) | evidence on attention, scrolling, menus |
| Arabic, Gulf or Egyptian work | `bequite-localization-rtl` first | little current Arabic-first web work is rated by juries; most awarded regional sites are English first with a translation |

Only work from 2025 or later counts as the bar. Older work teaches fundamentals. Respect a site's robots rules: measure only pages that allow automated visits.

## 3. Pick the target before measuring

Two different targets came out of the measurements. Mixing them on one page by accident is a failure.

| Measure (median) | Product and marketing pages (n=14) | Award and studio sites (n=28) |
|---|---|---|
| Largest headline | 72 px | 92 px |
| Its line height | 1.0 | 1.0 |
| Its tracking | -0.015 em | 0 |
| Its weight | 475 | 400 |
| Shadows / CSS gradients | 9.5 / 7.5 | 0 / 0 |
| Page length | 12.4 screens | 1 screen (scrolls inside one fixed container) |
| Declared transition | 220 ms | 450 ms |
| Headline in all caps | 0 of 14 | 7 of 28 |
| Smooth-scroll library | 1 of 14 | 17 of 28 |
| WebGL or canvas | 8 of 14 | 19 of 28 |

Measured 2026-12-12 with computed styles. The product numbers describe clarity on product, SaaS and marketing pages; they do not by themselves make a page striking. The award numbers describe sites whose job is to be remembered. Choose by the job card: a shop, a booking flow or a SaaS page takes the first column; a launch, a campaign, an athlete, a studio or a culture site may take the second. Write the choice in `brief.md`. The motion side of the same choice is `web-motion.md` section 6.

## 4. How many, and what to measure

Collect 12 to 20, keep 5, plus one weaker page of the common kind as the low anchor (the engine's rule). Measure each kept page in a browser tool with real emulation at desktop (1440 x 900) and phone (390 x 844); a hidden or 0 x 0 viewport gives wrong values.

Record numbers, not adjectives:

- Type: the largest headline's size, weight, line height (as a ratio) and tracking (in em); the same for a subhead and body; families; weights in use; display to body ratio; phone headline size and line count.
- Rhythm: section count, the repeated section padding, the gap values in use, page length in screens on desktop and phone.
- First screen: hero contents in order, number of text styles, number of actions, whether the next section peeks.
- Header: transparent or solid at the top; what it does on scroll down and back up (`hero-and-header.md` section 3).
- Surface: shadows, gradients, blur (on chrome only or on content), radii.
- Motion: what moves per screen, durations, curves (`web-motion-choices.md`).

Run `../../bequite-frontend-quality/references/tell-sweep.js` for type values and the six hard checks. For page length and section padding:

```js
// read-only: screens tall and the section paddings in use
(() => ({
  screens: +(document.documentElement.scrollHeight / innerHeight).toFixed(1),
  sectionPadding: [...document.querySelectorAll('section, main > div')]
    .map((e) => parseFloat(getComputedStyle(e).paddingTop)).filter((v) => v >= 32)
    .reduce((m, v) => ((m[v] = (m[v] || 0) + 1), m), {}),
}))();
```

A one-screen WebGL site has no meaningful length or section numbers: take one screenshot at low scale, judge it from a live look, and write UNMEASURED for its layout values.

## 5. Page length follows the size of the decision

Measured homes, desktop / phone screens (2026-12-12):

| Product type | Home length | Sample |
|---|---|---|
| Food ordering | 4.5-4.7 / 5.6-6.9 | three national chains |
| Direct-to-consumer shops | 4.1-7.5 / 5.5-7 | three brands |
| Education | 4.6-5.7 / 9.6-10.5 | two platforms |
| Hospitality | 6.4 / 11 | one luxury group |
| Hardware brand home | 6.4 / 7.5 | one |
| SaaS and AI product homes | median about 10-12 | 19 professional homes: median 9.8 / 10.4 |
| Dedicated product pages | 16.7 to 38 | the long scroll is the product |

The shorter the decision (order a meal, buy a known item), the shorter the home. Attention is front-loaded (NN/g eye-tracking: 57% of viewing time in screen 1, 74% in screens 1-2, 81% in screens 1-3), and people scroll on when the top promises what is below. So: show the range and the action in screens 1-3; never spend a full screen on one small idea (content dispersion); menu and category pages lead with products under a thin title, not a tall banner (Baymard); a static hero, not a carousel. "Long pages convert better" and "short is always better" are both unproven: tests go both ways.

## 6. Rank and keep

| Criterion | Keep when |
|---|---|
| Year | 2025 or later for the bar |
| Same job | same product type and same target (section 3) |
| Juried or known studio | a jury award, or a studio with a record |
| What it does strikingly | one thing you can name in a sentence |
| Usability | it passes section 7 |
| Measurable | the numbers above could be read |

Then pick one style on purpose from `web-styles.md` and one or two cards from `web-mindsets.md`. Write `references.md`: each kept page with its URL, date opened, year, the numbers, why kept, and what is seen apart from what is guessed about how it was built.

## 7. The usability check (run it on every kept reference and on our draft)

From a working designer's reviews of award winners and NN/g's research:

1. Can the visitor see the first screen and leave it without a click?
2. How many scroll actions until something changes, and does the scroll speed feel right? (Native scroll; a scroll-linked change within one or two scroll actions.)
3. Is the hero asset clean: no banding, no jank, no stuttering video?
4. Does anything cover content the visitor needs (hover previews, a giant cursor, flashing background type over the action)?
5. Does the visitor know they can scroll and what to do next? (A full-screen hero lets the next section peek.)
6. Can they see all items without repeating one gesture twenty times? (An overview, not one item per scroll.)
7. Is key information visible at rest, not only on hover?

A reference that fails two of these is kept only for one named trait, never as the model.

## 8. What failed in the study, so it is not repeated

- Measuring and then building gave a correct page with no idea. The level is decided at stage 2 (directions) and by comparison, not by the checks (`ladder.md`).
- A page avoided every famous tell and still read as a template: the unchosen type and spacing decisions did it (Bold everywhere, tracking 0, loose line height, no rhythm, identical cards).
- The hero image carried the machine look after the layout was fixed. Imagery needs its own route and its own check (`hero-and-header.md` section 4).
- A rule that copied one brand's headline form produced the pattern it meant to avoid. Hero and section words come from `bequite-hooks-and-copy`, never from this skill.
