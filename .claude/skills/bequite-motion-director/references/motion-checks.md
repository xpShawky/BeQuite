# Checks: floors and ranges for film motion

Every line is a floor or a range with its source, its sample and a tag. These are never targets. Passing every check proves the film is correct; it says nothing about its level (`motion-ladder.md`).

**Sample warning, read first.** The product-film numbers below come from about ten films: eight product-page films of one hardware brand (2025-2026), one web-motion showreel and one 5-second social loop, measured 2026-12-11. Applied to every brief they read as one house style and clone that brand. Compare a product film against them; do not aim a brand opener, an explainer or a playful app promo at them.

Tags: **FUNDAMENTAL** holds across years (perception, physics, standards). **CURRENT** describes strong work now, carries a date and is re-checked after 120 days (next: 2027-04-11).

## 1. Frame rate, blur, flashing

| Check | Floor or range | Source and sample | Tag |
|---|---|---|---|
| Master frame rate | 24/25 for a film look, 60 for UI smoothness; preview at the master's rate | pack practice; a 2026-11 film's 30 fps preview of a 60 fps master was a delivery fault | FUNDAMENTAL |
| Motion blur on fast layers | on; shutter 180-270°, 16 or more samples | animation practice; Apple WWDC18: smoothness is what is in the frames | FUNDAMENTAL |
| Flashing | nothing flashes more than 3 times per second | W3C WCAG 2.2, three flashes | FUNDAMENTAL |

## 2. Curves

| Check | Range | Source and sample | Tag |
|---|---|---|---|
| Easy Ease left as is | 0 hero moves | Adobe help "Speed": speed 0, 33.33% influence both sides, 90% of travel at 0.80 of the time | FUNDAMENTAL (tool fact) |
| Arrival influence (AE) | outgoing 0-15, incoming 70-95 | Material AE velocity pairs (decelerate 0/80); one traced arrival fits easeOutQuart, peak at 8% of the move | FUNDAMENTAL (Material) + CURRENT (1 trace) |
| Glides with type on them | linear, cut at both ends | 2 traces, RMS 0.000 and 0.023, one brand, 2026-12-11 | CURRENT |
| Whip | 85-95 influence both sides, 6-10 frames at 24 fps | pack practice; practitioner lessons | FUNDAMENTAL |
| One curve family per film | 1 | each measured brand repeats its curves hundreds of times on its site (web study, 16 sites) | CURRENT |
| How hard an arrival is (the 90% point of the curve) | about 0.33-0.6 decisive; about 0.8 only for the deliberately calm symmetric family | computed from curves measured on 16 sites, 2026-12-11 | CURRENT |

## 3. Durations

Frame counts at 24 fps; times 1.25 at 30 fps, times 2.5 at 60 fps.

| Check | Range | Source and sample | Tag |
|---|---|---|---|
| UI-scale moves inside a film | 6-10 frames | Material durations (150-300 ms) read as film frames; practitioner lessons | FUNDAMENTAL |
| Product moves | 0.9-2.5 s for long moves; move medians 0.29-1.23 s per film | M, 215 long moves in 10 films | CURRENT |
| Exits | about 15% shorter than entrances (UI: 225 ms in, 195 ms out) | Material motion pages | FUNDAMENTAL |
| Anticipation | 2-4 frames, only before fast moves | pack practice; Korenman | FUNDAMENTAL |
| A designed product transition | about 1-1.5 s | one teacher's dissected transition (Ben Marriott), PRACTITIONER | CURRENT |
| Settle between chained transforms | about 1 s | pack practice | FUNDAMENTAL |

## 4. Offsets

| Check | Range | Source and sample | Tag |
|---|---|---|---|
| Linked parts of one object | 1 frame (stiff), 2 frames (softer) | Korenman, School of Motion | FUNDAMENTAL |
| Followers (label after object) | about 3 frames; 1-2 strip tiles after the object settles | Korenman; M, about 26 of 52 strips | CURRENT |
| Cascades of copies | 3-4 frames with a little randomness; 2 frames too tight | Korenman's own critique of a 2-frame cascade | FUNDAMENTAL |
| Leaders per moment | 1 | Greg Stewart; attention research summarised in the study (motion onset captures attention) | FUNDAMENTAL |

