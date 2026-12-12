# Page copy method: the concept stage and the search map (2026-12-12)

Run this before writing a single line for a real page or piece. It fills stages 0 to 2 of the `bequite-human-taste` loop for copy. Time: 45 to 60 minutes for a page; about 20 minutes for one post or poster. Rules alone give "correct but generic" copy; this stage gives the facts and the references the rules cannot.

Every professional source the study read that explains its thinking starts in the same order: facts, position and voice, the reader's place, many options with the first ones dropped, then cutting and testing (Dave Harland 2024; Innocent's Dan Germain; April Dunford; Nick Parker 2026; Julian Shapiro; Stripe Atlas; Harry Dry; Eddie Shleyner 2024). The two Arabic professionals found add: choose the market and its dialect first, and start the thinking in Arabic (see `bequite-localization-rtl`).

## 1. Job card and fact sheet (10 minutes, before any search)

Write these in `brief.md`. If a fact is missing, ask the owner; never invent it.

| Field | What to write | Why it matters |
|---|---|---|
| Product type and market | "specialty coffee shop, one branch, opening soon" | the hero shape follows the type (`copy-by-product-type.md`) |
| The visitor's one job | buy, order ahead, book, find a branch, understand a new category | food heroes name the task; device heroes name the product |
| Awareness level (Schwartz, fundamental) | known category, half-known, or new | known: the hero names the offer or the product; new: what it is and for whom |
| Price tier | everyday, mid, premium | it sets the vocabulary: expensive menus name origins, cheap ones use vague praise (Jurafsky 2014) |
| Languages and register | English, Arabic or both; which Arabic per medium | chosen with `bequite-localization-rtl` |

**The fact sheet: 15 to 30 facts.** Names, numbers, places, prices and sizes, ingredients, origins, processes, people and one true fact about them, dates, what is new this month, the rules visitors complain about (seating, laptops, takeaway). Move the strongest to the top (Harland). **The copy can never be more specific than this sheet.** A model with no facts writes about "whole fruit" and "real cups"; the generic line comes from a missing fact, not from bad style.

For a dry run with no client, write `[OWNER]` placeholders, run the search, and stop at the concept lines. The test run in the study did exactly this with 20 placeholder facts and 0 filled.

## 2. The search map (25 to 35 minutes)

Run every query in each language the job needs. Keep links with their dates. Pages dated before 2025 teach principles only.

| # | Source | What it gives | How many | How (tested 2026-12-12) |
|---|---|---|---|---|
| 1 | Same-category leaders' own pages, worldwide | how this category talks now: item copy first, then headings, then the hero | 8 to 12, keep 5 | find names with a search ("best `<category>` brand websites 2026"), then fetch each leader's home, About, menu and 2 or 3 item pages directly |
| 2 | Same category, same market, in Arabic | the market's register and its words for the product | 10 to 15 profiles | see the Arabic note below |
| 3 | Juried writing, current | what juries reward in words this year | 3 to 5 | open the winners' own entries (D&AD Writing, Dubai Lynx, Cannes Lions, One Show); searches gave only counts |
| 4 | People who explain how they think | the concept-to-line process | 1 or 2 cards | `mindsets.md` router first |
| 5 | The category leader's public voice guide | voice rules of a brand that does it well | 0 or 1 | search "`<brand>` tone of voice guidelines" |
| 6 | Item and menu copy | how one item is described in this category | 10 to 20 items | the leaders' menu and product pages |
| 7 | The customers' own words | their words for the product, their complaints and wishes | 10 to 20 phrases | review mirrors that open (Wanderlog, Trip.com, TripAdvisor); count real customers apart from reviewers and press |
| 8 | Tell lists | what to avoid | - | `failure-modes.md`; Arabic tells in `bequite-writing-dna/references/tells-ar.md` |

Seed pages that opened and read well in the test (2026-12-12): coffee: Onyx Coffee Lab, Mecca Coffee, Verve, The Coffee Collective; juice: Pressed, Kreation; food: Sweetgreen, Salt & Straw, Milk Bar, GAIL'S; devices: Apple product pages, Nothing; software: Linear, Stripe, Raycast, Granola, Framer. Treat the list as seeds, not as the set: follow better finds.

**Arabic note.** In Egypt the brand voice lives on Instagram, Facebook and delivery apps, not on websites. Website searches in Arabic returned Fusha press and supermarkets. The fix: a native reader or the owner copies 10 bios and 10 item lines from the market's brands by hand, or the agent reads them read-only in a browser the owner has opened; delivery-app item pages where they open. Without that step there is no evidence to choose between dialects.

