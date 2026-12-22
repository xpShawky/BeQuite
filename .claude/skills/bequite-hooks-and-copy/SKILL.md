---
name: bequite-hooks-and-copy
description: Writes the words for pages and pieces and for short social content - landing-page heroes and subheads, section headings, product and menu item descriptions, buttons, words on posters, posts and packaging, and the opening hook, title and caption of a Short, Reel, TikTok or post. Runs the copy concept stage first (job card, a fact sheet of 15 to 30 facts, same-category pages measured, concept lines that rest on facts, many options with the first ones dropped), then shapes each line by product type and checks the page for clustered AI tells. Use when the user says "write the hero", "write the copy for this page", "the headings sound like AI", "describe the menu items", "what should the button say", "words for this poster", "write me a hook", "how do I open this video" or "nobody watches past 3 seconds". Not for building a personal voice profile (bequite-writing-dna) or choosing the Arabic register and RTL layout (bequite-localization-rtl).
last_verified: 2026-12-12
sources:
  - https://about.instagram.com/blog/announcements/instagram-ranking-explained  # Reels: most important predictions are reshare, watch all the way through, like, visit the audio page (May 31, 2023; read 2026-11-21)
  - https://newsroom.tiktok.com/en-us/how-tiktok-recommends-videos-for-you/  # finishing a longer video is a strong signal; follower count and past hits are not direct factors (read 2026-11-21)
  - https://support.google.com/youtube/answer/16089387  # satisfaction surveys "not just watch time"; Shorts feed personalised (read 2026-11-21)
  - https://metricool.com/short-video-report-2026  # 6,177,375 videos, 375,462 accounts: Reels lead in shares at every account size (read 2026-11-21)
  - https://simonwillison.net/2024/Sep/15/how-to-succeed-in-mrbeast-production/  # MrBeast production doc: the first minute must prove the thumbnail's promise (read 2026-11-21)
  - https://github.com/Jakeschincariol/youtube-agent-skill/blob/main/skills/yt-script/hooks.json  # 21 hook formulas; its scorer "barely" separates a creator's hits from misses (MIT, read 2026-11-21)
  - https://www.apple.com/macbook-air/  # live page captured 2026-12-12: a play on the product's name as the hero, the fact in the subhead, mostly label headings
  - https://www.granola.ai/  # software hero as what it is + for whom, 7 words, no full stop (captured 2026-12-12)
  - https://www.sweetgreen.com/  # ingredient-list item format and label headings (captured 2026-12-12)
  - https://saltandstraw.com/flavors  # origin-first item descriptions of 19 to 26 words (read 2026-12-12)
  - https://stripe.com/au/atlas/guides/landing-page-copy  # pain first, customer words, "even if" objections, "so what" and "prove it" (read 2026-12-12)
  - https://www.julian.com/guide/startup/landing-pages  # the header says what you sell, built from the bad alternative (read 2026-12-12)
  - https://marketingexamples.com/landing-page/rewrites  # cut, be concrete, sell the outcome; the swap test (read 2026-12-12)
  - https://www.verygoodcopy.com/microinterviews-1/copywriter-dave-harland  # gather every fact in one document before writing (2024 interview; read 2026-12-12)
  - https://www.pangram.com/signs-of-ai-writing  # per 10,000 words, AI vs human: not-X-but-Y 3 vs 1, rule of three 19 vs 5 (read 2026-12-12)
  - https://www.motherjones.com/media/2014/09/taco-bell-menu-jurafsky-language-food/  # Jurafsky: cheap menus use vague praise, expensive ones name origins (2014, fundamental; read 2026-12-12)
  - references/hook-patterns.md  # 11 real Arabic AI Short openings measured 2026-11-21
---

# bequite-hooks-and-copy

Two jobs with two different shapes. A **social hook** is the first spoken or read sentence of a short video or post: in the niche measured for this skill, winning Shorts start speaking at 0.0 s with one 13 to 15 word sentence. A **page hero** is a different object: on 41 live professional pages (captured 2026-12-12) the headline median is 4 words, and food heroes lead with the offer, not a claim. Never use the hook rules for a hero.

`bequite-human-taste` runs the loop (stages 0 to 8, the ladder, the judge). This skill fills each stage with what belongs to copy. In the 2026-12 study, copy written from rules alone came out "correct but generic"; the concept stage (facts, references, a concept line) is what moved it.

## When to use

- Any words a visitor reads on a page or a piece: hero, subhead, section headings, item and menu lines, buttons, words on a poster, post or pack.
- The opening, title and caption of short social content, and the beat sheet of a script (`/bq-content script`).
- When the owner says the copy is generic, sounds like AI, or fits any brand.

