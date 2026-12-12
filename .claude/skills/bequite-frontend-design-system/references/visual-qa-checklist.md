# Visual QA Checklist

Purpose: render the frontend and look at it — code inspection alone misses middle-section drift (generic cards, all-caps misuse, wide tracking, text overflow, lost identity).

Sibling references: `design-dna-template.md` (identity contract), the section-by-section loop (in `../SKILL.md`), `design-continuity-checklist.md` (the gate this feeds), `product-type-rules.md` (per-product checks), `hero-and-header.md` (the first screen), `ladder.md` (the level, which these checks do not decide).

---

## Browser inspection tiers

Use the highest tier available this session. NEVER auto-install a browser, Playwright, or any dependency to climb a tier; drop to a lower tier and say so.

Browser tiers (single home): `.claude/skills/bequite-live-edit/SKILL.md` §3 - 1 built-in browser pane (local previews) · 2 the user's real browser, e.g. Claude in Chrome (deployed/staging, GIF of the scroll) · 3 scripted browser already available (Playwright MCP / project Playwright) · 4 computer use (native apps, device mirrors) · 5 code inspection + user screenshots.

Record the tier used in the report. Always include a phone-width pass.

## Per-route checklist

Run for EVERY route. Result = PASS / FAIL / NOT-CHECKED. Evidence = screenshot filename, console excerpt, or "code inspection".

