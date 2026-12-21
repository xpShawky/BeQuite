# Arabic type and layout

How professionals choose and set Arabic, from the 2026-12 study: 24 captioned talks by type designers and juries, W3C ALREQ, Apple's WWDC22 session, and 15 Arabic brand pages measured on 2026-12-11. Talks from 2017 to 2022 teach fundamentals of setting and construction; current style is in `styles.md`. Tags: FACT (official page or a verifiable fact), PRACTITIONER (a named professional's judgement), MEASURED (our script on live pages), INFERENCE (our step), UNVERIFIED (one weak source).

## 0. The order of decisions

1. **Job first, then style.** Fast reading, a headline that must shout, a poem, a brand voice, a UI label: each wants a different Arabic style. Nadine Chahine: function first, aesthetic second (PRACTITIONER, TEDxUAL). Wael Morcos: ask what it is for, where it is used and beside which fonts before anything is drawn (PRACTITIONER, Tasmeem Doha podcast 2024).
2. **Arabic leads, Latin follows** when both scripts appear. Arabic has more behaviour to solve (joins, marks, baselines); if the Latin system is set first, the Arabic gets bent to it (PRACTITIONER, Morcos; Pascal Zoghbi, ATypI 2023).
3. **License a family; do not tweak it.** Opening a font and nudging curves is the worst way; building Arabic from cut Latin pieces is the second worst (PRACTITIONER, Morcos). A custom face for every brand is out of scope for normal jobs.
4. **Judge words and paragraphs, never single letters.** Set a three-line paragraph and one long test word that hits alif, loops, kaf, waw, the teeth of sin and several finals (PRACTITIONER, Chahine; Morcos).
5. **Check in the real app at the real size.** Support for kashida, marks and joins differs by software: InDesign is the strongest, Illustrator weaker, and English-first apps clip stacked marks (PRACTITIONER, TDC Arabic jury; Morcos).

## 1. Which Arabic style for which job

Free faces by voice, seen side by side, and why Cairo to Alexandria is not a change: `../../bequite-human-taste/references/choosing-type.md`.

Arabic has no serif and sans axis. The working split is **solid** (constructed, Kufi-based) against **fluid** (pen-based: Naskh, Thuluth, Ruqaa, Nastaliq). Contrast in a brand line comes from mixing those (PRACTITIONER, Morcos, Kristyan Sarkis, Lara Captan).

| Job | Choose | Avoid | Why |
|---|---|---|---|
| Long reading (articles, course pages, captions over two lines) | Naskh-based text faces (Amiri, Noto Naskh Arabic, Lyon Arabic; IBM Plex Sans Arabic is Naskh-built with low contrast) | Kufi display faces; swash faces | Naskh is what readers learned to read in; Chahine's eye-tracking PhD found calligraphic complexity costs reading time (FACT) |
| UI and small text | SF Arabic on Apple platforms, IBM Plex Sans Arabic, Dubai Font, or the brand's UI cut | thin weights; faces without positional forms; the word-processor default | small-size cuts add width, contrast and room for marks (FACT, Apple) |
| Headline, display, campaign | a Kufi-based modern sans in heavy weights, a heavy display face, or custom lettering | square-Kufic grid lettering for anything that must be read | square Kufic was wall ornament "never meant to be read", and grid-built logos look Latin (PRACTITIONER, Sarkis) |
| Brand voice, ceremony, poem, luxury | fluid display: Thuluth- or Diwani-based, Ruqaa, or a calligraphic-typographic hybrid | the same swash face for body text | beauty and occasion, but slow to read |
| Children, religious or learning text | faces with full mark support and room above and below | UI cuts with squeezed vertical metrics | marks are needed there and need room |

