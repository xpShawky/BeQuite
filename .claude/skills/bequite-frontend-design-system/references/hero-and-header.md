# Hero and header: the first screen

The first screen gets most of the attention (NN/g eye-tracking, 2018: about 57% of viewing time above the fold, 74% in the first two screens), and in the December 2026 study it was also where the machine look survived after everything else was fixed. This file decides what goes in the hero by situation, how the header joins it, what the header does on scroll, the phone version, and the hero picture's route.

The words in the hero are not decided here. Headline, subhead and button text come from `bequite-hooks-and-copy` (fact sheet, concept line, shape by product type). A rule that copied one famous brand's headline form (short lines ending in a full stop) without the facts behind it produced exactly the machine pattern it meant to avoid; that shape on most headings is a tell (professional pages: about 18% of headings).

## 1. Hero by situation

| Situation | Hero contents, in order | Measured or studied example | Why |
|---|---|---|---|
| Known category, superb product media (hardware, consumer brand) | product film or photo full-bleed, a short line, price and one action; no feature list in the first screen | a 2026 phone page: film 100% wide by 87% tall, 80 px line, price and Buy (measured 2026-12-11) | the visitor knows the category; the product persuades and the words caption it |
| Developer or AI tool | small lockup, the promise in two balanced lines, two actions (try, download), a living or product background; the next screen is a film or real UI | Google Antigravity (72 px at weight 450, two pills, particle canvas, film next); Linear, Cursor and Stripe show product UI | trust comes from looking precise; proof one screen later |
| New or unclear category (most startups, services) | what it is, for whom and why care; one line on how; the product in use; one proof; one action | Flux Academy's landing order; YC partners' reviews | the visitor must understand before wanting |
| Studio, portfolio, launch where memory matters | a composed magazine-like layout, huge type against small text on a grid, a rich image or 3D object with extreme contrast, one signature motion | Site of the Year 2025 (OFF+BRAND); a studio designer's 3D hero | being remembered is the job |
| Food, retail, local business | the product looking edible or real in real light, its name and price, one action (order), where and when (branch, hours) | INFERENCE from the rows above and a measured ordering site | appetite and the next step; the visitor knows what the product is |
| Menu or category page | thin hero or none: title, one line, filters, then products | Baymard category-page research | banners that push products down are skipped |

Hard limits for every hero, product and marketing target: at most 3 text styles (two leading pages measured at 3); at most 2 actions; when the hero is full-screen, the next section peeks at scroll 0 (NN/g: 6 of 8 users thought a full hero with wide gaps was the end of the page). One static hero, not a carousel; if a carousel is forced, few slides and no auto-advance on phones.

## 2. Hero media

- **Default:** an art-directed still of the real product. It is the fastest LCP and always renders. Motion only when it shows what a still cannot (a pour, a process).
- **Video hero:** `muted` (required for autoplay) and `playsinline`; a poster that works as the finished hero; never lazy-load the LCP element; no opacity-0 or script reveal on it. iOS Low Power Mode blocks silent autoplay (WebKit, documented), so the poster must carry the page. Motion that plays by itself for more than 5 seconds needs a pause control (WCAG 2.2.2).
- **Height on phones:** size full-height heroes with `svh`, not `100vh`, which runs behind expanded browser bars (the units are documented; using them for heroes is our inference).
- **Copy on the picture** only where the picture leaves a calm dark or light area for it (a hotel group puts it bottom-left, a skincare brand in the lower third). Pick or generate the picture with that area in it. Judge text contrast against the busiest part of the image; a scrim of 20-40% dark or 40-60% light, with a gradient stop at about 3/10, is the documented fallback (Material 1; WCAG failure F83).

## 3. The header is part of the hero

Measured 2026-12-12 in a live browser at 1920 px, plus three phone captures at 360 px. Only the cases judged premium are kept as samples.

