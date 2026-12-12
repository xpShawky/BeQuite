# The ladder for films

The levels and their tests are defined in `bequite-human-taste` `ladder.md`. This file says what each level looks like in film motion, for three jobs. The checks in `motion-checks.md` decide pass or fail; they never decide the level.

**Evidence limit, stated plainly.** In the 2026-12 study three film exams were written as before-and-after briefs (a 6-second product turn, a 15-second app promo, a 10-second conference opener) but none was built, and the owner judged no film exam. Levels 1 and 2 below rest on the study's measurement and on the owner's verdicts on two earlier films (2026-11). **Levels 3 and 4 are UNVERIFIED against this owner**: they describe what the measured references and the jury-rated work do, not what this owner has confirmed. The first owner verdict on a film made with this method goes into this file.

## 1. A product film

| Level | What it looks like |
|---|---|
| 1 Machine-made | Easy Ease on every key; every move the same length; everything starts together; each shot starts and ends at rest; the product scaled from 0 or flown in; a bounce on the product and on the text; motion blur off; a gradient or glow behind; texture added as a final filter. Two or more of these. |
| 2 Correct | Arrivals ease out, glides run on, motion blur is on, one leader per moment, holds drift, the product sits at measured sizes, captions are small. Every check passes. It reads as a competent copy of the measured house style: swap the product and nothing else needs to change. |
| 3 Professional | One idea per shot, carried by a move that only this product could make (its hinge, its light, its material); a style and a curve family chosen on purpose and written down; cuts on motion that also carry meaning; stillness used against action; holds beside five current films of the same kind. |
| 4 Premium | Level 3, plus craft that rewards a second viewing: a match cut that changes the idea, light or material that is real, a sound design built with the picture; not picked as the machine piece in the line-up and ranked in the top half. Owner only. |

## 2. An app or SaaS promo with real UI

| Level | What it looks like |
|---|---|
| 1 Machine-made | blue-to-purple blobs, a colour wash over real images, three cards flying in with a bounce, every line rising word by word, a camera tour too fast to see, UI drawn rather than captured, claims the product cannot back. |
| 2 Correct | real UI at native resolution; configure, act, real result in that order; a neutral stage and one accent; snappy clicks; one guide element; the right holds. Correct grammar, no idea of its own. |
| 3 Professional | one idea the whole film serves (the product's own gesture becomes the transition; the guide element ends as the logo); a treatment per line chosen by meaning; tempo that changes about every 10 s; real proof shown, not described. |
| 4 Premium | level 3, plus a system the viewer could recognise again (a fixed element while the world changes, an end card that performs the feature), and sound and picture built as one. Owner only. |

## 3. A brand opener or logo close

| Level | What it looks like |
|---|---|
| 1 Machine-made | particles and a glow around the logo; the mark spins or bounces in; a whoosh and a boom on a stock riser; the mark held large on a gradient. |
| 2 Correct | a short move, then 2.5 to 3 s of stillness, the mark at a measured size on a flat stage, the music stepping back (`logo-animation.md`). Correct and anonymous. |
| 3 Professional | the one move makes the mark from the brand's own material (its letters, its stroke, its product gesture); nothing is added after it arrives; the rest of the film led to it. |
| 4 Premium | level 3, plus a mark animation that could stand as the brand's signature on its own. Owner only. |

## 4. Cases (owner's verdicts, told generically)

**A 57-second launch film for a desktop plugin (2026-11, 14 versions; full table in `case-study-platemaker.md`).**

- *Version 1, a code-rendered reel in portrait at 30 fps, about 80 sound effects, no voice.* The client: wrong format, cheap type, bounces not smooth, annoying sound. Level 1.
- *Version 4, two outside AI critiques merged: blue and purple blobs, a colour wash over the product's scientific images, a rushed demo.* Look rejected. Level 1.
- *Version 5, the client's own story in real sentences, neutral greys and one light blue.* "Not smooth": every line rose word by word; a camera tour at 0.16 s per stop showed nothing. Level 2: the system was right, the treatment was monotone.
- *Versions 6 to 8, a different treatment per line, 60 fps with blur, a full stop that grows into the app icon, a slow 3D camera.* Picture approved. A later frame study rated it about 6.5 on a 10-point scale set by one hardware brand's launch films: the grammar of premium motion without the production value (no real light, material or depth of field), a monotone middle of about 35 s, and phone-size type too small. On this ladder: between 2 and 3.

**A hero film for this pack (2026-11, work 0001; `lessons-film-0001.md`).** The owner rejected a first 3D character and two palettes as generic, and flat drawings in favour of the real object; type was measured thicker and shinier than the reference and corrected (stroke 48 px to 32-34 px). Each step up came from a decision before the work (the owner's own references traced first, the real object, the measured reference), not from a further rule.

What the cases share with the 2026-12 study in other crafts: the step from 2 to 3 came from an idea and a chosen style, never from more checks.

## 5. How the boundaries are decided for a film

| Boundary | Decided by | What it is given |
|---|---|---|
| 1 or 2 | the checks and failure modes at stage 5 (M6 look) | the frame strip, the graph editor of three layers, the cut list |
| 2 or 3 | the judge (`bq-judge`) before `PICTURE_LOCKED` | the frame strip with cut times and move durations, the five references as strips at the same size, `directions.md`, this file, `motion-failure-modes.md`, `motion-checks.md` |
| 3 or 4 | the owner | the film at full speed with sound, on a phone, beside the references |

A film judged from frames misses rhythm and sound. The strip therefore carries the cut times and move durations, and the owner always watches the film.
