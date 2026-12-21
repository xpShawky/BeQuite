# Route by strength: which tool makes which part

Stage 2 names a route and stage 4 follows it. No tool is the first choice or the last resort in general. Each is used for the part it is measurably good at.

## 1. The routes

| Route | Good at | Weak at | Use it for | Not for |
|---|---|---|---|---|
| Image generation | merging elements in one move; real light, texture and depth; one colour source across the whole piece | letterforms stay close to stock faces; exact text; exact crops and ratios; it composes a photograph unless the prompt names the artefact | key visuals, poster and cover plates, hero images, mood frames, in-between shots | logos and marks, any exact text, Arabic text, a real person's face, facts (prices, dates), UI |
| Code (HTML, CSS, SVG, canvas) | exact type and layout, real text, responsive behaviour, repeatable systems | drawn lettering, organic texture, merging type with image; nothing is seen until it is rendered | pages, UI, type-led layouts, charts, the exact layer over a generated plate | illustration that needs a hand |
| Design program by script (image editor, vector editor, compositor) | compositing real photos, colour matched to the scene, vector construction from numbers, print output | speed of first ideas | finishing a generated plate in layers; marks and lockups; film | exploring ten ideas |
| Real photo or real screenshot | truth: the actual product, place or screen | may not exist, or not at the needed quality | the product itself, proof, UI in context | a concept the camera cannot give |
| 3D render | real objects with one light and one shadow direction across a whole page; a product that must turn | time; the rendered-on-a-gradient look | page objects cut out on their real ground, product films, turnarounds | people; food floating in nothing (it needs a place, something it hangs from or stands on, and a comparison with a photograph) |
| Stock or library | speed | sameness; licence terms | backgrounds, secondary images, with the licence checked | the hero of a flagship piece |

"Generated images are a last resort" is no longer the rule. For designed stills, generation comes first when the plate is the hard part, and the exact parts are set by hand on top.

## 1a. Use what the machine has, then offer one step up

Before choosing a route, look at what is installed (3D, photo, vector and film programs, their versions, the graphics card, free disk) and at the connected tools. Build with the strongest route that is already there. The owner may not know it exists, so say which one you used.

| The piece needs | Works with free tools | The step up, when it is installed or he agrees |
|---|---|---|
| real objects, materials, light | Blender, run without its window | Cinema 4D with Redshift: product and motion-graphics finish |
| a place to walk through, a long camera move, a live configurator | Blender | a real-time engine such as Unreal: films, walk-throughs, showrooms; heavy on disk, and not something an ordinary web page can carry |
| merged photographs, retouching, grade | code and an image library | Photoshop by script, in layers he can edit |
| a mark, drawn lettering, print shapes | SVG | Illustrator by script |
| a film | code-rendered video | After Effects by script |
| an object the visitor turns | frames rendered in advance | a live 3D scene in the page |

**The offer.** When a step up would clearly lift this piece, say it once, in one line, with what it adds here, its price, its disk and its time: "I built this in Blender. For a walk through the showroom, Unreal would do it live; it is free to start and needs a large download." Then carry on with what is there; the work never waits for the answer, and nothing is installed or bought without a yes. The same line covers a typeface or a photo shoot. A stronger program improves the finish, never the idea: if the sentence is weak, fix that first.

Many of these programs now ship their own connection for agents (checked December 2026: Unreal from 5.8, experimental; Cinema 4D from 2026.4, off until switched on). Check the maker's current page before promising it.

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
