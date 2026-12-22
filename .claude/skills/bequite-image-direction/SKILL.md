---
name: bequite-image-direction
description: Art-directs an image model for designed work - poster and cover plates, key visuals, hero images, mood frames and in-between shots for film. Writes a design-framed prompt (artefact and medium first, then the concept, light, camera, texture, composition and numbered references), runs short rounds judged against the kept references with one change at a time, then splits the chosen plate into layers and sets the logo, exact text, facts and any Arabic by hand. Use when the user says "generate a hero image", "make the poster with an image model", "write me the prompt", "art-direct the image model", "make a key visual" or "the generated image looks like stock or like AI", and at stage 4 of bequite-human-taste whenever a direction's route is generate. Not for logos and marks, UI, exact text, facts or a real person's face.
last_verified: 2026-12-12
sources:
  - https://developers.googleblog.com/en/how-to-prompt-gemini-2-5-flash-image-generation-for-the-best-results/  # Google's guide (2025-08-28): context and intent, hyper-specific, semantic negatives, camera language, edit one part and keep the rest, restart on drift (read by the study 2026-12-12 and again today 2026-12-12)
  - https://developers.openai.com/api/docs/guides/image-prompting  # OpenAI's image prompting guide: name subject and intended use, number each input by role, one change per edit while restating what stays, state exclusions, check spelling, camera terms are cues, composite what must stay pixel-identical (read today 2026-12-12; the study read the earlier cookbook guide the same day)
  - https://docs.cloud.google.com/vertex-ai/generative-ai/docs/multimodal/gemini-image-generation-best-practices  # aspect ratio is taken from the prompt and falls back to 16:9 when unset; bind each reference image to a role; short follow-up edits (read today 2026-12-12)
  - https://deepmind.google/models/nano-banana/prompt-guide/  # name the medium (illustration, photograph, watercolour); put the aspect ratio and format in the prompt; quote on-image words (read today 2026-12-12)
  - https://www.photoroom.com/blog/how-to-make-ai-product-images-look-real-for-e-commerce  # vendor, 2026-08-05: too smooth, glossy and uniform reads as fake; light side must agree; missing contact shadow floats (read by the study and again today 2026-12-12)
  - https://lumalabs.ai/news/ai-product-photography-prompts  # vendor, 2026-08-13: one surface, one clearly described light, one angle; keep the exact product design (read by the study and again today 2026-12-12)
  - .claude/skills/bequite-human-taste/references/route-by-strength.md  # the seven-line generation order this skill expands
---

# bequite-image-direction

The agent brings the idea and the taste. The model makes the plate. The agent judges, asks for one change at a time, splits the result into layers and sets the exact parts by hand. This skill is the full method behind the seven-line "generation order" in `bequite-human-taste` (`references/route-by-strength.md` section 2). It does not repeat that engine's loop, ladder or judge.

## When to use

- A direction in `directions.md` names the route "generate" or "mixed": a poster or cover plate, a key visual, a page hero, a mood frame, an in-between shot for a film (with `bequite-motion-director`).
- The owner asks for a prompt, or says a generated image looks like stock, like a render, or "like AI".
- Not for: logos and marks, UI, charts, exact text, prices or dates, a real person's face. Those take another route (`route-by-strength.md` sections 1 and 3).
- In the deep loop, not before the engine's stages 1 and 2. At quick and standard size the owner's direction, his reference or the idea sentence is enough. A prompt cannot supply a missing idea: with no idea and no reference at all, write the idea sentence first or ask for one.

## Procedure

1. **Check the inputs.** `references.md` holds five kept references. `directions.md` holds the picked direction with its idea sentence and named style. For a brand's product, the brand's own photo is at hand as reference 1; if it is a straight view, cut it out and generate nothing (`references/real-products.md`). In the deep loop, if any is missing, go back to the engine; at quick and standard size the owner's direction, his reference or the gold pieces stand in for them.
2. **Read the model notes.** Open `.bequite/state/MODEL_NOTES.md` for the model about to be used. A model with no dated notes is untested: say so to the owner and keep the first round small.
3. **Write the design-framed prompt.** Follow `references/prompt-structure.md`: the artefact and its medium first, then use and intent, subject, set and props, light, camera, texture, composition and ratio, numbered references with roles, exclusions phrased as what to do, and a reserved empty area where the text goes later. Read the prompt back once against the idea sentence: is the idea in it?
4. **State the cost.** Before any paid round: the tool, the number of images, the credit or money cost, and whose account. Wait for a yes. A free tier is stated as free.
5. **Round one.** Two or three prompts per concept. Up to three concepts in one round keeps the board readable; more concepts run as further rounds. Save each image beside its prompt, labelled AI-generated. Build the raw board (plates beside the five references at the same size) and show it to the owner early, before any finishing. See `references/rounds-and-judging.md`.
6. **Judge and revise.** Judge each plate against the kept references and the chosen style, not against the other plates. Keep, revise or drop, with one line of reason. For a kept plate, change one thing and restate what must stay. Two revision rounds at most; then stop and show what exists.
7. **Check the failure modes.** Run `references/failure-modes.md` on every finalist. A cluster of two or more tells sends the plate back or drops it.
8. **Finish in layers.** Follow `references/finish-in-layers.md`: the plate as its own named layer, regions split, the generated look tamed, the logo, facts and any Arabic set as live elements, one grain over all, export, and the label.
9. **Hand back to the engine.** The finished piece goes to the engine's look, judge and owner stages. Write one dated line per model to `MODEL_NOTES.md`: what it did well, what it ignored, and the evidence.

