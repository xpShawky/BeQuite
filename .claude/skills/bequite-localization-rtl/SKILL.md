---
name: bequite-localization-rtl
description: Sets Arabic and bilingual Arabic-English work right for Egyptian, Saudi, Emirati and wider Gulf audiences. Covers direction and bidi in markup, what mirrors, digits, dates, currency and plurals, Arabic type choice and setting, bilingual lockups, market codes, and the Arabic copy register (Fusha, Egyptian or Gulf) with transcreation instead of translation. Supplies the craft files the bequite-human-taste loop asks for - mindset cards, live Arabic styles with their AI imitations, failure modes, measured checks and a level ladder. Use whenever output is in Arabic or for a MENA audience (a page, an app, a deck, a post, a poster, a logo, a course, an email), or when the user says "make it Arabic", "RTL", "bilingual", "translate this to Arabic", "Egyptian dialect", "for the Saudi market", "the Arabic letters look broken" or "the Arabic reads like a translation". Attaches beside the craft skill; it never replaces it.
last_verified: 2026-12-12
sources:
  - https://www.w3.org/International/questions/qa-html-dir  # dir in markup, not CSS (read 2026-11-21)
  - https://www.w3.org/International/articles/inline-bidi-markup/  # isolating mixed-direction runs (read 2026-11-21)
  - https://www.unicode.org/reports/tr9/  # the bidi algorithm and isolate controls (read 2026-11-21)
  - https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_logical_properties_and_values  # logical CSS (read 2026-11-21)
  - https://www.unicode.org/cldr/charts/latest/supplemental/language_plural_rules.html  # six Arabic plural categories (read 2026-11-21)
  - https://www.w3.org/TR/alreq/  # kashida 7.2, line height 7.4, numerals 6.1, bidi neutrals 3.2.1 (read by the 2026-12 study, 2026-12-11)
  - https://developer.apple.com/videos/play/wwdc2022/10034/  # Design for Arabic: +10% beside Latin capitals, 0 tracking, whole-word effects, mirroring, numerals by country (captions and frames read 2026-12-11)
  - https://thoughtbot.com/blog/do-not-use-obliques-in-arabic  # no oblique Arabic; emphasis by a second style or weight (read 2026-12-11)
  - https://www.khtt.net/en/page/1562/letter-proportions-in-dual-script-fonts  # matching proportions in dual-script families (read 2026-12-11)
  - https://designsystem.dubai.ae/foundations/typography  # Arabic line height and the mobile body floor (read 2026-12-11)
  - https://youtu.be/aTyaZjht7sw  # Wael Morcos on how not to construct Arabic type: no tweaked fonts, no Latin parts, the long test word (captions read 2026-12-11)
  - https://www.zawya.com/en/press-release/interbrand-develops-the-new-brand-for-stc-lx5eaajw  # one custom face for Latin and Arabic at a Gulf telecom (re-opened 2026-12-12)
  - https://www.oneclub.org/awards/tdcawards/-tag/arabic  # juried Arabic type work 2025-2026, the current bar (read 2026-12-12)
  - https://thebrandberries.com/?p=13633  # Rani Amayri, "The Myth of White Arabic": choose the market and its dialect first (read 2026-12-12)
---

# bequite-localization-rtl

Arabic done well is not English in a mirrored box. The market, the register and the idea are chosen first; the type is a real Arabic family set by a real shaping engine; the copy is written from the concept; a native reader reads it aloud. `bequite-human-taste` runs the loop (stages 0 to 8, the ladder, the judge). This skill adds what is Arabic and regional to each stage, beside the craft's own skill (`bequite-graphic-design`, `bequite-frontend-design-system`, `bequite-motion-director`, `bequite-writing-dna`).

## When to use

- Any workflow with Arabic, MENA, Egypt, Gulf, RTL or bilingual signals: pages, apps, decks, posts, posters, marks, films, courses, emails. Skill-first: there is no separate command.
- When Arabic in a piece looks broken, foreign, machine-made or translated.

Not for: projects with no Arabic or RTL requirement. Markets outside the Arab region (Japan, Switzerland, Europe, the US) were measured by the same study but are out of scope here.

## Procedure

