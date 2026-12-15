# /bq-content dna: the format of what wins, in numbers

Skills: `bequite-format-dna` (procedure), `bequite-trend-radar` (picking the outliers), `bequite-video-intel` (the ladder). Scripts: `bequite-format-dna/scripts/dna.py`, `bequite-trend-radar/scripts/radar.py`.

## Syntax

```
/bq-content dna "<niche>" [shorts|reels|tiktok|long] [--channels @a,@b,...] [--lang ar-orig]
/bq-content dna refresh            re-measure the current sheet's niche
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
