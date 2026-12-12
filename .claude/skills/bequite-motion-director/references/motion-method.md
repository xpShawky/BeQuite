# Method: stage 1 for each kind of film

How to research a new film job before any keyframe. The engine's stage 1 (`bequite-human-taste`) says "collect, keep five, measure, rank". This file says, per job type, where to look, how many, what to measure with which kind of tool, how to rank and how long it takes. It feeds `references.md` (M1) and, through it, every field of `directions.md` (M2) and the Motion DNA (M3).

Why research first: in the 2026-11 work the motion knowledge in this skill (about 25,000 words) was "load on demand" and was not open when the film was made. In the 2026-12 study, a poster built from rules alone passed every check and the owner called it "no design at all". Research gives the idea and the numbers; the rules only keep the piece correct.

## 1. The job card (M0, before any reference)

| Field | Example |
|---|---|
| Job type (section 3) | product film; app promo with real UI; brand opener or ident; explainer; social cut; logo close; kinetic-type piece |
| Length and formats | 45 s 16:9 master plus a 9:16 recut |
| The approved reference, if the owner gave one | a link or file, with what the owner likes in it, in their words. It goes in `brief.md` and is studied first. |
| What must happen | understand one feature; feel calm; remember the name |
| Loop size | quick (one 6-10 s piece), standard (a film under a minute), flagship (a launch) |
| Ranking criteria, written before looking | same job type; juried or a known studio; made in 2025 or later; measurable; an idea visible in the first seconds; fits the brand's tone |

Ranking criteria are fixed before the search so the references do not set the bar after the fact.

## 2. Where to look (dated 2026-12-12; re-check a source that failed before)

| Source | Good for | Notes from the study |
|---|---|---|
| Motion Awards winner list (motionawards.com) | titles, broadcast packages, commercial spots, experimental work; jury-rated, dated | names and categories only; the films sit on studio pages or video sites |
| Cannes Lions Film Craft and D&AD animation pencils | what juries reward now: in 2025-2026 physical, in-camera and handmade motion | winner pages open; films often not reachable by script |
| Annecy commissioned-film awards, Red Dot film and animation | commissioned animation, software brand films | one software film (a creative-suite launch, 2026) is the only jury-rated software film in the notes |
| Motionographer features | current pieces with makers, weekly | captions and headlines often all that loads |
| Studio case pages (Tendril, Elastic, ManvsMachine, Buck, Antibody, Territory, Giant Ant, Ordinary Folk) | how a studio describes its own process | process words, rarely numbers |
| A working motion designer's yearly best-of (Ben Marriott's 26 pieces of 2026) | a strong taste filter with stated reasons | curated, states "no AI", so it is biased against generated work |
| A brand's own product-page films | the cleanest material to measure frame by frame | one hardware brand's films were downloadable and allowed by its robots file |
| `film-index.md` (69 studied films) and `techniques.md` | moves already studied, with timestamps | dated 2026-11; check that a row is not marked "redo" |
| Template marketplaces, seller tutorials | the **low anchor** only | this is where the AI imitations come from |

Access notes (2026-12-11): video sites refused scripted downloads on the study machine (HTTP 429 and a bot check); the main regional trade page answered 403; award pages give names, not motion numbers. A blocked source is written down as blocked, not guessed.

## 3. Per job type: counts, measures, time

| Job type | Collect / keep | Measure on 3-4 of them | Time before keyframing |
|---|---|---|---|
| Product film (hardware, premium) | 10-15 / 5 | cuts and shot lengths; move durations; holds; one arrival and one glide traced; product size as % of height at wide, hero, macro | 60-90 min |
| App or SaaS promo with real UI | 10 / 5 | UI move durations; click shape; offsets between cards; how real UI is shown (native pixels, crop, zoom) | 60 min |
| Brand opener, ident, conference titles | 10 / 5 | onsets per second; held stills; transitions used; type sizes | 45-60 min |
| Explainer | 8 / 4 | beat length; words on screen; hold per line; voice pace | 45 min |
| Social cut (6-30 s) | 6 / 3 | first-frame content; cut density curve; end hold | 30 min |
| Logo close or ident | 8 / 4 | hold after the last move; mark height as % of frame; what moves; sound under the mark (`logo-animation.md`) | 20-30 min |
| Kinetic-type piece | 6 / 3 | words per second; sizes per scene; hold per line (`bequite-kinetic-type`) | 30 min |