1. **Stage 0, route.** On the job card in `brief.md` write: market (Egypt, Saudi Arabia, UAE, other Gulf, pan-Arab, or English with an Arabic angle), sector (density follows the sector more than the country), the line's register (`references/copy-register.md` section 1), and the job's row in the route table below.
2. **Decide the localization on the job card** at stage 0: the direction (RTL, LTR or both), the digits, the family and the register, with the four corrected defaults below, each changed only by the brief. At stage 3 they move into `DESIGN_DNA.md` (or `PROJECT_DNA.md`) with the rest of the system:
   - **digits:** Western (0123) for Egyptian and Gulf commercial web, app and social work; Arabic-Indic (٠١٢٣) for formal, government, religious or legal work, or when the client already uses them; ask when unclear. One system per piece; a second only as a deviation declared in `directions.md`. Pin it in code (`ar-EG-u-nu-latn` or `-u-nu-arab`). Evidence: 9 of 10 measured Arabic brand pages with digits used Western only (2026-12-11);
   - **one bilingual family** for Arabic and Latin, body and headline, with a weight range; a second family only for a named reason. Check the family's language coverage: Noto Sans Arabic carries Arabic and Urdu only, so it forces an unrelated Latin;
   - **line height tested, not fixed:** body at 1.6 and 1.8 on the real face and copy, keep what reads; floor 1.5 (measured median 1.5 over 15 Arabic pages, range 1.17 to 1.93);
   - **never letter-space Arabic;** stretch with one kashida per line, only where the letter allows.
   Also record calendar, currency form, and how product names appear (Latin names stay Latin).
3. **Stage 1, references.** Follow the research steps in `references/markets.md` section 5: juried Arabic work from the last two years first, then the market's own brands, measured. Read the market sheet; its numbers describe measured brands and are never targets.
4. **Stage 2, directions.** Per direction take a style and its AI imitation from `references/styles.md` and one or two cards from `references/mindsets.md`. Test each idea sentence against the cliches in `references/failure-modes.md` section 4. No card was measured for every sector: an upmarket Egyptian cafe or restaurant, for example, has none. The nearest are card 9 (the Egyptian market voice, measured on mass-market brands) and card 3 (Morcos Key, for the identity). State that gap in `directions.md` rather than borrowing a card as if it fit.
5. **Stage 3, system.** The job card's decisions go into the DNA file. Type choice, pairing, sizes and emphasis from `references/arabic-type-and-layout.md`; copy register and the concept line from `references/copy-register.md`.
6. **Engineering (any screen).** `<html dir="rtl" lang="ar">` (or `ar-EG`, `ar-SA`): direction in markup, never base direction in CSS. Isolate every Latin or number run inside Arabic (element with `dir`, `<bdi>` or `dir="auto"` for unknown data; RLI/LRI/FSI and PDI where markup is impossible). Logical CSS only (`margin-inline-start`, `text-align: start`). Mirror what points, not what is (`references/arabic-type-and-layout.md` section 6). Plurals through `Intl.PluralRules` or ICU with all six categories; numbers and dates through `Intl` with the pinned locale; never concatenate number and noun.
7. **Stage 4, build by route.** Arabic is set live in a real layout tool or browser with a real shaping engine. An image model never writes Arabic: generate the picture without text and set the type after (`bequite-image-direction`).
8. **Stage 5, look.** Render at real size and phone width in the target app. Run `references/checks.md` and the pre-ship review in `references/failure-modes.md` section 5. Screenshots go in `evidence.md`.
9. **Native read-aloud.** A native reader of that market reads every Arabic line aloud at 100% and 200% zoom; any hesitation is a defect. Recorded in `evidence.md` before `HUMAN_TEST_PASSED`.
10. **Stages 6 to 8.** Hand the judge `references/failure-modes.md`, `references/checks.md` and `references/ladder.md`. The owner's "no" becomes a rule through `/bq-pack taste review`.

## Route by job

| Job | Method and files | Cards to start from | What decides most |
|---|---|---|---|
| An Arabic or bilingual page or app | `arabic-type-and-layout.md` 1-6, `markets.md` | Apple Arabic UI, Morcos Key | mirrored structure with un-mirrored images; one family; body size and line height; isolation |
| A poster or social graphic | `styles.md`, `markets.md` 1-3, with `bequite-graphic-design` | the market voice, plus Badran on marks | the market code; digits; no marks in ads; type set after the plate |
| A brand mark or lockup | `arabic-type-and-layout.md` 3-4, `mindsets.md` | Morcos Key, Sarkis, Zoghbi | Arabic first; stacked or centred lockup; the long test word; no square-grid stems |
| Arabic copy | `copy-register.md` | Amayri, Zeynabi, the market's copy school | register by market and line; rebuilt feeling lines; back-translation; read-aloud |
| A market-specific campaign | `markets.md`, `styles.md`, `failure-modes.md` 4 | the market voice card | one idea beyond the season's formula; real local people and places |

## Decision index