| Check | Result | Evidence |
|---|---|---|
| Route loads (HTTP 200 / renders without crash) | | |
| No console errors | | |
| No network errors (no 4xx / 5xx on load) | | |
| All important buttons clickable (real handlers — no dead clicks) | | |
| Text visible (no `color ~= background`, no clipping) | | |
| No text escaping containers (overflow / wrap correct) | | |
| FIRST section quality (hero / top) | | |
| Hero media: the real product, or an art-directed plate finished in layers; not a generated 3D product on a gradient stage (`hero-and-header.md` section 4) | | |
| Header joins the hero (transparent on the picture or the page's own colour) and its scroll behaviour is one of the three in `hero-and-header.md` | | |
| A full-screen hero lets the next section peek at scroll 0 | | |
| Tell patterns on the page: 0–1 (`../../bequite-frontend-quality/references/ai-tells.md`) | | |
| MIDDLE section 1 quality — DRIFT HOTSPOT | | |
| MIDDLE section 2 quality — DRIFT HOTSPOT | | |
| MIDDLE section 3 quality — DRIFT HOTSPOT (list each middle section) | | |
| FINAL section quality (footer / CTA / closing) | | |
| Responsive @ 360px | | |
| Responsive @ 768px | | |
| Responsive @ 1440px | | |
| Mobile usable (thumb zones, no horizontal scroll, touch targets >=44px) | | |
| Dark/light contrast — WCAG 2.2 AA | | |
| Empty state renders usefully | | |
| Loading state renders usefully | | |
| Error state renders usefully | | |

List every middle section explicitly. Do not collapse them into one row — the middle is where AI frontends drift (generic cards, all-caps misuse, wide letter-spacing, text overflow, lost identity, code-looking output).

### Middle-section drift signals (look for these)

- Generic SaaS card grid that ignores Design DNA
- All-caps on more than 4-word labels, or caps tracking outside 0.05–0.12em
- Body text outside 14–18 px (16–18 px on product-marketing pages; phone inputs never under 16 px), or measure outside 45–75ch
- Line height set by tag instead of by size: display headline (48 px and up) outside 0.95–1.1; subheads (24–36 px) outside 1.1–1.25; body outside 1.4–1.55 (see "Measured checks" below for the evidence)
- Text clipped or escaping its container at any viewport
- Purple/pink "AI gradient" or palette that drifts from brand
- Placeholder / lorem / code-looking output shipped as real content
- The same section mood and the same component top to bottom (identical bordered cards, one gap value everywhere)
- One small idea spread over a full screen (content dispersion): condense it, do not delete it

---

## WCAG 2.2 AA numbers (contrast + touch)

| Item | Threshold |
|---|---|
| Body text contrast | 4.5:1 |
| Large text (18px+, or 14px bold) | 3:1 |
| UI components / focus indicators | 3:1 |
| AAA (where dashboard critical actions lean stricter) | 7:1 body / 4.5:1 large |
| Touch target — Apple HIG | 44 x 44 pt |
| Touch target — Android Material | 48 x 48 dp |
| Touch target — WCAG 2.2 floor | 24 x 24 CSS px |
| Spacing between targets | >= 8 dp |

Spacing uses the 4/8pt scale.

---

## Measured checks (type and rhythm), with their evidence

Sample: 24 pages measured with computed styles at 1440 x 900 and 390 x 844 on 2026-12-11, and the 770 text styles on them re-binned by size on 2026-12-12; 14 of the pages are strong product and marketing pages with a clear headline ladder. These are ranges the strong pages share, not targets: a value copied from one page reproduces that brand. **First decide the target** (`web-method.md` section 3): these rows are for product and marketing pages. Award and studio sites run other numbers (last table).

| Check | Range | Evidence | Tag |
|---|---|---|---|
| Line height of the largest headline (48 px and up) | 0.95–1.1; fail above 1.15 | 12 of 14 strong pages set it at 1.0–1.08 (1.04, 1.0, 1.0, 1.03 on four leading product pages); the two weakest pages measured sat at 1.17 and 1.3 | FUNDAMENTAL (falls with size; Material 3 display 1.12) |
| Line height, subheads 24–36 px | 1.1–1.25 (median 1.20) | re-binned styles | FUNDAMENTAL |
| Line height, body 14–18 px | 1.4–1.55 (paragraphs about 1.45); up to 1.6–1.7 only for long reading at about 75 characters | strong pages 1.45–1.5; the old 1.5–1.7 band passed a page the owner rejected (body 1.7) | FUNDAMENTAL |
| Tracking at display sizes (48 px and up) | set on purpose, not left at 0: measured spread -0.004 to -0.06 em, median about -0.02 | negative on 12 of 14 | CURRENT (product pages, 2026-12) |
| Tracking on body text | within ±0.025 em | a text cut runs -0.016 to -0.022 em at 14–17 px; another page +0.01 em | FUNDAMENTAL |
| Tracking on all-caps labels | +0.05 to +0.12 em | caps need room | FUNDAMENTAL |
| Display weight | chosen, not the default Bold: 300–600 on 12 of 14 (700 only on an all-caps award page) | one weight on every heading reads as a template | CURRENT |
| Weights carrying the text | 2–3 | measured | CURRENT |
| Display to body size | 4–6x on product marketing; about 3x on SaaS pages that lead with UI | near-equal sizes read as a document | CURRENT |
| Phone headline | 0.4–0.55 of the desktop size, 2–3 lines | width shrinks about 3.7x | CURRENT |
| Section rhythm | one repeated section padding of 120–160 px on desktop marketing pages, about 0.75 of that on phones; at least one step of 64 px or more exists | a page whose largest gap was 48 px read as a catalogue | CURRENT |
| Gap values | at least 4 distinct values, all on the 4 px scale, applied by relationship | measured | FUNDAMENTAL |
| Text styles in the first screen | at most 3; at most 2 actions | measured on two leading pages | CURRENT |

Hard checks that every strong page passed and every rejected page failed: largest headline line height ≤ 1.15; tracking set at 48 px and up; display weights not all 700; body 14–18 px; a section-scale step exists; no `transition: all`. Shadow count, gradient count and body below 16 px are **advisory** on SaaS pages: leading SaaS pages use 10–22 shadows and brand gradients, so a hard limit there fails the professionals too. `../../bequite-frontend-quality/references/tell-sweep.js` returns these values in `productPageChecks`.

**Award and studio target** (28 current Sites of the Day and Site of the Year pages, measured 2026-12-12; medians): largest headline 92 px at weight 400, line height 1.0, tracking about 0; 0 shadows and 0 CSS gradients; transitions about 450 ms; all caps on 7 of 28; the Site of the Year 2025 ran an all-caps display at line height 0.81–0.90. Most scroll inside one fixed container, so section and length numbers do not apply: judge them from a live look and mark the layout values UNMEASURED.

Passing every row proves the page is correct, not that it has an idea: the level comes from `ladder.md`.

---

## Screenshot naming

Save under `.bequite/uiux/screenshots/`:

```
qa-<route>-<viewport>-<ts>.png
```

Examples:
- `qa-home-360-20260603T1430.png`
- `qa-dashboard-1440-20260603T1431.png`

---

## Honesty note (Article VI)

State what actually ran THIS session.

- If a browser tier (1, 2, or 4) ran: report screenshots and observed results.
- If tier 3: write `code inspection; visual confirmation requested` — never claim a visual PASS you did not see.
- No banned weasel words (should / probably / seems to / appears to / might / hopefully / in theory). Replace with concrete evidence or an explicit "not verified".

---

## Worked example — ClinicFlow

ClinicFlow = clinic booking platform: a public MARKETING LANDING PAGE + an internal STAFF DASHBOARD. Brand: trustworthy, calm, efficient; calm clinical teal (OKLCH), tinted-neutral backgrounds, NO purple/pink AI gradients. WCAG: AA for marketing, lean AAA for dashboard critical actions.

1. Landing page `/` — middle "Features" section flagged: generic 3-card grid with all-caps 6-word headings at 0.2em tracking. FAIL. Evidence `qa-home-1440-20260603T1430.png`. Fix per `design-continuity-checklist.md`; re-shoot.
2. Dashboard `/staff/schedule` — booking-confirm button checked for AAA contrast (7:1 teal-on-tinted-neutral) and 44x44pt touch target. PASS via Tier 1. Evidence `qa-schedule-1440-20260603T1432.png`.
3. Dashboard `/staff/patients` empty state — no patients renders a useful prompt, not a blank pane. Tier 3 this session: `code inspection; visual confirmation requested`.

---

## Output + gate

- Write findings to `.bequite/audits/VISUAL_QA_REPORT.md` (route list, per-check table, tier used, screenshots, honesty note).
- On full PASS with visual confirmation, set the `VISUAL_QA_DONE` gate in `.bequite/state/WORKFLOW_GATES.md`.

---

## Effort awareness

| Effort | Scope |
|---|---|
| low / medium | Spot-check the weakest middle sections only |
| high | Full per-route checklist for every route |
| xhigh / Ultracode | Browser pass (Tier 1/2) + screenshots per section |
