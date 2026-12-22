# Choosing a typeface, before drawing

A face looks machine-made when nobody chose it. The list of guilty faces changes every year: the replacement everybody recommends becomes the next habit. So this file teaches the choice; the names in it are dated 2026-12-21 and expire.

Evidence: published lists of "AI fonts" are blog posts, not measurements. One study (Adrian Krebs, April 2026, 1,590 launched sites) measured patterns, not single faces: 22% showed four or more, among them one interface sans everywhere and an italic serif word inside a sans headline. The faces below were rendered side by side for this file with the same words; every one loaded from Google Fonts.

## 1. Five steps

1. **Say the voice as a person.** "The man at the fruit stand, loud and quick" picks a face. "Modern, clean" picks the default.
2. **Give each face one job.** One face that speaks (headline, big numbers) and one that works (body, buttons, tables). Often one good family does both. A third needs a reason.
3. **Take three candidates for the speaking face from outside your memory:** the brand's own sign or packaging, a foundry, a specimen, lettering from the place or trade. A name that came to mind first is a habit; it may stay in the list, not win by default.
4. **Set the real words**, at the real size and weight, in every script used, with the real numbers. Look at them side by side as pictures.
5. **Do the blur test.** Squint, or shrink the headline to 100 px wide. If the three candidates look the same, none of them has a voice.

## 2. Swapping one neutral for another is not a choice

Rendered side by side, the usual replacements for a neutral sans (Schibsted Grotesk, Hanken Grotesk, Rethink Sans, Familjen Grotesk) are hard to tell from Inter or DM Sans at normal weight. The same is true in Arabic: Alexandria, Changa and Readex Pro speak almost like Cairo, Tajawal and Almarai. That swap costs time and changes nothing a visitor feels.

So decide which of the two you need:

- **Quiet on purpose** (tables, forms, tools, long labels). Take the neutral face, any good one, and put the character elsewhere: scale, weight, layout, picture. Inter, Cairo or IBM Plex Sans Arabic are right here.
- **A voice** (a headline, a poster, a brand). Leave the neutral shelf completely: change the construction, the weight or the width, not the name.

## 3. Free faces that really change the voice (Google Fonts, open licence)

| Voice | Latin | Arabic |
|---|---|---|
| loud, street, food, sale | Big Shoulders Display (tall, narrow), Anybody (its width stretches) | Lalezar (heavy, round), Rakkas (thick, painted sign) |
| warm, handmade, friendly | Young Serif (heavy, soft), Gabarito | Marhey, Lemonada (slanted, playful) |
| elegant, sharp | Gloock (high contrast, display only) | Aref Ruqaa (written by hand, ceremony), Gulzar (Nastaliq; needs tall lines) |
| literary, trustworthy reading | Newsreader, Literata, Besley | Amiri, Noto Naskh Arabic, Markazi Text |
| constructed, geometric, cultural | Recursive (from casual to code) | Reem Kufi (drawn Kufi), El Messiri |
| experimental, one word only | - | Blaka (blackletter Arabic; not for reading) |

Heavy and written faces are for a few words; the text beside them stays plain. Check the weights before the layout: Lalezar, Rakkas, Young Serif and Gloock have one weight. The brand's own lettering goes further than any list.

**Collect the client's own lettering first.** Put the wordmark, the packaging, the slogans and the names on the products on one sheet, and note stroke, corners, width and slant. Titles take the nearest face, a written face is for one word at a time, and text stays calm. Look at which script the brand really writes in: a bilingual client may put nearly all its lettering in one of the two. When both scripts share one family name in the CSS, give their `@font-face` rules the same weight range, or the browser drops one script without a word.

**When a paid face would lift the project, say so.** Build now with the best free face, so nothing waits. Then add one short offer, Arabic or Latin: the exact name and cut, the foundry's own page (opened in this session, never from memory), what it would change in this piece compared with the free one, and which licence the job needs (web, app, print, video). One face, two at most, and only when it really changes the voice. The owner buys it and hands over the file; the type is set through one variable, so the swap is one line. Never fetch a paid font from a free-download site, and never ship one whose licence does not cover the use.

## 4. Arabic with Latin

Match job and weight, not outlines: a loud Arabic headline goes with a loud Latin one. Prefer a family drawn in both scripts; when its Latin is weak, choose each on its own and compare the two in one line. Arabic takes no tracking, no fake italic, no capitals: emphasis is weight, size, colour or a second Arabic style. In an Arabic-first market the Arabic is chosen first. Details: `../../bequite-localization-rtl/references/arabic-type-and-layout.md`.

## 5. Moves that give it away, whatever the face

One italic serif word in a sans headline · small wide-tracked capitals above every section · code letters on a product that is not technical · one family at two weights with every size in the middle · the same pair as the last project (`.bequite/state/LOOKS.md`) · a Latin layout with an Arabic face dropped in at the same size and weight · a face named in the code that never loaded, so the visitor sees the system font. Check the last one in the browser every time.
