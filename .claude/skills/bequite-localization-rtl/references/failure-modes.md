# Failure modes: how machine-made Arabic work gives itself away

From the 2026-12 study: 29 tells, each tied to a named professional, an official rule or a measurement on live brand pages (2026-12-11). The general machine-made list (gradient blobs, three equal cards, plastic 3D) is in the craft skills; this file holds only what is Arabic and regional. Arabic copy tells are in `copy-register.md` section 5.

Each cluster names the **decision that prevents it**, made before the work. Judge clusters, not single tells: one tell in a cluster is a fix; two or more in the same cluster mean the decision was skipped and the piece goes back to that stage.

## 1. Letters (a native reader sees these in under a second)

Prevented by: **the type route decided in stage 3** (a real family, set live by a shaping engine) and the rule that an image model never writes Arabic.

| Tell | What professionals do | Test |
|---|---|---|
| Arabic letters inside a generated image: disconnected, mirrored, invented, dots missing | generate the picture without text; set the type after in a real tool | zoom to 200% on every word; native read-aloud |
| Isolated letter forms in a word (no initial, medial or final shaping) | a font and an app that shape Arabic | type "مستشفى" and "لا": they must join and form the lam-alef ligature |
| Letter-spacing on Arabic to look premium | zero tracking; space from size, line height and margin | any gap inside a word fails |
| Fake italic, slanted Arabic for emphasis | weight, colour, or a second style with the same metrics | no slanted Arabic anywhere |
| Kashida on every line, or several flat tatweels in one word | ragged right, or one drawn kashida per line where the letter allows | count per line: at most one |
| Horizontally squeezed Arabic to fit a box | a narrower face, fewer words, a new line | compare letter widths with the face's normal width |
| Clipped or colliding stacked marks in a UI field or tight caption | a UI cut, or more line height | zoom on every shadda, hamza and kasra |
| Moved, dropped or restyled consonant dots | dots are part of the letter; never play with them | read every dotted letter |
| Per-letter fade, glow or gradient | effects on the whole word or line | scrub the joins frame by frame |
| Effect-heavy lettering (bevel, stroke, glow, flame) as "professional" | a chosen face; texture from a real source if any | it reads as a template to the professionals studied; use only if the brief asks for that street look on purpose |

## 2. Faces and pairing

Prevented by: **one bilingual family chosen in stage 3, with its language coverage checked**, and Arabic-first drawing for any mark.

| Tell | What professionals do | Test |
|---|---|---|
| A system default renders the Arabic (Arial, Segoe UI, a Latin face's fallback) | a chosen face with a reason | inspect the computed font in the browser or the app |
| Noto Sans Arabic beside an unrelated Latin | a family carrying both scripts, or Noto Sans Arabic with Noto Sans | check the family's language list before pairing |
| Square-grid Kufi or rounded geometric Kufi where every stem has the same height, width and rhythm | a face with real contrast and rhythm; Kufi only where its structure is the idea | look at a word as a silhouette: a bar of identical stems fails |
| Arabic built from Latin parts (a serif on an alif, Latin contrast with thick verticals) | translate the logic: Arabic thickness sits on horizontals and the baseline | does the stress sit on the baseline strokes? |
| A calligraphic Arabic beside a geometric Latin, or the reverse | a pair sharing stem weight and contrast logic, ideally drawn together | set one mixed line: does it keep one colour? |

## 3. Layout, direction and numbers

Prevented by: **the engineering step and the digit default recorded in stage 0.**

| Tell | What professionals do | Test |
|---|---|---|
| A Latin layout with Arabic poured in: left-aligned paragraphs, left-to-right carousels and progress | mirror the structure, right-align paragraphs | screenshot in `ar` |
| Everything mirrored, including photos, logos, clocks, play buttons | mirror only what points | list the mirrored items against `arabic-type-and-layout.md` section 6 |
| Punctuation or a final Latin word or number jumping to the wrong end | isolate mixed runs | screenshot review |
| Bilingual lockup chained on one line with sizes by eye | centred or stacked lockup, Arabic on top in Arabic-first markets, about +10% beside Latin capitals | measure both cap and loop heights |
| Two digit systems in one piece, or Arabic-Indic on an Egyptian or Gulf commercial post by default | one system; Western for commercial work, Arabic-Indic for formal briefs | list every digit |
| A Latin product name transliterated into Arabic letters | keep it in Latin, isolated | any transliterated product name needs a reason |
| Full vowel marks on an ad or social post | none; tanween and shadda only where meaning changes | count marks |

## 4. Culture, imagery and cliches

Prevented by: **the market sheet read in stage 1 and an idea sentence that passes the swap test in stage 2.** Test every idea sentence against this list before showing directions.

| Cliche or tell | What professionals do | Source |
|---|---|---|
| Desert, camels, tents, lanterns, a crescent on every Ramadan piece, gold arabesque frames | real places and objects of the actual market: downtown facades, a petrol station at night, the iftar table | PRACTITIONER, Chahine; measured grids |
| One "Arab" look for every market | separate codes: Egypt warm, dense, dialect, stars; Saudi calm systems and pride; UAE English-first and multinational | PRACTITIONER, TDC Arabic jury; `markets.md` |
| National-day pieces built from stock symbols (falcons, palms, swords, flags) | everyday culture, found with a local designer; more than one national symbol needs a reason | PRACTITIONER, Morcos |
| A Saudi piece borrowing an Iranian or "oriental" surface | build from the local script and the brand's own story | PRACTITIONER, ATypI 2025 panel |
| The Ramadan formula with nothing else (call to iftar, table, stars, song) | the same warmth plus one real idea; the brand colour inside the picture | PRACTITIONER, Egyptian ad commentators |
| Poverty as the backdrop for a brand's kindness | ordinary people as equals | same |
| Stock "Middle Eastern" faces from global libraries | the market's real faces: comedians and creators in Egypt; men in thobes and women with and without hijab in Saudi Arabia; the real workforce in the UAE | measured grids |
| Square-Kufic grid as "modern Gulf" by default | offer it only when its structure is the idea; show a heritage-modern direction beside it | PRACTITIONER, Sarkis |

## 5. The pre-ship review (five minutes, every Arabic piece)

1. **Native read-aloud.** A native reader of the market reads every word aloud at 100% and 200% zoom. Any hesitation is a defect. Record who, which market and the date in `evidence.md`.
2. **Joins.** No gap inside a word, no isolated forms, the lam-alef ligature present.
3. **Marks and dots.** None clipped; only the marks the job needs.
4. **Direction.** Structure mirrored, images not; punctuation and Latin runs in place.
5. **Digits and names.** One digit system; Latin product names in Latin.
6. **Face.** The computed font is a chosen face, not a fallback; emphasis by weight or a second style.
7. **Market.** Dialect, faces, places and season match the market sheet; no cliche from section 4 without a stated reason.

## 6. Where machines are safe and useful here

- Producing bidi-correct markup, locale-pinned formatting and plural rules.
- Picking candidate families from a known list and checking their language coverage.
- Backgrounds, products and scenes **without text**, then type set by hand.
- Turning the logic of a Latin brand system into an Arabic brief for a type designer.

Not safe: lettering, logos, calligraphy, any Arabic inside a generated image, dialect copy without a reference voice, and the final read (a native reader does it).
