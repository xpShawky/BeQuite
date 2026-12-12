# Type timing, sync and tells

What this file adds to `SKILL.md` and `toolbox.md`: where type sits in the frame (measured), how far ahead of the voice a line must start, how the hold rules from different sources compare, the overshoot correction for text, the variety rules, the tells of machine-made kinetic type with the decision that prevents each, and what each level looks like for type. Easing and curve families stay in `bequite-motion-director` (`.claude/skills/bequite-motion-director/references/motion-grammar.md`); mix levels in `bequite-sound-voice`.

Sources: the 2026-12 film-motion study (one brand's product films measured frame by frame, 2026-12-11; video lessons with transcripts); a 2026-11 catalogue of text moves built from a client film's After Effects library and three open-source motion skill files; the owner's and a client's verdicts on two films (2026-11). Tags: **M** measured, **PRACTITIONER** a named professional, **VERDICT** an owner's or client's words, **INFERENCE** ours.

## 1. Where type sits (M, one brand's product films, 52 strips)

| Role | Size as share of frame height | Placement and timing |
|---|---|---|
| Caption that labels the picture | 2-4% | low-left or just under the product; a fade or a small rise |
| Hero line | 15-25% | on empty space |
| One hero word | up to 60-100% on black | the word is the shot |
| Anything between about 5% and 15% | rare in the measured films | type either labels (small) or is the shot (huge) |

Timing measured on the same films: text holds still while the picture moves, or arrives 1-2 strip tiles (about 1/9 of the move each) after the object settles. One leader at a time; text follows. These numbers are one brand's house style; a kinetic-type film where type is the whole picture uses `toolbox.md` and `kinetic-study.md` sizes instead (3-4 sizes per block, connectors 5-8 times smaller than the hero word).

## 2. Sync with the voice

| Rule | Value | Source |
|---|---|---|
| When a word should have landed | 0 to 0.12 s after it is spoken | a 2026-11 film's motion system; client notes asked for lands within ±0.12 s |
| When to start the write-on | about 0.15-0.25 s **before** the spoken onset; use 0.2 s | INFERENCE: a strong ease-out reaches 90% at about 30% of its duration, about 0.17 s of a 0.55 s move, and a 4-letter word at 0.028 s per character needs about 0.25 s |
| For one long sentence | time the sweep so the **key word** lands on its onset, not the first word | same derivation |
| Sound cue | 2-3 frames before the visual lands | motion-skill sources; `bequite-sound-voice` |
| Burned-in caption word | lights 0-2 frames before it is spoken | the same film's motion system |

Why text on the onset feels late: the ear hears the word at once; the eye then waits 0.2-0.3 s for the arrival to finish, so the reader is behind the speaker. A client's note on a 2026-11 film, "inconsistent lands on the word", came from text started exactly on the onset.

Cuts of word-by-word type follow reading and the voice, not the music: in one studied type reel, 0% of cuts sat on strong musical onsets (chance 13%).

## 3. Holds compared

| Source | Hold after the line settles |
|---|---|
| This skill (`SKILL.md`) | max(1 s, 0.35 s × words + 0.5 s); × 1.5 when the line is not also spoken |
| A 2026-11 client film | at least 0.6 s |
| Open-source motion skill A | 0.5 s + 0.3 s per word |
| Open-source motion skill B | 1.2 s + 0.4 s per extra word |
| Open-source motion skill C | 1 s for a short phrase, + 0.25 s per word beyond three |
| Alan Becker's principles lesson | about as long as reading it aloud three times (PRACTITIONER) |

Count from the moment the last piece settles, not from the start. This skill's formula sits in the middle of the range; Becker's rule is the check when in doubt (read the line aloud three times with a stopwatch).

**Exits are shorter than entrances:** about 40-50% shorter in two motion-skill sources, about 15% in Material's UI tokens (225 ms in, 195 ms out). An exit about half the entrance is the working default for type.

**Overlap:** the next element starts when the previous one is 30-50% done (one motion-skill source); a 2026-11 film overlapped by 6-10 frames.

**A landed title is still.** Once a line has landed, movement goes to the next element or to the camera (a 0.5-1% drift or a one-direction glide); the letters themselves stop moving.

## 4. Overshoot on text (corrected 2026-12-12)

- **Measured:** no overshoot on text in 52 premium moves; overshoot moves the baseline the viewer is reading. Rule: no bounce on a line that is being read; opacity and colour never bounce.
- **The owner-accepted exception:** a client accepted the blur-in write-on with a small trailing bounce (a per-letter scale bump of about 7% that finishes inside the 0.5-0.65 s write sweep) on the turning line of a 2026-11 film. It is a settle inside the write, not a bounce after the line lands. Keep it for one turning line, never on every line, and never in a film whose curve family is `product-glide` or `calm`.
- **Playful only:** letter pop (scale 0 to about 128% to 100%) and the misalign spring (25%) are for a brand moment or a "broken" meaning in a playful film. A directional smear may land with 2-4% overshoot.
- **Scale punch** (1.25 to 1) is a settle from above on one emphasis word, not a bounce past the rest size.

## 5. Variety and constants

- One treatment per line, chosen by meaning, consistent inside a scene; never the same treatment on two lines in a row; never every line rising word by word (VERDICT, 2026-11: "not smooth").
- In a short piece, 3-4 treatments from `toolbox.md`, reused, is enough (INFERENCE from cost).
- Contrast speeds: a loud move, then a quiet one (`toolbox.md` quiet blur-in).
- **Constant across the film:** one family, two weights at most, tracking about −0.02 em on Latin display sizes (never on Arabic), one accent on 5-8% of the frame, one curve family, the same exit, the same hold rule.
- At most 6 words on screen at once; captions in a vertical piece at most 4 words per line, out of the bottom 20% and the right edge.

## 6. Tells of machine-made kinetic type

Count by cluster, as in `bequite-motion-director` `references/motion-failure-modes.md`: one tell is noted, two or more put the piece at level 1.

| Cluster | Tell | Check | The decision that prevents it |
|---|---|---|---|
| Rhythm | every word lands one beat after the last, in every scene | list landing times per scene | write the treatment and timing per line in the beat sheet from the voice's word times |
| Rhythm | no breath before the key word | is there a half to one beat with nothing landing before it? | mark the key word per scene in the script |
| Rhythm | more than about 4 landings in one second | count on a 6 fps sheet | the reading rule in `SKILL.md` |
| Rhythm | text arrives before the voice says it, or late on the onset | compare landing with word times | start 0.2 s before the onset (section 2) |
| Hierarchy | all words one size, or everything big | count sizes per scene | size by role: hero, content, connector |
| Hierarchy | two or three accent colours; the accent on a word that is not the payoff | count accented words | one accented word per scene |
| Motion | the same entrance on every line (slide or fade only) | list treatments | one treatment per line by meaning |
| Motion | a mask slide-up with untouched Easy Ease on every line (the seller recipe) | graph editor | the film's curve family |
| Motion | text dropped in from above with a bounce | strip | no overshoot on text being read |
| Motion | a static camera everywhere, so the film becomes slides | count static scenes in a row | camera rule in the Motion DNA |
| Words | generic hype ("revolutionary", "seamless", "unleash"); fragments read as AI copy | read aloud | real sentences in the script (`bequite-writing-dna`) |
| Type | mixed fonts on a word read normally; Light weights at small sizes | font list | one family, two weights |
| Type | a variable font in After Effects text layers silently fell back to a serif in a 2026-11 build | look at a still | use static font files in AE text layers |

## 7. Levels for a type piece

| Level | What it looks like |
|---|---|
| 1 | every line rises word by word or fades; one size; text bounces; lands off the voice |
| 2 | a treatment per line, timed to the voice, readable holds, one accent: correct, and the same film for any product |
| 3 | the treatment acts out the meaning ("stretched" stretches, the full stop becomes the icon), size carries the argument, stillness before the key word; holds beside current type-led films |
| 4 | level 3 plus a move a viewer would remember and name; owner only |

Evidence limit: no kinetic-type exam was judged by the owner in the 2026-12 study, and kinetic type as its own style rests on two current examples. Levels 3 and 4 here are UNVERIFIED against this owner.
