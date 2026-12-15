---
name: bequite-ux-ui-designer
description: Makes the design decisions for a screen, section, component or design variant - type scale, line height and tracking by size, weights, colours, spacing and section rhythm, radii, hierarchy, states, motion tokens and phone layout - and writes them once as tokens, each with a source line from a measured reference or the Design DNA instead of a default. Use when the user says "pick the fonts", "set up the type scale", "the spacing feels off", "make the hierarchy clearer", "design the empty state", "create the design tokens", "make a dark mode", "the headings look loose" or "everything looks bold", when tokens.css or the theme changes, and for each section built by bequite-frontend-design-system. Not for checking a finished page (bequite-frontend-quality), editing a running app (bequite-live-edit), the page's words (bequite-hooks-and-copy) or still images (bequite-graphic-design).
last_verified: 2026-12-12
sources:
  - https://tailwindcss.com/docs/theme (read 2026-11-21) v4.3 @theme variables, OKLCH default palette
  - https://www.w3.org/TR/WCAG22/ (read 2026-11-21) contrast and target-size floors
  - https://developer.mozilla.org/en-US/docs/Web/CSS/@media/prefers-reduced-motion (read 2026-11-21) reduce motion, widely available
  - https://ui.shadcn.com/docs/mcp (read 2026-11-21) registry and MCP server for components
  - https://github.com/pbakaus/impeccable (read 2026-11-21) design vocabulary and anti-patterns
  - https://linear.app, https://stripe.com, https://www.apple.com/airpods-pro/ (measured 2026-11-21) type, weight, radius, colour values
  - https://developer.apple.com/tutorials/data/design/human-interface-guidelines/typography.json  # SF Pro tracking table, positive at 28-64 pt and 0 at 80-96 pt; optical sizes (read by the study 2026-12-11)
  - https://m1.material.io/style/typography.html  # display line height 1.12 and body 1.5 as a system reference (read by the study 2026-12-11)
  - https://www.nngroup.com/articles/gestalt-proximity/  # spacing by relationship: closer means related (read by the study 2026-12-11)
  - https://www.w3.org/WAI/WCAG22/Techniques/failures/F83  # text over images judged against the busiest area (read by the study 2026-12-11)
  - https://www.apple.com/iphone-18-pro/  # 14 strong pages measured with computed styles; this one 96 px / 600 / 1.04 / -0.015 em, section padding 144 px (measured by the study 2026-12-11)
allowed-tools: Read, Glob, Grep, Edit, Write, WebFetch
---

# bequite-ux-ui-designer

Generated interfaces look alike because they are built from the same defaults: one bold weight, tracking 0, one line height for every size, one radius, one gap. A December 2026 study measured a page that avoided every famous tell and was still rejected for exactly these defaults. This skill replaces each default with a value taken from a measured reference or the project's DNA, and writes the reason next to the token.

## When to use

- Called by `bequite-frontend-design-system` for each section; by `/bq-auto feature` for a new screen; by `/bq-ui variants` for directions; whenever `tokens.css` or the theme changes.

Not for: checking a finished page (`bequite-frontend-quality`), editing a running app (`bequite-live-edit`), brand strategy, copy or illustration.

## Procedure

1. **Read the DNA, the references and the target.** `.bequite/design/DESIGN_DNA.md`, the measured reference table, and the target named on the job card: product and marketing page, or award and studio site (`../bequite-frontend-design-system/references/web-method.md` section 3). No DNA yet: run stages 0 to 2 of `bequite-frontend-design-system` first. Never design from memory of "what modern sites do".
2. **Type by size, not by tag.** Families and weights from the references; a display weight chosen on purpose (300 to 600 on 12 of 14 strong pages; one Bold on every heading reads as a template); 2 to 3 weights carry the text. Line height falls as size rises: display (48 px and up) 0.95 to 1.1, subheads (24 to 36 px) 1.1 to 1.25, body 1.4 to 1.55. Tracking is a curve: on product pages the display runs -0.004 to -0.06 em (median about -0.02, near -2% at 48 to 96 px), near 0 to +0.01 em at 20 to 32 px, body within ±0.025 em, all-caps labels +0.05 to +0.12 em. Award pages often hold tracking at 0 and tighten with size and line height instead. Apple's own SF Pro table is positive at 28 to 64 pt; apple.com tightens its marketing headlines beyond it, so the tight display is a marketing choice, not a rule of the face. Display to body 4 to 6x on product marketing, about 3x on SaaS pages that lead with UI; phone headline 0.4 to 0.55 of desktop; body 16 to 18 px on marketing pages, 14 to 16 on dense SaaS, inputs never under 16 px on phones; line length 45 to 75 characters. Ranges and evidence: `../bequite-frontend-design-system/references/visual-qa-checklist.md`, "Measured checks". Never track Arabic.
3. **Colour.** One brand colour used only for primary actions, active states and key data, taken from the product, its photos or the brand; a neutral ramp of 4 to 7 steps with a job per step (near-black and near-white, slightly tinted, not pure); status colours. Gradients only when the gradient is the brand's signature; blur only on fixed chrome. Check every text and background pair for 4.5:1 (3:1 for large text and UI parts) before saving; over images, judge the busiest area.
4. **Space and shape.** A 4 px base on an 8 px step, applied by relationship, outside in: page margin, section gap, title to content, card padding, item gaps (weaker relation, bigger step). One repeated section padding as the page's rhythm (120 to 160 px desktop on marketing pages, about 0.75 of it on phones). Radius by component size in one family; nested corners concentric (inner = outer minus padding); shadows soft, two layers, and only where elevation means something.
5. **Tokens once** (`references/tokens.md`): every value above becomes a token with a one-line source ("from the reference's h1: 72 px, 1.0, -0.02 em"). Components use tokens only.
6. **Hierarchy per screen.** One primary action; one h1; at most 3 text styles and 2 actions in a hero; secondary actions visibly quieter.
7. **Phone first.** Design the 375 px layout, then widen. Targets at least 24 x 24 CSS px (44 on primary touch actions), no horizontal scroll, the one action reachable (a sticky bottom bar on long pages).
8. **States.** Empty, loading, error, success and the 10x-data case for every view; real-looking content in the product's language (Arabic and RTL with `bequite-localization-rtl`).
9. **Motion tokens.** One curve family and its durations from `../bequite-frontend-design-system/references/web-motion-choices.md` section 3, chosen by the brand's tone; UI 150 to 300 ms; every animation respects `prefers-reduced-motion: reduce`.
10. **Hand to the check.** The section goes to `bequite-frontend-quality` for the sweep in the browser; fixes come back here.

