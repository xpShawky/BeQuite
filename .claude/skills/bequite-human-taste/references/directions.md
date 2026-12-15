# Directions: the real ways to do the job, before any of them is built

Stage 2. Measuring references and then building gives work that is correct in the references' grammar and has no idea of its own. This stage puts the idea first and lets the owner choose while a wrong turn still costs minutes.

Why more than one, and why the idea: in a live test of 48 generated hero sections, the brief decided more than the model did, and where the brief left the layout open most models produced the same layout (21st.dev, 2026-10-21). A specific idea is what makes two pieces differ.

## 1. Rules

- **As many directions as are truly different and good, no more and no fewer.** Often that is two to five. If the job honestly has one strong answer, show one and say why the others were dropped. If ten are good, show ten, grouped so the owner can scan them. Never pad to reach a number and never cut a good one to fit a number.
- Directions differ in the **idea**, not in colour or font. Two directions with the same idea in different styles count as one.
- Before showing, drop the first, most obvious idea unless it survives the tests in section 3; the first idea is usually the one everyone has.
- Every field is filled from a named file. A field that could have been written without opening the file is redone.
- The project's own DNA files outrank the pack's defaults. A direction that breaks a house rule says so.
- No final output before the owner picks. In auto mode the run stops here.

## 2. The fields

Write `work/<id>/directions.md` with one block per direction. The route field reads two project files: `.bequite/state/CAPABILITIES.md` (if it is missing, run `/bequite doctor` first) and `.bequite/state/MODEL_NOTES.md` (if it is missing, copy the pack's template `templates/bequite/state/MODEL_NOTES.md` and treat every model as untested).

```
### Direction A: <a name of two or three words>
Idea: <one sentence; what the piece shows or says that only this subject could>
Style: <the name from the craft's styles.md> | its AI imitation to avoid: <from the same entry>
Mindset: <card name from the craft's mindsets.md> | its first rule here: <one line>
Leans on: <reference 1>, <reference 2> from references.md, and what is taken from each (a number or a move, not "the feel")
Route: <generate | by hand in code | design program | real photo | mixed>, with the tools from CAPABILITIES.md and the caution from MODEL_NOTES.md
Breaks on purpose: <none | the check, why, and who else does it>
Risk: <the failure mode this direction sits closest to>
Time and cost: <minutes; credits if any>
```

Then one line: which direction the agent recommends and why, and what would change its mind.

## 3. Testing the idea sentence

- **Swap test:** put another brand or subject in the sentence. If it still works, it is a category line, not an idea.
- **Only-this-subject test:** the idea uses something true about this subject: a fact, a shape, a place, a habit of its audience.
- **Not the cliche of the craft:** each craft's `failure-modes.md` lists the moves everyone makes (a product in front of a big word; a centred headline over three cards). An idea that is one of those is replaced.

## 4. The sketch round (on request, and offered for every flagship job)

One cheap sketch per direction, shown together before any is finished. A flagship job is offered this round before the owner picks; for other sizes it runs when the owner asks.

| Craft | A sketch is |
|---|---|
| poster, key visual, social graphic | one low-resolution generated plate or a grey-box layout with the real words |
| page | the first screen as a grey-box at desktop and phone width, with the real headline |
| film | three style frames, or a ten-second animatic with the voice line |
| copy | the hero block only: headline, subhead, the one action |
| logo or mark | the lockup in black on white at 16 px and at full size |

A sketch takes minutes. It is labelled as a sketch and never delivered.

## 5. Showing the owner

One message: the blocks (or sketches) side by side, one line each, the recommendation, and the question "which one, or a mix". With more than five, group them by kind of idea and name the two or three the agent would build first. The owner's answer in their own words goes to the work log. Tick `DIRECTION_SELECTED`.

A mix is allowed when the owner names what to take from each. The mixed direction is written as a new block before building.

## 6. The quick loop

For one post or one section: one line per idea in chat (as many as are good), each with its style and route, and the owner's pick. No file beyond a line in the work log.

## Build then show

Words are a poor way to pick a direction: the owner cannot see them. Where building is cheap, show real thumbnails and let him pick on pictures.

- **Cheap to build** (a poster, a cover, a social graphic, a key visual, a page's first screen, a block of copy): 2 to 4 ideas made in parallel, one worker each. A still is one low-resolution plate from an image model on a plan that costs nothing more, or a rendered layout with the real words. A hero is the first screen rendered at desktop and phone width with the real headline. One contact sheet, one line under each (the idea, what it leans on, the route), and the recommendation. The losers are not finished.
- **Expensive to build** (a film, 3D, paid generation, a screen with many states): the pick is made in words plus the cheapest true picture, one styleframe or a free sketch, before any paid or long step.

None of this applies when the owner gave the direction: then there is one direction, his, and it is built whole. Unchanged: the stop before paid credit; plates come from image models and are not hand-built first; logos, exact text, Arabic lettering and faces are never generated; thumbnails are marked as sketches and never delivered.
