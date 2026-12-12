---
name: bequite-kinetic-type
description: 'Designs and times kinetic typography (text that moves) for films, promos, explainers, reels, logo closes and animated web sections. Chooses a different treatment per line from its meaning (blur-in write-on, mask slide-up, directional smear, scale punch, word to icon swap, letter pop, swap in place, recolour sweep, inline icon, typing, quiet blur-in, highlighter, number roll), owns reading time, holds, voice sync, type placement in the frame and the tells of machine-made type, and covers Arabic and RTL kinetic type (connected script, right-to-left reveals, kashida, mixed-direction lines, fonts). Implementable in After Effects, HTML/CSS/JS/GSAP, Remotion or any engine. Use whenever text has to animate, or when someone says the text animation feels cheap, static, monotone, too fast, too slow, late on the voice or "not smooth", or asks for Apple, Spotify or keynote-style type.'
last_verified: 2026-12-12
sources:
  - https://partnerhelp.netflixstudios.com/hc/en-us/articles/217350977-English-Timed-Text-Style-Guide  # reading speed: up to 20 characters per second for adult programmes (read 2026-11-22)
  - https://www.w3.org/WAI/WCAG22/Understanding/pause-stop-hide.html  # moving content over 5 seconds on a page needs pause, stop or hide (read 2026-11-22)
  - https://www.w3.org/International/articles/inline-bidi-markup/  # isolate opposite-direction inline text (dir, bdi) (read 2026-11-22)
  - https://www.w3.org/TR/alreq/  # Arabic layout: cursive joining, kashida and tatweel (read 2026-11-22)
  - https://developer.mozilla.org/en-US/docs/Web/API/Web_Animations_API  # Element.animate(), used by assets/kinetic.js (read 2026-11-22)
  - https://www.youtube.com/watch?v=uDqjIdI4bF4  # Alan Becker, 12 principles: hold readable text about as long as reading it aloud three times, at 5:30 (transcript read 2026-12-11)
  - https://m1.material.io/motion/duration-easing.html  # exits shorter than entrances: 225 ms in, 195 ms out (read 2026-11-26 and 2026-12-11)
  - https://www.apple.com/ipad-air/  # product-page film measured frame by frame: type riding a camera glide moves at constant speed, cut at both ends; captions 2-4% of frame height (2026-12-11)
  - https://www.red-dot.org/siegerprofile/manvsmachine/2026  # a jury-rated 2026 software film with kinetic type inside mixed media (read 2026-12-11)
allowed-tools: Read, Glob, Grep, Edit, Write, Bash
---

# bequite-kinetic-type: text is a graphic, not a caption

Each line gets a treatment chosen for **what it says**, starts a little before the voice says it, stays long enough to read twice, and is still once it has landed while the camera keeps moving. This skill owns the treatment chooser, the reading, hold and sync rules, type placement, and the type tells. Easing and curve families live in `bequite-motion-director` (`.claude/skills/bequite-motion-director/references/motion-grammar.md`); engine set-up in `bequite-render-pipeline`; mix levels in `bequite-sound-voice`.

## When to use / when not to use

**Use:** any moving text in a film or animated page: headlines, voice-over lines on screen, feature lists, UI callouts, end cards and typed wordmarks, Arabic or bilingual titles; diagnosing "cheap, monotone, late, not smooth, unreadable" type.

**Do not use:** static typography and type scales for UI (`bequite-ux-ui-designer`, `bequite-frontend-design-system`); caption files (`bequite-sound-voice` produces them; styled here only if burned in); the words themselves (`bequite-writing-dna`, `bequite-hooks-and-copy`).

## Procedure (inside the film's phases)

1. **M2, the beat sheet.** For each line write the treatment (table below), its timing from the voice's word times, and the key word of the scene. Never the same treatment on two lines in a row.
2. **M3, the type tokens in the Motion DNA.** One family, two weights, tracking, sizes by role as share of frame height, one accent, the exit, the hold rule, the overshoot rule for text (`references/type-timing-and-tells.md` sections 1, 4 and 5).
3. **M5 and M6, build and look.** Start each line about 0.2 s before its spoken onset; check landings against word times, holds by the formula, sizes at phone width, and the tells by cluster (`references/type-timing-and-tells.md` section 6). Arabic lines also run `references/arabic-rtl.md` section 8.
4. **Evidence.** Stills at the beat times, sampled per scene (first word, half built, finished), and a phone-size preview, in `evidence.md`. Smoothness is the owner's verdict in `review.md`.

## Choose a treatment per line (by meaning)

Details, parameters and per-engine notes: `references/toolbox.md`.

| The line... | Treatment |
|---|---|
| headline or turning point | **blur-in write-on** by character: blur to sharp, small rise, scale 82 to 100 |
| calm editorial statement | **mask slide-up** by word from a baseline mask |
| a quiet line after a loud one | **quiet blur-in** per word, no movement |
| energy, speed, "easy" | **directional smear**: heavy horizontal blur, lands with 2-4% overshoot |
| one emphasis word | **scale punch** (1.25 to 1), a **recolour sweep** to the accent, or a **highlighter** bar; failure = red + punch + tiny shake |
| a list or alternatives | **swap in place**: one slot, the line re-centres |
| a concept that has an icon | **word to icon swap** or an **inline icon** inside the sentence |
| product or brand moment | **letter pop** with a shine (playful films only); or a match cut from punctuation into the logo |
| a chat, search, command or typed wordmark | **typing** with a caret, about 0.1 s per character in a brand close |
| a price or a count | **number roll** with tabular figures (real numbers only) |
| a visual property ("stretched", "square", "misaligned") | **do it to the word** |
| a quote or comment | start-aligned like a real comment, written on the speech rhythm |
| names a place in the UI | underline or outline drawn while the word is written |