| The decision | Open |
|---|---|
| Western or Arabic-Indic digits | `checks.md` section 2; `arabic-type-and-layout.md` section 2 |
| which Arabic family, and does it carry Latin | `arabic-type-and-layout.md` sections 1 and 3 |
| how much bigger the Arabic beside the Latin | `arabic-type-and-layout.md` section 3 |
| emphasis without italic | `arabic-type-and-layout.md` section 4 |
| line height, size, tracking, kashida | `checks.md` section 1 |
| what mirrors and what does not | `arabic-type-and-layout.md` section 6 |
| Fusha, Egyptian or Gulf for this line | `copy-register.md` section 1 |
| translate literally or rebuild | `copy-register.md` sections 2 and 3 |
| how dense, how much brand colour, who is shown | `markets.md` sections 1 to 4 |
| which style, and its AI imitation | `styles.md` |
| is this idea a regional cliche | `failure-modes.md` section 4 |
| which level is this | `ladder.md` |

## Worked example (measured 2026-12-11, corrections applied 2026-12-12)

The study ran a script over the first screen of 15 Arabic brand home pages in Egypt and the Gulf (banks, telecom, fintech, property, government) and read 7 Egyptian and Gulf Instagram grids. Results: 10 pages showed digits inside Arabic text and 9 of them used only Western digits; the one exception was an Egyptian fintech setting "٣٠٪" in body copy; every grid with visible numbers used Western digits; Apple's own Arabic session slides used Arabic-Indic. Body line height: median 1.5, range 1.17 (a telecom, at 12 px, too tight) to 1.93. Three pages set 0.5 px tracking on Arabic and one up to 2.5 px on labels, counted as defects, not models. Two Egyptian pages rendered Arabic in a system or Latin fallback face. Runtime check (Node v24.12.0, 2026-11-21):

```
ar-EG            EGP 1234.5 -> ١٬٢٣٤٫٥٠ ج.م.‏     ar-EG-u-nu-latn -> 1,234.50 ج.م.‏
ar-AE            EGP 1234.5 -> 1,234.50 ج.م.‏     (Latin digits by default)
PluralRules('ar-EG'): 3 -> few, 11 -> many, 100 -> other
```

What changed: the skill had left digits open; it now defaults to Western for commercial work and pins the locale, because `ar-EG` and `ar-AE` default to different systems in the same runtime. "Line height near 1.6" became a test of 1.6 against 1.8. Tracking and kashida got a rule they lacked.

## Quality gate

- `brief.md` names the market, the sector and the register before references are collected.
- Root `dir` and `lang` are set; no base direction in CSS; a screenshot shows numbers, punctuation and Latin runs in place.
- One digit system in the piece, matching the recorded default or a stated brief reason; a second only as a declared deviation.
- The computed Arabic font is a chosen family with its Latin coverage checked, not a system fallback.
- No letter-spacing, no slant, no horizontal squeeze on Arabic; at most one kashida per line.
- No Arabic inside a generated image; every word joins and the lam-alef ligature forms.
- No mirrored logo, photo, clock or play control; no truncated Arabic label at phone width.
- Every feeling line was written from the concept and passes the back-translation check.
- `evidence.md` records the native read-aloud: who read, the market, the date, the defects found.
- Plurals cover all six categories. The report states the level from `references/ladder.md`, never "premium" or "native-quality".

## Boundaries

- No machine-literal translation for anything a person reads. Labels, status, numbers, ingredients and legal facts may be literal.
- A native reader of the market signs off every Arabic line; the agent never claims its Arabic is native.
- Market numbers describe measured brands on given dates; they are never targets and never a brand's look to copy.
- Fonts are licensed candidates; nothing is bought or installed without the owner's yes. Fonts are never tweaked or assembled from Latin parts.
- Collected screenshots and client material stay in the work folder and are never committed. Only the owner confirms level 4.

## References (load on demand)

- `references/arabic-type-and-layout.md`: type for the job, numbers, pairing with Latin, emphasis, bilingual layouts, mirroring, tool notes.
- `references/markets.md`: Egypt, Saudi Arabia, the UAE and wider Gulf, measured and dated; the research steps.
- `references/mindsets.md`: type designers, studios and market voices, with a picker.
- `references/styles.md`: live Arabic styles with examples, fit, failure and AI imitation (dated).
- `references/failure-modes.md`: tells by cluster, the decision that prevents each, the pre-ship review.
- `references/checks.md`: floors and ranges with source, sample and tag.
- `references/copy-register.md`: Fusha, Egyptian or Gulf; transcreation; the Arabic copy tells.
- `references/ladder.md`: levels 1 to 4 for Arabic work (3 and 4 UNVERIFIED against this owner).
