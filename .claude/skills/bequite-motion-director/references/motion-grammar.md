# Motion grammar: curves, offsets, transitions, camera

Most important first: **pick one curve family per film and write it in the Motion DNA; give each move a shape chosen for its role (arrive, glide, leave, whip); cut while something is moving; one leader at a time.** This file is the single home for easing and smoothness; `bequite-kinetic-type` and the engine adapters link here. The measured ranges with their samples are in `motion-checks.md`; the tells these rules prevent are in `motion-failure-modes.md`.

Revised 2026-12-12 from the film-motion study: 10 films measured by script (8 product-page films of one hardware brand, one web-motion showreel, one 5 s social loop), 52 frame strips read by eye, 3 single elements traced frame by frame, and 17 written and 15 video lessons from named professionals. Tags: **M** measured in the study, **FACT** a maker's or standard's own page, **PRACTITIONER** a named professional.

## 1. Two kinds of move (M)

Tracing single elements settled a disagreement between two methods (optical flow said "symmetric", the eye said "ease-out"):

| Move | What was traced | Shape | Numbers |
|---|---|---|---|
| An object **arrives** (set down, lands, enters and stops) | a small computer pushed onto a table by a hand, 13 frames | strong ease-out, fits easeOutQuart (RMS 0.038) | speed peak at 8% of a 0.54 s move; about 4% physical settle over about 4 frames |
| A **glide** (camera travel, and type riding on it) | a caption travelling with a chip, 35 frames; a lock-screen clock during a camera move, about 25 frames | constant speed (linear), RMS 0.000 and 0.023 | cut at both ends, so no start and no stop is ever seen |

The "symmetric" reading came from the linear glides, whose speed peak falls at a random point near the middle. Both methods were right about different moves. Sample: 3 clean traces from 2 films of one brand (2026-12-11); enough to change a rule, not enough to call it universal.

## 2. Corrections to earlier rules (with evidence)

| Earlier rule | Now | Evidence |
|---|---|---|
| "Never linear, except constant drifts" | Linear is right for glides that are cut at both ends, and for typing, tickers, progress bars and wipes. Linear is wrong for arrivals and exits whose start or end is seen. | M: the two linear traces above. PRACTITIONER: a studio talk says bold styles may use linear keys and sudden moves after rests (Ordinary Folk talk at School of Motion, 2026-12-11). |
| Hold drift as a slow wobble only | Beside the oscillating drift, use a **constant-speed glide in one direction** that is cut out, not reversed. The AE library's `K.drift` is a sine wobble of about 6 px by 4 px; a glide helper is not built yet in that library, so key two linear position keys beyond the shot's length and cut. | M: measured holds keep a slow one-way glide, not an oscillation (traces and strips). |
| "Springs and overshoot only on things that land"; playful pop 5 to 10% | **Overshoot is rare.** Products: none, or a physical settle of about 4% at most when set down. Playful UI icons, cards and pills: 6 to 8%. Text being read, opacity and colour: never. Elastic (first swing about 120%, decaying) only for a playful moment, never as a house style. | M: overshoot in 2 of 52 premium moves, settle about 4%. PRACTITIONER: Korenman (about 3 frames out and back on a 12-frame move), MotionXP and Becker on elastic. |
| "Stagger sub-elements, 40 ms is a good default" | **Stagger by group.** Linked parts of one object: 1 frame (stiff) or 2 frames (softer). Followers (a label after its object): about 3 frames, or 1 to 2 strip tiles after the object settles. Cascades of copies (echoes, rows of cards): 3 to 4 frames with a little randomness; 2 frames read too tight. | PRACTITIONER: Korenman, School of Motion lessons and his own critique of a 2-frame cascade. M: about half of 52 strips have a leader and a follower about 1/9 of the move apart. |
| Calm brand row `cubic-bezier(0.25, 0.1, 0.25, 1)` | That value is plain CSS `ease`, a mild UI curve measured on developer-tool sites. It is not the calm family. The calm family is symmetric `0.4, 0, 0.6, 1` with `0, 0, 0.2, 1` for entrances (section 3). | M (web study): one hardware brand uses `0.4, 0, 0.6, 1` 272 to 316 times on one page and its headline reveal fits it; `ease` was found on a developer platform and a toast library. |
| "Asymmetric curves (fast out, long landing) look more natural than symmetric ones" | Neither is more natural in general. Asymmetric is right for **arrivals** (the traced object; practitioners Dong Chang and Ben Marriott prefer uneven spacing). Symmetric is a valid **family** for a calm brand when a move's start and end are both on screen. Choose by role and family. | M: arrival trace (easeOutQuart) and the symmetric web curve above. PRACTITIONER: Becker teaches symmetric slow in and out; Dong and Marriott teach uneven. |

