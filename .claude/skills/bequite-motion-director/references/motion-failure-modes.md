# Failure modes: the tells of machine-made motion

Each tell is checked on the rendered film, a frame strip or the graph editor, never on the script that built it. Numbers come from the 2026-12 film-motion study with their sample. Tells date: a professional habit becomes a default once tools and models learn it. Re-check this file yearly.

## The cluster rule

Count tells per film, by cluster. One tell is noted and does not decide. Two or more, from any clusters, or one tool default left visible (an untouched Easy Ease curve on a hero move, a bounce expression on text), puts the film at level 1 (`motion-ladder.md`), and the fix is a new direction or a rebuilt system, not polish. A tell declared as a deviation in `directions.md`, with a reference that does the same, is not counted.

Why clusters: each cluster is prevented by a decision written before the first keyframe. The list is the last net. The study's sharpest finding was that AI-written compositor scripts reproduce the same handful of defaults every time, because each is one line of code.

## 1. Curves

Prevented by: choosing one curve family and an arrival curve in the Motion DNA (`motion-grammar.md` section 3) before animating.

| Tell | Check | Evidence |
|---|---|---|
| Default Easy Ease on every key (speed 0, 33.33% both sides) | graph editor on three random layers; any untouched 33/33 hump fails | FACT: Adobe help "Speed"; it reaches 90% of travel only at 0.80 of the time |
| Linear arrivals and exits (keys left at the tool default) | does any object start or stop at full speed on screen? | the measured linear moves are glides cut at both ends, never visible stops |
| Every move has the same shape (one rhythm for everything) | list the curve used per role; one curve for all roles fails | PRACTITIONER: shapes are chosen per role (all professional sources read) |
| Two curve families in one film (snappy UI ease next to calm symmetric reveals) | compare curve shapes across scenes | each measured brand repeats one family hundreds of times |
| Four or more keys added until it "looks right" | count keys per simple move | PRACTITIONER: two keys and a shaped curve, a third at the fastest point only when needed |

## 2. Timing and onsets

Prevented by: timing from the voice and the boards (an animatic approved before the build), and naming the leader of each moment.

| Tell | Check | Evidence |
|---|---|---|
| Every move the same duration | list durations per scene | PRACTITIONER: length follows distance and weight; measured move medians 0.29-1.23 s across films |
| Everything starts together | count onsets in the same frame; more than one leader fails | PRACTITIONER: one leader, followers 2-4 frames later |
| A constant stagger in a loop (`i * delay`) on every group | compare offsets of linked parts and of cascades | linked parts 1-2 frames, cascades 3-4 frames with a little randomness |
| Dead frames before a move; keys on round seconds | scrub the frame before each move | PRACTITIONER: cut dead frames before a move |
| Frozen holds longer than about 0.5 s (end card excepted) | find still runs on the strip | M: median still run inside shots 0.17 s |
| Everything animates all the time | count still elements per shot | PRACTITIONER: stillness against action lets key moments land |

## 3. Cuts and transitions

Prevented by: writing the transition grammar (2-4 kinds, a cut first) in the Motion DNA and planning cuts on the boards.

| Tell | Check | Evidence |
|---|---|---|
| Every shot starts from rest and ends at rest | scrub every cut: does motion continue or restart? | M: 46% of 215 long moves cross a cut at speed; 31 of 52 strips cut inside an action |
| A cross-dissolve as the default join | list transitions | both the studied films and practitioners keep dissolves for the end or time passing |
| Many effects and transitions to look professional | count transition kinds; more than 4 fails | PRACTITIONER: a cut beats a clever transition; refuse overload |
| A transition with no motive (a spin, a glitch, a flash between unrelated shots) | name what each transition says | `motion-grammar.md` section 6 |

## 4. Overshoot and physics

Prevented by: an overshoot budget in the Motion DNA (none on products, at most about 4% settle; 6-8% on playful icons only).

| Tell | Check | Evidence |
|---|---|---|
| A bounce expression on everything | find overshoot on the strips; count where it sits | M: 2 of 52 premium moves overshoot |
| Bounce on text being read | does any line's baseline move after it lands? | M: none on text in 52 moves; overshoot moves the baseline you are reading |
| Opacity or colour that bounces | graph of opacity and colour | never (practitioner sources and the web study) |
| A product scaled from 0 or flown in from far away | first frame of each product shot | M: the product is present and held; the camera travels |
| Straight diagonal paths for organic objects | spatial path view | FACT (Material): arcs for natural motion |
| Easing into an impact (a hump before the hit) | speed graph before a bounce contact | PRACTITIONER: ease out of a bounce, never into the hit |

