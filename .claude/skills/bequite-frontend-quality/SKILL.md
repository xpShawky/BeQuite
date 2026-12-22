---
name: bequite-frontend-quality
description: Checks a rendered web page or app screen before it is called done - counts AI-tell patterns with a read-only browser sweep (target 0 to 1 per page), runs the measured type-and-rhythm checks for product pages, checks web motion against its tool-default tells, checks accessibility (WCAG 2.2 AA) and Core Web Vitals, and finds dead buttons, invented data and missing states, all measured in a real browser with every hit fixed or justified. Use when the user says "review the page", "is it ready to ship", "audit the frontend", "the page looks AI-made", "it looks generic", "check accessibility", "why is it slow on my phone" or "the animations feel cheap", and before any frontend task is marked done. Not for designing from scratch (bequite-ux-ui-designer) or the section loop (bequite-frontend-design-system).
last_verified: 2026-12-12
sources:
  - https://www.w3.org/TR/WCAG22/ (read 2026-11-21) AA contrast, target size, focus
  - https://web.dev/articles/vitals (read 2026-11-21) LCP, INP, CLS thresholds at p75
  - https://web.dev/articles/optimize-inp (read 2026-11-21) input delay, processing, presentation
  - https://webaim.org/projects/million/ (read 2026-11-21) 2026 report, 95.9% home pages fail, low contrast 83.9%
  - https://github.com/dequelabs/axe-core (read 2026-11-21) v4.14.1, finds about 57% of WCAG issues automatically
  - https://github.com/ChromeDevTools/chrome-devtools-mcp (read 2026-11-21) v1.13.0, traces, network, console
  - https://github.com/pbakaus/impeccable (read 2026-11-21) named anti-patterns, deterministic detector
  - https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing (read 2026-11-21) copy tells
  - https://www.adriankrebs.ch/blog/design-slop/  # 1,590 sites, deterministic checks: 22% carry 4+ patterns, 46% 0-1; the 0-1 target (read by the study 2026-12-12)
  - https://claude.com/blog/improving-frontend-design-through-skills  # the model's own named default clusters; a ban moves it to the next common choice (read by the study 2026-12-11)
  - https://github.com/motiondivision/motion  # default transitions in source: x/y spring 500/25 overshoots about 12%, type spring alone about 16% (read by the study 2026-12-11)
  - https://vercel.com/design/guidelines  # name transition properties, never transition all; honour reduced motion (read by the study 2026-12-11)
  - https://www.w3.org/WAI/WCAG22/Understanding/animation-from-interactions.html  # vestibular triggers; opacity and colour are not motion (read by the study 2026-12-11)
allowed-tools: Read, Glob, Grep, Edit, Write, Bash, WebFetch, WebSearch
---

# bequite-frontend-quality

A page can pass the build and still fail people: grey text nobody can read, a button that does nothing, a chart with invented numbers. It can also pass every old tell list and still read as a template: a December 2026 study measured a page with no purple, no glow and no emoji that the owner rejected for its unchosen type and spacing. This skill finds both on the rendered page, with numbers, and does not accept "looks fine to me".

## When to use

- Before a frontend task is marked done (`/bq-auto feature`, `/bq-ui edit`, `/bq-ui variants`), in `/bq-check review`, `/bq-check audit`, `/bq-check red-team` of a UI, and in `/bq-check verify`; stage 5 of the `bequite-human-taste` loop for a page.
- When the user says the page looks generic or AI-made.

Not for: designing from scratch (`bequite-ux-ui-designer`) or the section loop (`bequite-frontend-design-system`).

## Procedure

1. **Render it and know the target.** Open the page in a browser tool (tiers in `bequite-live-edit`). Measure at desktop width and at 375 x 812 with real emulation; a hidden or 0x0 viewport gives wrong numbers. Read the target from `brief.md`: product and marketing page, or award and studio site.
   Then open it once in **Safari's engine at the height a person sees (390 x 664)**, still for five seconds: `references/real-phone-check.md`. A page seen only in Chrome is reported as "not seen in Safari".
