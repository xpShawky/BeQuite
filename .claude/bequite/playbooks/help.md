# /bequite help - command reference

Read-only. Never edits files.

## `/bequite help` (no argument)

1. Read `commands.md` (project root). It is the single source for the catalog, so this help never drifts from it. If it is missing, read `.bequite/commands/COMMAND_ID_MAP.md` instead and say that `commands.md` is missing (fix: re-run the installer with `--force`).
2. Print it condensed: the three sizes, then the 14 commands with their modes, one line each, in the groups of `commands.md`. If he asks about an old command name, the table at the end of that file says what it is now.
3. End with three starting points that fit the current state (read `.bequite/state/CURRENT_PHASE.md` and `.bequite/ACTIVE.md`), for example:
   - nothing set up yet → `/bequite init`, then `/bequite`
   - an idea for a film or reel → `/bq-motion "<idea>"`; a post or a Short → `/bq-content radar "<niche>"`
   - a poster, a cover or a logo → `/bq-design "<brief>"`; an agent or a team for a purpose → `/bq-agent design "<purpose>"`
   - a server to check or deploy to → `/bq-ship remote targets`, then `/bq-ship remote status`
   - a video to understand → `/bq-knowledge watch "<link>"`; a team that works on its own → `/bq-agent team init`
   - not sure → `/bequite suggest "<what you want>"`

## `/bequite help <command>` (for example `/bequite help bq-motion`)

Read `.claude/commands/<command>.md`, or the playbook `.claude/bequite/playbooks/<mode>.md` for a mode, and summarise in under 25 lines: what it is for, when not to use it, syntax and arguments, required gates (from `.bequite/state/WORKFLOW_GATES.md` → "Required gates by command"), what it reads and writes (work folder files), the skills it usually selects, and the usual next command.

## Related

`/bequite` (menu with live state) · `/bequite short` (one line) · `/bequite suggest` (which route fits my goal) · `/bequite explain` (explain a file or decision).
