---
description: Measure the form of what is winning in a niche (first 3 seconds, speaking rate, cut rate, captions, sound, ending) from its top five outliers and write a one-page format sheet to produce from. Platforms - shorts (default) / reels / tiktok / long.
---

# /bq-dna: the format of what wins, in numbers

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it, say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

Skills: `bequite-format-dna` (procedure), `bequite-trend-radar` (picking the outliers), `bequite-video-intel` (the ladder). Scripts: `bequite-format-dna/scripts/dna.py`, `bequite-trend-radar/scripts/radar.py`.

## Syntax

```
/bq-dna "<niche>" [shorts|reels|tiktok|long] [--channels @a,@b,...] [--lang ar-orig]
/bq-dna refresh            re-measure the current sheet's niche
```

## Steps

1. Channels: from `--channels`, else the radar watchlist, else a sweep (`radar.py sweep`). Show the list.
2. Outliers: `radar.py outliers OUT --tab shorts --channel ...`; pick five in the niche from three or more channels; show them with their multiples and wait for a yes or a swap.
3. Measure: `dna.py measure OUT <urls> --lang <code>`; read `first3s.jpg` and `study/shots.jpg` for each; write the visual numbers.
4. Sheet: `dna.py sheet OUT`, then `references/format-sheet-template.md` → `work/<id>/research/format/format-sheet-<niche>.md`.
5. Gate: the owner approves the sheet → `REFERENCES_STUDIED` done for the work.

## Output

The one-page sheet, the data table, the five videos with links and multiples, the byte cost.

## Never

Re-use footage, music, logos or wording from the five. Measure private videos.

## What usually comes next
- `/bq-content script` to write in the measured format.
- `/bq-motion` to produce it.