## Timing and readability (the single home for these numbers)

- **Write a sentence in about 0.5-0.65 s** (0.8-1.3 s felt slow in a client film). Swaps glide in about 0.3-0.35 s. Whole words in a type-led piece land in 0.1-0.3 s.
- **Start before the voice:** begin a line about 0.15-0.25 s before the spoken onset so the word has landed 0-0.12 s after it is heard; in a long sentence time the key word, not the first.
- **Hold after it lands: max(1 s, 0.35 s × words + 0.5 s); × 1.5 when the line is not also spoken.** It must be readable twice; check by reading it aloud three times. Single-word bursts may go to 5-7 frames per word, one word at a time only.
- Reading pace: about 160-180 words per minute; at most 6 words on screen at once.
- **Exits about half the entrance;** unwrite (units lift away into blur in reading order) or a motivated whip; never a pop-off on a hold.
- **A landed line is still;** the camera keeps a 0.5-1% drift or a one-direction glide.
- **No empty waits and no monotone** (every line rising word by word was rejected as "not smooth").
- Text on empty space, never over a busy object; nothing meaningful under about 24 px on a 1080p master watched on a phone.

## Type system rules

One family, two weights at most; no Light or Thin at small sizes; follow the font's own tracking guidance (many grotesks about −2% on display sizes; **never track Arabic**). In After Effects text layers use static font files: a variable font fell back to a serif in a 2026-11 build. Accent on about 5-8% of the frame, one accented word per scene; red only for failure. **No overshoot on text that is being read**: the measured premium films show none on text in 52 moves (the one owner-accepted exception is in `references/type-timing-and-tells.md` section 4).

## Arabic / RTL

Connected scripts animate by **word** or whole glyph cluster, never by single letter; reveals run right to left; no decorative kashida; mixed lines need bidi isolation. Full rules: `references/arabic-rtl.md` (pairs with `bequite-localization-rtl`).

## Decision index

| The decision | Open |
|---|---|
| which treatment for this line | the table above, then `references/toolbox.md` |
| how big and where in the frame | `references/type-timing-and-tells.md` section 1 |
| when to start a line against the voice | `references/type-timing-and-tells.md` section 2 |
| how long to hold, how fast to leave | this file "Timing", `references/type-timing-and-tells.md` section 3 |
| may this text bounce | `references/type-timing-and-tells.md` section 4 |
| which curve | `bequite-motion-director` `references/motion-grammar.md` section 3 |
| does this read as machine-made | `references/type-timing-and-tells.md` section 6 |
| which level is this type | `references/type-timing-and-tells.md` section 7 |
| whole words that push, a following camera | `references/kinetic-study.md` |
| Arabic in motion | `references/arabic-rtl.md` |
| how to build it in this engine | `references/engine-recipes.md` |

## Building it

| Engine | Where |
|---|---|
| After Effects (script-built) | `type.jsx` in `bequite-render-pipeline` assets; function map in `references/engine-recipes.md` |
| Browser or HTML-to-video (Remotion, HyperFrames, frame capture) | `assets/kinetic.js` (dependency-free Web Animations API; RTL-safe) and `assets/kinetic-demo.html` |
| GSAP, CSS-only, Remotion, Blender, Resolve | `references/engine-recipes.md` |

**A route that spends no Claude credits: BQ Kinetic** (`kinetic-engine/`, read its `README.md`). A chat model directs a type-only film as a small JSON scene description using the six files in `kinetic-engine/director/`; the After Effects panel (`kinetic-engine/dist/BQ Kinetic.jsx`) checks it, builds it (whole words, the push, a following camera with motion blur, slams, exits, three presets), makes a contact sheet with three frames per scene and copies a report back. Tested 2026-11-21: ChatGPT wrote five rounds of a 15 s film, every JSON built without edits. Films with footage or 3D stay on the routes above.

## Worked example (2026-11, a 57 s plugin launch film; and 2026-12-11, measured product films)

A client rejected version 5 of a launch film because every line rose word by word ("not smooth"); version 6 gave each line its own treatment, and version 7 cut the write time from 0.8-1.3 s to 0.5-0.65 s per sentence; the picture was approved at version 8, where a comment-style quote was written on the voice's rhythm. A later note, "inconsistent lands on the word", traced to lines started exactly on the spoken onset; the derived fix is a 0.2 s lead (INFERENCE, not yet tested on a film). The 2026-12 measurement of one brand's product films then showed captions at 2-4% of frame height, hero type at 15-100%, type riding a camera glide at constant speed (RMS 0.000 against linear), and no bounce on text in 52 moves.

## Quality gate

- The beat sheet has a treatment, a start time against the voice and a hold for every line; no treatment repeats on consecutive lines.
- Every hold meets the formula; landings sit 0-0.12 s after the spoken word on the stills.
- No overshoot on a line that is being read, unless it is the declared turning-line exception.
- Arabic lines pass `references/arabic-rtl.md` section 8 and a native reader on a phone.
- The report states the level from `references/type-timing-and-tells.md` section 7, never "premium".

## Boundaries

Never generate type, logos or Arabic text with an image or video model. Fonts are candidates until their licence is checked; nothing is installed without the owner's yes. Studied reference films stay local.

## References

`references/toolbox.md` (13 treatments with parameters), `references/type-timing-and-tells.md` (placement, sync, holds, overshoot, tells, levels), `references/kinetic-study.md` (whole words, the push, the following camera), `references/arabic-rtl.md`, `references/engine-recipes.md`, `kinetic-engine/README.md`.