## 3. Curve families (pick one per film; mixing families in one film is a tell)

| Family | Arrivals (AE out / in influence, speed 0) | Camera | Transitions | Overshoot | Fits |
|---|---|---|---|---|---|
| `product-glide` | 0-10 / 90 (easeOutQuart-like; the pack's AE `expo` [6, 92] matches) | linear glides cut at both ends | cut on motion | none; at most a 4% physical settle on objects set down | hardware and premium product films |
| `calm` (symmetric) | 40 / 40, which is `0.4, 0, 0.6, 1`; entrances may use `0, 0, 0.2, 1` | deep in-out when the move is seen whole | cuts and slow crossfades | none | calm brand reveals, crossfades, quiet type |
| `ui-promo` | 0-15 / 85-95; a snappy click about 5 on the middle key and 95 at the edges | slow drift | whip 85-95 both sides, 6 to 10 frames | 6 to 8% on cards and icons only | app and SaaS promos with real UI |
| `brand-story` | 33-60 both sides, shaped per move in the graph editor | deep in-out 60-80 | match cuts, masks | per character, placed by the breakdown rule | openers, illustrated stories, logos with personality |

Sample warning: `product-glide` is measured on about ten films of one brand. Used on every brief it clones that brand. The family is a choice written in the Motion DNA with its reason, not a default.

**Easy Ease is a start, not a finish (FACT).** Adobe's help page "Speed" (read 2026-12-12): after Easy Ease each key has speed 0 and 33.33% influence on either side. In web terms that is about `cubic-bezier(0.333, 0, 0.667, 1)`, which reaches 90% of its travel only at 0.80 of the time, like the slow symmetric outlier. Professionals start from it and then shape the curve by role: raise the influence, add a third key at the fastest point when two keys cannot make the shape (Jake Bartlett, transcript checked), work pose, then timing, then spacing (Alex Grigg).

## 4. Easing by intent

| Intent | Curve | CSS / web | AE graph (influence %) |
|---|---|---|---|
| element **arrives** and lands | decelerate (ease-out) | `cubic-bezier(0.16, 1, 0.3, 1)` strong; `cubic-bezier(0, 0, 0.2, 1)` standard | outgoing 0-15, **incoming 70-95** |
| **enters from off-screen** | no ease on the first key (speed carried in), ease only into the landing | as above, first key linear | first key 0, last key 85-95 |
| element **exits** | accelerate (ease-in); about 15% shorter than the entrance | `cubic-bezier(0.7, 0, 0.84, 0)` · `cubic-bezier(0.4, 0, 1, 1)` | **outgoing 70-90**, last key no ease |
| **glide** (camera, type riding on it) | linear, cut at both ends | `linear` | linear keys placed beyond the cut |
| **hold drift** | one-direction glide or a slow drift, 0.5-1% of the frame over the hold | `linear` | linear |
| **transition / whip** | steep in-out, sharp peak; the cut or swap about 1 frame after the speed peak | `cubic-bezier(0.65, 0, 0.35, 1)` or steeper | both 85-95, 6 to 10 frames |
| **calm move seen whole** | symmetric | `cubic-bezier(0.4, 0, 0.6, 1)` | 40 / 40 to 60 / 60 |
| **playful pop** (icons, cards) | small overshoot, then settle | spring, or `cubic-bezier(0.34, 1.56, 0.64, 1)` toned down | 6-8% past, back in about 3 frames |

Timing by weight and distance: longer for bigger travel or heavier objects. UI-scale moves 6 to 10 frames at 24 fps; product moves 0.9 to 2.5 s; camera drifts several seconds (FACT Material; M films). Frame counts here are at 24 fps: multiply by 1.25 at 30 fps and 2.5 at 60 fps. The AE library's named curves live in `.claude/skills/bequite-render-pipeline/assets/ae/lib/core.jsx`.

## 5. Smoothness

- Masters at 24/25 fps for a film look or 60 for UI smoothness; motion blur on for anything fast (shutter 180-270°, 16 or more samples in AE; matching blur in other engines). 30 fps with per-scene easing and no blur read as "not smooth" in a 2026-11 client film.
- One leader per moment; the next element starts after the first has drawn the eye, never at the same time (Greg Stewart, PRACTITIONER). Animate the main mover first, copy its ease to related properties, then add complementary moves (Marriott; Ordinary Folk).
- No dead frames before a move starts; a frozen frame reads as a stopped video. Holds keep a drift; the median still run inside the measured shots was 0.17 s (M).
- Anticipation 2-4 frames before a fast move only. Overlap handoffs: the exit of one element shares about 0.3-0.4 s with the entry of the next, so there is no empty frame.
- Exits matter as much as entrances: unwrite, a motivated whip or a handoff; never a hard pop-off on a hold.
- Hide a change at peak speed: swap a word, shape or shot about 1 frame after the speed peak of a move of about 15 frames, influence about 90% both sides (Nol Honig, PRACTITIONER).

## 6. Transition grammar

Every transition is **motivated** and says one thing. A plain cut on motion comes first; a designed transition must earn its place (Ordinary Folk: a cut beats a clever transition). Choose 2-4 kinds per film and write them in the Motion DNA. Measured: 46% of 215 long moves cross a cut at speed, and 31 of 52 strips cut inside an action, but only about 6 carry the same motion into the next shot. So cut while something moves and start the next shot already moving; continuing the identical direction is an occasional match cut, not the norm.

| Transition | What it is | Use when | Rule |
|---|---|---|---|
| **Cut on motion** | the cut sits inside an action; the next shot starts moving | the default | never cut from rest to rest |
| **Match cut (graphic)** | two objects share position, size, silhouette, brightness | an object becomes the next idea | anchor within 2-3% of frame width, screen area, silhouette, luminance; cut at peak velocity; one meaning per transform |
| **Cut on action** | the motion of shot A continues in shot B | a swipe, a tap or a throw drives the next scene | for a 12-frame move, cut on frame 6, pick up on frame 7 |
| **Object wipe** | a foreground object fills the frame for 1-3 frames and hides the cut | changing place or subject | the cut sits under the wipe's widest frame |
| **Zoom-through** | push into a sub-frame and come out in the next scene | going inside the product | exponential scale (a linear Z move in 3D) feels constant |
| **Whip** | 6-10 frames of fast travel with heavy directional blur | energy beats, lists | one direction per film; whoosh starts a few frames before the peak |
| **Motivated wipe** | a mask that starts from an object (circle from a button) | UI flows, step changes | the wipe's origin is where the eye already is |
| **Morph** | one shape's path becomes another's | icons, logos | match at least 2 of colour, shape, volume; swap at the fastest moment |
| **Blur or focus pull** | defocus out, focus in | calm reveals after a busy beat | 0.2-0.4 s; once or twice per film |
| Cross-dissolve | | end card, time passing | sparingly; never the default |

Pitfalls: anchor drift of a few percent makes a match cut jump (onion-skin the two frames at 50%); shape matches but brightness does not, giving a flash; cutting on a still frame lets the eye catch the swap; chained transforms with no settle (leave about 1 s between them). A designed product transition dissected by one teacher ran about 1 to 1.5 s (Ben Marriott, PRACTITIONER; his lesson gives both numbers for the same piece).

## 7. The guide element

One continuous element that carries the eye through the film (a light comet, a line, a selection outline, a cursor, a ribbon). It must have a **destination**: it ends as the logo, the icon or the final underline. It belongs to the product's world. One guide per film.

## 8. Camera language

- One master camera or null per scene. During holds either a one-direction linear glide cut at both ends, or a slow drift of 0.5-1% of the frame.
- Push in on interactions; pull out to reveal context. The product stays present and held while the camera travels; it is not scaled from 0 or flown in from far away (M: product centred in about 40 of 52 strips).
- Small shake (at most 10 px at 1080p) only on a big hit, never on readable text.
- Parallax: background moves less than midground, midground less than the subject. Organic objects follow arcs; UI may go straight (FACT Material).
- Orbit while travelling between UI stops (a 3D camera that only translates looks like a pan).

## 9. Sound sync (decided with `bequite-sound-voice`)

Sync comes from the picture, not the beat grid: across 15 films of one brand, cuts follow the voice or the picture, a designed low boom sits under most idea-changing cuts, and motion inside shots lands on hits (`techniques.md`, "Measured truths"). SFX 1-3 frames before the visual hit. Levels, ducking and loudness are owned by `bequite-sound-voice`.