Not for: a voice profile from samples (`bequite-writing-dna`), the Arabic register and its devices (`bequite-localization-rtl`), the video's form (`bequite-format-dna`), topics (`bequite-trend-radar`), the layout the words sit in (`bequite-frontend-design-system`, `bequite-graphic-design`).

## Route by job

Shapes are what measured professional pages did (2026-12-12), observations to compare against, not targets.

| Job | What professionals do (measured) | Open | Cards to start from |
|---|---|---|---|
| Social hook, title, caption | one sentence from 0.0 s, a concrete noun (person, number, place), a promise the video keeps | `references/hook-patterns.md`, `references/copy-frameworks.md` | the niche's own outliers |
| Page hero | by product type: devices play on the name with the fact in the subhead; software says what it is and for whom; food names the offer, the season or the task | `references/copy-by-product-type.md` section 1 | router in `references/mindsets.md` |
| Section headings | mostly labels; turn lines a minority, each built on this product's own noun or number | `references/copy-by-product-type.md` section 2 | C1, C10 |
| Item or menu descriptions | one format per brand: contents list, origin first, texture first, or tasting notes | `references/copy-by-product-type.md` section 3 | C11, C6, C12 |
| Buttons | a verb and its object, 1 to 4 words, the visitor's next step | `references/copy-by-product-type.md` section 4 | C10 |
| Words on an image | image-led (one small line) or offer-led (big key line, small fact line, number, date) | `references/copy-by-product-type.md` section 5 | C6, C1 |

## Procedure: page and piece copy

Each step names the engine stage and the file to open.

**Light path for words on a piece another craft is running** (a poster, a hero image, a social graphic): no second reference hunt. The gates belong to that craft's work. Stage 1 uses that craft's kept references and the brief's fact sheet; stage 2 writes the concept line inside the chosen direction; then steps 6 and 7 below. The full page-copy hunt in step 3 is for pages.

1. **Stage 0, job card.** In `brief.md`: product type and market, the visitor's one job on the page, awareness level (known category or new), price tier, languages. The Arabic register is chosen with `bequite-localization-rtl`. Set the four creative gates to pending. Open `references/page-copy-method.md` section 1.
2. **Stage 0, fact sheet.** Collect 15 to 30 facts (names, numbers, places, prices, ingredients, origins, processes, people, what is new) with the strongest at the top. No line may be more specific than the sheet. Ask the owner for every gap; never invent. In a dry run, write `[OWNER]` placeholders and stop at the concept lines.
3. **Stage 1, references.** Follow `references/page-copy-method.md` section 2: 8 to 12 same-category pages from the leaders' own pages (item pages first), keep 5; 10 to 20 customer phrases counted apart from press; the season flag. Measure with section 3 and `references/checks.md`. Write `references.md` and tick `REFERENCES_STUDIED`.
4. **Stage 2, concept lines.** Pick one or two cards with the router in `references/mindsets.md`. Write the concept lines in neither language, each resting on a named fact from the sheet, as many as are truly different. Test each against the swap test (`references/failure-modes.md` section 3). The owner picks; tick `DIRECTION_SELECTED`.
5. **Stage 3, system.** Write the constants before any line: the chosen concept line, the voice (two or three voices tried on the same hero, one chosen on purpose), one item format for the brand, the button verbs, the register per medium. They go in `.bequite/writing/WRITING_DNA.md`.
6. **Stage 4, lines.** For the hero and every turn line, write at least five options and drop the first two. Shape them with `references/copy-by-product-type.md`. Write each language from the concept, never one from the other.
7. **Stage 5, look.** Put the words on the real page or piece at desktop and phone width. Run `references/checks.md` and the tell sweep in `references/failure-modes.md`, counted per page. Arabic gets the back-translation and a native read-aloud.
8. **Stage 6, judge.** Hand the `bq-judge` subagent the page, the five references, `references/failure-modes.md`, `references/checks.md` and `references/ladder.md`; add a side-by-side table (ours beside the references, line by line) and a blind pick (`bequite-writing-dna/references/blind-pick.md`). Tick `JUDGE_DONE`.
9. **Stages 7 and 8.** The owner's verdict ticks `HUMAN_TEST_PASSED`; a "no" becomes a rule through `/bq-pack taste review`, with the job type it holds for.

## Procedure: social hook, title, caption

