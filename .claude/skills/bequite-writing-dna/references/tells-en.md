# English tells (sources read 2026-11-21)

Structure outlasts vocabulary: word lists change with every model generation (Wikipedia, "Signs of AI writing"; Juzek & Ward, COLING 2025), while the structural habits below persist (blader/humanizer). Sweep structure first, words second.

## Structure (strongest first; one sighting is enough for 1-5)

1. "Not X but Y" contrasts that add weight, not information.
2. One-line closers and dramatic fragments that repeat the point.
3. Sayings that sound deep; a closing moral.
4. A staged run-up before the point ("Here's the thing:").
5. Arguing with no one ("Some might say...").
6. Forced groups of three.
7. Repeated sentence openings.
8. Dashes as the universal connector. If the samples use dashes, keep the samples' rate.
9. Stacked qualifiers ("could potentially perhaps").
10. Inflated significance ("stands as a testament", "pivotal", "plays a crucial role").
11. Vague sources ("experts say") and borrowed authority.
12. Bold as decoration; a heading over every short section; everything in bullets.
13. Chat residue ("Great question", "I hope this helps"), knowledge-limit disclaimers.
14. Even sentence lengths. Mid-2026 models write short sentences in a strict 8-20 word band with many full stops and commas (Wikipedia): uniform short is the new uniform long.

## Page-level checks (landing pages, product pages, menus; measured 2026-12-12)

The list above was built on posts and prose. On a page the same habits show up as a share across the headings, so a page is judged as a whole, not line by line. Sample: 46 live professional pages (35 English), 354 English headings, 41 heroes coded by hand, captured 2026-12-12. These are ranges, not targets; the full method is in `bequite-hooks-and-copy`.

| Check | What a machine page does | Professional range | How to run it |
|---|---|---|---|
| Shape share across headings | one shape on most headings (the generic exam page: 80% short lines ending in a full stop) | short full-stop lines 18% of headings; labels and caps labels 47% | sort the headings by shape and count; over half in one shape needs a reason |
| Turn-line share | turn lines (short full-stop lines plus "X. Y." pairs) on most headings | median 12.5% per page; phones up to 57%, each line carrying a feature | count per page; every turn line must pass the swap test |
| Swap test | lines that fit any brand in the category | a name, number, place or process only this brand has | put a competitor's name in the hero, each turn line and three item lines |
| Hero block specificity (0 to 3) | a quality claim with no number, name or process | mean 1.54 on 41 heroes; devices 2.0 | count number, name, place, process, own noun across the headline and subhead; 0 fails |
| Subhead job | a second slogan under the first | the fact, what it is, or the objection removed | name the subhead's job before writing it |

Tell 2 above ("one-line closers and dramatic fragments") is the main tell on landing pages, but on a page it is the share that marks it: one fragment on a page of labels is a style, the same fragment on 80% of headings is the machine. Line-level rates on professional headings: fragment pair 5.1%, virtue word 2.5%, participle tail ("Gelato, drowned in espresso.") 1.1%, mirrored pair ("Real cups, real fruit.") 0.6%, not-X-but-Y 0.3%.

Do not over-correct on a page either: short fragment headlines, a literal rule of three and one not-X-but-Y on a page full of numbers all appear on professional pages. Replacing every heading with a plain label removes the tell and can leave no voice.

## Vocabulary by period (Wikipedia, "High density of AI vocabulary words")

- 2023 to mid-2024: additionally, boasts, crucial, delve, intricate, interplay, landscape, meticulously, pivotal, tapestry, testament, underscore, vibrant.
- Mid-2024 to mid-2025: align with, bolstered, emphasizing, enhance, fostering, highlighting, showcasing.
- Mid-2025 to mid-2026: emphasizing, enhance, highlighting, showcasing.
- Mid-2026 on: challenge, clearer, dependable, echoed, foster, leverage, matters, multifaceted, practical, prioritize, quietly, steady, universally.

## Not tells on their own (Wikipedia, "Ineffective indicators")

Perfect grammar; mixed casual and formal registers; formal or "fancy" prose in general; transition words in isolation; unsourced text. Do not "fix" these into a different voice.

## Signs of human writing worth keeping (Wikipedia)

Plain is/has phrases ("there is a", "it has a"); plain verbs (wrote, used, tried, died) over stiff ones (authored, utilized, attempted, passed away); definite or superlative statements ("the only", "was the first"); ordinary qualifiers ("very", "perhaps", "tends to").
