# Production: the finish in an image editor and a vector editor

The steps below are tool-neutral. Named programs (Photoshop, Illustrator, Affinity, Krita, Inkscape) are examples; any editor with layers, masks, clipped adjustments and curves can do them. The numbers come from a measured proof run in the 2026-12 study and from three compositing teachers whose videos were read with transcripts and frames. Generating the plate itself, and the prompt that makes it, belong to the image-direction skill (`bequite-image-direction`); this file starts when a plate, a cut-out or a photo is on the canvas.

## 1. Route per part

| Part | Route |
|---|---|
| The idea plate (merged elements, real light and texture, one colour source) | generated, or photographed |
| The brand's own product | its real photo, cut out and grounded; as reference 1 when a plate is generated around it |
| Logo, exact text, prices, dates, Arabic | set live on top, by hand |
| Marks, icons, flat construction | vector editor, from numbers |

When a hero's real photos are small, use them at an honest size (an upscale of about 2.5 times with a detail-preserving method held up in the study) and let type or illustration carry the scale. Ask for the original files.

## 2. Integrating a cut-out or a generated plate: the order

The order the teachers share, with the steps the proof showed they leave out.

| # | Step | How | Why |
|---|---|---|---|
| 1 | Read the stage | note the light side, the brightest value where the product stands, the temperature (mean R minus B), saturation, black level, grain, horizon line, depth of field | every later step is "match the stage" |
| 2 | Perspective and size | find the horizon line in both images and put them on one line; scale with the reference point on the horizon; size from nearby objects; scale the background rather than enlarge the subject | a base that floats at the horizon reads as stuck on; enlarging blurs |
| 3 | Light side | no text on the product: flip it. With text: relight (below), re-render, or regenerate | light from two sides is the first thing the eye catches |
| 4 | Brightness | clipped Levels or Curves in Luminosity mode; match the darkest values first; keep white off pure white if the scene has none (for example output 0 / 235); judge on a black-and-white check layer; product peak at or below the stage's brightest value near it | with colour removed only brightness differs; a product brighter than its light source looks pasted |
| 5 | Colour | method A: clipped Curves, "find dark and light colours" with the shadow swatch sampled from a background shadow and the highlight from its brightest non-specular area, Color mode, about 70%. Method B: a clipped gradient map with stops sampled from the scene, 44 to 50% | the scene's shadows are not black, and its shadows and highlights differ in colour |
| 6 | Saturation | its own pass, judged on a saturation view | it drifts after the colour shift |
| 7 | Ambient and bounce | a heavily blurred copy of the background clipped in Color mode at about 40%; the surface colour on the product's lower side, soft light about 45% | light reflects off the table and the room |
| 8 | Shadows | see section 3 | |
| 9 | Edges | check the 3 px outside the silhouette; an opaque fringe needs a choke (contract 2 to 3 px, feather 1 px) | matte commands only repair semi-transparent pixels |
| 10 | Depth | blur the product to its plane if the stage is soft; soften its base 1 px where the ground is soft | sharpness agrees with distance |
| 11 | Grain | one layer over the picture, under the type: 50% grey in Overlay, monochrome noise about 2 to 2.5%, blur about 0.4 px at 1080 to 1350 px; add grain back after any blur | a shared texture glues two sources; grain over type dirties small text |
| 12 | Global look | one lookup or raw-development pass over the whole composite at 30 to 50% | all three teachers end this way |
| 13 | Check | black-and-white view, saturation view, the numbers, 100% and phone size, beside a real photo; take a break before judging colour | numbers miss shapes; the eye misses small drifts |

**Judge the stage last.** A cool product makes a warm stage look more saturated. In the proof the stage's pixels were identical before and after (219.8 against 220.0) yet looked different.

**Limit of method A, seen in the proof:** it treats every dark tone as shadow, so a dark grey lid turned brown. Mask it off dark-coloured parts or use a blend-if range, and keep the opacity below 100%.

