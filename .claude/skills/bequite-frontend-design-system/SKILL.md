---
name: bequite-frontend-design-system
description: Designs, builds, redesigns and audits web pages, landing pages, heroes, headers and app screens with more than one section, and their web motion (scroll effects, reveals, pinned scenes, transitions). Supplies the web craft's research method, mindset cards, live page and motion styles with their AI imitations, hero and header patterns, measured checks for product pages and for award sites, and the level ladder that the bequite-human-taste loop asks for, then builds section by section and verifies in a real browser at desktop and phone width. Use when the user says "build a landing page", "redesign the homepage", "make the hero better", "the header looks cheap", "add scroll animation", "make the site feel premium", "the page looks generic" or "this site looks AI-made". Master skill; it calls bequite-ux-ui-designer, bequite-frontend-quality and bequite-live-edit. Not for posters and still images (bequite-graphic-design), film (bequite-motion-director) or the page's words (bequite-hooks-and-copy).
last_verified: 2026-12-12
sources:
  - https://web.dev/articles/vitals (read 2026-11-21) LCP 2.5 s, INP 200 ms, CLS 0.1 at p75
  - https://www.w3.org/TR/WCAG22/ (read 2026-11-21) contrast 4.5:1 and 3:1, target size 24 px, focus not obscured
  - https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_scroll-driven_animations (read 2026-11-21) Baseline 2026, newly available
  - https://developer.mozilla.org/en-US/docs/Web/API/Window/getComputedStyle (read 2026-11-21) resolved values for measuring
  - https://code.claude.com/docs/en/best-practices (read 2026-11-21) screenshot next to the target as the check
  - https://www.awwwards.com/websites/sites_of_the_day/ (read 2026-11-21; 40 Sites of the Day read by the study 2026-12-12) the current bar
  - https://linear.app, https://stripe.com, https://www.apple.com/airpods-pro/ (measured 2026-11-21) reference values in references/reference-first.md
  - https://www.awwwards.com/annual-awards/winners  # Site of the Year 2025 and Developer Site of the Year 2025, the jury's top web work (read by the study 2026-12-11)
  - https://www.apple.com/iphone-18-pro/  # headline 96 px / 600 / 1.04 / -0.015 em, section padding 144 px, headline reveal traced frame by frame, header behaviour (measured by the study 2026-12-11 and 12)
  - https://landonorris.com/  # award target: all-caps display at line height 0.81-0.90, line-mask reveals at about 750 ms on 0.65, 0.05, 0, 1 (measured by the study 2026-12-11)
  - https://www.nngroup.com/articles/scrolling-and-attention/  # 57% of viewing time in screen 1, 74% in two, 81% in three (read by the study 2026-12-12)
  - https://www.nngroup.com/articles/illusion-of-completeness/  # full hero with wide gaps: 6 of 8 users thought the page had ended (read by the study 2026-12-12)
  - https://baymard.com/research-articles/ecommerce-navigation-best-practice  # category and menu pages lead with products, not banners (read by the study 2026-12-12)
  - https://web.dev/blog/viewport-units  # svh versus 100vh for full-height heroes (read by the study 2026-12-12)
  - https://webkit.org/blog/6784/new-video-policies-for-ios/  # muted and playsinline for autoplaying hero video (read by the study 2026-12-12)
  - https://motion.dev/blog/web-animation-performance-tier-list  # performance tiers S to F for what to animate (read by the study 2026-12-11)
  - https://developer.apple.com/videos/play/wwdc2023/10158/  # springs: bounce 0 default, 0.15 brisk, 0.3 noticeable, above 0.4 too much (read by the study 2026-12-11)
  - https://www.w3.org/WAI/WCAG22/Understanding/animation-from-interactions.html  # parallax, zoom and slide named as vestibular triggers; opacity and colour are not motion (read by the study 2026-12-11)
allowed-tools: Read, Glob, Grep, Edit, Write, Bash, WebFetch, WebSearch
---

# bequite-frontend-design-system

The craft skill for pages, app screens and web motion. `bequite-human-taste` runs the loop (stages 0 to 8, the ladder, the judge); this skill fills each stage with what belongs to the web. A December 2026 study measured 70 pages and found two things the old procedure missed: a page can pass every check and still read as a template, because its type, spacing and imagery were never decided; and product pages and award sites run on different numbers, so mixing them by accident is a failure.

## When to use

