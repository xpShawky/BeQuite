# Finish in layers

The chosen plate is raw material. The finish turns it into a designed piece: the plate stays one labelled layer, the parts that must be exact are set by hand on top, and one shared texture holds the two together. Any layered image editor can do it. When the editor can be driven by script, the steps below are a script; otherwise they are done by hand and listed in `evidence.md`.

The numbers in this file come from one lab test on one 1080 x 1350 post in 2026-12 (a cut-out product placed on a warm wooden set, with known faults). They are observations from that sample, not settings.

## 1. Bring the plate in

1. Download the plate at the largest size the tool offers for free. Upscaling in the editor comes later and only if needed (the study used at most about 2.5 times).
2. Open a new document at the delivery size and ratio. Place the plate as a linked or embedded object, not pasted pixels, so it can be scaled again without loss.
3. Name the layer so nobody can mistake it: `PLATE - AI-generated - <tool> - <date>`.
4. Crop or extend to the real ratio here if the model ignored it. Check the phone crop and the safe area for the text.

## 2. Split regions

Split the plate into the regions you will treat differently:

- the subject or the generated lettering;
- the background or the paper;
- any element that will sit in front of the live text, or behind it.

Use a colour-range selection when the plate has few inks (a two-colour print splits cleanly by colour). Use a subject selection for a product or a figure. Refine hair and soft edges by eye. Each region goes on its own named layer or behind its own mask; keep the original plate layer hidden underneath.

In the study, a two-colour poster plate split cleanly by colour range: the off-white ink (title, moon, trail) on one layer and the paper on another (2026-12-12).

## 3. Tame the generated look

| Problem | Move | Observed in the lab (2026-12, one sample) |
|---|---|---|
| Too smooth, too glossy | lower the specular highlights; add micro texture where a real surface would have it | vendor advice agrees: smooth, glossy, uniform reads as fake (Photoroom, 2026-08-05, read 2026-12-12) |
| Colour that does not belong to the set | a curves adjustment whose dark and light points are sampled from the scene itself, in colour blend mode at part opacity, with dark objects masked out | shadow colour error fell from 33.9 to 6.6 (red minus blue) against one filter applied to everything |
| Pure black and pure white that the scene does not have | keep the output white off pure white and the black off pure black when the scene has neither | from a practitioner's video studied in 2026-12 |
| A pasted product brighter than the scene | its brightest value no higher than the scene's brightest value nearby; judge on a black-and-white view | product peak 228 against a set at 213 before the fix |
| A pasted product with the wrong light side | flip it when it carries no text; relight or regenerate when it does | light read 169 on the left and 220 on the right against a set lit from the left |
| A product floating | three shadows: contact (the footprint only, narrower than a rounded base), occlusion, and cast; coloured from a real shadow in the scene; sharp at contact and softer with distance | one wide drop shadow made a dark lozenge; contact narrowed from 0.96 to 0.80 of the base width |
| A white fringe from a cut-out | measure the ring just outside the edge; choke the mask 2 to 3 px | ring brightness fell from 178 to 68; the menu's defringe did less |

## 4. Set the exact parts live

These are never in the plate. They are live layers on top, with real fonts:

- **The logo:** the brand's own vector file, at its fixed place if the brand has one. Image-led brands often put no logo on the image at all; offer-led brands use one fixed slot (study, 2026-12, measured on a small set of brand feeds).
- **Facts:** date, time, place, price, names. Real type, real kerning, checked against the brief letter by letter.
- **Headlines and body copy:** live text, from the copy file, never retyped from memory.
- **Arabic:** set in a real text engine that shapes and joins the letters, with the paragraph direction set per language (`bequite-localization-rtl`). An editor's default direction can be wrong for the other script: in the study, Latin text came out right-aligned because the editor defaulted to right-to-left.
- **Generated display lettering** that is part of the idea stays in the plate, checked letter by letter. If a letter is wrong, redraw or patch it by hand; do not run another round for one letter.

Check collisions: the live text must not run into the subject. In the study, the first placement of the facts ran into the moon, and the text block was split into four short lines (2026-12-12).

## 5. One grain over all

One grain layer goes over the plate and the live layers, so the type sits in the same print as the picture:

- a 50 % grey layer in overlay mode, monochrome noise, a slight blur;
- in the lab, 2.5 % noise at 1080 x 1350 read as texture and 3.5 % read as speckle;
- overlay grain shows most in midtones, so judge it on the subject's midtones, not on a bright wall (1.40 against 0.94 in the lab).

Remove any grain the model drew before adding the shared one, or it doubles.

## 6. File and export

- Keep a layered master: named groups (plate, regions, adjustments, live type, grain), adjustments clipped to what they change, live type left live.
- Export at high quality. Grain compresses badly at low quality and turns into blocks; check the exported file at real size.
- For print: bleed, a live area inside the trim, fonts embedded. Check the export's page boxes rather than trusting the dialog.
- The exported file name says it holds an AI-generated plate, for example `<job>_finished_AI-generated-plate.jpg`.

## 7. Look before handing back

Open the export at real size and at feed or phone size. Put it beside the five kept references. Run `failure-modes.md` again: finishing can add new tells (a halo from the split, a shadow in the wrong colour). Then hand it to the engine's look and judge stages.
