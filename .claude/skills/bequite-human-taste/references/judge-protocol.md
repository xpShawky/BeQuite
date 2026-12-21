# The judge: a cold eye before the owner's

The builder is the worst judge of its own piece. Stage 6 hands the piece to a reader that did not build it, with the references beside it.

## 1. Who

- In Claude Code: the `bq-judge` subagent, in its own context. Its definition is `agents/bq-judge.md` in the pack. A script install copies the pack's `agents/bq-*.md` into the project's `.claude/agents/`; a plugin install serves them from the plugin's own `agents/` folder. If neither has it, the pack is out of date: run `/bq-pack update`, or use a fresh session as below.
- In an agent without subagents: a fresh session that is given only the files below.
- Never the session that built the piece, and never with the builder's notes or reasoning.

## 2. What the judge gets

| Given | Not given |
|---|---|
| the piece at real size (page screenshots at desktop and phone width; the poster at full size and at feed size; a film as a frame strip with timings; copy as plain lines) | the builder's explanation of why it is good |
| the five kept references, same size, same format | which file is ours, in the line-up step |
| `directions.md` (the chosen direction's fields and its declared deviations) | earlier verdicts, in the first round |
| the craft's `failure-modes.md`, `checks.md` and `ladder.md` | |

## 3. Six steps, in this order

1. **Line-up, before anything else.** The piece and the references are shown unlabeled, in a shuffled order. The judge answers: which one is machine-made, and why, in one line each. Then it ranks all six for the effect named in `brief.md`. Doing this first keeps the answer blind. The low anchor kept at stage 1 (a weaker piece of the common kind) joins the ranking only: a piece that does not rank above it is level 2 at most.
2. **Checks.** The craft's checks as a table: check, measured value, range, pass or fail.
3. **The card.** Does the picture show each line of the decide-first card (sentence, asset, sources, one thing that shouts, different from `LOOKS.md`)? A line that is only on paper is a defect. An effect with an invented stage (blobs under glass, a glow with no source) is a defect even when the owner asked for the effect. When the owner named a style with a maker, lay the piece beside the maker's real screens: each thing with no counterpart there is a defect, however good it looks.
4. **Failure modes.** Tells found, each quoted with where it is. A cluster counts; a single tell is noted and does not decide.
5. **Field audit.** Is the idea sentence visible in the piece within one second? Is the style the one named in `directions.md`, and is its listed AI imitation avoided? Is the mindset card's first rule followed? A field that is only an adjective ("style: modern") fails here; a named style from outside the craft's files passes when the piece shows it. A principle that is cited and cannot be pointed to in the piece earns nothing: the proof is the piece, not the citation.
6. **Level and gap.** The proposed level from `ladder.md`, the nearest reference, and the gap to it in at most three lines. A ruling on each declared deviation: accepted, or not, with the reason.

The judge compares. It does not award points. Measured basis: judges are dependable for ranking and weaker on single verdicts (arXiv 2612.14340, human study with the real edit hidden among unmarked renders).

## 4. The verdict file

Written to `work/<id>/verdict.md`:

```
Piece: <file> for <job in four words>            Round: <n>
Line-up: picked as machine-made: <A-F> because <one line>. Ours was <picked | not picked>.
Ranking (best first): <letters>; ours is <position> of 6.
Checks: <n> passed, <n> failed: <the failed ones with values>
Failure modes: <none | list with locations>
Fields: idea visible <yes | no: what is seen instead>; style <as named | drifted to ...>; mindset <followed | not>
Deviations: <each: accepted | refused, why>
Proposed level: <1-4> (the owner confirms 4)
Nearest reference: <which>; gap: <up to three lines>
One repair target for the next round: <one thing>
```

Gate `JUDGE_DONE` is ticked when this file exists for the delivered version.

## 5. Repair rounds

Below the delivery bar the piece goes back to the builder with one repair target, the highest-value one. Earlier targets stay in the file as history so a fix does not undo an earlier fix. Two rounds at most; then the piece goes to the owner with the gap stated. Basis: one prioritised target per round with history kept gave more stable repair than open-ended self-revision (arXiv 2608.24138).

A level 1 or 2 verdict is not a repair job. It returns to stage 2: the idea or the direction is what is missing.

## 6. A second judge (optional)

For flagship work, the same files can go read-only to another model through a CLI lane (`bequite-delegation`). The two verdicts are shown side by side; where they disagree, both reasons are listed. Disagreement is information for the owner. The two are never averaged.

## 7. Calibration

After the owner's verdict, one line goes to `.bequite/state/MODEL_NOTES.md`: date, craft, the judge's level, the owner's words, agree or not. Three disagreements of the same kind become an instruction at the top of the judge's brief for that craft.

## 8. Limits

- The judge is advisory. The owner's verdict is final.
- "Not picked in the line-up" is not proof of quality. In a live feed test of 48 AI-made hero sections, people opened them as often as human-made ones in the same slots (21st.dev, 2026-10-21). A level above 3 needs the ranking and the owner.
- A film judged from frames misses rhythm and sound. The frame strip carries cut times and move durations, and the owner watches the film.
- Writing keeps its own blind pick (three generated among seven real, `REFERENCE_FIRST.md` section 5).
