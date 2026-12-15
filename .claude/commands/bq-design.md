---
description: 'Stills studio (C25). Posters, covers, social graphics and carousels, ads, key visuals and hero images, logos and marks, illustration sets. Runs the creative loop: research the job, real directions for the owner to pick, build by the route each tool is good at, an independent judge beside the references, the owner''s verdict, a rule learned. Modes - the full loop (default), sketch, finish, judge. Stops for the owner''s pick, before any paid credit, and for the verdict.'
---

# /bq-design: a still that has an idea, not a template (C25)

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it (something people see: look at it rendered), say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

## Modes with their own playbook

When the first word he typed after the command is in this table, open that playbook (in a plugin install the path starts at `${CLAUDE_PLUGIN_ROOT}/`) and follow it in place of the steps below; the words after it are its arguments (`$ARGUMENTS` in the playbook).

| First word | For | Playbook |
|---|---|---|
| `deck` | slides, PowerPoint or HTML | `.claude/bequite/playbooks/deck.md` |

The engine is `bequite-human-taste` (the loop, the ladder, the judge). The craft is `bequite-graphic-design` (method, styles, mindsets, checks, finish). `bequite-image-direction` joins when a direction's route is to generate. `bequite-localization-rtl` joins for Arabic or bilingual work. `bequite-hooks-and-copy` writes the words on the piece. Websites and app screens go to `/bq-auto feature` or `/bq-ui variants`; films go to `/bq-motion`.

## Syntax

```
/bq-design "<brief>" [size=<w>x<h>|a3|4:5|1:1|9:16] [lang=en|ar|both] [refs=<file|folder|url>] [loop=quick|standard|flagship]
/bq-design                    continue the active design work from its next stage
/bq-design sketch             one cheap sketch per direction in directions.md, shown side by side
/bq-design finish <file>      the production finish of an existing plate or photo
/bq-design judge <file>       the independent judge on an existing piece (same as /bq-pack taste judge)
```

Examples: `/bq-design "Poster for a typography talk, A3, Arabic and English"` · `/bq-design "Logo for a juice shop" loop=flagship` · `/bq-design finish outputs/plate-03.png` · `/bq-design judge outputs/post-v2.png`.

## Steps (the full loop)

1. **Skills.** Load always `bequite-human-taste` and `bequite-graphic-design`; add `bequite-image-direction` when a route is generate or mixed, `bequite-localization-rtl` for Arabic, `bequite-hooks-and-copy` for any words on the piece.
2. **Work (deep size; quick and standard need no work folder).** If the active work is not this piece, start one (`/bequite work new "<brief>" type=design`). When the owner asked for the full loop, set the four creative gates in `gates.md` to pending: `REFERENCES_STUDIED`, `DIRECTION_SELECTED`, `JUDGE_DONE`, `HUMAN_TEST_PASSED`.
3. **Stage 0, route.** Name the job family (poster or cover or social graphic; mark or logo; key visual, hero or ad; illustration or icon set) and the loop size. Write the job card in `brief.md`: medium and size, viewing distance, smallest text, audience, market and language, the one action, the effect, everyday or flagship. For Arabic or bilingual work, the localization decisions (direction, digits, family, register) go on the job card now (`bequite-localization-rtl`); they move into the DNA at stage 3.
4. **Stage 1, references.** The family's method in `bequite-graphic-design/references/method.md`. Write the ranking criteria first, before looking at any reference, so the references do not set the bar after the fact. Then collect and keep the counts the method gives for this family (it overrides the engine's default table), juried and current work first, plus one weaker piece as the low anchor, measured with numbers. Write `references.md`. Tick `REFERENCES_STUDIED`.
5. **Stage 2, directions.** Skipped when the owner gave the direction; at standard size the directions are built thumbnails (`bequite-human-taste`, "Build then show"). As many directions as are truly different and good, never padded to a number and never cut to fit one. Each carries: the idea in one sentence, a named style and its AI imitation to avoid, the mindset card, the two references it leans on, the route (generate, by hand, or both, with the tools `.bequite/state/CAPABILITIES.md` lists and the cautions in `.bequite/state/MODEL_NOTES.md`), any deliberate rule break, time and cost. No `CAPABILITIES.md`: run `/bequite doctor` first. No `MODEL_NOTES.md`: copy the pack's template (`templates/bequite/state/MODEL_NOTES.md`) and treat every model as untested. Write `directions.md`. Show them. A flagship job is offered the sketch round (`sketch` mode) before the owner picks. **Stop until the owner picks.** Tick `DIRECTION_SELECTED` with the owner's words.
6. **Stage 3, system.** The chosen direction becomes constants before building: sizes and their ratio, faces with a job each, hues and the accent share, grid; for a mark, the module and clear-space unit. For the words: the fact sheet, the concept line and the register. Arabic or bilingual work carries the job card's localization decisions into the same place. Write them to `.bequite/design/DESIGN_DNA.md` or the work's `spec.md`.
7. **Stage 4, build by route.** Generate: the design-framed prompt, two or three prompts per concept, the raw board to the owner early, one change per round (`bequite-image-direction`). Never generated: logos, exact text, Arabic text, prices, dates, facts, real faces. Those are set by hand as live layers. Save prompts beside their images and label them AI-generated.
8. **Stage 5, look.** Render at real size, feed size and on a phone. Run the floors in the craft's `checks.md` and the tell sweep. Record in `evidence.md`.
9. **Stage 6, judge.** Run the `bq-judge` subagent in its own context with the piece, the five references, `directions.md` and the craft's ladder, checks and failure modes. Never the builder's notes. It writes `verdict.md`. Below the bar: one repair target per round, two rounds at most, then to the owner with the gap stated. Tick `JUDGE_DONE`.
10. **Stage 7, owner.** The piece beside its references in context (wall, feed grid, phone, app icon) and the verdict in five lines. **Stop for the verdict.** The owner's words go to `.bequite/state/TASTE_INBOX.md`. Tick `HUMAN_TEST_PASSED` only on the owner's yes.
11. **Stage 8, learn.** Log the judge's call beside the owner's in `.bequite/state/MODEL_NOTES.md`. Suggest `/bq-pack taste review`.

