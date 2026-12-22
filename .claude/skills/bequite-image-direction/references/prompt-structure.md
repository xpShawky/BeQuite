# Prompt structure: a design-framed prompt

An image model plans the picture from the first words it reads. If those words describe a scene, it returns a photograph of that scene. If they name a designed artefact, it plans a sheet with structure. The order below puts the artefact first and the subject after it.

Tags used here: **VENDOR GUIDE** (the model maker's own page), **VENDOR** (a tool seller's advice, test before trusting), **STUDY** (observed in the 2026-12 rounds), **INFERENCE** (reasoned, not tested).

## 1. The order

| # | Part | What to write | Why | Basis |
|---|---|---|---|---|
| 1 | Artefact and medium | what is being made and how it is shown: "a printed typographic poster, graphic design, two-colour screen print on paper"; "a website hero photograph for a premium campaign" | without it, the model composes a photograph | STUDY (18 of 18 plates read as pictures when it was missing, 2026-12-12) |
| 2 | Use and intent | where it lives and what it must make people do: "the first screen of an ordering page, the visitor should want the drink" | the model plans differently when it knows the purpose | VENDOR GUIDE (Google: explain the purpose; OpenAI: name the subject and intended use) |
| 3 | Structure (designed work only) | grid, margins, levels of hierarchy, where the image sits, where the text block will go: "6-column grid, generous margins, a reserved empty band at the foot for the event text" | this is what turns a picture into a design | STUDY, INFERENCE |
| 4 | Subject | the exact subject and what it is doing; for a product, the materials and the details that must survive | the more specific, the more control | VENDOR GUIDE (Google: be hyper-specific; Google Cloud: concrete visual attributes instead of generic subjects) |
| 5 | Set and props | the surface as a named material, the background as a named colour and material, at most two props, each with a reason in the idea | a vague set becomes a gradient void | VENDOR (one surface, one light, one angle), STUDY |
| 6 | Light | one source: direction, height, hardness, colour temperature, and what its shadow does | light left out gives flat, even, generic output | VENDOR GUIDE (Google camera and lighting language), VENDOR |
| 7 | Camera | lens and angle as cues: "85 mm, three-quarter view from slightly above" | camera terms steer the look; they are cues, not a physical simulation | VENDOR GUIDE (OpenAI) |
| 8 | Texture | what proves it is real or printed: paper grain, ink spread, halftone, condensation, fibres, small imperfections | over-smooth surfaces read as generated | VENDOR (smooth, glossy, uniform reads as fake) |
| 9 | Composition and ratio | the ratio written in the prompt text, where the subject sits, what is cropped, the safe area for a phone crop | some tools read the ratio from the text and fall back to a default when it is unset | VENDOR GUIDE (Google Cloud: ratio from the prompt, else 16:9), STUDY |
| 10 | Numbered references | "image 1: the exact product to reproduce; image 2: the light and set to follow" and what must stay the same | the model combines inputs by the roles you give them | VENDOR GUIDE (OpenAI: number each input by purpose; Google Cloud: bind each image's role) |
| 11 | What to avoid, said as what to do | "a clean real tabletop, everything resting on it" rather than "no floating fruit"; then a short list of exclusions: no extra text, no logos, no watermark | positive description steers better than a list of "no" | VENDOR GUIDE (Google: semantic negative prompts; OpenAI: state exclusions) |
| 12 | Text added later | "leave the lower band empty; the text is set afterwards"; only display lettering that is part of the idea is quoted, with "only these words" | generated text drifts; exact text is set by hand | VENDOR GUIDE (OpenAI: check spelling), STUDY |

Order matters most for parts 1 to 3. Parts 4 to 12 can be labelled sections. OpenAI's guide suggests labelled sections (scene, subject, details, constraints) for complex requests and says readability matters more than the format (read 2026-12-12).

Vendors disagree on light. One product-photo vendor recommends soft even light with no harsh shadows; the study's kept references used one hard sun with long shadows. Light is a direction decision taken from the kept references, not a default.

## 2. Two rules that sit beside the order

- **Read it back against the idea sentence.** If the idea is not in the prompt, the model cannot find it. A prompt that would work for another brand fails the engine's swap test before any image exists.
- **No living artist's name as a style.** Describe the manner: medium, era, print process, the kind of grid. A juried award can be named as a level ("the level of a type directors' club winner") because it describes a standard, not a person.

## 3. Pair 1: a poster

Job: a printed poster for an evening talk on typography. Idea: the moon over a river writes the title.

**Before (scene only, the kind of prompt that produced pictures in the study):**

> Award-winning poster for a typography talk, cinematic and graphic at once. Idea: the river writes the title. Night photograph from a high bank over a wide river, the moonlight on the water spells the two-word title, city lights on the far bank, long-exposure photographic realism.

What comes back: a night photograph with words in it. Nothing in the prompt says grid, hierarchy, margin, print or where the facts go.

**After (design-framed):**

> A printed typographic poster for a design talk, graphic design, portrait 4:5. Flat layout on a 6-column grid with generous margins, three levels of hierarchy, the lettering is the picture. Leave a quiet empty band in the lower left for the event text, which is added later. Concept: the river writes the title. The upper two thirds is a duotone photograph of a black river at night, printed in silver ink on deep indigo paper, cropped hard by the grid. In it, the moon's reflection on the ripples forms custom lettering of the title, drawn for this poster, across four columns. Print feel: two-colour screen print, visible halftone, paper texture. Only the two title words, no other text, no logo.

The difference: the artefact and the medium come first; the structure (grid, margins, hierarchy, reserved band) comes before the concept; the photograph becomes one element inside a designed sheet. The "after" was written at the end of the study and was not generated (2026-12-12). It is a pattern, not a proven result.

## 4. Pair 2: a product hero image

Job: the first screen of an ordering page for a small food shop. Idea: whole fruit, cut to order. The brand's real cup photo is available.

**Before:**

> A delicious fruit cup with fresh fruit pieces flying around it, splash, vibrant orange gradient background, studio lighting, 3D render, high detail, 8k.

What comes back: a glossy render, fruit floating in the air, a gradient void, even light from everywhere. Every part of it is on the failure list.

**After:**

> A website hero photograph for a premium small food shop, photographed for a campaign, landscape 16:9, subject in the right half, the left 45 % calm for the page headline, which is added later. Image 1 is the exact cup to reproduce: its shape, its clear rim and its printed pattern stay exactly as in the photo. On a matte plaster set painted in the mango's own orange: a whole ripe mango, one half cut into cubes, and the cup filled with those same cubes, all resting on the surface with a little moisture on the board. One low, hard late-afternoon sun from the left; long, crisp shadows falling to the right on the set. 85 mm, three-quarter view from slightly above. Fibrous fruit flesh, condensation beads on the cup, a few small imperfections, fine film grain. No text, no logo, no watermark, nothing in the air.

A prompt of this shape was run with the brand's photo as reference 1 and finished in an image editor in the study (2026-12-12). The owner's verdict on it was not received, so the result is not claimed as proved.

## 5. Short follow-up prompts

After round one, the prompt is not rewritten from scratch. A follow-up names one change and what stays: "Keep the layout, the lettering and the paper. Change only the moon: larger, upper left, engraved in two colours." Google's guidance recommends short follow-ups of this kind (read 2026-12-12). See `rounds-and-judging.md` for when to restart instead.
