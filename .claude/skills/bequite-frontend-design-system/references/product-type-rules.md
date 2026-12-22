# Product-Type Rules

Not every project is a cinematic SaaS landing page. **Detect the product type first** (record it in `DESIGN_DNA.md` §1), then design *for that type*. The Design Continuity Gate judges sections against the type's row here — a dense dark finance dashboard and an airy wellness app are both correct for their type.

> The table says what each part has to DO for this kind of product. It names no hues and no faces on purpose: a table of category colours is how every clinic became teal, every law firm navy and gold, and every restaurant orange. Those columns stood here until 6.5 and pushed every project toward the same look. Hue, face and picture come from the subject and are checked against its rivals (`../../bequite-human-taste/references/decide-first.md`).

## How to use

1. Classify the product into the closest row.
2. Apply its pattern / density / what colour and type have to do / trust level / motion / CTA / mobile + a11y level.
3. Honor the **decision rules** (conditional branches) and **anti-patterns** (hard rejects).
4. For anything not listed: reason from the nearest analog + the 10 decision questions.

## The headline cross-cutting rule

**Trust domains — banking, fintech, healthcare, government, legal, B2B/enterprise — must reject "AI purple/pink gradients," playful styles, and glassmorphism overuse.** Trust-first beats trendy. This is the single most portable, high-value guardrail.

## Per-type rules

| Product type | Recommended pattern | Density | Colour has to | Type has to | Trust | Motion | CTA style | Anti-patterns (reject) | Mobile / A11y |
|---|---|---|---|---|---|---|---|---|---|
| **SaaS landing** | Hero + Features + Social proof + CTA | Medium | one accent that marks the action | clear steps between promise, proof and detail | Med-high | Restrained, purposeful | One primary "Start free"-style, specific | excessive animation, dark-by-default, 5-col feature grids | Mobile-first; AA |
| **SaaS dashboard** | App shell + KPI cards + tables/charts | Medium-high | calm base; colour only for status and the action | a functional face with real medium weights | Med | Subtle state transitions | Toolbar actions, primary per view | landing-page styling, decorative gradients | Responsive; AA |
| **Admin panel** | Sidebar nav + data tables + forms | High | neutral base; colour only for status | compact, legible at 13 to 14 px | Med | Minimal | Row actions, bulk actions | marketing fluff, low info density | AA; keyboard-first |
| **Financial dashboard** | Data-dense dashboard, real-time | High | gain, loss and warning readable without hue alone | tabular numerals | High | Real-time number anim only | Clear, confirm destructive | light-mode-default, slow render, **AI purple/pink** | High-contrast; AA+ |
| **Fintech / crypto / banking** | Trust & authority + feature | Medium | fees, risk and confirmation stand out; nothing decorative | precise figures, one family is enough | Very high | Minimal | Security-forward, clear fees | playful design, unclear fees, **AI purple/pink** | AA; security UX |
| **Medical / healthcare** | Social-proof + clear flows | Medium | contrast for tired or older eyes; alerts unmistakable | generous size and line height | Very high | Gentle (breathing if meditation) | Book/Start care, reassuring | bright neon, motion-heavy, **AI purple/pink** | **WCAG-AAA**; large targets |
| **Government / public** | Minimal & direct | Medium | contrast first | plain and legible, every script it serves | Very high | Avoid motion | Direct ("Apply", "Pay") | ornate, low contrast, motion | **WCAG-AAA**; keyboard-nav |
| **Legal services** | Trust & authority + minimal | Medium | nothing that looks like a sale | comfortable long reading | Very high | Minimal | Consult / case results | outdated look, hidden credentials, AI gradients | AA; readable |
| **E-commerce** | Feature-rich showcase | Medium-high | the product photograph is the loudest colour | prices and options scannable | Med-high | Hover product reveals (not image-scale) | Add to cart, urgency where honest | flat-without-depth, text-heavy, low-quality imagery | Mobile-first; AA |
| **E-commerce luxury / premium brand** | Storytelling + showcase | Low-medium | restraint; the material of the product sets the tone | a voice of its own, few sizes | High | Slow, refined | Discreet, premium | cheap visuals, fast/playful animation | Mobile-first; AA |
| **Marketplace** | Search + listings + trust signals | Medium-high | listings loud, interface quiet | dense lists stay scannable | High | Subtle | List/Buy/Contact; safety-forward | generic listings, missing trust/safety | Mobile-first; AA |
| **Restaurant / food-ordering** | Hero-centric + conversion | Medium | the food is the loudest colour | dish names and prices read at a glance | Med | Light, appetizing | Order / Reserve | low-quality imagery, cluttered menu | Mobile-first; AA |
| **Booking app** | Hero + availability + social proof | Medium | available, chosen and full are told apart at once | dates and times very clear | Med-high | Subtle confirmations | Book now, clear date/availability | hidden pricing, confusing calendar | Mobile-first; AA |
| **Developer tool** | Docs-forward + code samples | Medium | syntax and state carry the colour | code face and text face that agree | High | Minimal | Install/Get key; copyable | marketing fluff over substance, fake metrics | AA; keyboard |
| **AI product** | Interactive demo + minimal chrome | Low-medium | the output is the hero, the interface steps back | comfortable for long answers | Med-high | Conversational feedback | Try it / Demo on your data | heavy chrome, slow feedback, "Powered by AI" badge | AA |
| **Content platform** | Editorial + reading-first | Low | one accent; the reading surface stays calm | a text face made for long reading | Med | Minimal (reading-safe) | Subscribe / Read | cluttered chrome over content, ad-heavy | Mobile-first; AA; measure 45–75ch |
| **Internal business tool** | Function-first shell + forms/tables | High | neutral; colour only for state | compact functional | Med | None-minimal | Direct verbs | over-design, animation, decoration | AA; keyboard |
| **Automation dashboard** | Real-time monitoring + controls | High | running, waiting and failed told apart without hue alone | tabular, legible at a distance | High | Status pulse only | Run/Stop/Configure; confirm destructive | ornate, no filtering, slow render | High-contrast; AA |