## 5. Finish

Prevented by: deciding frame rate, blur, grain and texture in the Motion DNA and building them from the start.

| Tell | Check | Evidence |
|---|---|---|
| Motion blur off on fast layers | look at a fast frame: strobing edges | ALREADY in the pack; a 30 fps film with no blur read as "not smooth" (2026-11) |
| Texture added at the end as a filter (grain, glow, aberration on everything) | is the texture in the style frames and does it stay under the image? | PRACTITIONER: a working designer's stated taste across 26 pieces of 2026 |
| The seller "Apple style": glass with a white stroke, bevel and emboss, a faint shadow, bounce | scan the strip | none of it in the measured product films |
| Glow blobs, purple-to-blue gradients, colour washes over real images | scan the strip | `style-system.md` banned list |
| Banding in dark gradients | look at the darkest gradient on the phone preview | fixed in a 2026-11 film by a 16 bpc project, a little grain and a high-bitrate 2K export; render settings live in `bequite-render-pipeline` |

## 6. Type in motion

Prevented by: the treatment column of the beat sheet (`bequite-kinetic-type`). Short list for the judge: every line rising word by word; slide or fade only on every line; text arriving before the voice says it; text dropped in from above with a bounce; mixed fonts on a word read normally. Full list and checks: `bequite-kinetic-type` `references/type-timing-and-tells.md`.

## 7. Idea and story

Prevented by: the idea sentence in `directions.md` passing the swap test, and one idea per shot.

| Tell | Check |
|---|---|
| Motion for motion's sake: a move that changes no meaning and directs no eye | for each animated layer, write what it tells the viewer; blank means remove |
| A guide element with no destination | where does it end? |
| The same imagery for 30 s or more in the middle | change of scale, texture or subject about every 10 s (a 2026-11 film's middle carried one imagery for about 35 s) |
| The cliche of the category: a product spinning on a gradient, three cards flying in, particles behind a logo | does the idea sentence survive the swap test? |
| AI-video tells in generated shots (morphing hands, objects changing between shots, clip-end slowdowns, frame-rate drops) | QC gate in `bequite-render-pipeline`, and `ai-generation.md` |

## 8. Tool defaults and the decision that replaces each

| Tool | Default | The professional choice |
|---|---|---|
| Compositor keyframe | linear interpolation | a shaped curve per role |
| Easy Ease (F9 in After Effects) | speed 0, 33.33% influence, symmetric | arrivals about 0-10 out / 90 in; glides linear and cut; then shape by hand |
| Motion blur per layer | often off (UNVERIFIED as today's default) | on for fast layers, 180-270° |
| Curve presets (Penner families: quad to expo, back, elastic) | one preset for everything | presets for consistency only; shape by hand |
| The pack's AE library | `K.go` defaults to `expo` [6, 92] (matches the measured arrival: keep); fades `inout` [60, 60]; `K.drift` a sine wobble; `K.spring` overshoots on request | add a one-direction glide for camera holds (not built yet); spring only inside the overshoot budget |
| AI-written compositor scripts | Easy Ease everywhere, equal durations, a constant stagger, shots from rest to rest, bounce on all | the Motion DNA numbers, read by the script from a spec file |
| Prompting an AI for a film | a short generic prompt gives a generic result; it draws a fake logo from shapes | real references and real assets in the folder; the storyboard with timings approved first |

## The same idea built both ways

"The product turns and a feature label appears."

- **Default build:** the product rotates 0 to 30° in 1 s with Easy Ease; the label fades in at the same time with Easy Ease; a 2 s frozen hold; the next shot starts from rest.
- **Professional build:** the product is already turning when the shot opens (cut in on motion) and keeps a slow glide; the label arrives 3-4 frames after the product settles, with a hard ease-out (out 0, in 85), 6-10 frames, no overshoot; the next cut happens while the product still moves.

Sources: the 2026-12 study's comparison of AI-written scripts with professional practice; Adobe help "Speed"; School of Motion articles; the Ordinary Folk interview and talk; Ben Marriott's best of 2026; the measured product films.