- New pages, redesigns, landing pages, heroes and headers, dashboards, multi-section edits, scroll and reveal motion; `/bq-ui variants`, `/bq-auto feature` with a visible page, `/bq-ui edit` beyond one section, `/bq-check audit` of a frontend.

Not for: a one-line tweak in one section (`bequite-live-edit` directly), backend work, projects with no UI.

## Who does what

| Need | Skill |
|---|---|
| Tokens, type, colour, layout decisions per section | `bequite-ux-ui-designer` |
| Tell sweep, accessibility and performance checks | `bequite-frontend-quality` |
| Editing a running app section by section with the browser | `bequite-live-edit` |
| Hero and section words, button text | `bequite-hooks-and-copy` |
| A generated or composited hero picture | `bequite-image-direction`, `bequite-graphic-design` |
| Arabic or bilingual pages | `bequite-localization-rtl`, beside this skill |

## Size first

`bequite-human-taste` sets the size. **Quick** (an edit, one section, or the owner gave the idea or a reference): follow what he gave, the project's `DESIGN_DNA.md` and the gold pieces, build, look at desktop and phone width, run the ask list, show. **Standard** (a new page): up to 5 admitted references in about 15 minutes, then build the whole page in the strongest direction, every section in the scope and the phone layout at the level of the first screen, and show it rendered. The procedure below is the **deep** loop, run on the owner's word.

**Before any size:** `.claude/skills/bequite-human-taste/references/decide-first.md` (the six decisions, the effect that asks for a stage, the mistakes caught before drawing). One read, then build.

## Procedure (the deep loop, mapped to the engine's stages)

1. **Stage 0, route.** Name the job in four words in `brief.md` (product type, category familiarity, the one action, market and language) and pick the target: product and marketing page, or award and studio site. `references/web-method.md` sections 1 and 3.
2. **Stage 1, references.** Collect 12 to 20, keep 5 plus a low anchor, measure them in a browser at desktop and phone (`references/web-method.md` sections 2 to 6, `references/reference-first.md`), run the usability check (section 7). Write `references.md`; tick `REFERENCES_STUDIED`.
3. **Stage 2, directions before any build.** Each direction names a page style and a motion style with their AI imitations (`references/web-styles.md`), one or two cards (`references/web-mindsets.md`), the hero row and header behaviour (`references/hero-and-header.md`), the hero picture's route, and any deliberate deviation (`references/ladder.md` section 5). Skip this stage when the owner gave the direction. Otherwise show the directions as built first screens (`bequite-human-taste`, `references/directions.md`, "Build then show"); the owner picks; tick `DIRECTION_SELECTED`.
4. **Stage 3, system.** Write the DNA in `.bequite/design/DESIGN_DNA.md` from the measurements (`references/design-dna-template.md`, `references/product-type-rules.md`): type by size band, rhythm, surface, one curve family and the motion target (`references/web-motion.md` section 6, `references/web-motion-choices.md`). Words come from `bequite-hooks-and-copy`. Lock it (`DESIGN_DNA_LOCKED`); then `.bequite/uiux/SECTION_MAP.md`.
5. **Stage 4, build one section, then look at it.** Hero first, then one section under it to test the type together. Render each section in the browser (`bequite-live-edit` tiers), screenshot desktop and 375 x 812, run the tell sweep, compare with the references side by side, fix before the next section.
6. **Stage 5, look at the whole page.** Continuity audit (`references/design-continuity-checklist.md`, `DESIGN_CONTINUITY_PASS`); visual QA and the measured checks (`references/visual-qa-checklist.md`, `VISUAL_QA_DONE`); WCAG 2.2 AA and Core Web Vitals at p75 on mobile (LCP ≤ 2.5 s, INP ≤ 200 ms, CLS ≤ 0.1); motion pages run `references/web-motion.md` and set `PERF_BUDGET_PASS`. Tell patterns on the page: 0 to 1.
7. **Stage 6, the judge before the owner.** Hand `bq-judge` the page (desktop and phone captures, a scroll recording for motion), the five references, `directions.md`, `references/ladder.md` and the tell list; never the builder's notes. It writes `verdict.md`; tick `JUDGE_DONE`.
8. **Stages 7 and 8, owner and rule.** The side-by-side board with three references at the same size goes to the owner; his words go to the taste inbox; `HUMAN_TEST_PASSED` only on his yes. Each correction becomes a DNA rule with its conditions.

Keep `.bequite/state/FRONTEND_CONTEXT_SUMMARY.md` current after each section (font, colours, spacing, product type, motion family), so later sections read one screen instead of the chat.

