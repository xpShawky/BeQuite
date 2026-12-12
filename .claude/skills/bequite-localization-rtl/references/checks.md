# Checks: floors and ranges for Arabic work

Every line has a range, its source, its sample where known, and a tag. These are floors and ranges, never targets: a measured value copied as a setting reproduces the brands it was measured on. Passing every check proves the piece is correct; the level comes from `ladder.md`.

Tags: **FUNDAMENTAL** holds across years (shaping, reading, official rules). **CURRENT** describes what the market does now; dated, re-checked after 120 days (next by 2027-04-11).

The measured sample for CURRENT rows: 15 Arabic brand home pages in Egypt and the Gulf (banks, telecom, fintech, property, government, media), first screen at 1440 x 900, computed values read by script on 2026-12-11; plus Egyptian and Gulf Instagram grids read by eye the same day.

## 1. Setting

| Item | Floor or range | Source and sample | Tag |
|---|---|---|---|
| Body line height | test 1.6 and 1.8 on the real face and copy; floor 1.5 | measured median 1.5 over 15 pages, range 1.17 to 1.93; W3C ALREQ 7.4; Dubai Design System; WCAG 1.4.12 floor 1.5 | FUNDAMENTAL (floor), CURRENT (median) |
| Body line height with full vowel marks | more than plain body; test the vocalised text at 1.6 and 1.8 and look for clipping | the need: Apple WWDC22, Morcos; a "+10 to 15%" figure came from one consultancy and is UNVERIFIED | FUNDAMENTAL (need) |
| Display line height | about 1.1 to 1.3 only when there are no marks | INFERENCE; one measured single-line display headline | CURRENT |
| Letter-spacing | 0 on Arabic, always; only a font built for spacing may move | Apple WWDC22; Zoghbi; ALREQ. Measured 0.5 px on three pages and up to 2.5 px on one: defects | FUNDAMENTAL |
| Kashida | at most one per line, only between letters that allow it; never as the only justification method | ALREQ 7.2.5 and 7.2.6; Zoghbi | FUNDAMENTAL |
| Justification | ragged (right-aligned) unless the engine does kashida plus alternates | Zoghbi, ATypI 2025 | FUNDAMENTAL |
| Fitting a line | change words, size or the break, then one chosen kashida; never squeeze horizontally | ALREQ 7.2.1; Morcos Key | FUNDAMENTAL |
| Slant | none | thoughtbot reporting Chahine; ATypI 2025 panel | FUNDAMENTAL |
| Arabic beside Latin capitals | about +10% | Apple WWDC22, frame-confirmed | FUNDAMENTAL |
| Arabic beside Latin lowercase in a paired family | 0% extra, corrected by eye | INFERENCE from Apple and Khatt; the "10 to 25% bigger" rule has no primary source after six searched | FUNDAMENTAL |
| Web body size | 16 px or more; never under 14 px | measured median 16 px, range 12 px (a telecom, too small) to 25 px; Dubai Design System: mobile body never below 14 px | CURRENT (median), FUNDAMENTAL (14 px floor) |
| Thin and Light weights | not under about 24 px | dots, joins and teeth fill in first (Apple's small-size cut adds weight and width); the 24 px threshold is INFERENCE | FUNDAMENTAL (need) |
| Arabic in video at 1080p | at least the Latin caption floor of the craft (24 px), +10% beside Latin capitals, Medium weight or heavier | no Arabic video source found after nine searched; derived | INFERENCE |
| Line length | short lines; two lines for captions | no Arabic line-length study agrees (not found after six sources) | UNVERIFIED |

## 2. Digits, names and marks

| Item | Rule | Source and sample | Tag |
|---|---|---|---|
| Digit system, Egyptian and Gulf commercial web, app and social | Western digits | 9 of 10 measured pages with digits in Arabic text used only Western; every Egyptian and Gulf grid with numbers used Western | CURRENT |
| Digit system, formal, government, religious, legal, or the client's own use | Arabic-Indic | Apple's Arabic slides use Arabic-Indic; both systems are read in Egypt and Saudi Arabia (Apple WWDC22, ALREQ 6.1.2) | FUNDAMENTAL |
| Digit systems per piece | exactly one; a second system only as a deliberate deviation declared in `directions.md` (for example a bilingual poster that sets each language in its own digits) | ALREQ; Apple; mixing reads as careless | FUNDAMENTAL |
| Locale pinned in code | `-u-nu-latn` or `-u-nu-arab` on the tag | Node v24.12.0, 2026-11-21: `ar-EG` and `ar-AE` default to different systems | FUNDAMENTAL |
| Latin product and brand names | stay Latin, isolated for bidi | measured telecom grids, 2026-12-11 | CURRENT |
| Vowel marks in ads and social | none, except tanween and shadda where meaning changes | Badran, ATypI 2020 | FUNDAMENTAL |
| Vowel marks for children, religious or learning text | full marks with extra line height | Zoghbi; Chahine's eye-tracking PhD: marks add reading time but cut regressions | FUNDAMENTAL |
| Consonant dots | never moved, dropped or restyled | Badran: 22 letters are told apart only by dots | FUNDAMENTAL |

## 3. Shaping and rendering

| Check | Pass when | Source | Tag |
|---|---|---|---|
| Joins | "مستشفى" joins; "لا" forms the lam-alef ligature; no isolated forms inside words | Apple WWDC22; Morcos | FUNDAMENTAL |
| Computed face | the Arabic renders in the chosen family, not a system or Latin fallback | measured: two Egyptian pages failed this | FUNDAMENTAL |
| Family coverage | the family carries Latin, or the Latin partner is its own pair | Adobe Fonts details, 2026-12-12: Noto Sans Arabic covers Arabic and Urdu only; Tajawal 16 languages; Cairo 27 | FUNDAMENTAL |
| Target app | rendered and checked in the app that ships it | TDC Arabic jury | FUNDAMENTAL |
| Native read-aloud | every word read aloud at 100% and 200% with no hesitation, by a native reader of the market | TDC Arabic jury (familiarity); Morcos Key | FUNDAMENTAL |

## 4. Market ranges (compare, never aim)

| Item | Range | Sample | Tag |
|---|---|---|---|
| Biggest first-screen text, Egyptian and Gulf bank and telecom pages | about 3.6 to 6.7% of screen height | 15 pages | CURRENT |
| Biggest text, sparse premium pages | about 12 to 16%, weight 300 or 900 | 3 pages (a Saudi developer, a Saudi fintech, an Egyptian fintech) | CURRENT |
| Brand colour share | Egypt about 35 to 55%; Saudi pages about 20%, social full bleed | estimates by eye on the same pages | CURRENT, estimate |
| Density, bank and telecom pages | about 18 to 28 text blocks | same | CURRENT |

These describe measured brands. A direction that lands inside one of them names the reference it leans on; a direction outside it names the reason.

## 5. Not shipped as numbers

The "Arabic 10 to 25% bigger" rule (no primary source); "+10 to 15% line height for marks" (one consultancy); "Arabic body 14 pt or more" (second-hand summary of one study); "Arabic runs about 20% longer than English" (one consultancy). Each is a test to run on the real job, not a setting.
