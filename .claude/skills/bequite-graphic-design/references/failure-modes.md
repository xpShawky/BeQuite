# Failure modes: the tells of a machine-made still

Each tell is checkable on the rendered piece, not on the code or the prompt. Numbers come from the 2026-12 study with their sample. Tells date: a professional pattern becomes a default once models learn it (small tracked caps labels were good practice in 2018 and a generated-page tell by 2025). Re-check this file yearly.

## The cluster rule

Count the tells per piece, by cluster. One tell is noted and does not decide. Two or more, from any clusters, or one tool default left visible, puts the piece at level 1 (`ladder.md`), and the fix is a new direction, not polish. A tell that is a declared deviation in `directions.md`, with a reference that does the same, is not counted.

Why the cluster and not the single item: Anthropic's own article reports that a model left without guidance "will almost always" reach for the same fonts and gradients, and that a ban only moves it to the next most common choice. So each cluster below is prevented by a decision made before the work. The list is the last net.

## 1. Type

Prevented by: naming the medium, the smallest text and the size family on the job card before choosing a face.

| Tell | Check | Number from the study |
|---|---|---|
| A default face with no stated reason: Inter, Roboto, Open Sans, Lato, Arial, system; Space Grotesk once those are banned | list every face; each needs a one-line reason | named in Anthropic's own article (2025) |
| The "elegant" default serif: Instrument Serif, Playfair Display, Lora, Merriweather, Source Serif, PT Serif, often with one phrase in italic | same | from a working designer's AI-design detector shown in a 2025 talk |
| A web type ramp on a poster: steps of 1.1 to 1.2, "everything medium" | count distinct sizes and the biggest-to-smallest ratio | posters: 2 sizes, 4 to 16 times apart (14 professional pieces) |
| A medium headline next to an equal picture | biggest type as a share of height | nothing between 5% and 11% in the 14 measured pieces; words-hero 11 to 20%, image-hero 2.5 to 4.5% |
| One word accented in colour, italic or bold as decoration | find accents that carry no meaning | listed as a common tell in Anthropic's frontend-design skill; a whole panel in one strong hue is the professional alternative in 4 checked pieces |
| Caps eyebrow labels above every block; 01 / 02 / 03 on content that is not a sequence | count them | same skill |
| A plain font made huge and called design | is the word made (cut, drawn, built) or chosen from a menu? | in 20 of 52 current pieces type leads, and most of those letters are made |
| Thin or Light weights at small sizes on screen | weight against size and contrast | Light works at display sizes in faces drawn for it, and in print at text size; not small on screens |
| One line height for every size | line height per size band | `checks.md` section 3 |
| Lettering close to stock faces in a generated plate | compare letterforms to common faces | seen on 18 generated plates in the study |

## 2. Layout and composition

Prevented by: deciding the hero (product, words or one symbol) and the grid type before placing anything.

| Tell | Check | Number |
|---|---|---|
| Everything centred with equal padding all round | count distinct left edges; locate the empty field | professionals: 1 to 3 axes, space gathered into one field; stage share 28 to 84%, median about 48% (classic sample) |
| Image and headline at the same weight | which one wins at feed size? | never both at the same size and weight (14 pieces) |
| A centred 6 to 8% headline with safe margins | biggest type share, margin share | current pieces run 1.5 to 70% (median about 10.5%, 40 measured); a fifth make one word larger than half the sheet |
| Nothing crosses the edge | does the big element bleed, crop or break? | current winners bleed or cut the big word on purpose (several of 52) |
| Many ideas in one frame | can the idea be said in one sentence after one second? | the 2025-26 grand prix winners are single-idea pieces |
| Collision or edge accident at full size | inspect at 100% and at feed size | found on a rules-only exam poster the owner rejected |
| A type composition centred-cropped for the phone | does the crop cut letters? | seen in the study: first and last letters lost; type compositions get their own phone layout |

## 3. Colour

Prevented by: writing the palette as roles with an accent share, chosen from the subject's world, before building.

| Tell | Check | Number |
|---|---|---|
| Purple or blue-to-purple gradient on white | hue path of every gradient | named as a model default by Anthropic; LCH interpolation drifts blue toward purple |
| A grey dead zone in a two-hue gradient | midpoint chroma | sRGB interpolation of far hues passes through grey (yellow and blue meet at 127.5) |
| Visible bands in a slow gradient | run length of identical 8-bit values | runs over 8 px on a clean gradient fail |
| "Three muted tones and a soft accent" | count hues and the accent share | current pieces commit: 26 of 52 use three colours or fewer, 12 use six or more; the middle is rare |
| Many saturated colours on an image-led post | saturation, buckets covering 80% | image-led premium brands about 30% saturation; one brand covers 80% of a tile with 7.5 buckets (48 tiles) |
| Grey or lowered-opacity text on a coloured ground | sample text against ground | a tint of the ground's own hue instead |
| Purple product on a purple stage, or any one-hue mush with no figure and ground | value contrast between hero and stage | owner's verdict on a rejected hero |