| Site | Header at the top | On scroll down | Back up a little |
|---|---|---|---|
| Four Seasons | transparent; white logo and links on the full-bleed picture | turns solid black, full nav appears, sticky | stays solid |
| Aesop | thin promo bar, then the nav transparent on the picture | hides | returns as a fixed solid cream bar |
| % Arabica | a cream bar the same tone as the photo's sky, 64 px | stays fixed, shrinks to 32 px | stays |
| Apple product pages | global nav 44 px, transparent on the page colour, scrolls away | the product's local nav (name and Buy) sticks at top 0; on a Pro page it becomes a floating rounded dark pill | - |

Weaker cases in the same sample: a solid white bar over a full-width image (two premium brands and a Gulf retailer) reads as a separate strip or a shop template; a white bar that scrolls away gives no help.

Rules taken:

1. The header is transparent on the picture, or the same colour as the page or the picture. A white strip on top of a dark hero is the template look.
2. On scroll, pick one of the three measured behaviours and write it in the DNA: (a) turns solid in the hero's own colour; (b) hides going down, returns solid going up; (c) shrinks to a thin bar or a floating pill with the name and one action.
3. UNVERIFIED: the timing and easing of the header change were not recorded (they need a frame recording). Until measured, use the UI durations in `web-motion-choices.md` section 2 and record what you chose.

## 4. The picture's route, and the tell to avoid

The study's first ordering-page rebuild fixed type, rhythm and cards and was called very professional by the owner, but its hero still read as AI: a generated glossy 3D cup on a soft orange gradient stage, carried over from the old site. Layout rules did not reach the image. So:

- The hero picture gets its own direction at stage 2 and its own check at stage 5.
- Route by strength (`../../bequite-human-taste/references/route-by-strength.md`): the brand's real product photo where it exists; otherwise an art-directed generated plate (`bequite-image-direction`: name the artefact first, then the concept, light and references) finished in an image editor in layers, with the logo, prices and any Arabic set by hand. Real composites follow `bequite-graphic-design`.
- Kept as a tell, not as a ban on generation: a generated glossy 3D product floating on a radial or linear gradient stage.
- The owner's second verdict on three hand-built alternatives is in `ladder.md`. The lesson: this kind of hero is made in an image editor after visual feeding (collecting and ranking current references), and an art-directed prompt can give a better photograph than a hand build.

## 5. Phone

- Keep the transparent header on the picture (a hotel group and a skincare brand both do at 360 px).
- Recompose the picture for the tall frame; do not crop the desktop one (the 2026 phone page redraws its hero artwork vertically).
- Put the one action in a sticky bottom bar ("check rates", "buy"); add the bottom safe-area inset.
- Phone headline 0.4-0.55 of the desktop size, 2-3 lines (`visual-qa-checklist.md`, "Measured checks").

## 6. Tier by page tone

| Tier | Page | Hero | Measured |
|---|---|---|---|
| Pro, luxury | dark page | full-bleed film, more pinned scroll scenes | a Pro phone page: dark for 27 of 35.5 screens, 18 pinned scenes; a Pro tablet page: dark throughout, 31 pinned scenes |
| Everyday | light page | the product shown as an object, fewer pinned scenes | a regular laptop page: product picture 51 x 53% of the screen, 5 pinned scenes |

The header always takes the page's own colour: on a dark Pro page it is black on black.

## 7. Check before showing

- The hero row of section 1 is named in `brief.md`; the hero has at most 3 text styles and 2 actions; the next section peeks.
- Header: joined to the hero at the top; one of the three scroll behaviours; tried on a phone.
- Hero picture: route named in `directions.md`; not the gradient-stage tell; LCP not lazy, poster present for video.
- The words came from `bequite-hooks-and-copy`.

Sources: the header and tier tables were measured live on 2026-12-12 in a browser (nine apple.com product pages; the home pages of Four Seasons, Aesop, % Arabica, Blue Bottle, Rolex, Aman and two others); NN/g "Scrolling and attention" and "Illusion of completeness"; Baymard category pages and carousels; web.dev LCP and viewport units; WebKit's video policy for iOS; WCAG 2.2.2 and F83; the owner's verdicts of 2026-12-11 and 12.
