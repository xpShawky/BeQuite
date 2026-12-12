# Failure modes: how image models get designed work wrong

Each entry has a check that can fail and the decision or prompt line that prevents it. A single tell is noted. Two or more on one plate is a cluster: the plate goes back or is dropped (the engine's rule: judge the cluster, not a single tell).

Model behaviour ages fast. Every "the model does this" below is dated 2026-12 and is re-tested the week a new model ships. The evidence is one study's rounds plus vendor pages read on 2026-12-12.

## 1. Structure

### 1.1 A picture, not a design
- **Looks like:** a photograph or an illustration with words placed in it. No grid, no hierarchy, no margin, no place for the facts.
- **Check:** cover the words. Does the rest still read as a poster or cover, or as a photo?
- **Prevent:** the prompt opens with the artefact and the medium, then the structure (grid, margins, levels, a reserved empty band), then the concept. See `prompt-structure.md`.
- **Evidence:** 18 of 18 plates from scene-only prompts were judged pictures by the owner (2026-12-12).

### 1.2 Ignored ratio and crop
- **Looks like:** 16:9 when 4:5 was asked; letters that should be cut by the edges sit inside the frame.
- **Check:** measure the returned size; look at the edges.
- **Prevent:** write the ratio in the prompt text as well as in any menu. Plan the crop for the finish: generate with room and crop by hand.
- **Evidence:** both seen in the study (2026-12-12). Google's cloud docs: the ratio is taken from the prompt and falls back to 16:9 when unset (read 2026-12-12).

### 1.3 Centred and symmetrical
- **Check:** is the subject on the centre line with equal space on both sides, when the layout needs it to one side?
- **Prevent:** say where the subject sits and which part stays calm for the type ("subject in the right half, the left 45 % calm").

## 2. Space and set

### 2.1 Floating objects
- **Looks like:** fruit, splashes or parts frozen in mid-air around the product.
- **Prevent:** "everything resting on the surface, cut by a knife, juice on the board". Say what you want, not "no floating" (Google's guide: describe the wanted scene positively).

### 2.2 Gradient void
- **Looks like:** a soft radial or linear gradient behind the product, with no surface and no place.
- **Prevent:** name a real set: a named material (matte plaster, a wooden board, paper) in a named colour, often the product's own.
- **Evidence:** the owner named "a glossy 3D product with floating fruit on a soft gradient stage" as the AI look on a page hero (2026-12-11).

### 2.3 Light from everywhere
- **Looks like:** even soft light, no real shadow, no direction.
- **Prevent:** one source with direction, height, hardness and what its shadow does. Whether hard or soft comes from the kept references; vendors differ.

## 3. Surface

### 3.1 Plastic gloss and over-smoothness
- **Looks like:** every surface shiny and uniform; no fibre, no grain, no imperfection.
- **Check:** zoom to 100 % on the subject. Is there any texture a camera would catch?
- **Prevent:** name matte surfaces and the textures that prove it is real (condensation, fibres, paper grain, ink spread). In the finish, lower specular highlights and add one shared grain.
- **Evidence:** Photoroom, 2026-08-05: too smooth, glossy, flat or uniform reads as fake (read 2026-12-12).

### 3.2 A render where a photo was meant
- **Looks like:** a 3D-rendered product or 3D extruded type when the style named is photographic or printed.
- **Prevent:** name the medium ("a real photograph", "a screen print"). Drop plates that render anyway; a round of "no 3D" rarely fixes it (study, 2026-12).

## 4. The pasted product

When a real product photo is composited into a generated set, or a generated product into a real set:

| Tell | Check | Prevent |
|---|---|---|
| Light side | the product's lit side agrees with the set's light | flip when it carries no text; relight or regenerate when it does |
| Brightness | the product's brightest value is no higher than the set's nearby | match on a black-and-white view |
| Temperature | cool studio white on a warm set, or the reverse | match per channel to the set |
| Contact shadow | darker directly under the base than beside it | contact, occlusion and cast shadows, coloured from the scene |
| Fringe | a light ring around the edge | measure the ring; choke the mask 2 to 3 px |
| Drift | the product's print, shape or rim count differs from the real photo | the real photo is reference 1 with "stays exactly as in the photo"; composite the real print if it drifts |

Lab values for these are in `finish-in-layers.md` section 3.

## 5. Letters and text

### 5.1 Stock-like letterforms
- **Looks like:** "custom lettering" that is a known condensed grotesque or geometric sans.
- **Check:** could the letters be typed in a common font? Then they are not new.
- **Prevent:** describe how the letters are built, not that they are custom: what they are made of (glints, wakes, cut paper), their construction (round parts as perfect circles, ink traps, linocut edges), the weight change across the word. Expect partial success; the study's best plates were still close to known faces (2026-12-12). New lettering may need a hand on top.

### 5.2 Garbled or extra text
- **Looks like:** misspelled words, invented words in the background, fake small print.
- **Prevent:** "only these words" for display lettering that is part of the idea; "no other text, no logo, no watermark"; leave an empty band. Set every fact live. OpenAI's guide: ask for no extra text, then check spelling (read 2026-12-12).

### 5.3 Arabic from the model
- **Never accepted.** Letters that do not join, wrong forms, wrong direction. Arabic is set live in a real text engine (`bequite-localization-rtl`), whatever a vendor page says about multilingual text.

### 5.4 A generated logo
- **Never accepted**, even as a placeholder that might ship. The brand's vector file goes on top.

## 6. The cliches

| Cliche | Instead |
|---|---|
| A product in front of a huge word | no word in the picture; the page's or poster's type sits beside it (owner's verdict, 2026-12-12) |
| A plain default font made huge and called "type as image" | lettering built for the piece, or a type choice with a reason |
| A picture inside the letters (knockout) with nothing else | acceptable only with a second move that belongs to the idea (in the study: a weight ramp and a skyline biting into the letters) |
| Glossy splash compositions | real objects arranged into a meaning and photographed |
| A stock photo plus a thin font and white space | one calm image chosen for the idea, cropped on purpose |
| Literal illustration of the title (a moon because the title says night) | the idea sentence: what only this subject could show |

## 7. Process failures

- **Too many variants.** Stop at the first plate that passes.
- **Many changes per revision.** One change, and restate what stays.
- **Judging plates against each other.** Judge against the kept references and the named style.
- **Finishing before the owner sees the raw board.** Show the board first.
- **An unlabelled generated image in a delivered file.** The plate layer, the file name and any board say AI-generated.
