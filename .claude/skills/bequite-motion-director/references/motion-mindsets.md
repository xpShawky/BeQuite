# Mindsets: how strong motion designers decide

Twelve cards, in our own words, from the 2026-12 film-motion study (written sources read 2026-12-11, video lessons with transcripts checked 2026-12-11 and 12, one brand's product films measured frame by frame). The schools disagree. Pick one main card and at most one second card per direction, and write the main card's first rule into `directions.md`. The judge checks that this rule is visible in the film.

## Picker

| The brief | Main card | Second card |
|---|---|---|
| Hardware or premium product launch | 1 Product holds still | 5 Purpose first |
| App or SaaS promo with real UI | 2 Graph editor grammar | 6 Motion as a system |
| Brand opener, conference titles, illustrated story | 3 Design for animation | 4 Lock the look |
| Narrated explainer | 4 Lock the look | 3 Design for animation |
| Logo or object with personality | 9 The breakdown decides | 2 Graph editor grammar |
| Character, hand-drawn or physical piece | 11 Timing and spacing | 9 The breakdown decides |
| A solo maker with a small budget | 12 One person's process | 2 Graph editor grammar |
| Taste check before showing anything | 10 Visible human decisions | 3 Design for animation |
| Any film | 7 Weight and time (the reason under every card) | |

Where the cards disagree:

| Question | One side | Other side | How to decide |
|---|---|---|---|
| Symmetric or uneven ease | Becker teaches slow in and slow out on both ends | Dong Chang and Marriott prefer a fast start and an eased end; the traced arrival agrees | arrivals uneven; a calm move seen whole may be symmetric (`motion-grammar.md` section 2) |
| Smooth or sudden | School of Motion shapes every curve smooth | Ordinary Folk: bold styles may use linear keys and sudden big moves after rests | the style picks; write it in the Motion DNA |
| Value graph or speed graph | Korenman reads the value graph | Adobe and Bartlett shape the speed graph | both valid: speed graph for ease shape, value graph for paths and overshoot |
| Presets | presets give consistency | presets as the only curve read as template | presets for consistency only; shape by hand |

## 1. Product holds still ("the product holds still, the world moves")

- **Who:** one hardware brand's product-page films (8 measured in 2026-12, 15 more studied in `film-index.md`).
- **Belief:** the product is the hero and never jumps; motion is carried across cuts; the slow parts of moves are hidden by cuts.
- **Rules in order:** (1) one product, centred in most shots, held across cuts; (2) two kinds of move: arrivals with a strong ease-out, camera glides at constant speed cut at both ends (corrected 2026-12-11: an earlier draft said "symmetric deep curves"; single-element traces showed that was an artefact of the linear glides); (3) cut while moving (46% of 215 long moves cross a cut at speed); (4) holds drift, never freeze; (5) sound follows picture, not a beat grid.
- **Fits:** hardware, premium consumer, any calm product film. **Fails:** explainers that need diagrams and labels for a long time; playful brands.

## 2. Graph editor grammar (School of Motion, Joey Korenman and teachers)

- **Belief:** good motion is built from principles you can put numbers on; defaults are a start; offsets give weight.
- **Rules:** (1) separate dimensions, two keys where possible; (2) shape every curve; (3) offset linked parts 1-3 frames, cascades 3-4 frames with a little randomness; (4) overshoot about 3 frames out and back on a 12-frame move, only on things that land; (5) entering from off-screen, no ease on the first key; (6) hide swaps at peak speed (Nol Honig, influence about 90%).
- **Fits:** learning, UI animation, explainers, any 2D motion. **Fails:** as a style on its own; it is grammar, not voice.

## 3. Design for animation (Ordinary Folk: Jorge R. Canedo Estrada, Greg Stewart)

- **Belief:** frames must connect as a flow, not read as a sequence of stills; every element has a job; the audience is not motion designers.
- **Rules in order:** (1) boards, then boards timed with the voice, then the client approves timing; (2) plan transitions on paper by circling matching shapes; (3) block big moves first: camera, biggest element, details; (4) cut dead frames before a move; (5) one leader, others a few frames behind; (6) delete what distracts; (7) a plain cut often beats a clever transition; (8) a rough colour script on an emotion-to-time chart places the peaks.
- **Refuses:** forced transitions, motion that does not match the idea, physically wrong details, overload.
- **Fits:** brand films, conference openers, illustrated stories. **Fails:** real-UI demos where honesty beats flow.

## 4. Lock the look (Giant Ant, Jay Grandin)

- **Belief:** strong boards and locked style frames protect the work; timing follows emotion.
- **Rules:** (1) style frames are a gate you do not reopen without the owner; (2) sometimes stop animating and let the music land; (3) story over effects.
- **Fits:** explainers, narrated brand stories, restaurant and food platforms. **Fails:** fast social cuts.

## 5. Purpose first (ManvsMachine, Simon Holmedal)

- **Belief:** every lighting, shading and composition choice needs a reason; match cuts carry disconnected shots.
- **Rules:** (1) purpose; (2) structure; (3) polish last; (4) match cuts across similar compositions.
- **Fits:** premium product and sportswear films, CG hero shots, mixed media. **Fails:** budgets without CG.

## 6. Motion as a system (Google Material for brand motion)

- **Belief:** motion is a system with tokens: deceleration for entrances, acceleration for exits, longer durations for larger travel, arcs for organic objects.
- **Rules:** AE velocity pairs decelerate 0/80, standard 40/80, accelerate 40/0, sharp 40/40 (out/in); exits about 15% shorter than entrances (225 ms in, 195 ms out on mobile UI).
- **Fits:** UI moves inside films, product demos, systemised brand motion. **Fails:** cinematic storytelling; the numbers were made for app screens.

## 7. Weight and time (the Disney principles, the root)

- **Who:** Thomas and Johnston, *The Illusion of Life* (1981), through summaries.
- **Belief:** motion convinces when it obeys weight and time: slow in and out, arcs, anticipation, follow-through, staging, timing.
- **Fits:** always, as the reason under every other card.

## 8. Timing and spacing in the right graph (Jake Bartlett)

- **Rules:** timing (when) and spacing (how frames are distributed) are separate decisions; start from Easy Ease, then raise the influence with the handles; put a third key at the fastest point when two keys cannot make the shape; smoothness comes from the graph editor, not plugins or scripts ("99% of the time" he works this way, transcript checked 2026-12-12).
- **Fits:** any keyframed motion.

## 9. The breakdown decides (Alex Grigg)

- **Belief:** two extremes are not a motion; the breakdown key carries path, smear and which part leads.
- **Rules:** pose first, then timing, then spacing; slide the breakdown toward a pose to favour it (that is the ease); a held breakdown reads about twice its length; a skipped in-between sells anticipation.
- **Fits:** character and object animation, logos with personality. **Fails:** pure UI where curves do the job.

## 10. Visible human decisions (Ben Marriott's taste, best of 2026)

- **Who:** a motion designer and educator ranking 26 pieces of 2026 with a co-host, all stated as made without AI.
- **Belief:** visible human decisions beat speed and polish; restraint in finish; confident, unexpected colour; texture planned from the start, not filtered on; stillness against action.
- **Fits:** brand films and illustrated pieces; a taste check for anything we render. Professionals rank studio and independent work (2D and 3D character, illustration) above product films as the top of the craft in 2026.

## 11. Timing and spacing are the craft (Dong Chang, NobleFrugal, Alan Becker)

- **Rules:** time a move by acting it out with a stopwatch, then seconds times fps; uneven spacing (fast start, eased end) often looks better than symmetric; mixed holds (threes, twos, ones) give weight; quick moves need more exaggeration or a longer stay on the extreme; hold readable text about as long as reading it aloud three times (Becker).
- **Disagree:** Becker teaches symmetric slow in and out; Dong and Marriott prefer uneven.

## 12. One person's process (a solo motion designer's published workflow)

- Idea, brief, three-act script, storyboard, a dummy voice, animatic with music, mood board and palettes, illustrations, then four animation passes (rough timing without colour; detail; final look; hand-redrawn motion blur), then sound. No curve numbers given.
- **Fits:** a single maker who must protect timing before polish.

Sources: School of Motion articles and lessons (Korenman, Stewart, Honig, Ordinary Folk interview and talk); Material motion pages (m1.material.io); Jake Bartlett's easing-curves lesson; Alex Grigg's keyframing lesson; Ben Marriott's "best of 2026" video; Becker, Dong Chang, NobleFrugal and MotionXP lessons; all read in the 2026-12 study. Measured basis for card 1: `motion-checks.md`.
