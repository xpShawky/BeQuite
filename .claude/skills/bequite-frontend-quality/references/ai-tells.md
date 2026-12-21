# AI tells: the owner's list, validated against real sites (2026-11-21)

The starting list comes from the owner (BeQuite v5 reference-first doctrine, section 6). Each tell was checked on three human-made reference pages with `tell-sweep.js` on 2026-11-21. Result: real sites also trip some tells, so **a hit is a question, not a verdict**. Fix it, or justify it in one line (brand colour, a deliberate choice taken from a named reference). A tell becomes a defect when it is a default nobody chose, or when it dominates (the hero, every heading, every card).

**This list is one generation's habits.** What the current model repeats is in `../../bequite-human-taste/references/model-defaults.md`, dated, with the method to measure it again. Preventing a tell happens before drawing (`../../bequite-human-taste/references/decide-first.md`), not here.

## Web pages

| Tell (owner's words first) | Detector key | Linear | Stripe | Apple AirPods Pro | Typical AI test page |
|---|---|---|---|---|---|
| Purple-to-blue gradients, gradient backgrounds | `purpleToBlueGradients` | 1 | 6 (brand purple `rgb(83,58,253)`) | 0 | 1 (the hero) |
| Soft colour blobs as a page background, often under glass (added 2026-12-21: the owner named it on an app restyled with glass) | `colourBlobBackground` | not run | not run | not run | 4 blobs in 4 hues on the rejected app; 0 on four pages made by one idea |
| Gradient headline text | `gradientHeadlineText` | 0 | 0 | 0 | 1 |
| "01 / 02 / 03" labels above every section | `numberedSectionLabels` | 0 | 1 | 0 | 3 |
| Thin body font with every heading bold (two weights everywhere) | `thinBodyBoldHeadings` | no (400 body / 510 headings) | no (300 body / 300 h1) | no (400 / 600) | body 300 / headings 800 |
| Glass cards everywhere | `glassCards` | 0 | 1 | 1 | 3 at desktop |
| Centred hero, three feature cards, testimonial grid | manual | no | no | no | yes |
| Emoji as icons | `emojiAsIcons` | 0 | 1 | 0 | 0 |
| One radius and one shadow for everything | `oneRadiusEverywhere` | no (9999, 8, 12, 4 px) | no (4, 6, 1 px) | no (28, 36, 10 px) | 24 px only |
| Perfect symmetry | manual | | | | |
| Vague copy ("Unlock the future", "seamlessly streamline") | manual, plus the writing tells | concrete | concrete | concrete | vague |
| Badge or eyebrow label above the H1; 4-5 text styles in the first screen | manual | | | | |
| Abstract hero art (glow lights, blobs, floating shapes) instead of the product | manual | | | | |
| A generated glossy 3D product on a soft radial or linear gradient stage (added 2026-12-11 from the owner's verdict) | manual | | | | |
| Coloured top or left edge on rounded cards ("fingernail" cards); borders on every block | `leftBorderNoteBoxes` catches the left edge | | | | |
| Stat banner, 1-2-3 steps, identical icon cards | manual | | | | |
| The unchosen-decision cluster: every heading 700, tracking 0 at display, line height above 1.15 on the largest headline, no section step | `productPageChecks` | pass (2026-12-11) | pass (2026-12-11) | not run on this page; three other Apple pages pass | the three rejected pages of an ordering site failed 3, 3 and 2 hard checks |

What the references did instead (measured):

- **Headlines** are not bold-800. Linear h1 64 px, weight 510, tracking -1.408 px (-2.2%), line-height 1.0. Stripe h1 48 px, weight 300, tracking -0.96 px (-2%). Apple h1 28 px weight 600 (the big type lives in h2-level display sizes up to 96 px).
- **Weights** are three to five steps, odd values included (Linear 400, 510, 590; variable fonts).
- **Inter is not a tell by itself.** Linear runs Inter Variable (381 of 473 text nodes). The tell is Inter at default tracking with weight 300 body and 800 headings.
- **Radii** follow component size: small controls 4 to 8 px, cards 12 px (Linear) or 28 px (Apple), pills 9999 px.
- **Text colour** is a ramp, not white and grey: Linear uses four greys from `rgb(98,102,109)` to `rgb(247,248,248)`.

## What the detector studies add (read 2026-12-12)

| Study | Sample | Result | What it changes here |
|---|---|---|---|
| Adrian Krebs, "design slop": deterministic browser checks, no model judging (open detector, 14 checks) | about 1,590 sites posted to a public launch board | 4 or more patterns: 22%; 2-3: 32%; 0-1: 46%. Patterns: centred Inter hero, gradients, coloured glows, badge above the H1, coloured top or left card borders, identical icon cards, 1-2-3 steps, stat banners, emoji nav, glassmorphism | **target 0-1 patterns per page.** One hit is a question; two or more on one page is the machine-made level (`../../bequite-frontend-design-system/references/ladder.md`) |
| A studio's audit of 60 young startup homepages at 1440 px (the studio sells custom sites: seller bias) | 60 | median 2 patterns; gradients on 26; centred headline on 33 of 59; no coloured button on 31; 39 of 60 carry 3 or more of six first-screen traits | **sameness comes from unchosen decisions**, not only from effects; their fix starts with the real product in the first screen |
| Berkeley Haas, people judging AI-made ads (2025, abstract only) | sample not stated | people spot AI-made work about 64% of the time; work **perceived** as human rated higher on every measure | the penalty is for looking machine-made (PARTLY: abstract only) |
| Anthropic's own frontend guidance about its models' defaults | named clusters | Inter, Roboto or Arial with purple on white; cream with a serif and terracotta; near-black with an acid accent; a SaaS card kit with soft shadows and gradient washes; fade-and-slide-up on every section | a default cluster is a tell even when each part looks fine; "spend your boldness in one place" |

A page measured in the 2026-12 study avoided every famous tell above (no purple, no glow, no emoji, no gradient) and was still rejected: it kept the decisions no list names, the cluster in the last row of the web table. A tell is prevented by the decision made before the work (type, spacing, imagery, motion family in the DNA), not by a ban afterwards.

## Presentations and documents (owner's list)

- Note boxes under paragraphs with a coloured left border (orange, yellow) and a "Pro tip" or "Key takeaway" label (`leftBorderNoteBoxes` catches the border).
- A title plus three bullets on every slide; every slide in the same layout.
- Emoji bullets.
- A summary slide that repeats the deck.

## Motion

The same ease on everything · fade-and-scale for every entrance · cuts that ignore the beat · letter-by-letter typing with no reason · glow on everything · a whoosh on every move · a camera that drifts with no motive · zooming in too far.

Web motion, measured on 16 sites (2026-12-11) and 8 current Sites of the Day (2026-12-12); the fix for each is in `../../bequite-frontend-design-system/references/web-motion-choices.md` section 5:

| Tell | Check |
|---|---|
| every heading, paragraph and card fades up on scroll | count animated elements per screen in a scroll recording; product pages: one hero move plus at most one supporting move |
| slide-ins overshoot because no transition was set (the Motion library's default x/y spring overshoots about 12%) | grep `animate=` without `transition`; play at 0.25x |
| 0.6-1 s durations on menus, cards and buttons | UI 150-300 ms |
| `ease` or `ease-in-out` defaults and a different curve per component | one curve family, named tokens |
| reveals that replay on every pass; a preloader that hides the headline on a product page | one-shot; headline at first paint |
| smooth-scroll library and wheel hijack on a product page | native scroll unless the brief is an experience site |

## Copy on pages (from the writing tell list)

Inflated importance ("a testament to"), groups of three, "not just X but Y", promotional adjectives ("cutting-edge", "seamless"), vague claims with no number, a closing line that states the moral. Source: Wikipedia "Signs of AI writing" (sections Content, Language and grammar, Style).

## Images

Plastic skin, garbled text, mirrored faces, the generated sheen, a glossy 3D product floating on a gradient stage. The fix is the route, not a ban on generation: the real product photo or screen where it exists; otherwise an art-directed plate (`bequite-image-direction`) finished in layers with the exact parts set by hand (`../../bequite-human-taste/references/route-by-strength.md`). Judge the image beside the kept references, at real size.

## How to run

1. Open the page in a browser tool at desktop width, then at a phone width (375 x 812). Measure only in a visible or emulated viewport: a hidden pane reported `0x0` and wrong layout values on 2026-11-21.
2. Run `tell-sweep.js` (same folder) in the page. It is read-only.
3. For each hit: fix, or write one line of justification naming the reference or brand rule. `productPageChecks` holds the six hard type-and-rhythm checks; a `true` is a failure on a product or marketing page and a question on an award or studio site. Tested 2026-12-12 on two local pages: a page set the rejected way (72 px Bold, line height 1.3, tracking 0, body 19 px, 48 px sections, `transition: all`) returned six failures; the same page set to the measured ranges returned none.
4. Count the patterns on the page (web table plus the manual rows). Target 0-1.
5. Do the manual rows by looking at the full-page screenshot next to the references.
