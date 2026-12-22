# The phone check that Chrome cannot give (2026-12-22)

Ten finished pages passed every check in a desktop Chrome set to phone size. Opened once in Safari's engine, four of them were visibly broken: one scene was black, one hero product was missing, two rows of colour choices were empty. A client opens the link on an iPhone first.

## Do this before anyone is shown a page

1. **Open it in WebKit, not only in Chromium.** Playwright ships a WebKit build that runs on Windows and Linux; look for one already on the machine (`ms-playwright/webkit-*`) before asking to install. A real iPhone is better when there is one. Say which of the two was used.
2. **Use the height a person sees.** An iPhone 14 is 390 x 844, and Safari's bars leave about 664. Name, price and main button fit whole in 390 x 664, with every bar that a returning visitor gets. Check 360 wide too.
3. **Wait, then look.** Take one picture after the page has been still for five seconds. Most of these faults appear only after the motion stops.
4. **Walk the whole job there:** choose, change, basket, form, confirm, status. The button that confirms stays pinned in view.

## Causes seen, with the fix

| What you see in Safari | Cause | Fix |
|---|---|---|
| a canvas scene turns black or empty once it is still | WebKit drops a WebGL drawing that is not redrawn | `preserveDrawingBuffer: true`, and a plain picture under the canvas |
| the product is missing, its shadow is there | the page hides the plain picture when the canvas says it is ready | the plain picture is the base; the canvas shows only while something moves |
| some pictures never arrive on the first visit | a service worker takes over a page that is still loading (`clients.claim()`) | let it serve from the second visit |
| a film does not play | the server cannot send part of a file | answer `Range` requests with 206; `muted playsinline`, and a poster |
| thin letters in the Windows build of WebKit | that build ignores variable font weights; iPhones do not | not a fault of the page |

## Two faults that show only between frames

- **One flat or empty frame during a change** (a division by a width that is still zero, a picture shown before it is decoded). Record the change and look at every frame, not at a sample.
- **Content that grows.** When the catalogue doubles, layouts written by hand for named items break: empty sections, lost rows, drawn lines with no numbers. Try the page with twice the items and with one new section before calling it done.
