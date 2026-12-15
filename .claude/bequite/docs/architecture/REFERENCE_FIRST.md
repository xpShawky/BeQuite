# Reference-first doctrine: the creative loop, the ladder and the human test

Status: version 2, approved by the owner on 2026-12-12 (version 1: 2026-11-21). Skills that carry it: `bequite-human-taste` (the loop, the ladder, the judge), `bequite-writing-dna` (voice), `bequite-video-intel` (references on video), and each craft's own skill. Last verified 2026-12-12.

What changed in version 2: an idea and a choice of directions before anything is built; a level beside the checks; a judge that did not build the piece; tools chosen by what each is good at. Version 1 measured references and built in their grammar; the work came out correct and the owner called it "no design".

## 1. The rule

BeQuite does not invent a look, a voice or a motion from its own defaults. Every creative output (writing, a page, a film, a post, a poster, an image) starts from human work that was studied and measured, carries one idea the owner chose, and is compared with that work by a judge that did not build it before it is delivered.

Four gates, in every work folder whose output a person will look at, read or watch. They are set to pending when the work starts; they are not left as n/a.

- `REFERENCES_STUDIED`: current references were collected for this job from named sources and measured; five are kept in `references.md`.
- `DIRECTION_SELECTED`: the directions that are truly different and good (as many as there honestly are) were written in `directions.md` and the owner picked.
- `JUDGE_DONE`: `verdict.md` holds the judge's line-up, ranking, checks and proposed level for the delivered version.
- `HUMAN_TEST_PASSED`: the owner's verdict is recorded in `evidence.md`.

No creative command produces a final output while the first two are open. If the owner supplies the references, the agent studies those; if not, it finds them (section 3) and shows them with the directions.

## 2. The loop

The procedure, with the file each stage writes, is in `.claude/skills/bequite-human-taste/SKILL.md`. In short:

| Stage | What | Stops for the owner |
|---|---|---|
| 0 Route | craft, job card, loop size (quick, standard, flagship), gates set to pending | no |
| 1 Research the job | current references by job type, juried work first; keep five; measure, never describe | no |
| 2 Directions | the real options (often two to five), each an idea with a named style, a mindset card, two references, a route | yes: the owner picks |
| 3 System | the chosen direction as constants (numbers, the fact sheet, the register) | no |
| 4 Build by route | each part by the tool that is good at it; a raw board or first frame early | no |
| 5 Look | rendered, real size, phone width, in use; checks; tell sweep | no |
| 6 Judge | a fresh context compares the piece with the five references | no |
| 7 Owner | side-by-side board; the owner's verdict is final and logged | yes |
| 8 Learn | each correction becomes a rule with its example (`/bq-pack taste`); the judge is calibrated against the owner | no |

"Measure, never describe" means numbers and facts: font family and sizes, column grid, palette as hex, cut rate, hook length in seconds, sentence lengths, punctuation habits. "Clean and modern" is not a measurement. Deviations from the references are allowed when they are chosen and written down before the judge sees the piece.

## 3. Where to look and what to measure (the reference orchestra)