1. Load the niche's format sheet (`bequite-format-dna`) and 7 to 12 real openings from recent outliers. No hook without references.
2. Pick the pattern from `references/hook-patterns.md` that is proven in this niche; check the platforms' own statements there.
3. Write five hooks in the niche's dialect, each one sentence with a concrete noun. No bare superlative, no greeting, no "label:" opener.
4. Cut any hook whose promise the video cannot keep.
5. Tell sweep with `bequite-writing-dna/references/tells-ar.md` or `tells-en.md`; blind pick with `bequite-writing-dna/references/blind-pick.md`.
6. Build the copy around the hook with `references/copy-frameworks.md`; the owner's verdict; corrections become rules.

## Decision index

| The decision | Open |
|---|---|
| what goes on the job card and the fact sheet | `references/page-copy-method.md` section 1 |
| where to look for references, and what failed | `references/page-copy-method.md` sections 2 and 5 |
| which way of thinking fits this job | `references/mindsets.md`, the router |
| what this product type's hero says, in what order | `references/copy-by-product-type.md` section 1 |
| label or turn line for a heading | `references/copy-by-product-type.md` section 2, `references/checks.md` section 2 |
| how to describe one item | `references/copy-by-product-type.md` section 3 |
| does the page read machine-made | `references/failure-modes.md`, counted as a cluster |
| is this number a target | no: `references/checks.md`, the note at its top |
| which level is this | `references/ladder.md` |
| the hook for a short video | `references/hook-patterns.md` |

## Worked example (2026-12-12, an ordering page for a small food shop)

The page's earlier words came from a web rule that copied one brand's headline form ("short headlines with a turn, ending in a full stop"). The owner called them AI slop. A fresh writer with only a brief (the baseline) kept most of them. The study then ran the concept stage (fact sheet, same-category pages measured, cards C6 and C11, concept lines). Same counter on all three:

| Headings, English and Arabic | Before | Baseline | After | 35 professional English pages |
|---|---|---|---|---|
| end with a full stop | 100% | 100% | 7% | short full-stop lines 18% |
| most common shape | short full-stop line, 80% | short full-stop line, 69% | label, 68% | label 28%, sentence 23%, caps label 19% |
| kinds of tell flag | 6 (12 of 20 headings) | 6 (13 of 26) | none | fragment pairs 5.4%, others 0.3 to 2.4% |

Hero, before: "Whole fruit, cut to order." (a quality claim, a participle tail). Baseline: "Order ahead. Pick up. No queue." (three fragments). After: "Order on your way. Your cup will be waiting." (the visitor's task; 10 of 14 measured food heroes lead with the offer or task). Headings became labels with one turn line built on a fact only that shop had. Items say what is in them and how a drink differs from its neighbour (a flat white against a latte), because the owner reported that visitors know drink names, not drinks. Missing recipes stayed `[OWNER]`. The owner's verdict was pending when this was written; the open risk is that plain labels read as "no design", and the stated fix is one more turn line on a real fact, never a slogan.

## Quality gate

- `brief.md` holds the job card and a fact sheet; every number, name and origin in the copy appears in the sheet.
- `references.md` holds five kept pages with their hero coded (structure, specificity 0 to 3, what the subhead adds) and heading shares counted.
- `directions.md` holds concept lines written in neither language, each naming its fact and its card.
- The hero block (headline and subhead) carries at least one number, name, place, process or the product's own noun.
- Turn lines are under about half the headings, and each passes the swap test; no heading shape is over half the page without a written reason.
- Each Arabic line has its back-translation and a native read-aloud in `evidence.md`.
- The report states the level from `references/ladder.md`, never "premium" or "sounds human".

## Boundaries

- No invented facts, prices, origins, reviews or numbers; a gap is asked for or marked `[OWNER]`.
- No bait a page or video does not pay off; no claims a platform or a law forbids.
- Learn a manner from references; never copy another brand's or creator's line. Quotes in shared files stay under 15 words.
- Collected pages and customer phrases stay in the work folder and are never committed.
- Only the owner confirms level 4.

## References (load on demand)

- `references/page-copy-method.md`: the concept stage, the search map, what to measure, what failed.
- `references/mindsets.md`: thirteen English cards, live voices with their AI imitations, the router; pointers to the Arabic cards.
- `references/copy-by-product-type.md`: heroes, headings, items, buttons and words on images per product type.
- `references/failure-modes.md`: page-level and line-level tells with measured shares, the cluster rule, what not to over-correct.
- `references/checks.md`: measured ranges with sample, date and tag.
- `references/ladder.md`: levels 1 to 4 for copy.
- `references/hook-patterns.md`: measured hook patterns, the platforms' statements, the hook worked example.
- `references/copy-frameworks.md`: beat orders for short videos and posts, captions and titles.
