---
description: Lightweight section-by-section frontend live edit. Maps visible sections to source files (SECTION_MAP.md), applies targeted code edits, verifies via build + screenshots (if browser automation available). Not a heavy Studio. Browser automation used only if frontend exists and tool is already available.
---

# /bq-live-edit: change one section, measure before and after

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it, say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

For small visible changes to an existing frontend: text, spacing, type, colour, a crowded card, a broken phone layout, an empty state. The procedure is `bequite-live-edit` (which eyes to use, the eight steps, the edit recipes); design values come from `.bequite/design/DESIGN_DNA.md` through `bequite-frontend-design-system`.

## Syntax

```
/bq-live-edit                        ask what to edit
/bq-live-edit "<what to change>"     e.g. "make the pricing cards less crowded"
```

Not for a new page or feature (`/bq-feature`), several design directions (`/bq-uiux-variants`), a redesign (`/bq-auto uiux`), or a logic bug (`/bq-fix`).

## Gates

Needs `BEQUITE_INITIALIZED` and a frontend in the project. An edit that touches more than one section re-runs the Design Continuity Gate on those sections (`DESIGN_CONTINUITY_PASS`). No browser tool is installed for this command: it uses the best one this session already has and says which.

**Visible output.** A new piece people will see loads `bequite-human-taste` and the craft's skill at standard size: build it whole, look at it at real size, show it. An edit, or work where the owner gave the idea or a reference, is quick: follow what he gave, check the result against each thing he asked for, show it.

## Steps

1. **Detect** the stack and the dev command from the manifest; start the dev server only if the project has one and it needs no secrets the agent lacks.
2. **Locate the section** on the page and in source (visible text, component name, class). Record it in `.bequite/uiux/SECTION_MAP.md`. Several matches: ask one question.
3. **Before:** a screenshot at desktop and phone width, the measured values the request is about (sizes, weights, colours, overflow), console errors.
4. **Target:** the value comes from the Design DNA or a measured reference, not from taste, and is written down.
5. **Smallest edit** in the file that owns the section; a token changes only when the issue is system-wide. The old snippet goes into `.bequite/uiux/LIVE_EDIT_LOG.md` first.
6. **After:** repeat step 3 exactly and compare numbers, not impressions.
7. **Guard:** build, run the existing tests, check the neighbouring sections did not move.
8. **Log** the entry: request, `file:line`, before and after values, screenshots, commands and exit codes. Undo is restoring the logged snippet.

## Output

```
Live edit: <section> in <file:line>    <property>: <before> -> <after>
Checked: <browser tier used, or "code only: UNVERIFIED visually">   build: exit <n>   tests: <pass>/<total>
Log: .bequite/uiux/LIVE_EDIT_LOG.md
```

## Quality gate

One section, one cause; before and after were measured the same way; neighbours unchanged; the build is green; a visual claim without a browser is marked `UNVERIFIED:`.

## What usually comes next
`/bq-live-edit "<next section>"` · `/bq-review` for a larger batch · `/bq-verify` before shipping.