## Modes

| Mode | What it does | Stops |
|---|---|---|
| `sketch` | needs `directions.md`; one cheap sketch per direction (a thumbnail, a rough plate, a type lockup), labelled sketch, never delivered; shown side by side with one line each | for the owner's pick (`DIRECTION_SELECTED`) |
| `finish <file>` | `bequite-graphic-design/references/production.md` and `bequite-image-direction/references/finish-in-layers.md`: the plate as its own layer, regions split, generated look tamed, logo and facts and Arabic set live, one grain, export, label | before any paid credit; then the judge and the owner |
| `judge <file>` | the same steps as `/bq-pack taste judge`: references collected if missing, `bq-judge` in its own context, `verdict.md`, the verdict in five lines | the top level is the owner's to confirm |

## Hard stops (even in auto mode)

- **The owner's pick** of a direction (`DIRECTION_SELECTED`) in the deep loop. Auto mode stops here. It is met by his own words when he gave the direction.
- **Any paid credit:** the tool, the number of images, the cost and whose account, then a yes. A free tier is stated as free.
- **The owner's verdict** (`HUMAN_TEST_PASSED`).
- A change to the chosen direction during the build goes back to the owner.

## Honesty

- Learn a manner; never copy a piece, a brand's mark or a living artist's signature style.
- A brand's own logo is placed from its official file, never redrawn or generated.
- The report states the level and the evidence. It never says premium, professional or "looks human". Only the owner confirms the top level.
- References, screenshots and client material stay in the work folder and are never committed.

## Write back

`work/<id>/log.md` per stage · `references.md`, `directions.md`, `prompts.md`, `evidence.md`, `verdict.md` · `gates.md` · `.bequite/state/TASTE_INBOX.md` (the owner's words) · `.bequite/state/MODEL_NOTES.md` (one dated line per image model used) · `.bequite/state/LAST_RUN.md` · `.bequite/logs/AGENT_LOG.md`.

## What usually comes next
During the work: `/bq-design` (next stage) or `/bq-design sketch`. After `HUMAN_TEST_PASSED`: `/bq-pack taste review`, then `/bequite work close`. For a page in the same look: `/bq-auto feature`. For a film in the same look: `/bq-motion`. For posts around it: `/bq-content`.