## Shops and ordering pages: what a list shows

Learned from full builds reviewed on real phones (December 2026):

- **One product, one picture, one price, one +** in every list, slider and first screen. Two sizes side by side read as two products, and no strong shop does it. Size is asked on the product's own page, where the same picture grows in about 0.2 s, and can be switched on the order line.
- **The show plays once for each load of the page,** in the hero: again on a refresh, not on the way back from another page of the site. A tap jumps past it, and buying works from its first frame. After that everything is instant. How it ends: `web-motion.md`, "Films on a page".
- **Order several things quickly:** test five different products in one order, on a short phone, and count the taps.
- **One quiet ground, one action colour;** the rest of the colour comes from the product. A different ground for each product looks rich on one screen and noisy in a list. A colour that is nowhere in the brand needs a reason.
- **Contrast between ground and product is checked first,** on the palest and the darkest product, before the layout.
- **The true order of making.** Steps, films and layers follow how the thing is really made; people in the trade notice.
- **The product page and the order page** get the same care as the first screen; that is where the money is.
- **A loader** shows nothing when the page is ready within about 0.3 s; otherwise it stays long enough to be read. It never flashes.

## Style "Do Not Use For" guardrails (from styles research)

- **Claymorphism / Neumorphism (soft)** — ✗ finance, medical, legal, formal corporate.
- **Brutalism / Neubrutalism** — ✗ corporate, trust domains; ✓ creative/portfolio.
- **Motion-driven / Liquid glass** — ✗ data dashboards, low-power devices.
- **Glassmorphism** — only rare + purposeful; ✗ as a default everywhere.
- **Data-dense** — ✓ BI/finance/enterprise; ✗ marketing/consumer landing.

## Decision-rule examples (conditional, not one fixed answer)

- E-commerce → urgency signals *only if* the limit is real.
- Finance → dark mode *if* dashboard; light *if* marketing site.
- Healthcare → red-alert colors *if* medication; breathing motion *if* meditation.

## Output

The chosen type + its applied rules belong in `DESIGN_DNA.md` (§1 product type, plus the palette/type/motion/a11y sections it drives). The continuity gate reads them back.
