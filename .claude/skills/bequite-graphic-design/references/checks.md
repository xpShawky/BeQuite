# Checks: the floors for stills

Every line is a floor or a range, with its source, its sample where known, and a tag. These are never targets. Passing every check proves the piece is correct; it says nothing about its level (`ladder.md`). A measured value copied as a setting reproduces the work it was measured on: the product-height range below is one brand's press images, the social numbers are six brands' feeds. Compare against them; do not aim at them.

Tags: **FUNDAMENTAL** holds across years (reading science, physics, print mechanics). **CURRENT** describes strong work now, carries a date and is re-checked after 120 days.

## 1. Text size by viewing distance and medium

The rule under all media (FUNDAMENTAL; Legge and Bigelow 2011, a review of vision science and typography): running text reads at full speed when its x-height subtends about 0.2 to 0.3 degrees; the fluent range runs to about 2 degrees; above 2 degrees is display, a design choice, not a legibility one. As a length: running-text x-height = viewing distance x 0.0035 to 0.005.

| Medium | Distance | Floor and running text | Source | Tag |
|---|---|---|---|---|
| Social post, 1080 px wide, full width on a phone | about 37 cm (one study, UNVERIFIED) | smallest text about 30 px; running text 44 to 60 px (about 2.2% and 3.5 to 4.5% of a 1350 px height) | converted from Apple's 11 pt minimum and 17 pt body at about 2.8 px per pt | FUNDAMENTAL (inference from fact) |
| Book, brochure | 40 cm | 9 to 12 pt body by the face's x-height; Vignelli sets 8 to 12 pt by column width | Legge and Bigelow; *The Vignelli Canon* | FUNDAMENTAL |
| Poster read close | about 1 m | information text about 20 to 28 pt | inference from the angle rule | FUNDAMENTAL |
| Poster, sign or outdoor read from afar | per placement | cap height = distance / 360 is the glance floor; distance / 200 reads comfortably | US highway legibility guidance (FHWA) | FUNDAMENTAL |
| Video frame, 1080p | about 3 m | floor 24 px, body 40 px or more | Apple tvOS guidance | FUNDAMENTAL |

## 2. Contrast

| Text | APCA (preferred on dark and coloured stages) | WCAG 2 | Source | Tag |
|---|---|---|---|---|
| Body text | Lc 75 minimum, Lc 90 preferred; Lc 75 only from 24 px at weight 300, 18 px at 400, 16 px at 500, 14 px at 700 | 4.5:1 | APCA documentation; W3C | FUNDAMENTAL |
| Other readable text | Lc 60 | 4.5:1 | APCA | FUNDAMENTAL |
| Headlines (36 px normal or 24 px bold) | Lc 45 | 3:1 large text | APCA; W3C | FUNDAMENTAL |
| Very large bold text | Lc 90 is a suggested maximum (glare) | | APCA | FUNDAMENTAL |
| Dividers, disabled text | Lc 15 and Lc 30 | | APCA | FUNDAMENTAL |

WCAG 2 ratios overstate contrast on dark colours; check dark stages with APCA. White text on yellow or light orange fails both; use a dark tint of the same hue.

## 3. Line height and tracking by size

| Size band | Line height | Source | Tag |
|---|---|---|---|
| Body | 1.4 to 1.5 on screens; 120 to 145% in print | Spectrum, Fluent, Carbon tokens; *Practical Typography* | FUNDAMENTAL |
| Headings | 1.2 to 1.35 | design-system tokens | FUNDAMENTAL |
| Display | 1.0 to 1.15 | design-system tokens | FUNDAMENTAL |
| Short print blocks | down to about 112% is a known practice (Vignelli); not for long screen text | *The Vignelli Canon* | FUNDAMENTAL |
| Caps and small caps | tracking +5 to 12% | *Practical Typography* | FUNDAMENTAL |
| Large display | slight negative tracking | Carbon, Tailwind tokens | FUNDAMENTAL |
| Line length | 45 to 75 characters, 66 ideal; up to 90 tolerated | Bringhurst; Butterick | FUNDAMENTAL |

Arabic line height and the no-tracking rule are in `bequite-localization-rtl`.

## 4. Poster and social scale

| Check | Range | Sample and source | Tag |
|---|---|---|---|
| Distinct type sizes on a poster | 2 on Swiss work, 2 to 3 elsewhere; current work 1 to 3 in 78% of pieces | 14 classic pieces measured; 52 current pieces by eye (2025-26) | FUNDAMENTAL (classic) / CURRENT |
| Biggest type, words as hero | cap height 11 to 20% of the height (median 13%) | 14 classic pieces | FUNDAMENTAL |
| Biggest type, image as hero | 2.5 to 4.5% | same | FUNDAMENTAL |
| No middle family | nothing between 5% and 11% beside an equal picture | same | FUNDAMENTAL |
| Biggest type in current pieces | 1.5 to 70% of the height, median about 10.5%; a fifth above half the sheet | 40 measurable of 52, eye estimates, 2026-12-12 | CURRENT |
| Hues per piece | 2 to 4 including the stage (classic); current work commits to 3 or fewer or to 6 or more | 14 classic; 52 current | FUNDAMENTAL / CURRENT |
| Accent area | under 3% on the classic posters | 14 pieces | FUNDAMENTAL |
| Distinct left edges (text axes) | 1 to 3 | classic sample | FUNDAMENTAL |
| Product as hero in launch visuals | 80 to 94% of the image height, no type in the image | one brand's press images | CURRENT, one brand: do not copy |
| Image-led social posts | headline about 3% of height; text on at most 2 of 5 posts; saturation about 30% | 3 global brands, Dec 2026 | CURRENT, sample |
| Offer-led social posts | key word 8 to 16% of height; second line 4 to 6%; levels 2 to 3 times apart; saturation 44 to 64% | 2 regional brands, Dec 2026 | CURRENT, sample |
| Feed canvas | 1080 x 1350 (4:5); the profile grid shows a 3:4 crop | used in the study; UNVERIFIED against the platform's help page | CURRENT |

