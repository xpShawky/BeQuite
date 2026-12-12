# Design Continuity Checklist

The detection logic behind the Design Continuity Gate. Each row = a drift tell + how to detect it (grep heuristic and/or visual check) + the fix. Run on **every** section, not a sample. Gate spec: `.claude/bequite/docs/architecture/DESIGN_CONTINUITY_GATE.md`.

> The numbers below describe product and marketing pages (measured 2026-12-11, sample in `visual-qa-checklist.md`, "Measured checks"). An award or studio site is judged against its own target; mixing the two on one page by accident is itself a failure (`web-method.md` section 3). Judge clusters, not one hit: a page with 0–1 patterns is the goal.

> Grep patterns are heuristics for a quick first pass (great for low/medium effort). They produce candidates, not verdicts — confirm visually. False positives are fine; the goal is to surface middle-section drift early.

## Typography

| Tell | Grep / detect | Fix |
|---|---|---|
| All-caps misuse | `text-transform:\s*uppercase` / Tailwind `uppercase` on non-label elements (>4 words) | sentence case; caps only on ≤4-word labels/badges |
| Wide letter-spacing | `letter-spacing` > `0.12em`; body tracking outside ±0.025em | tracking 0.05–0.12em on caps labels; body within ±0.025em (a text cut at 14–17 px runs about -0.02em on strong pages, measured 2026-12-11) |
| Untracked display | `letter-spacing: normal` or 0 on text 48 px and up, on a product or marketing page | set tracking on purpose (measured spread -0.004 to -0.06em, median about -0.02); award and studio pages often run 0 at size and tighten with line height instead (`visual-qa-checklist.md`, "Measured checks") |
| Loose display leading | line height above 1.15 on the largest headline | 0.95–1.1 at 48 px and up; set line height by size band, not by tag |
| Bold everywhere | every heading and most labels at 700 | a chosen display weight (300–600 on 12 of 14 strong pages); 2–3 weights carry the text |
| Flat hierarchy | heading sizes within ~10% of each other; sizes off the scale (14/15/16) | enforce type scale ratio ≥1.2; display to body 4–6x on product marketing; hierarchy = size+weight+color+space |
| Broken hierarchy | body font-size == h2; multiple H1 | one H1; clear step-down |
| Off-DNA font | `font-family` not matching DNA §7; new font with no recorded reason | use the DNA font; record any change |
| Hero size (check, not a limit) | `clamp(` max above ~6rem (96 px) | not a failure: juried and benchmark pages run 96–120 px. Check the line count instead (2–3 lines desktop, 2–3 on phone), that the phone headline is 0.4–0.55 of the desktop size, and that no single word is orphaned (`text-wrap: balance`) |

## Color & contrast

| Tell | Grep / detect | Fix |
|---|---|---|
| Weak contrast | axe-core; manual ratio check (<4.5:1 body, <3:1 large/UI) | meet WCAG 2.2 AA; use paired on-color tokens |
| Gray-on-color | muted/gray token on colored/dark bg | darker shade of bg hue or on-color token; muted FG still ≥4.5:1 |
| Pure black / cold gray | `#000`, `#fff`, cold grays where brand wants tinted neutral | tinted neutrals (0.005–0.015 chroma toward brand) |
| AI gradient | `linear-gradient(` purple→blue / purple→pink on hero/large surfaces | solid brand color unless brand is genuinely that hue |
| Gradient text | `background-clip:\s*text` + gradient | solid color / weight / size |
| Side-stripe accent | `border-left`/`border-right` > 1px colored | full border, bg tint, or nothing |

## Layout & components

| Tell | Grep / detect | Fix |
|---|---|---|
| Inconsistent radius | `border-radius` values off the scale; `>= 32px` on small cards | one radius family by component size (controls 4–8px, cards one value, pills full); large media tiles may run 28–36px when it is the page's shape language (measured on a leading hardware page); nested corners concentric: inner = outer minus padding |
| Nested cards | a card class inside a card class | one card depth; group with space + hairline |
| Identical card grids | same icon+heading+text block repeated 3+ | vary section format; not every section is cards |
| Cliché SaaS layout | eyebrow kicker every section; `01/02/03` markers; big-metric+stats hero | earn numbers only in real sequences; drop default eyebrows |
| Ghost card | `border: 1px` + `box-shadow` ≥16px together | pick one, never both |
| Text overflow | long word + large clamp + narrow container; no `min-width:0` | cap scale; `min-width:0`; `text-wrap` |
| Random/uniform spacing | values off 4/8pt scale; one gap everywhere; no gap of 64px or more | spacing by relationship, outside in (page margin, section gap, title to content, card padding, item gaps): 8–16 within a group, 40–64 between groups, one repeated section padding (120–160px desktop on marketing pages, about 0.75 of it on phones) |
| Repeated identical blocks | dozens of the same bordered card or filled button (one rejected page had 57 bordered blocks and 27 filled buttons on its home) | vary blocks by their content; separation by space, tone or one hairline before borders |
| Content dispersion | one small idea (a paragraph, one image) given a full screen | condense; move depth to the page people choose |
| False floor | full-screen hero with wide gaps and nothing below the fold | let the next section peek at scroll 0 (NN/g: 6 of 8 users thought such a page had ended) |
| Mixed icon styles | two icon families; emoji as structural icons | one family + weight; no emoji icons |

## Interaction & state

| Tell | Detect | Fix |
|---|---|---|
| Dead button | styled button without handler/href | real handler or explicit disabled+reason |
| Missing focus | `outline:\s*none` with no replacement | visible `:focus-visible` ring ≥3:1 |
| Weak empty/loading/error | placeholder "no data"; spinner that never resolves | real states (acknowledge→value→CTA; skeleton; what/why/how) |
| Noisy motion | every section and paragraph fades up; library-default spring (overshoot) left in place; a different curve per component; `img` `:hover` transform; no reduced-motion | one motion per screen on a product page; one curve family from `web-motion-choices.md` section 3; transform+opacity; reduced-motion fallback; reveal-safety |

## Identity (the comparative test)

| Tell | Detect | Fix |
|---|---|---|
| Off-DNA section | mood/density/voice differs from the hero/DNA | re-align to DNA §3–§14 |
| Quality cliff | a middle section visibly worse than the strongest section | pull it up to the strongest section's bar |
| Generic AI UI | second-order slop test: could you guess the design from the product category alone? | inject DNA-specific identity (type, color system, layout) |
| Unchosen decisions | the page avoids the famous tells but keeps the defaults no list names: Bold everywhere, tracking 0, one loose line height, no section rhythm, identical cards | these are type and spacing decisions; make each one in the DNA before the first section (sameness comes from unchosen decisions, not only from effects) |
| Header strip on a dark hero | a white bar on top of a full-bleed dark picture | the header is part of the hero (`hero-and-header.md` section 3) |

## The two-second tests

- **Squint test** — blur your eyes (or downscale the screenshot): hierarchy + groupings should still read.
- **Quality-cliff test** — name the strongest and weakest sections; the gap must be closed before PASS.
- **Slop test (two altitudes)** — (1) guessable from category alone? (2) guessable aesthetic family from category + anti-refs? Both must be "no."

## Output

Record findings per route in `.bequite/design/DESIGN_CONTINUITY_REPORT.md` with severity (BLOCKER/HIGH/MEDIUM/LOW), fix applied, verification method, and the quality-cliff result.
