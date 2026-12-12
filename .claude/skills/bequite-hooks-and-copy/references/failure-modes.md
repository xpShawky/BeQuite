# Failure modes: what machine-made copy does, and the decision that prevents it (2026-12-12)

**The main finding first: no single form is a tell on its own.** Apple writes fragments, a not-X-but-Y and "seamlessly"; Linear writes a rule of three; Raycast writes "not detours" (live pages, 2026-12-12). Machine-made copy is a **cluster**: the same shape on every heading, no fact inside it, and lines that would fit any brand. Wikipedia's "Signs of AI writing", Pangram and Kobak's study all say a single sighting proves little. So count across the page and judge the cluster.

Sources: the study's capture of 46 live pages (2026-12-12); a sourced list of 26 tells built from Wikipedia, Pangram, Momentic, Utsubo, Evil Martians, Marketing Examples and two 2026 arXiv papers (read 2026-12-12); the juice-shop exam in `SKILL.md`. Post-level tells for social writing stay in `bequite-writing-dna/references/tells-en.md` and `tells-ar.md`.

## 1. Page-level tells (the strongest)

| Tell | What a model does | What professionals do | Measured | The decision that prevents it |
|---|---|---|---|---|
| **One shape everywhere** | every heading a 2 to 5 word line ending in a full stop | mostly labels; turn lines on a minority, each built on a fact | the exam's before page: 80% of headings; professional pages: median 12.5% turn lines (38 pages), juice 7%, restaurant 0% | decide label or turn line per heading from the fact sheet, before writing |
| **Fails the swap test** | lines that fit any brand in the category ("Juice is just the start.", "Four branches. One number.") | a name, number, place or process only this brand has | practitioners: Shleyner, Harry Dry | concept lines must each name a fact from the sheet |
| **No fact in the hero block** | a quality claim with no number, name or process | the number sits in the subhead | device heroes average specificity 2 of 3; all 41 heroes 1.54 | the fact sheet exists before the hero |
| **The subhead restates the hero** | a second slogan | the subhead is literal: the fact, what it is, or the objection removed | the subhead adds a fact or says what it is on 18 of 41 pages | write the subhead's job (fact, what, objection) before its words |
| **Quality claim where the visitor wants a task** | a food hero that praises the fruit | the offer, the season or the task | 10 of 14 food heroes | the visitor's one job is on the job card |
| **The previous page's slogans kept** | a model asked to improve a page keeps most of its lines and adds three fragments | starts from facts and a concept | the exam baseline kept most of the before's headings | write from the concept, not from the old copy |

## 2. Line-level tells (count them; one alone is not a fail)

| # | Tell | Machine example | Professional instead | Measured rate | Source |
|---|---|---|---|---|---|
| 1 | Fragment pair "X. Y." | "Twenty juices. Start with three." | one sentence, or a fragment that carries a fact ("Bigger vapor chamber. Let the heat drop.") | professional headings 5.4% (phones 12%); the exam's before 20%, baseline 27% | Momentic; page capture |
| 2 | Participle tail "X, Y'd." | "Gelato, drowned in espresso." | the dish and what happens to it ("A scoop of gelato with a hot shot of espresso poured over it.") | professional 1.2%; the before 10% | Wikipedia; page capture |
| 3 | Mirrored pair | "Real cups, real fruit." | the named items | professional 0.6%; the before 15% | page capture |
| 4 | Staged turn | "And now, coffee." | a label ("Coffee") with the range below | professional 0.3% | page capture |
| 5 | Not X but Y | "More than a browser. A better workday." | say Y with its fact; allowed once on a page full of numbers | professional 0.3% of headings; AI 3 vs human 1 per 10,000 words; two 2026 papers link it to preference training | Pangram; arXiv 2610.10092, 2610.22249 |
| 6 | Rule of three | "Faster, smarter, and more secure." | count the real items; a literal triad of verbs is fine | AI 19 vs human 5 per 10,000 words | Pangram |
| 7 | Virtue words | seamless, elevate, effortless, unlock, crafted, curated, journey | a number, a named capability, a before and after | professional headings 2.4% | Utsubo, Evil Martians, Harry Dry |
| 8 | Praise adjectives on menus | delicious, tasty, fresh, real | the origin, the process, the texture | expensive menus name origins about 15x more (Jurafsky 2014) | Jurafsky |
| 9 | Fake punchline or moral | "Juice is just the start." | end on the fact, the offer or the next step | not measured as a named tell (UNVERIFIED) | Momentic |
| 10 | Stock openers | "Welcome to", "Imagine", "Whether you're", "In today's fast-paced world" | open on the fact or the reader's task | professional headings 0.3% | Utsubo, Pangram |
| 11 | Intensifiers and hedges | just, really, truly, quietly, potentially | state it | professional 0.9% | Momentic, Utsubo |
| 12 | Dash density | an aside in dashes in every block | commas and full stops | AI 17 vs human 2 per 10,000 words; depends on the model | Pangram, Wikipedia |
| 13 | Synonym cycling | juice, drink, blend, elixir for one product | repeat the plain noun | not measured | Wikipedia |
| 14 | Copula avoidance | "serves as", "boasts", "features" | "is", "has" | not measured | Wikipedia, Pangram |