## 5. Overshoot

| Check | Range | Source and sample | Tag |
|---|---|---|---|
| Overshoot on products | none, or a physical settle of about 4% at most when an object is set down | M: 2 of 52 premium moves overshoot; the traced settle was about 4% over about 4 frames | CURRENT |
| Overshoot on playful icons, cards, pills | 6-8%, about 3 frames out and back on a 12-frame move | Korenman; a 2026-11 client film accepted 6-8% springs on things that land | CURRENT |
| Overshoot on text being read, opacity, colour | 0 | M (none on text in 52 moves); practitioner sources | FUNDAMENTAL |
| Elastic | first swing about 120%, swings about 6 frames apart, decaying; playful moments only | MotionXP, Becker lessons | FUNDAMENTAL |
| Bounce heights | each about half the previous; durations about 16/8/4/3/2 frames | Korenman | FUNDAMENTAL |

## 6. Holds and stillness

| Check | Range | Source and sample | Tag |
|---|---|---|---|
| Frozen frame inside a shot | none longer than about 0.5 s, end card excepted | M: still runs inside shots median 0.17 s, p75 0.46 s | CURRENT |
| Drift during a hold | 0.5-1% of the frame over the hold, or a one-direction linear glide | pack practice; M (holds keep a slow glide) | CURRENT |
| Result readable after a move lands | about 0.5-2 s | practitioner lessons; pack practice | FUNDAMENTAL |
| Readable text on screen | about as long as reading it aloud three times; per-line formula in `bequite-kinetic-type` | Alan Becker's principles lesson | FUNDAMENTAL |

## 7. Cuts and rhythm

| Check | Range | Source and sample | Tag |
|---|---|---|---|
| Long moves that cross a cut at speed | compare with 46% (99 of 215) | M, 10 films | CURRENT |
| Mean shot length | 0.41 s (fast) to 6.33 s (calm) across one brand's films; 1.74 s in a web showreel | M | CURRENT |
| Longest to shortest shot per minute | at least about 3 times | the measured curves (one software launch film: 3.76, 0.94, 0.30, 7.52 s per section) | CURRENT |
| New beat in a launch film | about every 2-3 s; each beat at most 3 s of new information | `story-and-pacing.md`; one 18 s ad measured (a beat about every 2.3 s) | CURRENT |
| Fresh element in a vertical Short | about every 6-8 s | INFERENCE from a 2026-11 film's monotone 35 s middle; no retention data | CURRENT, UNVERIFIED |

Cuts are not beats: average cuts of 0.4-0.9 s in the references sit inside beats of 2-3 s.

## 8. Placement

| Check | Range | Source and sample | Tag |
|---|---|---|---|
| Product position | centred in most shots (about 40 of 52 strips); a third otherwise | M, one brand | CURRENT |
| Product size | 20-35% of frame height wide; 45-60% at hero beats; 100% or more macro | M, one brand | CURRENT |
| Captions | 2-4% of frame height, low-left or just under the product | M, one brand | CURRENT |
| Hero type | 15-25% of height for a line; up to 60-100% for one word on black | M, one brand | CURRENT |
| Title safe | all text inside the central 90% of width and height | SMPTE and broadcaster practice (search summary in the study) | FUNDAMENTAL |
| Text floor on a 1080p master watched on a phone | nothing that carries meaning under about 24 px | `style-system.md`; Apple tvOS minimum at 1080p | FUNDAMENTAL |

## 9. The close and sound

The measured close (hold, mark size, what moves, sound under the mark) is in `logo-animation.md`. Mix levels, ducking, loudness (−14 LUFS integrated, −1 dBTP) and voice processing are owned by `bequite-sound-voice`; render settings and QC commands by `bequite-render-pipeline`. They are not repeated here.

## How the checks are run

On a frame strip sampled per scene (first frame, half built, settled), the graph editor of three random layers, and the cut list from `scripts/film_study.py`. Results go to `evidence.md` as a table: check, measured value, range, pass or fail.