What the region's brands ship (MEASURED, 15 pages, 2026-12-11): IBM Plex Sans Arabic on three Gulf brands, Neo Sans Arabic as one face for everything at a Saudi bank, Rubik, GE SS Two, 29LT Azer on an Egyptian fintech, GT America Arabic Black for a Saudi fintech headline, and custom faces at two Egyptian banks and a UAE ride app. Two Egyptian pages rendered Arabic in Segoe UI or a Helvetica fallback: a template signal.

## 2. Setting numbers and digits

- **Digit system.** Egypt and Saudi Arabia read both systems (FACT, Apple); the Maghreb uses Western only. Default to **Western digits** for Egyptian and Gulf commercial web, app and social work: 9 of 10 measured Arabic brand pages with digits, and all 7 Egyptian and Gulf grids with numbers ("834 جنيه", "30%", "25 DEC") used them (MEASURED). Use **Arabic-Indic** for government, religious, legal or print-formal work, or when the client already does; Apple's own Arabic slides use "٥٠٪", and bilingual public signage often does (FACT). One system per piece: mixing reads as careless.
- **Telecom and retail are number-led.** A Gulf telecom's 2012 typeface gave its numerals special design attention because prices and discounts fill the ads (PRACTITIONER, the agency's published case). Choose a family whose digits hold at hero size.
- **Percent and currency.** In Arabic text order the percent sign and number sit with no space; the currency word or symbol follows the brand's own writing ("جنيه", "ر.س") (FACT, ALREQ 6.1.4). For the new Saudi riyal symbol, check the font renders it; one global retailer puts a riyal-symbol font first in its stack (MEASURED, 2026-12-11).
- **Punctuation.** Arabic comma ، question mark ؟ semicolon ؛ (FACT). No authority on spacing around them was found after four sources; follow the publisher or the brand.
- **A Latin word or number at a line end.** Isolate the run and check the sentence end in a browser; the bidi algorithm moves neutral characters to the wrong side (FACT, ALREQ 3.2.1).
- **Code.** Pin the digit system in the locale tag: `ar-EG-u-nu-latn` or `ar-EG-u-nu-arab`. In the same runtime `ar-EG` defaults to Arabic-Indic and `ar-AE` to Western (measured, Node v24.12.0, 2026-11-21).

## 3. Pairing Arabic with Latin

- **One family for both scripts is the default.** A Gulf telecom's custom face covers Latin and Arabic (press release, re-opened 2026-12-12); an Egyptian bank's 2023 face was drawn in both scripts in parallel by a Cairo studio; a Saudi fintech's wordmark was redesigned in Arabic first and the English added after (foundry page). The same habit was measured in Japan and Korea. A second family needs a named reason.
- **The coverage trap.** A family that "supports Arabic" may carry no Latin. Noto Sans Arabic supports Arabic and Urdu only; its Latin is a separate family (FACT, Adobe Fonts details, 2026-12-12). Tajawal covers 16 languages including English; Cairo covers 27. Check language support before pairing.
- **Matching an existing Latin brand face: four checks** (PRACTITIONER, Morcos, AUC Cairo 2022): (1) contrast axis: Latin is thick in the verticals, Arabic in the horizontal baseline strokes; (2) Arabic has no x-height: the loop zone near the baseline plays that role; (3) dot shape: round, diamond or square, chosen to sit with the Latin (round dots soften); (4) counters and rhythm: Arabic counters are triangular, rhythm comes from the stems. Translate the logic of the Latin; never cut and paste its parts.
- **Size.** Arabic fonts are drawn to match Latin lowercase. Beside Latin capitals, set Arabic about **+10%** (FACT, Apple, frame-confirmed). In a family drawn as a pair, 0% extra and correct by eye. The common advice "Arabic 10 to 25% bigger" has no primary source after six searched; it is not shipped as a number. In bilingual signs give Arabic more presence by size or weight; heavier weights make Arabic look bigger, not only thicker (PRACTITIONER, Sarkis).

## 4. Emphasis and hierarchy without Latin habits