Arabic line tells (English sentence shapes poured into Arabic, calques, half-way dialect, the stock translated verbs, translated images) are in `bequite-writing-dna/references/tells-ar.md`; the register itself is chosen with `bequite-localization-rtl`.

## 3. The tests every line passes

1. **Swap test** (Shleyner; Harry Dry): put a competitor's name in it. If it still works, it is generic. Run it on the hero, every turn line and every item line.
2. **Specificity 0 to 3:** does it carry a number, a name, a place, a process, or the product's own noun? The hero block (headline and subhead together) carries at least one.
3. **So what, and prove it** (Stripe Atlas): what does the reader get, and where on the page is the proof?
4. **Shape count across the page:** turn lines under about half the headings, every one passing the swap test; no single shape over half without a written reason.
5. **Read aloud** in the market's language; Arabic also gets the back-translation (`bequite-localization-rtl`).

## 4. The cluster rule

Count tells per page, not per line. One fragment pair on a page of labels is a style. Three kinds of flag on most headings, no fact in the hero block, and a swap-test failure together are level 1 (`ladder.md`). The exam's before page had 6 kinds of flag on 12 of 20 headings; professional pages average well under one flag per heading.

## 5. Do not over-correct

The evidence does not support these bans. A writer who applies them produces flat, defensive copy, a new tell of its own.

- **Short fragment headlines are not banned.** Apple uses them on about half of its phone headings, each carrying a feature or a pun on the name. The line is the fact inside the fragment and the share across the page.
- **A rule of three is fine when the three are real and literal** (Linear's "plan, build, and review").
- **One not-X-but-Y on a page full of numbers is fine** (Apple keeps one).
- **Formal Arabic is not a tell in itself:** it is right for pan-Arab pages, trust and legal lines (`bequite-writing-dna/references/tells-ar.md`).
- **Single dashes, perfect grammar and transition words** are poor indicators alone (Wikipedia, "ineffective indicators").
- **Labels on every heading are not the cure.** They remove the turn-line tell and can leave a page with no voice. Keep the voice in the hero, one or two turn lines on real facts, the items and the service lines.
- **A tell list is the last net.** The decision column in section 1 is the fix; a word ban only moves a model to the next common word.

## 6. Hero specificity, measured

Specificity 0 to 3 across 41 coded heroes (2026-12-12): score 2 on 16, score 1 on 16, score 3 on 5, score 0 on 4; mean 1.54. Devices mean 2.0 (the fact moved to the subhead), software 1.4, food 1.5, Arabic 1.25. The only same-city specialty coffee page found in the test run scored 0 ("crafted to perfection"). A hero block at 0 is a fail; at 1 it needs the fact in the subhead.