2. **Console and network**: zero errors on load; no 4xx or 5xx except expected auth probes.
3. **Tell sweep.** Run `references/tell-sweep.js` in the page (read-only). Then the manual rows of `references/ai-tells.md` from a full-page screenshot. Count patterns per page: the target is 0 to 1; two or more is the machine-made level. For each hit: fix it, or write one line of justification naming the reference or brand rule. Human sites hit some tells too (Stripe's brand purple trips the gradient check six times), so a single hit is a question; defaults and clusters are the verdict.
4. **Type and rhythm.** Read `productPageChecks` from the sweep: largest headline line height above 1.15, tracking 0 at 48 px and up, every heading Bold, body outside 14 to 18 px, no section step of 64 px, `transition: all`. On a product page each `true` is a failure; on an award site it is a question against that target (`../bequite-frontend-design-system/references/visual-qa-checklist.md`, "Measured checks").
5. **First screen and imagery.** Hero: at most 3 text styles and 2 actions; the next section peeks under a full-screen hero; the header joins the hero; the hero picture is not a generated glossy product on a gradient stage (`../bequite-frontend-design-system/references/hero-and-header.md`).
6. **Motion.** Record a scroll. Count animated elements per screen (product target: one hero move plus at most one supporting move); play at 0.25x for overshoot; grep for transitions left at library defaults, `ease` everywhere and a curve per component; UI 150 to 300 ms; reveals one-shot; reduced motion toggled at the OS (`../bequite-frontend-design-system/references/web-motion-choices.md` section 5).
7. **Copy.** Read every visible string against the copy tells (vague claims, "seamless", groups of three, a moral at the end, one sentence shape on most headings). Fixes go to `bequite-hooks-and-copy`.
8. **Honest data and states.** No invented chart numbers or fake "live" counters; every list has empty, loading, error and success states, each reachable and shown on screen. A skeleton that never resolves becomes an error state.
9. **Interaction.** Click every primary button and link in the changed area; each does something visible. Tab through: focus is visible and never hidden behind sticky bars.
10. **Accessibility** (WCAG 2.2 AA): text contrast 4.5:1 (3:1 large), UI parts 3:1, targets at least 24 x 24 CSS px, labels on inputs, alt text, one h1, a pause control on motion that plays over 5 s. Run an automated checker if the project has one (axe-core finds about 57% of issues by its maker's count); do the rest by hand. Low contrast is the most common failure on the web (83.9% of home pages, WebAIM 2026), so check it first.
11. **Performance.** Core Web Vitals at p75 on mobile: LCP ≤ 2.5 s, INP ≤ 200 ms, CLS ≤ 0.1. Field data where the site is live, a lab trace for previews. For slow interactions, split the time into input delay, processing and presentation, and fix the largest part.
12. **Report** in `.bequite/audits/VISUAL_QA_REPORT.md`: measured values, screenshots (desktop and phone), the pattern count, each hit with its fix or justification, open items by severity.

## Decision index

| The decision | Open |
|---|---|
| is this hit a tell or a choice | `references/ai-tells.md`, the web table and "What the detector studies add" |
| how many patterns are too many | `references/ai-tells.md` (0 to 1 per page) |
| do the type numbers fail | `references/tell-sweep.js` `productPageChecks`; `../bequite-frontend-design-system/references/visual-qa-checklist.md` |
| product target or award target | `../bequite-frontend-design-system/references/web-method.md` section 3 |
| does the motion read as defaults | `references/ai-tells.md` "Motion"; `../bequite-frontend-design-system/references/web-motion-choices.md` section 5 |
| which level is the page | `../bequite-frontend-design-system/references/ladder.md` |
| states and component sourcing | `references/states-and-sourcing.md` |
| is it safe to show on a phone | `references/real-phone-check.md` |

## Worked example (real runs, 2026-11-21 and 2026-12-12)

Sweep on a clinic-booking test page in the built-in browser pane, 375 x 812:

```
before: tellsFound {gradientHeadlineText:1, purpleToBlueGradients:1, numberedSectionLabels:3,
                    thinBodyBoldHeadings:"body 300 / headings 800", oneRadiusEverywhere:"24px"}
        h1 72px/800, 5 lines; grid clipped; copy "Unlock the Future of Clinic Bookings"
after:  tellsFound {oneRadiusEverywhere:"12px"}  -> justified: one component type on the page
        h1 36px/560/-0.792px, 4 lines; horizontalScroll false
```

The same sweep on the references, as a false-positive check: Linear 1 hit, Apple 1 hit (a blurred media card), Stripe 4 kinds (brand purple gradients, one `0x` label, one emoji, one blurred card). The rule "fix or justify each hit" came from that check.

`productPageChecks` was added on 2026-12-12 and tested on two local pages: a page set the rejected way (72 px Bold at line height 1.3, tracking 0, body 19 px, 48 px sections, `transition: all`) returned six failures and `tellsFound {}`, which is the point: no old tell fired, the decisions failed. The same page set to the measured ranges returned none.

## Quality gate

- Every number in the report was measured on the rendered page in this session (viewport stated).
- The report states the pattern count; every hit has a fix or a one-line justification; manual rows were checked on a screenshot.
- `productPageChecks` read and judged against the target named in `brief.md`.
- Motion: animated elements per screen counted from a recording, or `UNVERIFIED:` with the reason.
- Zero console errors on load; every changed button tested by clicking.
- Contrast, targets and focus checked; automated checker output pasted if one ran.
- Web Vitals measured (field or lab, said which) or the item is marked `UNVERIFIED:` with the reason.

## Boundaries

- The sweep and checks are read-only; fixes go through `bequite-live-edit` or the feature's own task.
- Checker tools, detectors, MCP servers and component sources are candidates; never installed without the user's yes.
- Never report a page as accessible or fast from code reading alone, and never call a page premium or human-looking: the level comes from the judge and the owner.

## References (load on demand)

- `references/ai-tells.md`: the owner's tell list (web, slides, motion, copy, images), validated on three live sites, plus the detector studies and the web-motion tells.
- `references/tell-sweep.js`: the read-only browser script, with `tellsFound` and `productPageChecks`.
- `references/states-and-sourcing.md`: real states checklist, component sourcing order, per-feature checklist.