When two rows disagree, the distance floor in section 1 wins. The image-as-hero range (2.5 to 4.5%) describes pieces read at arm's length; on a street poster read from metres away, the smallest text that must be read still meets cap height = distance / 360, even when that pushes it above the range.

## 5. Marks and lockups

| Check | Range | Sample and source | Tag |
|---|---|---|---|
| The 16 px test | half-covered grey pixels under about 25 to 30% of the ink; still recognisable at 1:1 | 2 test marks (85% thin, 31% solid); published marks 7 to 34% | FUNDAMENTAL |
| Thinnest stroke | about 1/16 of the mark's box or thicker (1/40 is 0.4 px at 16 px) | arithmetic plus the test | FUNDAMENTAL |
| Ink share of the symbol's box | 36 to 72% for most symbols | 13 tech symbols | CURRENT |
| Symbol height beside the name | 1.0 to 2.0 times the letter height (median 1.58) | 7 official lockups | CURRENT |
| Gap symbol to name | 0.22 to 0.46 times the letter height (median about a third) | 7 lockups; agrees with a designer's own method | CURRENT |
| Vertical alignment | centred on the letters (within 0.07) or exactly as tall | 7 lockups | CURRENT |
| Overshoot of round parts | 1.2 to 1.8% of the letter height | 6 official wordmarks | FUNDAMENTAL |
| Clear space | a unit taken from the mark, 0.25 to 2 times its height | 15 brands that publish a unit | FUNDAMENTAL (the unit) / CURRENT (the amount) |
| Minimum size | symbol alone 12 to 24 px; lockup 70 to 80 px wide; print 5 to 10 mm symbol, 20 to 28 mm lockup | brand guideline pages, 2026-12-11 | CURRENT |

## 6. Gradients

| Check | Range | Source | Tag |
|---|---|---|---|
| Interpolation | OKLab or OKLCH, or pre-computed stops | CSS Color 4; Josh Comeau | FUNDAMENTAL |
| Far hues | add a middle stop above about 90 degrees of hue apart | test threshold, inference | FUNDAMENTAL |
| Midpoint chroma | not below about 60% of the endpoints' mean | inference, to calibrate | FUNDAMENTAL |
| Banding | runs of identical 8-bit values over 8 px fail on a clean ramp | worked example (band width = span / levels crossed) | FUNDAMENTAL |
| Bit depth | work in 16 bits, dither about one level when going to 8 bits; dither added before a lossy export is lost | Adobe documentation | FUNDAMENTAL |

No source gave a noise percentage for gradients; none is set here.

## 7. Compositing

| Check | Range | Source | Tag |
|---|---|---|---|
| Light side | product and stage agree | proof 2026-12-11 | FUNDAMENTAL |
| Peak brightness | product's 99th percentile at or below the stage's brightest value near it | proof (216 against 214 to 215) | FUNDAMENTAL |
| Colour temperature | mean R minus B within about 3 of the stage near the product | proof (22.4 against 21.9) | FUNDAMENTAL |
| Grounding | clearly darker under the base than beside it; contact shadow attached | Kersten lab demo; proof (98 against 189) | FUNDAMENTAL |
| Contact shadow width | about 0.8 of a rounded base's width | proof | FUNDAMENTAL |
| Shadow softness | sharp at contact, softer with distance | penumbra geometry | FUNDAMENTAL |
| Shadow opacity and colour | about 50 to 65%, colour sampled from a real shadow | one compositor's method | FUNDAMENTAL |
| Edge ring | the 3 px outside the edge close to the stage's value | proof (178 to 68 on a stage of 54) | FUNDAMENTAL |
| Grain | one layer over picture, under type; about 2 to 2.5% mono noise at 1080 to 1350 px; 3.5% read as speckle | proof | FUNDAMENTAL |
| Light direction default | top-left about 20 degrees from vertical when the scene does not decide | Sun and Perona (the eye's prior) | FUNDAMENTAL |

UNVERIFIED and not used as a check: that viewers forgive light direction more than grounding (the papers were not opened).

## 8. Print

| Check | Range | Source | Tag |
|---|---|---|---|
| Bleed | at least 3 mm; by script in a vector editor round up to 9 pt (3.17 mm), because one version truncated 3 mm to 8 pt (2.82 mm) | printer practice (source not re-read: UNVERIFIED); truncation proved | FUNDAMENTAL |
| Live area | type at least about 15 mm inside the trim in the study's proof | inference | FUNDAMENTAL |
| PDF | PDF/X-4 keeps live transparency and colour profiles | standard's scope, not re-read: UNVERIFIED | FUNDAMENTAL |
| Fonts | embedded as a subset, set by PostScript name | proof | FUNDAMENTAL |
| One designer's A4 set-up, for reference | 3 mm bleed; margins 15 mm, 25 mm at the foot; 4 x 8 grid, 5 mm gutters; captions 8 / 10 pt | one designer | FUNDAMENTAL |

Left out as DOUBTFUL: the 60-30-10 colour rule (no origin found), modular or golden-ratio type scales as rules, a fixed opacity ladder for text, "an odd number of objects", tinted greys as a rule.