| Latin habit | Arabic replacement | Source |
|---|---|---|
| italic | a second Arabic style with the same metrics (a Naskh text face with a Ruqaa emphasis face), a redrawn slanted cut, or weight | PRACTITIONER, Chahine via thoughtbot; ATypI 2025 panel; Morcos |
| forced slant | never: Naskh leans one way and Ma'il Kufic the other, and a machine slant makes baa and jeem look alike | same |
| ALL CAPS | Arabic has no case: use size, weight, colour or a display style | FACT, Apple |
| tracking for an airy "premium" look | space from size, line height and margin; never letter-spacing, which breaks the joins | FACT, Apple; PRACTITIONER, Zoghbi |
| stretching letters for drama | one drawn kashida in a title or logo, never several flat tatweel characters | PRACTITIONER, Sarkis; Morcos |
| underline | weight or colour; no source uses underline (UNVERIFIED) | - |
| effects per letter | opacity, gradients and glows on the whole word or line; per-letter effects show seams at the joins | FACT, Apple |
| shouting in Egyptian social copy | repeated letters in dialect ("بكتيييير") are a native habit; dialect copy only, never formal | MEASURED, an Egyptian telecom grid |

## 5. Bilingual layouts and lockups

- **Centre** a bilingual lockup so neither script has to start first (PRACTITIONER, Morcos, TDC 2019).
- **Stack, do not chain.** Arabic and Latin on separate lines, each reading in its own direction; Arabic on top in Arabic-first markets (PRACTITIONER, Morcos Key's DADU mark; Sarkis on museum signage).
- **Latin product names stay Latin** inside Arabic copy ("iPad mini", "6GB", "Android Pay"), isolated for bidi (MEASURED, a Saudi and an Egyptian telecom grid). Do not transliterate a name the audience types in Latin.
- **Books and long documents.** Pick the primary language and nest the other, or make a book that opens from both covers. Avoid facing centred columns, which are harder to read (PRACTITIONER, Morcos).
- **Logo translation is often required by law** (shop signs in the local language), so plan the Arabic mark from day one (FACT, Morcos Key, 2022).
- **A native reader at the decision table** for any Arabic version of a Latin brand. Non-native designers do excellent Arabic when they research; the rule is about review, not birth (PRACTITIONER, TDC Arabic jury).

## 6. What mirrors and what does not

| Mirrors (it points or runs) | Does not mirror (it is a thing) |
|---|---|
| reading order, navigation, carousels, back and forward arrows, progress bars, sliders, list indents, steppers | photos, video, backgrounds, logos, clocks |
| charts and scales where time or value runs along an axis | media play controls, a magnifier, a checkmark |
| paragraph alignment (right), the whole page grid | physical objects and real-world standards; "the sun still rises in the east" (Apple) |

Source: FACT, Apple WWDC22. Tables: a `dir` on a table reverses its column order; check that this is wanted.

## 7. Tool notes (route by strength)

- **Arabic is set live by a real shaping engine:** a browser, InDesign, Illustrator or Photoshop with the Middle Eastern composer, After Effects with a shaping-aware text layer. Every word must join and the lam-alef ligature must form; type "مستشفى" and "لا" as the test.
- **An image model never writes Arabic.** Image models are trained mostly on Latin text and produce disconnected, mirrored or invented letters (UNVERIFIED as a measured benchmark across generators; supported by a published case study abstract and user reports; the rule stands anyway because the cost of a wrong letter is total). Generate the picture without text, set the Arabic after. See `bequite-image-direction`.
- **Check rendering in the target app.** A face that shapes in the browser may break in a design tool; InDesign handled kashida and marks best in the jury's experience.
- **Motion:** animate words or lines, never letters with separate boxes; scrub the joins frame by frame (`bequite-kinetic-type`).
- **Variable elongation axes** exist in a few new Arabic families; tool support in motion and image editors is weak. Watch, do not depend on (re-check 2027-12).
