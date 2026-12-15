---
description: 'Motion film studio (C18). Direct a product launch film, promo, ad, reel, explainer or kinetic-type piece like a motion director: references, script and beats, style lock, tool choice and render plan, animatic, build rounds, voice and sound, render and QC, platform recuts, launch posts and a making-of guide. Plan first; stops before paid credits, the final render and any posting. Tool-neutral (After Effects, Remotion/HyperFrames, Blender, DaVinci Resolve, AI video are adapters).'
---

# /bq-motion - direct a film, not "make an animation" (C18)

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it (something people see: look at it rendered), say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

The director brain is the skill `bequite-motion-director` (phases M0-M9, hard stops, honesty rules). Craft: `bequite-kinetic-type` (moving text, Arabic/RTL), `bequite-sound-voice` (voice, music, SFX, mix), `bequite-render-pipeline` (engine choice, adapters, render plan, QC). Reference films: `motion-library/` (repo of the user's studied references; `INDEX.md` first).

## Syntax

```
/bq-motion "<idea>" [length=30s] [aspect=16:9,9:16] [lang=en|ar] [refs=<file|folder|url>] [engine=auto|ae|remotion|blender|resolve|ai]
/bq-motion                     continue the active motion work from its next phase
/bq-motion M<n>                jump to a phase of the active motion work (gates still apply)
/bq-motion study <file|folder|url>   study reference films into motion-library: measure (film_study + transcribe + director_sheet), breakdown, TECHNIQUES + INDEX rows, move to inbox/old
/bq-motion lab <technique>     try one technique for real (smallest test in AE / Premiere / Blender / code / Flow), measure it, log worked or failed in motion-library/LAB.md
/bq-motion recut <platform>    extra delivery recut (9:16, 1:1, 4:5, a 15 s cut ...)
/bq-motion post                launch posts + comment-to-DM plan + making-of guide (M9)
/bq-motion status              phase, motion gates, open notes, next step
```

Examples: `/bq-motion "Launch film for our app, Apple-style, 45s, 16:9 + 9:16"` · `/bq-motion "Reel for our clinic booking app in Arabic" lang=ar` · `/bq-motion study motion-library/inbox/New/` · `/bq-motion lab "position-locked colour-swap cut"`. Study and lab follow `bequite-motion-director/references/learning-orchestra.md` (the crew, the study loop, the lab loop, write-back).

## Steps

1. **Skills.** Load (always `bequite-motion-director`; add kinetic-type, sound-voice, render-pipeline, writing-dna, localization-rtl, presentation-builder as the phase needs).
2. **Work.** If the active work is not a `motion` work, create one (`/bequite work new "<idea>" type=motion`), which turns the motion gates on in `gates.md`. Everything this command makes lives under `.bequite/work/<id>/` (`brief.md`, `research.md`, `spec.md`, `plan.md`, `tasks.md`, `review.md`, `evidence.md`, `assets/`, `outputs/`).
3. **Run the next phase** per `bequite-motion-director`:

| Phase | Output | Stops for the user |
|---|---|---|
| M0 Brief | `brief.md`: goal, audience, the one feeling, platforms, length, budget/credit ceiling, assets, what the product really does today, tools on this machine | asks only the questions that change the plan |
| M1 References | `references.md`: juried work from `motion-library/INDEX.md` and new studies, five kept plus a low anchor, measured (cuts, move durations, holds) and ranked | `REFERENCES_STUDIED` |
| M2 Directions, then script + beats | `directions.md`: as many directions as are truly different and good, never padded to a number and never cut to fit one; then script, story shape, beat sheet (≤ 3 s per beat), per-line type treatment, honesty check | ✋ `DIRECTION_SELECTED` · ✋ `SCRIPT_APPROVED` |
| M3 Style lock | styleframes of the same key frame, as many as are truly different and good (never padded or cut to a number), checked at phone size → Motion DNA, every line with its source | ✋ `STYLE_LOCKED` |
| M4 Tool + render plan | engine per shot with reasons, render plan, disk/GPU budget, every paid credit priced | ✋ `RENDER_PLAN_APPROVED` |
| M5 Animatic | timing with a free scratch voice; stills + contact sheet; one gold-example shot finished to the Motion DNA and approved before any batch of shots is built | ✋ the gold example |
| M6 Build rounds | contact sheet + phone-size preview per round; version table; `bq-judge` on a frame strip before picture lock | `JUDGE_DONE` · ✋ `PICTURE_LOCKED` |
| M7 Voice + sound | auditions in the mix, music edit to picture, sparse SFX, master −14 LUFS | ✋ before any paid credit · ✋ `AUDIO_APPROVED` |
| M8 Render + QC | ✋ yes before the full master; QC commands + output in `evidence.md` | `FINAL_QC_PASS` |
| M9 Delivery | real recuts per platform (reframed, not letterboxed), captions, posts (Instagram, TikTok, Facebook, LinkedIn), comment-to-DM plan, making-of guide | ✋ `DELIVERY_APPROVED` · the user does all posting |

4. **The creative loop.** The phases are the stages of `bequite-human-taste`: M0 is stage 0 (at deep size, set the four creative gates to pending), M1 is stage 1, M2 opens with stage 2 (the owner's pick of a direction is `DIRECTION_SELECTED`), M3 is stage 3, M4 to M6 are stages 4 and 5, and before picture lock the `bq-judge` subagent runs in its own context on a frame strip with cut times and move durations, the five references, `directions.md`, the Motion DNA and the motion ladder, never the builder's notes (stage 6, `JUDGE_DONE`). M8 is stage 7 (`HUMAN_TEST_PASSED` on the owner's words) and M9 ends with stage 8 (`/bq-pack taste review`). **Gold example first:** one finished shot is approved before any batch of shots is built.
5. **Plan before a film is built.** A film is expensive to build, so the run stops for a yes at M2 (the direction and the script), M3 and M4, unless the owner gave the script and the style or said to go straight through; it always stops at paid credit, the final render and every other ✋.
6. **Before you claim a phase is done**, show the evidence: contact sheet paths, preview paths, QC command + output. A phase without evidence stays open.

## Honesty and safety

- Never show a feature, number or result the product does not have today; official logos are placed from the official files, never redrawn or generated.
- No paid voice, music, stock or AI-video credit without a priced yes. Check licences and record them in `evidence.md`.
- Third-party reference films stay in `motion-library/inbox/` (local only, gitignored); studies describe and analyse, never copy.
- Posting, DMs and uploads are always done by the user.

## Write back

`work/<id>/log.md` per phase · `review.md` version table · `evidence.md` for every render/QC check · lessons (what the user rejected and why) to `.bequite/state/MISTAKE_MEMORY.md` · new reference studies to `motion-library/INDEX.md` · `.bequite/state/LAST_RUN.md` · `.bequite/logs/AGENT_LOG.md`.

## What usually comes next
During the film: `/bq-motion` (next phase). After `DELIVERY_APPROVED`: `/bq-motion post`, then `/bequite work close`. For a website that should carry the same look: `/bq-auto feature` with the web-motion layer (`bequite-frontend-design-system`). For a slide version: `/bq-design deck`.