### Variants (`/bq-ui variants`)

Each direction starts from a different reference set and a different named style (not a colour swap), lives in its own route or folder, meets the same checks, and is compared side by side at desktop and phone width in `UIUX_VARIANTS_REPORT.md`. The user picks the winner (hard human gate); the others are archived.

## Decision index

| The decision | Open |
|---|---|
| line height, tracking, weights, sizes by band | `../bequite-frontend-design-system/references/visual-qa-checklist.md`, "Measured checks" |
| product-page or award-site numbers | `../bequite-frontend-design-system/references/web-method.md` section 3 |
| token file shape and source lines | `references/tokens.md` |
| colour steps and contrast | `references/tokens.md`, "Colour steps" |
| curve family and durations | `../bequite-frontend-design-system/references/web-motion-choices.md` sections 2 and 3 |
| hero contents and header behaviour | `../bequite-frontend-design-system/references/hero-and-header.md` |
| the hero picture's route | `../bequite-human-taste/references/route-by-strength.md`, `bequite-image-direction` |
| density and tone by product type | `../bequite-frontend-design-system/references/product-type-rules.md` |

## Worked example (real run, 2026-11-21; type values checked against the 2026-12-11 measurements)

Tokens written for a clinic-booking test page from the measured references, then checked in the browser:

```css
:root {
  --font-sans: Inter, system-ui, sans-serif;     /* Linear runs Inter Variable at 400/510/590 */
  --display: clamp(36px, 7vw, 64px);             /* Linear h1 64 px; 36/64 = 0.56, just above the measured 0.4-0.55 phone band */
  --display-weight: 560;                         /* between Linear 510 and Apple 600 */
  --display-tracking: -0.022em;                  /* Linear -1.408 px at 64 px = -2.2%; inside the measured -0.004 to -0.06 em */
  --leading-display: 1.0;                        /* Linear 1.0; strong pages 1.0-1.08 */
  --body-weight: 400;                            /* Linear and Apple body 400 */
  --radius-card: 12px;                           /* Linear cards 12 px; controls 4-8 px */
  --surface: #14141c; --line: #23232e;           /* solid surface + 1 px line instead of glass */
}
```

Measured result at 375 x 812: h1 36 px, -0.792 px, 4 lines, no horizontal scroll; at 1024 px: 64 px, -1.408 px, 2 lines. The tell sweep went from 5 hits to 1 justified hit.

## Quality gate

- Every token has a source line (a reference measurement or a DNA rule).
- Line height and tracking are set per size band, not one value for all headings; no display size of 48 px and up left at tracking 0 on a product page unless the DNA says why.
- Every text and background pair used meets 4.5:1 (or 3:1 where WCAG allows), measured.
- The phone layout was designed and seen at 375 px before the desktop one was finished.
- All states exist for every view; no lorem ipsum.
- No value outside the tokens in component code (grep for raw hex, px radii and font names).

## Boundaries

- Learn from references; never copy another site's assets, copy or exact palette as the brand. No measured value is used as a target.
- Fonts, kits and generators are candidates; licences checked; nothing installed without the user's yes.
- Images follow route by strength (`../bequite-human-taste/references/route-by-strength.md`): the real product photo or screen where it exists, an art-directed generated plate (`bequite-image-direction`) finished in layers where it is the strongest route, a drawing in code for diagrams. Logos, exact text, prices and Arabic are never generated.

## References (load on demand)

- `references/tokens.md`: token contract template with source lines, colour and contrast steps, component rules.