Pick references by the job, not only by the medium: the same product type, the same market and language, the same kind of action. Work from the last two years is the bar; older work teaches fundamentals and is never the bar. Juried work comes first (the award and jury lists each craft's method names), then the leaders of the category, then galleries. Collect 12 to 25, keep five, and write why each was kept. These are the defaults; a craft's own method sets the counts for its job families (`bequite-human-taste`, loop size).

All sites below answered on 2026-11-21 (several refuse scripts and need the browser).

| Domain | Where to look | How to capture | What to measure |
|---|---|---|---|
| Web pages | awwwards.com, godly.website, land-book.com, siteinspire.com, lapa.ninja, minimal.gallery, httpster.net, framer.com/gallery | Open the live site in the browser; full-page screenshots at desktop and phone width | Section order, grid, type scale, font families, palette, spacing rhythm, image treatment |
| Web motion (scroll, 3D, live backgrounds) | tympanus.net/codrops, awwwards "sites of the day", the live reference site itself | Inspect the page: loaded scripts, canvas/WebGL, CSS; record a scroll pass | Which technique makes the effect (GSAP ScrollTrigger, Lenis, Three.js, video, CSS scroll timeline), durations, easing, what happens on a phone |
| Components and product UI | 21st.dev, mobbin.com, refero.design, figma.com/community | Screenshots of the flow; component source where it is open | States, density, radii, shadows, empty and error states |
| Mood and art direction | the tier 1 sources in `.claude/skills/bequite-human-taste/references/sources.md` (juried winners, named studios' own pages, editorial features that name the maker); feeds such as Pinterest, Savee, Are.na, Behance and Dribbble are pointers only and each find is traced to its maker | Board of 5 to 10 images, each with its maker, year and origin page | Ground, light, texture, depth, palette, composition |
| Type | fontsinuse.com, typewolf.com | Screenshots | Pairings, sizes, tracking, where each family is used |
| Films, ads, title design | `.claude/skills/bequite-motion-director/references/film-index.md` (69 studied films; full studies in the BeQuite repo's motion library), vimeo.com/channels/staffpicks, motionographer.com, stashmedia.tv, artofthetitle.com | The video ladder (`bequite-video-intel`) | Cut rate, sync to the beat, type size and placement, camera moves, palette, sound arc |
| Kinetic type | A reference the owner or the agent picks | Frames at 6 fps for the showcase part | Word-by-word timing, how words push, camera travel, blur, zoom range |
| Short video in a niche | TikTok Creative Center (by region), YouTube, the niche's top accounts | Ladder L0 to L3 | First 3 seconds, cut rate, captions, structure, length, sound |
| A voice (page, account, the owner) | The real page in the owner's browser | 30 to 50 posts copied as text with date and reactions; private, never shipped | Section 4 |

## 4. Learning a voice (writing DNA from a real page)

Measured on the collected posts:

- Length: words per post and per sentence, and how much they vary.
- Punctuation: which marks are used, which are never used, spaces and line breaks.
- Language: dialect or formal, mixing, particles and fillers, spelling habits, elongations, typos that are part of the voice.
- Openers and closers: how posts start and end.
- Devices: questions, teasing, exaggeration, running jokes, how the page pokes rival fans.
- Emoji and hashtags: how many, where.
- What performs: the ten posts with the most reactions, and what they share.
- Never-list: things the page never does.

Output: `WRITING_DNA.md` with rules, ten real posts as exemplars, the never-list and the measured numbers.

Boundary: the agent learns how a kind of page writes and writes new posts in that manner. It does not copy posts, pose as that page or person, or promise to beat AI detectors. For the owner's own voice there is no limit beyond the owner's approval.

## 5. The human test

1. **Look (the builder).** The output rendered next to three references at the same size, at real size and at phone width. List five differences. Each one must be a choice, not a default; fix the defaults.
2. **Tell sweep.** Run the list for the medium (section 7) and the craft's failure modes. A cluster decides; a single hit is fixed or justified in one line.
3. **Judge (not the builder).** A fresh context gets the piece unlabeled among the five references: which is machine-made and why, a ranking, the checks, whether the idea is visible, a proposed level and one repair target. Protocol: `.claude/skills/bequite-human-taste/references/judge-protocol.md`.
4. **Blind pick (writing).** Three generated posts mixed with seven real ones. A fresh subagent on a cheap model, with no context, picks the generated ones and says why. Pass: it finds one or none. Its reasons become fixes.
5. **Phone check (design, video).** Looked at on a phone-width screen, at arm's length, for five seconds: what is remembered?
6. **The owner's eye.** The owner's verdict is final and is logged. Corrections go to the DNA.

## 6. The ladder

Two marks, never merged. **Checks** are pass or fail and measurable. **Level** is judged by comparison: 1 machine-made, 2 correct, 3 professional, 4 premium. Correct-but-generic is level 2 and is not delivered as finished work. The delivery bar is level 3; only the owner confirms level 4, and the agent never calls its own work premium. A check may be broken on purpose when the break is declared before the judge sees the piece, serves the idea, and a named reference does the same. Full text: `.claude/skills/bequite-human-taste/references/ladder.md`.

## 7. Tell lists (a starting set; each craft's failure modes extend it)

**Writing, English:** inflated importance ("stands as a testament"); groups of three; "not just X but Y"; a dash every other sentence; vague sources ("experts say"); a closing line that sums up the moral; promotional adjectives; even sentence lengths; everything in bullets; emoji as headings. Word lists drift with each model generation (mid-2026 models write short sentences in an 8-20 word band); structure outlasts vocabulary. Full list and the "ineffective indicators" not to chase: `bequite-writing-dna/references/tells-en.md`.

**Writing, Arabic** (tested 2026-11-21 on 47 human posts vs 12 default-model posts; numbers in `bequite-writing-dna/references/tells-ar.md`): a comma after every clause and a full stop after every sentence (about 2x the human rate); one unbroken paragraph where the genre breaks lines; even post lengths; a closing moral or a call on most posts; "label:" openers; no emoji, ellipsis or exclamation where the genre uses them; inline أولاً / ثانياً / ثالثاً; a dialect that does not match the page; perfect spelling where the page has habits; translated English idioms. Dropped after testing: "no particles" (same rate as humans) and formal Arabic in itself (the default model wrote Egyptian colloquial unprompted).

**Design (web pages):** purple-to-blue gradients and gradient backgrounds; gradient headline text; section labels "01 / 02 / 03" above every section; a thin body font with every heading in bold, the same two weights everywhere; glass cards everywhere; centred hero, three feature cards, testimonial grid; emoji as icons; one radius and one shadow for everything; perfect symmetry; vague copy. The first four were named by the owner as the ones that give away ChatGPT and Claude pages. Scope: the numbered-section tell is about web pages. In video, numbered chapter cards are a human device: the top Arabic Claude course of October 2026 (225K views) uses "05" / "11" cards over each chapter title.

**Presentations and documents:** note boxes under paragraphs with a coloured left border (orange, yellow) and a "Pro tip" or "Key takeaway" label; a title plus three bullets on every slide; every slide in the same layout; emoji bullets; a summary slide that repeats the deck. Named by the owner.

**Motion:** the same ease on everything; fade-and-scale for every entrance; cuts that ignore the beat; letter-by-letter typing with no reason; glow on everything; a whoosh on every move; a camera that drifts with no motive; zooming in too far.

**Images:** plastic skin, garbled text, mirrored faces, the generated sheen, a glossy product render floating on a gradient stage, an image prompt that described a scene and never named the artefact. Generation is a route chosen by strength (section 8); what must be exact is never generated.

A tell is fixed best by a decision made before the work (the job, the idea, the style, the route). These lists are the last net, and a cluster of hits weighs more than any single one.

## 8. The options board and the route (what "orchestra" means for any task)

Before a plan is approved, the plan lists every route this machine offers for the job and picks one with a reason. The routes come from `.bequite/state/CAPABILITIES.md`, which `/bequite init` builds and `/bequite doctor` refreshes:

- detected: programs on the machine (After Effects, Premiere, Photoshop, Blender, DaVinci Resolve, ffmpeg, yt-dlp, Whisper, Node, Python), connected MCP servers, browsers;
- asked once: which paid tools and accounts the user has, and which browser and profile the agent may use for research (the agent asks, it does not assume; credentials are never stored);
- suggested: when a paid tool would clearly help, the agent names it, the price and what it would replace, and the user decides.

Example for "an image for the hero section": a real photo from a free library; a screenshot of the real product; a drawing in code; a Blender render; image generation through an account the user already has. The plan shows the five and recommends one by what each is good at: generation for the plate when light, texture and merging are the hard part; a real photo when the product itself is the proof; code or a design program for everything that must be exact. No route is the first choice or the last resort in general. Table and the generation order: `.claude/skills/bequite-human-taste/references/route-by-strength.md`.

## Sources

- Wikipedia, "Signs of AI writing": https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing (coverage: https://techcrunch.com/2025/11/20/the-best-guide-to-spotting-ai-writing-comes-from-wikipedia/)
- blader/humanizer skill (built on that guide; warns that removing patterns is half the job, voice is the other half): https://github.com/blader/humanizer
- Reference sites: reachability checked by request on 2026-11-21.
- Owner's corrections during work 0001 (film v9 to v14): flat drawings rejected, type must follow the light's angle, whole words instead of typing, less zoom.
- A live test of 48 generated hero sections against human-made ones in a real feed (the brief decided more than the model; most models converged on one layout when the brief left it open): https://21st.dev/blog/model-design-benchmark (read 2026-12-12)
- One prioritised repair target per round, with earlier ones kept as history: https://arxiv.org/abs/2608.24138 (abstract read 2026-12-12)
- A human study that hides the real edit among unmarked renders; judges dependable for ranking more than for single items: https://arxiv.org/abs/2612.14340 (excerpt read 2026-12-12)
- Owner's verdicts in the 2026-12 taste study: rules alone gave "correct but no design"; two hand-picked letter colours clashed where one shared source did not; generated plates read as pictures because the prompts never named the artefact.