Keep one weaker piece of the common kind as the **low anchor** (a template or seller tutorial result of the same job). The judge ranks our film against it: a film that does not rank above it is level 2 at most.

## 4. What to measure, and with which kind of tool

Measure, do not describe. Every number goes in `references.md` with the reference's name, year and how it was measured.

| Measure | Kind of tool | Notes |
|---|---|---|
| Cuts, shot lengths, pacing curve, sound at each cut | the film-study script (`scripts/film_study.py`) | on kinetic type, word arrivals read as cuts; count words from a 6 fps sheet instead |
| Move durations and still holds | motion energy per 0.2 s from the same script, or a 12-15 fps frame sheet | count a slow drift as motion, not as a hold |
| The curve of one element | frames at 24-30 fps of one move; track one element's position per frame (the compositor's tracker, or reading positions off the frames); compare progress at 10% steps with linear, ease-out quart and symmetric | a single-element trace script is not built yet in the pack; optical flow over the whole frame mixes camera and element motion and gave a false "symmetric" result in the study |
| Overshoot | frame strips read by eye | automatic overshoot from optical flow was broken on zooms and rotations in the study and was dropped |
| Offsets | frames between the leader's and the follower's first movement on a 12-15 fps sheet | write which element leads |
| Placement | one settled still per shot: product height as % of frame, caption cap height %, hero type % | sizes as share of height, so they carry across resolutions |
| The close | hold after the last move, mark height %, what moves, sound level under the mark | `logo-animation.md` |
| Voice | words per minute, pauses, cuts in pauses vs mid-line (`scripts/transcribe.py`, `scripts/director_sheet.py`) | |

Label each line **seen** (measured on frames) or **guessed** (how it was made). "The studio used a plugin" is a guess unless the studio says so.

## 5. Rank and keep

Rank every collected piece against the criteria from section 1. Keep five (three on a quick loop) plus the low anchor. For each kept piece write what is taken: a number or a move, never "the feel". One film rarely gives colour, type, motion, transitions, pacing and sound at once; split references by job.

## 6. The `references.md` block for a film

```
### <name> (<maker>, <year>, <where rated>, <length>, <format>)
Kind: product film | UI promo | opener | explainer | social | logo close | kinetic type
Measured (seen): cuts <n> in <s> s; mean shot <s>; move median <s>; long moves crossing a cut <n of n>;
  still-hold median <s>; arrival curve <shape, peak at %, settle %>; glide <linear | eased>;
  overshoot <none | % on what>; offsets <frames, leader>; product <% H wide / hero / macro>;
  captions <% H>; hero type <% H>; end hold <s>; sound under the close <dB change>
Guessed (how made):
Take (named, with a number): 
Avoid (named):
Rank: <n> of <kept>, because <criteria met>
```

## 7. What failed in the study (do not repeat)

- Two measuring methods disagreed on the curve; only single-element traces settled it. Trace before writing a curve rule.
- No motion numbers exist in the notes for any 2025-2026 award winner; the films were behind video sites. Do not quote curves for them.
- Kinetic type as its own style rests on two current examples. Treat it as thin evidence.
- Regional (Arabic, Gulf, Egyptian) motion at award level: none confirmed; the Gulf's award-level craft in the notes is live action. Do not claim a regional motion reference from search snippets.
- A synthesis claim ("14 of 26 curated picks are handmade") failed a spot-check by keyword count; it is kept as INFERENCE only.

Sources: the 2026-12 film-motion study (method section and measurement notes, 2026-12-11 and 12); `studying-references.md` for the frame passes; `learning-orchestra.md` for the study loop.
