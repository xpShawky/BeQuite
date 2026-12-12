# Web motion choices: which animation, how long, which curve

Load with `web-motion.md` (budget, techniques, the two targets, floors). This file says what moves, for how long and on which curve. First pick the target in `web-motion.md` section 6: product and marketing page, or brand experience and studio site. Rows marked "product" do not apply to an experience site, and the reverse.

Evidence (2026-12-11 and 12; M = measured by the study in the browser): 16 sites probed frame by frame, the CSS and scripts of 17 sites scanned for curves and durations, 8 Sites of the Day of December 2026, the Motion library's default transitions read in its source code, Material 3 springs read in its source, Apple's spring guidance (WWDC23), W3C SC 2.3.3, and published rules of design engineers (Emil Kowalski, Rauno Freiberg, Matt Perry). Numbers are ranges from that sample, not targets: one brand's exact values copied make a copy of that brand.

## 1. Which animation when

| Job | Trigger | What moves | Duration | Curve | Evidence |
|---|---|---|---|---|---|
| Hero on first load, product page | load, once | the product visual only (settle scale 1.05 to 1, or a clip opening); the headline is there at first paint | 600-1000 ms | strong ease-out or the house curve | Linear, Vercel, Antigravity (M) |
| Section headline | scroll, once, element top at 75-85% of the viewport | opacity plus translateY 20-30 px | rise 500-600 ms, fade 700-850 ms (the fade outlasts the rise so the end lands softly) | the house curve | Apple, frame-traced (two traces, fit to `0.4, 0, 0.6, 1`) |
| Body text, stats, cards | none on product pages; if needed one group fade | opacity, or opacity plus 8-16 px | 300-500 ms | ease-out | no reveals on 7 of 8 tech sites (M) |
| Feature chapter | scroll-linked inside a pinned track | the product changes; copy cross-fades | the scroll length is the duration: 2.2-3.4 viewports | linear to scroll plus time smoothing (about 1 s) | Apple 2.2, Framer 2.3, GSAP's site 3.4 viewports (M) |
| Product video growing into view | scroll-linked | scale 0.5 to 1 (or 0.85 to 1) over half a viewport | smoothed about 0.9 s | eased mapping, fast first | Antigravity (M) |
| Illustration that shows the product | in view, then loops | the illustration's own parts | acts about 1.4 s, holds 4-7 s, exits 300 ms | steep in-out `0.78, 0, 0.22, 1`; ease-in exit | Stripe (M) |
| Sideways section | scroll-linked in a pinned track | a row of items, translateX | track = row width / viewport width, in viewports | linear (scrub) | GSAP docs; only for sequences, never body text |
| Parallax | scroll-linked | decorative layers only, 5-20% speed difference | continuous | linear | Antigravity tiles about -18 px (M); a vestibular trigger (W3C) |
| Hover | hover | colour, or y -1 to -2 px | 150-250 ms | ease-out | sites 150-300 ms (M) |
| Press | active | scale 0.97 | 100-150 ms | ease-out | design engineers' practice |
| Dropdown, popover | click or hover | opacity plus scale 0.95-0.97 from the trigger (transform-origin at the trigger) | 125-200 ms in, 100-150 ms out | ease-out | never scale from 0 |
| Modal, sheet | click | opacity plus y 16-40 px, or scale 0.96 to 1 | 200-300 ms in, 150-250 ms out | ease-out in, ease-in out | exits shorter: the user already decided |
| Text split by word or line | once, hero only | words or lines rise from a mask | 500-800 ms, 30-60 ms per word; on an experience site about 750 ms per line, 40-80 ms between lines | the house curve | Site of the Year 2025 (M) |
| Marquee, ambient loop | always, paused off-screen | translateX, slow drifts | 3-40 s | linear | sites (M) |
| Frequent or keyboard actions | none | nothing | 0 | - | seen tens of times a day; motion makes it feel slower |

## 2. Duration, travel and stagger

| Element | Travel | Duration |
|---|---|---|
| Icon, toggle | 0-24 px | 100-150 ms |
| Button, chip, hover | 0-8 px | 150-250 ms |
| Menu, tooltip, popover | 8-16 px or scale 0.95 to 1 | 125-250 ms |
| Modal, sheet, drawer | 16-40 px or a panel | 200-300 ms in, 150-250 ms out |
| Section headline | 20-30 px | 500-600 ms, fade to about 800 ms |
| Large media reveal, illustration act | scale or 100 px and more | 700-1400 ms |
| Chapter change | a full viewport | scroll-linked, not timed |

- Longer for larger travel: at a fixed duration a bigger move peaks faster, and the eye loses it (Material states the same rule; the smooth-pursuit figure of about 30 degrees per second is a rough guide, sources disagree).
- Stagger 40-80 ms per item, the whole group under about 400 ms, on first view only. Travel 20-30 px; Framer's own site starts cards at opacity 0.2 and 20 px, so a fast scroller never sees a blank.
- "300 ms is optimal" and "200-500 ms is proven" are folklore (no origin found): use the ranges above as measured practice, never as research.

## 3. Curve families: one per project

