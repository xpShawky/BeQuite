# Apple's glass, as Apple uses it

For any request that says Apple glass, Liquid Glass, iOS 26 or 27 style, macOS Tahoe or later. It is a whole system: what is glass, what stays plain, what lies underneath, and how it moves. Copy the system; add nothing of your own to it.

Read and watched on 2026-12-21: Apple's materials, colour, tab bar and toggle guidance; the transcript and frames of "Meet Liquid Glass" and "Get to know the new design system" (WWDC 2025, sessions 219 and 356); coverage of the iOS 27 changes (MacRumors, 9to5Mac, MacStories, June to August 2026). Open the current pages again when the version matters.

## 1. What lies underneath: the app's own plain ground

Nothing is invented. There is no wallpaper, pattern, gradient or colour blob behind an app's lists. Wallpaper belongs to the home and lock screens.

| | Light | Dark |
|---|---|---|
| page ground of a grouped app (Settings, Health) | `#F2F2F7` | `#000000` |
| cards, grouped lists, forms: **solid** | `#FFFFFF` | `#1C1C1E` |
| a fill inside a card | `#F2F2F7` | `#2C2C2E` |
| separator | thin, inset, about 12% of the ink | same |
| text | near black; secondary about 60% of it | white; secondary about 60% of it |

(Values from published lists of the system colours; Apple says they may shift between releases.) A page of photographs, maps or video is its own ground, and there the glass may be clearer. In a monochrome app the brand colour is the one accent. In dark mode cards separate from the ground by being lighter, without shadows.

**What the glass shows is the content passing under it** as the page scrolls: rows, numbers, a coloured icon. That is the entire trick.

## 2. What is glass and what is not

| Glass | Never glass |
|---|---|
| the floating tab bar (a capsule, inset from the edges) | cards, lists, tables, charts, forms (Apple shows a list in glass as the mistake) |
| the buttons at the top, each a circle or a capsule, grouped by function | the page itself |
| the sidebar on wide screens (inset, rounded, nearly opaque) | anything lying on glass: no glass on glass; use a plain fill there |
| menus, popovers, sheets, alerts (thicker: more opaque, deeper shadow) | text blocks |
| the knob of a switch or a slider, only while it is touched | the knob at rest: it is solid white |

Icons and labels on glass are one ink, dark over light content and light over dark. Only the main action is tinted, and its background takes the colour, not its icon. The selected tab has a quiet grey fill with the accent on its icon and label.

## 3. The material

- Regular glass: blur 12 to 20 px, saturation about 160 to 180%, a light tint (white 55 to 70% in light mode, `#1C1C1E` 50 to 65% in dark mode), a bright hairline at the top edge, a slightly darker outer edge (added in iOS 27), a soft shadow that grows when text passes underneath. Tune these by eye beside Apple's frames; they are our web numbers, not Apple's.
- The bend is a narrow band at the rim, and the middle stays calm. In Chromium it can be done with `backdrop-filter: url(#lens)` and an SVG `feDisplacementMap`; Safari and Firefox get blur, tint and rim, which must look finished alone.
- Content fades out as it goes under a bar (a short mask or soft blur at the edge), in place of a dividing line.
- Rounded shapes nest: inner radius = outer radius minus the padding. Capsules for controls.
- **The amount belongs to the user.** Since iOS 27 there is a slider from clearer to more tinted. Give the app the same control when glass is its look: one variable (`--glass`, 0 to 1) that moves tint and blur together, saved with the light and dark choice. Honour `prefers-reduced-transparency` and `prefers-contrast` with a solid bar.

## 4. How it moves (from the frames)

| Moment | What happens | About |
|---|---|---|
| press a button | it swells slightly, light spreads from the finger, it springs back | 120 ms in, 300 ms out |
| **switch on or off** | the white knob lifts into a clear lens larger than the track; the track's colour shows through it, bent at the rim; it slides; the track changes colour under it; it lands as a solid white pill | 500 ms in all |
| slider | the knob becomes the same lens while held, solid again on release | follows the finger |
| **change tab** | the grey selection lifts into a lens taller than the bar, travels to the new tab enlarging what it passes over, and settles back into a grey fill; the new icon takes the accent | 500 to 600 ms |
| drag along the tab bar | the lens follows the finger, selection on release | follows the finger |
| open a menu or a sheet | the button itself grows into the menu, from where it was tapped, and shrinks back into it | 350 to 450 ms |
| appear, disappear | the bending and blur come up with the shape; not a plain fade | 250 ms |
| scroll down | some bars shrink to the current tab and return on the way up; optional | 300 ms |

Springs with a small overshoot, `transform` and `opacity` only, one moving glass thing at a time. With `prefers-reduced-motion`: the state changes at once, colour and place still say it.

## 5. Check before showing

1. Hide the bars. What is left is a plain, solid, calm app in the colours of section 1.
2. Scroll. Rows pass under the bars and can be seen moving; nothing else on the page is translucent.
3. Record the switch and the tab change and look at five frames of each: rest, lift, travel, land, rest.
4. Small grey text over the worst content under a bar reads at 4.5 to 1, in both modes, at both ends of the slider.
5. Put it beside a real screen of a system app. Anything on yours that has no counterpart there was made up: remove it, or say why the owner's content needs it.

When the owner asks for glass on more than this ("the cards too"), do it, with a heavier even fill so the text stays easy, still over the plain ground, and say in one line that Apple keeps cards solid.
