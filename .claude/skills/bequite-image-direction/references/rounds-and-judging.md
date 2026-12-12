# Rounds and judging

A generator never stops offering variants. The method keeps the rounds short, shows the owner a raw board early, and judges every plate against the kept references, not against the other plates.

## 1. How many

| Item | Range | Basis |
|---|---|---|
| Concepts per round | two or three, each one a different idea from `directions.md` | engine stage 2 |
| Prompts per concept | two or three | engine generation order, line 3 |
| Images per prompt | whatever the tool returns by default (often two to four); do not ask for more | STUDY |
| Revision rounds | two at most, then show what exists | engine judge protocol (one repair target per round, two rounds) |
| Plates in the study | 18 plates over two rounds, three concepts, at 4:5, 2026-12-12 | STUDY, one sample |

These are ranges from one study and the engine's own limits. They are not targets.

Stop at the first plate that passes the references and the failure check. A good plate does not need a better sibling.

## 2. The raw board, early

After round one, before any finishing:

1. Put every plate and the five kept references on one board, at the same height, in a grid.
2. Label each plate with its prompt id (A1, A2, B1) and "AI-generated". Label each reference with its source.
3. Show the board to the owner with one line per plate: keep, revise or drop, and why.

The owner sees raw material, not polished work. A wrong concept costs minutes at this point. In the study, the owner's verdict came from the raw board, and it changed the rule for every later prompt.

## 3. Judging a plate

Judge each plate against three things that exist before the round: the five kept references, the style named in `directions.md` (with its listed AI imitation), and the job card. Write one row per plate.

| Column | Question |
|---|---|
| Reads in one second | Shown for a second at the size it will be seen (feed size for a post, phone width for a hero), what is it about? |
| Is it a design | Does it read as the named artefact (a poster, a cover, a hero) or as a photograph? |
| The idea | Is the idea sentence visible without explanation? |
| The style | Is it the named style, or its AI imitation? |
| Merge or new form | Did the model merge elements, or draw a form the references do not have? |
| Tells | Which items from `failure-modes.md` are present, and where? |
| Verdict | keep, revise (with the one change), or drop |

Example rows from the study (2026-12-12, generic):

| Plate | Reads in 1 s | Design or picture | Merge | Tells | Verdict |
|---|---|---|---|---|---|
| a moon photo with a small caption | moon and words only | picture | none | stock night photo; came back 16:9 for a 4:5 request | drop |
| letters cut as windows onto one continuous sky | yes | partly | one sky through all letters solved a colour clash | picture-in-letters is a familiar knockout | revise: add a weight ramp across the letters |
| type sorts standing as a city skyline | yes | partly | sorts as buildings, a round sort as the moon | glossy 3D render, grey block soup | drop |

The builder's row is not the verdict. The engine's judge runs later on the finished piece, in its own context.

## 4. One change at a time

For a kept plate:

1. Name the one change: light direction, crop, the lettering's weight, the size of one element.
2. Restate what must stay: "Keep the layout, the paper, the two colours and the lettering. Change only ..."
3. Pass the kept image back as the input when the tool allows it.

Both vendors recommend this (Google: edit one part and leave the rest untouched; OpenAI: request one change and repeat the details to preserve, both read 2026-12-12). Several changes in one request make it impossible to say which one helped.

**When to restart instead.** Drift grows over many edits: the product changes shape, the palette slides, the lettering loses its idea. After two or three edits with drift, start a new conversation or job from the best image with the full prompt, not a chain of follow-ups. Google's guide gives the same advice for consistency (read 2026-12-12).

## 5. When the model ignores an instruction

| Ignored | What to do |
|---|---|
| Ratio | Write the ratio in the prompt text ("portrait 4:5") as well as in any menu. In the study, a tool returned 16:9 for a 4:5 request because it read the ratio from the text (2026-12-12). Google's cloud docs state that when the ratio is not set, the model takes it from the prompt and falls back to 16:9 (read 2026-12-12). If it is still wrong, crop or extend in the editor; do not spend a round on it. |
| Crop ("cut by both edges") | Ignored in the study (2026-12-12). Generate wider and crop by hand in the finish. |
| Exact text | Expected. Never fight it with rounds. Set the text live. |
| A product's print or shape | Composite the real product photo, or replace the drifted part from the real one. OpenAI's guide: if a part must stay pixel-identical, composite it. |
| "No 3D", "no gloss" | Say what you want instead: matte paper, fibrous flesh, a real board. If it still renders, drop the plate. |
| The same thing twice | Two failures of one instruction on one model: stop asking. Fix it in the finish and write a dated line in `MODEL_NOTES.md`. |

These behaviours are dated 2026-12. A new model may follow the instruction; it is re-tested the week it ships.

## 6. Saving

Each image is saved with:

- a file name that says what it is: `<concept><round>_<tool>_<take>_AI-generated.<ext>`;
- its exact prompt, the reference images used and their roles, the tool and model name as shown, the date, the ratio returned, and the cost;
- its verdict row from section 3.

The prompts live in `work/<id>/` as text (for example a `prompts.md`). The images live in the work folder and stay out of git when they contain client material or are large. The prompt file is the record when the images are not committed.

## 7. When to stop

- A plate passes the references and the failure check: stop generating and finish it.
- Two revision rounds are done: stop and show what exists, with the gap stated.
- The owner closes the topic: stop, even mid-round. Report what was generated and not judged, and what was left in the user's account.
- A paid offer or limit appears: stop and ask.