Every measured brand repeats one or two curves hundreds of times (Apple `0.4, 0, 0.6, 1` in 272-316 declarations on one page; Stripe `0.25, 1, 0.5, 1` 46 times; Raycast `0.23, 1, 0.32, 1` 21 times; Locomotive `0.215, 0.61, 0.355, 1` 46 times). A curve is part of the identity, like a typeface. Write the family in the Motion DNA before anything is animated; mixing families on one page is a tell.

| Family | Ease-out | In-out | UI duration | For | 90% point |
|---|---|---|---|---|---|
| `calm` (symmetric) | `0, 0, 0.2, 1` | `0.4, 0, 0.6, 1` | 240 ms | hardware, calm premium consumer | 0.79 |
| `system` | `0.05, 0.7, 0.1, 1` | `0.2, 0, 0, 1` | 200-300 ms | app UI, design systems | 0.54 |
| `snap` | `0.23, 1, 0.32, 1` | `0.65, 0, 0.35, 1` | 150-200 ms | SaaS, dev tools | 0.36 |
| `demo` | `0.25, 1, 0.5, 1` | `0.78, 0, 0.22, 1` | 300 ms UI, 1.4 s acts | B2B products explained by illustration | 0.44 |
| `story` | about `0.33, 1, 0.68, 1` (GSAP `power2.out`) | `power3.inOut` | 300-600 ms | campaigns, launches | - |
| `experience` | `0.16, 1, 0.3, 1` | `0.65, 0.05, 0, 1` | about 750 ms type lines | studios, brand experiences | 0.57 (in-out) |

The **90% point** is the share of the duration at which a move covers 90% of its travel; it says how hard a curve arrives. Jury-favoured studios and Material arrive at 0.54-0.60; tech product UI at 0.36-0.44; Apple's calm family and After Effects' Easy Ease at about 0.8. Choose it on purpose: 0.6 or less reads decisive; about 0.8 only for the deliberately calm family. The symmetric calm family is valid: an older rule that "asymmetric curves always look more natural" is contradicted by the most-copied premium site, which uses the symmetric curve for nearly everything. CSS `ease` (`0.25, 0.1, 0.25, 1`) is a mild default seen on one developer platform, not a calm premium family.

Exits are faster than entrances: one award studio enters content over 1.4 s on its ease-out and exits in about 0.4 s on a pure ease-in.

**Springs.** Apple: bounce 0 by default, 0.15 brisk, 0.3 noticeable, above 0.4 too much; bounce only when the user's gesture had momentum. Material standard springs overshoot about 0.2%; its effects (opacity, colour) never spring. Content and text: bounce 0. Things the user drags, throws or lands (cards, toggles): 0.1-0.2. "Never bounce text" has no study behind it; it is kept as taste because a moving baseline slows reading.

## 4. Scroll mechanics

- One-shot reveals trigger with the element top at 75-85% of the viewport; revealed stays revealed when scrolled back.
- Scroll-linked ranges run from "element top at the viewport bottom" to "element top at 20-50% of the viewport" and finish before the reading line.
- Smooth the big moment in time (GSAP `scrub: 1` means the playhead takes about one second to catch the scrollbar; or a spring chasing the target, 0.5-0.9 s). Without smoothing, wheel steps show as jerks. Small things use a one-shot trigger.
- Pinned chapters: 2.2-3.4 viewports on product pages; longer and the user thinks the page is stuck. Experience sites pin longer on purpose.
- Smooth-scroll libraries and wheel hijack belong to studios and experiences; no product company measured uses them.
- Loops act rarely (an illustration acts about 1.4 s every 4-7 s) and pause off-screen: motion onset captures attention every time.

## 5. When motion hurts, and the tool-default tells

| Do not | Why | Fix |
|---|---|---|
| fade up every section, heading and card | the commonest machine tell; 0 of 8 December 2026 Sites of the Day used timed fade-in reveals | one motion per screen (product), or scrubbed and masked motion (experience) |
| leave the library default spring | the Motion library's x/y default (stiffness 500, damping 25) overshoots about 12%; `type: "spring"` alone about 16% (read in its source code, 2026-12-11) | set every transition: bounce 0 on content (Apple 16 uses, Framer 44), 0.2 at most on cards (Framer 60) |
| keep Framer's effect defaults | an effect set with its trigger only had no visible motion, spring bounce 0.2, replay on every pass (pilot, 2026-12) | set travel, curve and one-shot explicitly |
| keep `ease` and a curve per component | no token system | section 3 |
| run 0.6-1 s on menus and buttons | "smooth" read as "slow" | UI 150-300 ms |
| animate on frequent or keyboard actions | used tens of times a day | no motion |
| hide the headline behind an intro on a product page | the headline is the LCP | paint it first (`web-motion.md` rule 13) |
| start several things together | onset splits attention | one leads, others follow by 60-100 ms or not at all |
| big zoom, parallax or full-frame motion with no fallback | vestibular triggers named by W3C | `web-motion.md` rule 14 and section 7 |
| a 40-240 image sequence called "3D", a product explosion hero, text over a darkened video | seller and AI-demo recipes | real-time 3D only when the object is the idea; type kept off busy media |
