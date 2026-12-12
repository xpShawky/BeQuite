# Web mindsets: how the best web and UI people decide

A mindset is a way of deciding, not a style. At stage 2 each direction names one or two cards and follows their decision order. Written in our own words from a December 2026 study: 22 talks and lessons read from their transcripts with frame checks, written guidance, and pages measured with computed styles. Tags: FACT (source checked), PRACTITIONER (the person's own practice), INFERENCE (our reading of measurements).

## Picker

Match the job card (`web-method.md` section 1) on four questions: what is the page for (selling, explaining, being remembered); who decides; how much motion the audience can afford; what the visitor must do next.

| Job | Start from | Check with |
|---|---|---|
| Known category, superb product media | 2 | 7 |
| Developer or AI tool | 3, 10 | 9 |
| New category or a service | 10, 11 | 15 |
| Studio, launch, campaign to be remembered | 6 | 7 |
| Shop, menu, ordering, booking | 16 | 15 |
| App UI, dashboard | 1, 9, 14 | 15 |
| A client job with a vague brief | 5 | 4 |
| Every job, at review | 8 | 7 |

## The cards

**1. Apple's platform designers: structure before style.** Every feature asks for time, attention and trust, so the first act is deciding what to leave out. Order: purpose, structure (list, cut, rename, group), navigation, content, visual design last. Refuses decoration without purpose and "minimal" that hides function. Fits product pages and app UI. Fails alone on a campaign: it says what to remove, not how to be remembered. Source: WWDC25 "Design foundations from idea to interface" (FACT).

**2. The product is the headline (apple.com product pages, measured).** The product in motion persuades; words caption it. Full-bleed product film first, price and the action before any feature list, one idea per section, numbers as large type, grey intro copy with the key phrase in full colour. Refuses surface gradients, testimonials, logo walls, stock people. Fits a product with excellent media. Fails without it: the same skeleton with weak images is an empty stage. INFERENCE from measurement, 2026-12-11.

**3. Calm promise, proof in motion (Google Antigravity's page, measured).** One variable family at one display weight; the promise in two balanced lines; two actions; the next screen is a film, not a feature grid; colour only inside media. Fits developer and AI products that must look precise. Fails for food and retail: monochrome reads cold there.

**4. The studio process (Gil Huybrecht).** Goal and traffic source before any visual; grey wireframes; the home hero first for direction buy-in (a generic lifestyle photo was tried, judged forgettable and replaced by a high-contrast 3D object); one section under it to test the type; mobile; a walkthrough with the developer. Refuses settling for the first generic image. Fits brand and launch sites with a client. Fails for fast iteration on a live product.

**5. Show options, let the client react (Cecilia Kim).** Clients know what they want when they see it. Collect widely, sort into 3-4 named vibes, the client picks and may mix; look and structure designed apart, then merged; edge states last. For landing pages: one goal, the visitor's objections, one section per objection. Fits any client job. Fails for a solo maker with no one choosing.

**6. Think like a graphic designer (Finn Dollimore, the award-site school).** Award sites read like magazine spreads: a composed layout, huge headlines against small text, every "random" small text on a strict grid, a rich textured hero image, deliberate animation. Awwwards scores design 40, usability 30, creativity 20, content 10 (FACT). Fits studios and launches. Fails on usability when effects pile up and on phones when untested.

**7. The usability critic (Gary Simon).** Creativity does not cancel usability; the visitor's effort is the cost of every effect. His checklist is `web-method.md` section 7. Refuses long intros, overlays on content, cursor art, one-item-per-scroll galleries. Fits the review of any expressive site. Fails as an idea generator: it only removes.

**8. Was that a choice? (Kevin Cannon).** A model averages; its unguided pick is what most pages already do. Spot the tells, then ask of each element "was that a choice?"; keep the specific, slightly rough edge that smoothing removes. Names as tells: the accent-bordered rounded card, an eyebrow over every heading, terracotta-and-beige or blue-purple palettes. Fits every review. Fails alone: no numbers.

**9. The systematic spacer (Chainlift, Jesse Showalter, Kole Jain).** Spacing is information. Pick one scale first, rank how related each pair is, weaker relation gets a bigger step, work outside in (page margin, section gap, title to content, card padding, small gaps), correct optically where the font's line box adds space. Tracking tighter on big text, line height falling as size grows. Fits product UI and SaaS. Fails to make a page memorable: it makes it correct.

**10. The acquisition editor (Y Combinator partners).** A landing page is an acquisition channel, and effects became nearly free, so they ship without a reason. The H1 says what, for whom and why; every effect must help the visitor decide; use the page by hand; one visual language; start from palette, brand and message. Refuses scroll hijack, information only on hover, timed fade-ins on every section, fake dashboards, "10x" claims. Fits startup and SaaS pages. Fails for mood-led brand stories.

**11. The sales presentation (Ran Segall, Flux Academy).** A landing page is a sales talk in a fixed order: hero (value, how, for whom, product in use, proof, one action), features as benefits, more proof, FAQ that answers objections, the last call. His "$500 site" looks clean in the frames: the cheap tier is sameness, not ugliness. Fits services and SaaS. Fails where the visitor already knows the product.

**12. Premium as low effort for the mind (Sam Crawford).** Premium feels effortless; cheap feels busy. Choose the first-glance feeling, remove, simplify, add small responses last. Evidence: the 50 ms judgement holds for visual appeal (Lindgaard 2006), not for leaving; "micro-interactions are memorable peaks" is DOUBTFUL. Fails when read as "make it empty" (card 15).

**13. AI for most, taste for the rest (Meng To, Oliur).** Never prompt "a beautiful landing page". Give a reference, a written design file and named flaws; identity first; borrow section structures from 3-5 good sites; prompt away the named flaws; swap in the real brand; motion last; compare versions and edit by hand. Fails when the human skips the last part.

**14. Interaction craft (Rauno Freiberg, Vercel's guidelines).** Motion and feedback behave like objects, and their amount falls as the action becomes routine: no animation on frequent actions, interruptible motion, transform and opacity only, never `transition: all`, honour reduced motion, targets 24 px or more (44 on phones), inputs 16 px or more on phones. Fails as a source for composition.

**15. The evidence school (NN/g).** People scan and scroll only with a reason: about 57% of viewing time above the fold (2018), 74% in two screens; a full hero with wide gaps made 6 of 8 users think the page had ended. Rules: message and action above the fold; let the next section peek; headings that start with the informative word; still carousels. Fits every page as a check. Fails as taste: it measures finding, not desire.

**16. Home is a router (NN/g, Baymard).** Length is not the problem; a top that does not promise what is below is. Show the range and the action in screens 1-3, no screen on one small idea, category and menu pages lead with products, depth on the pages people choose. Fits shops, restaurants, menus. Fails for launch pages where the long scroll is the product.

## Where the cards disagree

| Question | One side | Other side | Choose by |
|---|---|---|---|
| Effects and scroll moments | 6: animation is an ingredient | 7, 10: every effect costs effort | the job: remembered (6) or converting (10); always run 7 |
| Empty space | 12: widen it | 15: wide gaps make false floors | keep the space, let content peek across every boundary |
| Explaining the product | 11: state the value, features as benefits | 2: show the product, few words | how well the visitor knows the category |
| Display weight | 600 at 96 px (assertive) | 450 at 72 px (calm) | the brand's voice; both tighten at size |
| Fonts | paid foundry faces | one excellent sans | budget, and whether a family already exists |

## Motion cards (for `web-motion.md` and `web-motion-choices.md`)

| Card | Belief | Fits | Fails |
|---|---|---|---|
| M1 Apple calm | the product moves, the words wait; one symmetric house curve; bounce 0 unless thrown | hardware, calm premium | playful brands, instant-feeling tools |
| M2 Material system | motion is a token system by size and by what changes; effects never spring | app UI, design systems | cinematic marketing |
| M3 Tech-UI engineers (Emil Kowalski, Rauno Freiberg) | the best animation is often none; under 300 ms; from the trigger, never from 0 | SaaS, dev tools, dashboards | launches, experiences |
| M4 Illustrator-engineers (Stripe) | the page stands still; small illustrations act like short films | B2B products that need explaining | brands with nothing to demonstrate |
| M5 Scroll storytellers (GSAP school) | scroll is a timeline; chapters pin and play; smoothing makes the wheel a camera | launches, campaigns | daily-use UI, weak phones without a lite tier |
| M6 WebGL studios | one object, one idea, built in 3D; a loader is fine | portfolios, brand experiences | anything that must rank or convert fast |
| M7 Framer native | composable effects on springs; small travel, partial fades | sites the owner edits himself | pinned scrub stories, frame sequences |
| M8 Accessibility floor (W3C, NN/g) | start within 0.1 s, stay short, removable for people it harms | every project | - |
| M9 Awwwards jury check | type can be the brand; navigation motion is praised; flashy type over the action is noise | the check before showing an experience site | - |
| M10 Deliberate-curve studios (Salt and Pepper, Garden Eight) | no curve inherited by accident; arrive early, reveal slowly, exit fast | studios, architecture, publishers | daily-use UI |

Sources (all read by the study 2026-12-11): youtu.be/dGcqqA3Sl-o (Apple), youtu.be/3yZ3ifVsh74 (Huybrecht), youtu.be/Re2xf0tSbXk (Kim), youtu.be/YJ3QuPUeqmU (Dollimore), youtu.be/lL_xZt0mkGY (Simon), youtu.be/TWP1c_m1Wpg (Cannon), youtu.be/9ElrcTtAxzA (Chainlift), youtu.be/DNSXlBmukck (YC), youtu.be/GTNgiTK-ic8 (Flux), youtu.be/f2mGqlLLqok (Crawford), youtu.be/M4DNgmI7MIM (Meng To), rauno.me/craft/interaction-design, vercel.com/design/guidelines, nngroup.com/articles/scrolling-and-attention, nngroup.com/articles/illusion-of-completeness, baymard.com/research-articles/ecommerce-navigation-best-practice.
