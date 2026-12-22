# What is new in BeQuite

One section per version, newest first. The updater shows the section for the version it installed, once, then never again for that version. A section named `Unreleased` is shown when no section matches the installed version; rename it to the version number at release.

Each section has two parts, and the notice reads them by name: `Summary:` (one paragraph, ten seconds to read) and `What to do:` (three lines).

## v6.5.1

Summary: Pages are now checked in Safari's engine at the height a phone really shows, because pages that pass in Chrome can still be broken on an iPhone. For a shop or a catalogue, BeQuite starts from the client's own photos and lettering before it generates anything, shows one picture and one price for each product, and keeps the page quiet. Films on a page start by themselves, one after another, and end on the real product picture. Liquids and falling pieces in Blender run on the graphics card.

What to do:
- Nothing is required. Ask for pages, pictures and films as before.
- For a real shop, give it the client's own photos first; it cuts them out and generates only what is missing.
- If a report says a page was "not seen in Safari", open it once on an iPhone before you share it.

## v6.5.0

Summary: BeQuite now decides before it draws: what the piece says, where its colour, type and picture come from in the subject, what an effect will sit on, and what was used last time, so work comes out right sooner and does not repeat one look. Name a style that has a maker, such as Apple glass, and it takes the maker's whole system instead of inventing around it. It also helps find the idea, choose a typeface (Arabic too) and spot what the current model repeats by habit; say "this looks like AI" once and every project of yours remembers it.

What to do:
- Nothing is required. Ask for visual work as before; the decisions come as a few lines, then the build.
- Look at .bequite/state/LOOKS.md after a few pieces; add a line for work made earlier if you want the next one to differ from it.
- If it names a stronger program or typeface for a piece, that is an offer: nothing is installed or bought without your yes.

## v6.1.0

Summary: Your changes to BeQuite's own files now survive every update: your version stays and the new one is placed beside it as <file>.new. And there are 14 commands in place of 56; the others are modes, with nothing removed (bq-verify is now /bq-check verify, bq-feature is /bq-auto feature). The full old-to-new table is at the end of commands.md, and plain words still work without any command.

What to do:
- Nothing is required. Keep using /bq-auto, /bq-fix, /bq-plan, /bq-design, /bq-motion and /bequite as before.
- Look for old names in your own scripts or notes; commands.md maps each one.
- If the update line says it kept files you changed, run /bq-pack update merge when you have a minute.

## v6.0.0

Summary: BeQuite now sizes every request first. A small edit is done and checked at once; a feature gets a short plan and a real check; the full process is for new or risky work, or when you say deep. It works on plain requests, with no command typed. What you say in the conversation outranks the pack: it follows the direction you gave, builds the whole piece, and checks the result against each thing you asked for. Your own rules go in .bequite/OWNER.md and approved pieces in .bequite/gold/; no update touches either.

What to do:
- Nothing is required. The two gates 5.5 added to open creative work are back to n/a.
- Write your standing rules in .bequite/OWNER.md, one line each.
- Say "quick" or "deep" to change the depth of any request.

## v5.5.1

Summary: The installer now adds Ahmed Nagdy's delegate skills by default (skip with --no-delegate). Visible work now goes through directions you pick, an independent judge and a level ladder, so nothing generic is called finished. More than one agent follows one set of rules, the orchestra. New commands make stills (/bq-design), design agents (/bq-agent) and work on remote servers (/bq-ship remote). The pack can be mirrored to other agents such as Codex and Cursor.

What to do:
- Open creative work now has two new gates, DIRECTION_SELECTED and JUDGE_DONE, set to pending; its log says so.
- Run /bequite to see the state, then /bequite help for the new commands.
- To use BeQuite in other agents too, re-run the installer with --agents (BEQUITE_AGENTS on Windows).

## v5.5.0

Summary: Visible work now goes through directions you pick, an independent judge and a level ladder, so nothing generic is called finished. More than one agent follows one set of rules, the orchestra. New commands make stills (/bq-design), design agents (/bq-agent) and work on remote servers (/bq-ship remote). The pack can be mirrored to other agents such as Codex and Cursor.

What to do:
- Open creative work now has two new gates, DIRECTION_SELECTED and JUDGE_DONE, set to pending; its log says so.
- Run /bequite to see the state, then /bequite help for the new commands.
- To use BeQuite in other agents too, re-run the installer with --agents (BEQUITE_AGENTS on Windows).