**What to collect from the 5 kept pages:** every hero (headline, subhead, button), every section heading, 10 to 20 item descriptions, any words on images. Raw page copies go in the work folder's git-ignored `raw/`; quote under 15 words in any shared file.

## 3. What to measure (10 minutes)

Measure, then describe. A small script that pulls headings from the captured text is the cheapest route; a shipped counter is not built yet, so count by hand where needed.

- **Hero and subhead word counts.**
- **Heading shapes** per page: label ("Battery life"), caps label ("SEASONAL FAVOURITES"), sentence, short line ending in a full stop, fragment pair ("X. Y."), imperative, question. Report the share of the most common shape.
- **Turn-line share** per page: short full-stop lines plus fragment pairs, over all headings.
- **Tell flags** per heading (`failure-modes.md` section 2).
- **Specific share:** headings that carry a digit, a proper noun or the product's own noun.
- **Hand-code each kept hero:** structure (NAME, PUN, CLAIM, WHATWHO, BENEFIT, OFFER, QUESTION, TASK, STORY); specificity 0 to 3 (number, name, place, process, own noun); the main word class (noun, verb, adjective); person (you or none); where the brand name sits (eyebrow, in line, none); what the subhead adds (FACT, OFFER, WHAT, HOW, objection, BENEFIT, NONE); what the line refuses to say.
- **Bilingual brands:** pair the English and Arabic lines and code each LITERAL, ADAPTED or REBUILT.

## 4. Rank references and write the concept lines

**Rank** by: same category, same market, captured live in 2025 or later, specificity of the item copy and the hero (mean 2 of 3 or more), and a voice you could name. Drop pages whose copy fails the swap test.

**Season flag.** From November to January, and in Ramadan, most heroes are seasonal campaigns. Log the season next to each hero, rank on the item, About and evergreen copy instead, and keep the seasonal hero only as evidence of how the brand does offers. If the hero is an image, code the subhead and the first section and log HERO-IMAGE.

**Verbatim check.** A fetch tool may return a summary, not the page. Re-check every quoted line on the live page before a writer relies on it; tag it `UNVERIFIED verbatim` until then.

**Output of the stage** (what the writer receives, one page): the job card, the fact sheet, the 5 kept references with their measured heroes and one take-away each, 10 to 20 customer phrases, the 1 or 2 chosen cards and why, the register per medium, and the concept lines.

**Concept lines** are written in neither language: what the line must make the reader know, feel or do, and the one fact it rests on. Write as many as are truly different. The test run produced three, each resting on a placeholder fact:

- each cup says where it came from, in one plain sentence (rests on origin, farm, process);
- a calm table where the coffee, not the rules, is what you think about (rests on seats, laptop and group rules; it answers the only complaint cluster found in customer reviews: space and rules, not taste);
- specialty coffee explained in one tasting note, then left alone (rests on the menu; the visitor half knows the category).

Writing starts only after this page exists.

## 5. What failed in the test run (2026-12-12), and the fix

A fresh agent ran this map on a sample job (a new specialty coffee shop in Cairo) with no client and no facts.

| What was run | Result | Fix now in the map |
|---|---|---|
| Every `site:` query (five sites) | the search tool ignored the filter and returned off-site junk | fetch the seed pages and the site's own search instead |
| Design-press and award searches | mostly work from before 2019 | open current winners' entries directly |
| Ranking kept pages on their heroes | in December every hero was a holiday campaign; no page reached mean specificity 2 | the season flag: rank on item and evergreen copy |
| Arabic same-market searches | Fusha press, supermarkets, foreign hotel menus; no Egyptian brand page in dialect | read the brands where they write: Instagram and delivery apps, by a native reader or read-only in the owner's browser |
| The only same-city brand page found | a generic claim ("crafted to perfection") with specificity 0 | kept as a low anchor: a new shop that names its origin and people beats it on the swap test |
| Customer words | 8 real customer phrases and 9 press phrases; 0 in Arabic | count customers apart from press; Google Maps and Reddit did not open, mirrors did |
| Fetched quotes | summaries, not raw text | the verbatim check above |

What worked: the leaders' own item pages. Onyx names the valley and the farmer; Mecca and Coffee Collective use tasting notes; Verve lists three flavours after the origin. The item copy was the highest-value material, the heroes the lowest.

**Formal-press bias for Arabic.** Arabic searches surface press and directories, which are written in Fusha. A writer who learns the register from them will put press Fusha on a consumer page that should speak the market's dialect. Treat press as evidence of facts and of customer complaints, never as evidence of the brand register.