## Decision index

| The decision | Open |
|---|---|
| which words open the prompt, and in what order | `references/prompt-structure.md` section 1, rows 1 to 3 |
| how to hand the model a product photo or a style image | `references/prompt-structure.md` section 1, row 10 |
| how many prompts and images, and when to stop | `references/rounds-and-judging.md` sections 1 and 7 |
| keep, revise or drop a plate | `references/rounds-and-judging.md` section 3 |
| the model ignored the ratio, the crop or the text | `references/rounds-and-judging.md` section 5 |
| the plate looks like a photo, a render or stock | `references/failure-modes.md` sections 1 to 3 |
| the product looks pasted | `references/failure-modes.md` section 4, `references/finish-in-layers.md` section 3 |
| a shop's or a brand's real products, one or a whole set | `references/real-products.md` |
| where the logo, the facts and any Arabic go | `references/finish-in-layers.md` section 4 |

## Never generated

- Logos, marks and wordmarks, including the brand's own.
- Exact text in any language. Arabic text above all (`bequite-localization-rtl` sets it live).
- Prices, dates, places, names and any other fact.
- A real person's face, or a likeness of a real person.
- A product's printed label or packaging copy that must be right. Generate the scene; composite the real product photo or replace the drifted print by hand.
- Anything the owner said must be exact.

A model may draw display lettering that is part of the image (a title made of light or of objects). It is checked letter by letter, and every fact around it is set live.

## Worked example (2026-12-12, a poster for a typography talk)

- **Before:** two hand builds of the poster (the full stop becomes the moon; night falls across the title). Owner: closer, but the two letter colours do not belong together, and nothing is merged.
- **Route:** generation first, through one image model in a signed-in web tool, at no credit cost on the owner's plan. Three concepts, two rounds, 18 plates at 4:5, two per prompt.
- **Better than the hand builds:** it merged elements in one move (a dotted trail from the baseline up to the moon; a city skyline biting into the letters; moonlight on water forming letters). It gave real texture and light (paper, ink spread, an engraved moon, a dusk sky). One sky running through all five letters made their colours belong together, which solved the owner's point.
- **Worse:** the letterforms stayed close to stock faces. It ignored "cropped at both edges". Once it returned 16:9 for a 4:5 request, because the tool read the ratio from the prompt text, not from the menu.
- **Finish:** two finalists were split into layers in an image editor, the facts set live, one grain over all. That finish was not judged, because the owner stopped the round first.
- **Verdict:** every plate read as a picture, not a design. The prompts described a scene ("a night photograph over a river, the moonlight spells the title") and never named the artefact. The rule now opens every prompt: name the artefact and the medium first. The before-and-after pair is in `references/prompt-structure.md`.

Model behaviour in this example is dated 2026-12. It is re-tested when a new model ships.

## Quality gate

Each line can fail.

- The first clause of every saved prompt names the artefact and its medium ("a printed poster, graphic design", "a website hero photograph").
- Every saved prompt contains the idea sentence's subject, a named light source and a ratio.
- Every generated image is saved next to its prompt, its round and its verdict, and its file name or layer name says AI-generated.
- The raw board was shown to the owner before any finishing work.
- No plate went more than two revision rounds; every revision names one change and what stays.
- The finished file holds the plate as a separate named layer, and the logo, facts and any Arabic as live layers on top.
- No generated text, logo or fact survives in the delivered piece. Generated display lettering, if kept, is spelled right.
- The cost was stated, and the owner said yes, before each paid round.
- `MODEL_NOTES.md` has a dated line for each model used.

## Boundaries

- The user's signed-in tools (a chat app, an image tool in their browser): generate and download only. Never change settings, plans or defaults; never share, publish or delete a project or an image; never accept a paid offer. Say what was left in their account.
- Credits are the user's money. Say the cost before a paid round and wait for a yes. When a tool asks to spend credits mid-round, stop.
- Label every generated image as AI-generated: in the file name, the layer name and any board. A client gets a demo visual labelled as such until a real shoot or the owner decides otherwise.
- No real faces and no likeness of a real person. No living artist's name as a style instruction; describe the manner (medium, era, technique) instead.
- Client photos used as references stay out of git and in the work folder.
- The skill never says a piece is premium or human-made. The engine's ladder and the owner decide the level.
