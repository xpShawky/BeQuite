---
description: Generate UI/UX design directions in isolation, as many as are truly different and good (1 to 10). Each carries its idea, a named style, a mindset card, its references and a route, and lives in an isolated route (/uiux/v1) or component (src/uiux-variants/Variant01); the original UI is untouched. An independent judge compares them with the references, the user picks the winner, the agent merges. Produces UIUX_VARIANTS_REPORT.md.
---

# /bq-uiux-variants: several real directions, the user picks one

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it, say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

Each variant is a different direction built from a different set of measured human references, not a colour swap of the same layout. The existing UI is not touched until the user picks. Procedure: `bequite-ux-ui-designer` (the Variants section) under `bequite-frontend-design-system`, with `bequite-frontend-quality` for the checks and `bequite-human-taste` for the reference study.

## Syntax

```
/bq-uiux-variants [count] ["<screen or scope>"] [style=<direction>]
```

Count: as many variants as are truly different and good, never padded to a number and never cut to fit one; a number given (1 to 10) is a ceiling, not a target. Ten needs the user's confirmation, and never more. `style=` seeds every variant from one named direction (for example `style=3d`); the variants must still differ in direction within it.

## Gates

Needs `BEQUITE_INITIALIZED` and a frontend (or a new project whose stack is chosen). **Picking the winner is a hard human gate**: the command stops and waits. After the merge the Design DNA is updated and locked (`DESIGN_DNA_LOCKED`) and the merged screen passes `DESIGN_CONTINUITY_PASS`.

## Steps

1. **Read** the Design DNA if one exists, `PROJECT_STATE.md`, the spec, who the users are. State the screen the variants are for (the most-used one: the dashboard home, the landing page).
2. **References first.** For each direction, a different reference set of real products or sites, studied and measured (type scale, spacing, density, colour roles). Each variant carries the direction fields of `bequite-human-taste` (`directions.md`): the idea in one sentence, a named style and its AI imitation to avoid, the mindset card, the two references it leans on, the route. Propose them in one line each, with who each suits, before building.
3. **Isolate** with what the project already has, installing nothing: routed previews (`/uiux/v1`, `/uiux/v2`), isolated components (`src/uiux-variants/Variant01/`), or Storybook stories if Storybook is already there.
4. **Build each variant** as one complete screen with real states (data, empty, loading, error) at phone and desktop width, with its own tokens. Every variant meets the same quality checks and the tell sweep.
5. **Compare** in `.bequite/uiux/UIUX_VARIANTS_REPORT.md`: each direction's references, strengths, weaknesses, screenshots at both widths (`.bequite/uiux/screenshots/`), a side-by-side table, and a recommendation with its reason.
6. **Judge, then stop.** The `bq-judge` subagent runs in its own context on the variants beside their references (not the builder's notes) and writes `verdict.md` (line-up, ranking, one repair target each); tick `JUDGE_DONE`. Then stop and wait for the user's pick (`DIRECTION_SELECTED`).
7. **Merge the winner:** its tokens become the project's, the affected pages are rewritten to its patterns, and the choice with its reason goes to `DECISIONS.md` and `.bequite/uiux/selected-variant.md`.
8. **Archive the others** to `.bequite/uiux/archive/<time>/`. Nothing is deleted unless the user asks.
9. **Verify the merged UI:** build, a real browser check of the merged screen and of the existing routes for regressions.

## Output

```
<n> variants: V1 <direction> (/uiux/v1), V2 <direction> (/uiux/v2) ...
Report: .bequite/uiux/UIUX_VARIANTS_REPORT.md    Recommendation: V<n>, because <reason>
Waiting for your pick (reply with the number).
```

## Quality gate

Directions differ in structure, not only in colour; each has its measured references; all states and both widths exist for every variant; the original UI was untouched before the pick; nothing was installed to make previews work.

## What usually comes next
After the merge: `/bq-live-edit` for adjustments · `/bq-feature` to build the remaining screens in the chosen direction · `/bq-verify`.
