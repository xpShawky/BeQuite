# Route by strength: which tool makes which part

Stage 2 names a route and stage 4 follows it. No tool is the first choice or the last resort in general. Each is used for the part it is measurably good at.

## 1. The routes

| Route | Good at | Weak at | Use it for | Not for |
|---|---|---|---|---|
| Image generation | merging elements in one move; real light, texture and depth; one colour source across the whole piece | letterforms stay close to stock faces; exact text; exact crops and ratios; it composes a photograph unless the prompt names the artefact | key visuals, poster and cover plates, hero images, mood frames, in-between shots | logos and marks, any exact text, Arabic text, a real person's face, facts (prices, dates), UI |
| Code (HTML, CSS, SVG, canvas) | exact type and layout, real text, responsive behaviour, repeatable systems | drawn lettering, organic texture, merging type with image; nothing is seen until it is rendered | pages, UI, type-led layouts, charts, the exact layer over a generated plate | illustration that needs a hand |
| Design program by script (image editor, vector editor, compositor) | compositing real photos, colour matched to the scene, vector construction from numbers, print output | speed of first ideas | finishing a generated plate in layers; marks and lockups; film | exploring ten ideas |
| Real photo or real screenshot | truth: the actual product, place or screen | may not exist, or not at the needed quality | the product itself, proof, UI in context | a concept the camera cannot give |
| 3D render | a product that must turn or be lit exactly | time; the rendered-on-a-gradient look | product films, turnarounds | a food or lifestyle image where a render reads as fake |
| Stock or library | speed | sameness; licence terms | backgrounds, secondary images, with the licence checked | the hero of a flagship piece |

"Generated images are a last resort" is no longer the rule. For designed stills, generation comes first when the plate is the hard part, and the exact parts are set by hand on top.

## 2. Generation: the order that works

1. Visual feeding and one idea come first (stages 1 and 2). A prompt cannot supply an idea that is missing.
2. The prompt names the **artefact and its medium** before the concept: "a printed typographic poster, graphic design, with a grid, a hierarchy and a text block". Without it the model returns a picture. Measured: 18 plates from scene-only prompts were all judged pictures, not designs.
3. Two or three prompts per concept. The raw board goes to the owner early.
4. Change one thing at a time and restate what must stay.
5. For a brand's product, its own photo is reference 1.
6. The chosen plate is split into layers; the logo, the facts and any Arabic are set live on top; one grain over all.
7. Every generated image is saved with its prompt and labelled AI-generated.

The full method (prompt structure, rounds, judging a plate, the finish in layers, failure modes) is the `bequite-image-direction` skill.

## 3. Never generated

Logos and marks. Exact text in any language, and Arabic above all. Real people's faces. Prices, dates and other facts. Anything the owner said must be exact.

## 4. Code-drawn work must be looked at

Lettering and layout written as code are invisible to the builder until rendered. After every build: render at real size, look at the image (not the code), and look again at phone width. Two letters in two colours can be correct in the stylesheet and wrong to the eye.

## 5. Model notes

`.bequite/state/MODEL_NOTES.md` holds dated notes on what each model family did well and badly in this project (for example: "image model, 2026-12: one sky through all letters solved a colour clash that two hand-picked colours caused; letterforms stock-like"). Rules:

- A note has a date, the job and the evidence. No note from memory.
- When a new model ships, its notes start empty. Re-test the cheapest jobs the same week; change a default only after two weeks of passes.
- The routes in `directions.md` quote the note they rely on.

Sources: the 2026-12 poster rounds (hand builds beside generated plates, the owner's two verdicts); `.claude/bequite/docs/architecture/REFERENCE_FIRST.md` section 8 for the options board built from what the machine has.