## 4. Imagery and compositing

Prevented by: choosing the route per part (real photo, generation, illustration) and reading the stage before placing anything (`production.md`).

| Tell | Check | Number from the study's proof |
|---|---|---|
| Light from the wrong side | left and right luminance of product and stage | pasted 169 / 220 against a stage lit from the left |
| Product brighter than the scene's light | 99th percentile of product against the stage near it | 228 against 214 to 215 |
| Cool product on a warm stage | mean R minus B | -3.9 against 21.9 |
| Floating: no contact shadow | luminance under the base against beside it | 183 / 190 floats; 98 / 189 grounded |
| The pasted lozenge: one shadow wider than a rounded base | contact width as a share of the base | 0.96 failed, 0.80 passed |
| A white fringe from the old background | luminance of the 3 px ring outside the edge | 178 on a stage of 54; 68 after a 3 px choke |
| A clean product on a grainy photo | high-pass noise of both | one shared grain |
| Black shadows; one even blur | shadow colour and softness along its length | shadows take the scene's colour, sharp at contact |
| A glossy generated 3D product with floating fruit on a soft gradient | look at the stage | owner's verdict: reads as AI |
| Generated plate that reads as a photograph, not a designed sheet | is there a grid, a hierarchy, a text block? | all 18 plates from scene-only prompts |

## 5. Marks and illustration

Prevented by: words before shapes, and the module and clear-space unit written before construction (`marks.md`).

| Tell | Check | Number |
|---|---|---|
| A shape with no sentence behind it; a literal picture of the product | the idea sentence exists and is not the product | |
| A symbol added by habit | is there a reason a wordmark cannot carry it? | |
| Fine lines, many parts, gradients | grey-pixel share at 16 px; thinnest stroke | thin test mark 85% grey; solid marks 22 to 31%; published marks 7 to 34% |
| Symbol tiny or huge beside the name; gap by eye | symbol height and gap in letter heights | 7 official lockups: symbol 1.0 to 2.0, gap 0.22 to 0.46 |
| Round and flat parts on the same line | overshoot | 6 wordmarks: 1.2 to 1.8% |
| Clear space as "some padding" in pixels | is the unit a part of the mark? | 15 of 15 brands that publish a unit use a part of the mark |
| Shown only large, on white or a gradient | in-use mockups present? | |
| No one-colour or reversed version | versions present? | |
| A new style per illustration; one drawing scaled to every size | stroke weights and corners across a contact sheet | GitLab: one stroke per asset, 4 size tiers |
| Golden-ratio circles drawn over a finished logo as proof | does construction serve redrawing? | no source here gives a reason; not used |

## 6. Tool defaults against the professional's choice

| Tool default | What it gives | What professionals chose |
|---|---|---|
| Linear gradient with legacy colours | sRGB interpolation, grey middle | perceptual space (OKLCH) or pre-computed stops |
| Auto leading | 120% of the size everywhere | 120 to 145% body, tighter display, falling with size |
| UI-kit type ramp on any medium | steps of 1.1 to 1.2 | posters: two sizes 4 to 16 times apart |
| Model defaults for "a page" or "elegant" | Inter, purple on white; Playfair or Lora with an italic accent | a face chosen for the smallest size and the content's era |
| Font-pairing generators | candidate pairs | checked against real uses on Fonts In Use first |
| Drop Shadow layer style | one soft offset shadow | contact, occlusion and cast shadows coloured by the scene |
| Levels output | pure black and pure white | white kept off pure white when the scene has none (for example 0 / 235), Luminosity mode |
| Auto colour in Curves | darks to black, lights to white | "find dark and light colours" with swatches sampled from the background, Color mode, about 70% |
| Defringe, Remove White Matte | fixes semi-transparent edges only | a 2 to 3 px choke for an opaque fringe |
| One-click automatic harmonise | regenerated subject at lower resolution | judged at 100%, original masked back where it already matched; hard shadows and faces by hand |
| Logo spacing by eye | arbitrary gap and size | gap and size from the mark's own parts |
| Logo export | tight bounding box | clear space inside the bounding box |
| Vector Pathfinder run by script on a plain selection | silently nothing | applied to a group, expanded, geometry checked |

## 7. Cliches of the craft (replace the idea if it is one of these)

- A product in front of a big word (the owner's banned cliche).
- A big default sans word behind a product.
- A product on a soft gradient void with floating ingredients.
- A literal picture of what the company sells as its logo.
- A rendered "retro film poster": a soft shaded figure and a centred readable title.
- Every character of a story at the same size ("floating heads"; named in the press, not measured).
- Big number, small label and a gradient accent as the hero.
- A rounded card with a thick coloured left border; three equal cards.