### Relighting a part that cannot be flipped (step 3)

The inverse curve (one teacher's method, read with frames): a clipped Curves with the black point lifted (from input 0 to output about 85), coloured toward the light source per channel, a blend-if split on the underlying layer, an inverted mask, and a soft brush at flow 3 to 4% painted along every surface that faces the light. Shadows the same way with the white point pulled down. A rim light: a Curves with mids raised, masked by the subject's selection contracted 2 to 3 px and feathered 2.5 px, erased where no light falls. Warmth goes only in the highlights and blue only in the shadows, kept apart with blend-if; one warm filter over the whole product is a tell.

## 3. Shadows

| Shadow | How |
|---|---|
| Contact | the footprint only, darkest; about 0.8 of the width of a rounded base (0.96 poked out as a lozenge in the proof); blur about 1% of the product's width; or two painted layers at the touch points at 34% and 65% |
| Occlusion | wider and soft: about 1.25 times the width, blur about 7%, multiply about 45% |
| Cast | direction and length from a real shadow in the scene (in one teacher's scene 2.2 to 2.5 times the object's height); start from the subject's silhouette, distort, then paint; separate layers for opaque and translucent parts |
| Softness | sharp at the contact point, softer with distance (a progressive blur from 0 at contact), then a 2 px blur; mask over the ground's bumps |
| Colour | sampled from a real shadow nearby, at about 50 to 65%; never pure black |
| On the subject | the shadow colour painted on the subject near the ground, multiply about 46 to 50% |

Prefer the product's real ground shadow when the photo has one. One drop-shadow layer style is not grounding.

## 4. Automatic tools

Generative fill, background removal and automatic harmonising are candidates. One teacher's review of an automatic harmonise found it regenerates the subject at lower resolution: acceptable when the light is already close and shadows are soft; it fails on hard shadows, makes faces look painted, and leaves fringes and pixelated shadows. Judge at 100%, mask the original back where it already matched, and do hard shadows and faces by hand. These tools may spend paid credits; that is the owner's call.

## 5. Layers and file structure

```
TYPE/          live text, never rasterised; logo and facts set here
grain          over the picture, under the type
PRODUCT/       clipped adjustments named by what they match ("match: temperature to wall")
               the product as a smart object
               shadow: contact / occlusion / cast, each its own named layer
BACKGROUND/    the plate as a smart object, labelled AI-generated when it is
```

Every layer is named for what it does and its value. No merged layers, no destructive edits on the product. Hand over the layered file with the export. A generated plate is split into layers by colour range or masks so its parts can be adjusted; the exact parts are always the live layers on top.

Machine notes that bite: an image editor installed with a Middle Eastern text composer may default paragraphs to right-to-left, so Latin text set "left" lands on the wrong side; set the paragraph direction per language instead of swapping alignment. A placed file may be scaled to the canvas by a preference; re-measure its bounds. A new document takes the working colour space; check it before export.

## 6. Export

| For | Export |
|---|---|
| Screen and social | PNG or high-quality JPG in sRGB; the layered file kept; each size from its own artboard, not resized later |
| Phone check | type compositions get their own phone layout; a centred crop can cut the first and last letters |
| Print | document in mm at the trim size; bleed at least 3 mm (by script round up to 9 pt: one version truncated 3 mm to 2.82 mm); type well inside the trim; fonts embedded by PostScript name; PDF/X-4; colour mode agreed with the printer; proof on paper |
| Marks | SVG per artboard (presentation attributes, 2 decimals), PNG at exact pixel sizes from the artboard (16, 32, 512), PDF; strokes outlined; clear space inside the bounding box |
| Fonts not installed | a font file the editor cannot set is rendered by another engine; Arabic needs a renderer with real shaping, because one image library without it produced empty boxes |

Generated images are saved with their prompts and labelled as generated. Client photos and third-party images stay out of version control from the first commit.