## Decision index

| The decision | Open |
|---|---|
| what to research and how many references to keep | `references/web-method.md` sections 2 and 4 |
| product-page numbers or award-site numbers | `references/web-method.md` section 3; `references/web-motion.md` section 6 |
| how long the home should be | `references/web-method.md` section 5 |
| which style, and what its AI imitation looks like | `references/web-styles.md` |
| Apple's glass (iOS 26 and 27, macOS): what is glass, what lies underneath, how it moves | `references/apple-glass.md` |
| whose way of deciding fits this job | `references/web-mindsets.md`, picker |
| what goes in the hero; header on scroll; phone hero | `references/hero-and-header.md` sections 1, 3, 5 |
| real photo, generated plate or code for the hero picture | `references/hero-and-header.md` section 4 |
| line height, tracking, weights, section padding | `references/visual-qa-checklist.md`, "Measured checks" |
| which animation, how long, which curve | `references/web-motion-choices.md` |
| performance budget, device tiers, reduced motion | `references/web-motion.md` sections 3, 4, 7 |
| is this page level 2 or 3 | `references/ladder.md` |
| drift between sections | `references/design-continuity-checklist.md` |

## Worked example (2026-12-11, an ordering page for a small food shop)

Measured with computed styles against 21 professional pages; full case in `references/ladder.md` section 3.

| | Before | After (measured rules applied) |
|---|---|---|
| Home headline | 52 px / 700 / line height 1.30 / tracking 0 | 88 px / 500 / 1.02 / -0.022 em |
| Body | 19 px / 1.7 | 17 px / 1.47 |
| Section padding | 48 px at most; the home one 6-screen block | 144 px desktop, 108 px phone, repeated |
| Filled buttons / bordered blocks (home) | 27 / 57 | 3 / 7 |
| Hard check failures (three pages) | 3, 3, 2 | 0, 0, 0 |
| Owner | - | "very professional"; the hero image (a generated 3D cup on a gradient) still read as AI |

The checks fixed the layout; the image needed its own direction and route. The after's hero line had been written to one brand's headline form (short, ending in a full stop); that rule later proved to be a tell, so words now come only from `bequite-hooks-and-copy`. Arabic display tracking stayed 0 on purpose: letter-spacing breaks Arabic joins. Earlier run (2026-11-21, a clinic-booking page): the tell sweep went from 5 hits to 1 justified hit once the DNA was applied; values in `references/reference-first.md`.

## Quality gate

- `brief.md` names the four words and the target before any reference is collected.
- `references.md` lists five kept references with measured numbers, year and source; at least one juried and from 2025 or later.
- `directions.md` names a page style, a motion style, the AI imitation of each, a card, the hero row, the header behaviour and the picture's route, per direction; the owner's pick is recorded before page code exists.
- Every built section has desktop and phone captures and a tell-sweep result; every hit is fixed or justified in one line; the page has 0 to 1 tell patterns.
- Continuity and visual QA reports exist with no open BLOCKER or HIGH item; contrast, targets and focus checked on the rendered page; Web Vitals measured or `UNVERIFIED:` with the reason.
- `verdict.md` was written by a context that did not build the page. The report states the level from `references/ladder.md`, never "premium" or "looks human".

## Boundaries

- Learn a manner from references; never copy a site's assets, copy or code. No measured value is used as a target.
- Fonts, libraries and component kits are candidates; never installed without the user's yes.
- The owner picks between directions and variants (hard human gate); only the owner confirms level 4.
- Never generate a logo, exact text, prices or Arabic; collected screenshots stay in the work folder.

## References (load on demand)

- `references/web-method.md` · `references/web-mindsets.md` · `references/web-styles.md` · `references/hero-and-header.md` · `references/ladder.md`
- `references/reference-first.md`: galleries, what to measure, the first measured table.
- `references/design-continuity-checklist.md` · `references/visual-qa-checklist.md` · `references/product-type-rules.md` · `references/design-dna-template.md`
- `references/web-motion.md` (targets, budget, device tiers, floors) · `references/web-motion-choices.md` (which animation, durations, curves, tool-default tells) · `references/cinematic-ui-checklist.md` · `references/mobile-app-ui-checklist.md`
- Tell list and sweep script: `../bequite-frontend-quality/references/ai-tells.md`, `../bequite-frontend-quality/references/tell-sweep.js`
- Older research note: `references/impeccable-notes.md`; worked files in `examples/` (format only: their colours and faces are not to be copied).
