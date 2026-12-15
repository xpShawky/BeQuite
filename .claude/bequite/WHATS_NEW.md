# What is new in BeQuite

One section per version, newest first. The updater shows the section for the version it installed, once, then never again for that version. A section named `Unreleased` is shown when no section matches the installed version; rename it to the version number at release.

Each section has two parts, and the notice reads them by name: `Summary:` (one paragraph, ten seconds to read) and `What to do:` (three lines).

## v6.0.0

Summary: BeQuite now sizes every request first. A small edit is done and checked at once; a feature gets a short plan and a real check; the full process is for new or risky work, or when you say deep. It works on plain requests, with no command typed. What you say in the conversation outranks the pack: it follows the direction you gave, builds the whole piece, and checks the result against each thing you asked for. Your own rules go in .bequite/OWNER.md and approved pieces in .bequite/gold/; no update touches either.

What to do:
- Nothing is required. The two gates 5.5 added to open creative work are back to n/a.
- Write your standing rules in .bequite/OWNER.md, one line each.
- Say "quick" or "deep" to change the depth of any request.

## v5.5.1

Summary: The installer now adds Ahmed Nagdy's delegate skills by default (skip with --no-delegate). Visible work now goes through directions you pick, an independent judge and a level ladder, so nothing generic is called finished. More than one agent follows one set of rules, the orchestra. New commands make stills (/bq-design), design agents (/bq-agent) and work on remote servers (/bq-remote). The pack can be mirrored to other agents such as Codex and Cursor.

What to do:
- Open creative work now has two new gates, DIRECTION_SELECTED and JUDGE_DONE, set to pending; its log says so.
- Run /bequite to see the state, then /bq-help for the new commands.
- To use BeQuite in other agents too, re-run the installer with --agents (BEQUITE_AGENTS on Windows).

## v5.5.0

Summary: Visible work now goes through directions you pick, an independent judge and a level ladder, so nothing generic is called finished. More than one agent follows one set of rules, the orchestra. New commands make stills (/bq-design), design agents (/bq-agent) and work on remote servers (/bq-remote). The pack can be mirrored to other agents such as Codex and Cursor.

What to do:
- Open creative work now has two new gates, DIRECTION_SELECTED and JUDGE_DONE, set to pending; its log says so.
- Run /bequite to see the state, then /bq-help for the new commands.
- To use BeQuite in other agents too, re-run the installer with --agents (BEQUITE_AGENTS on Windows).
