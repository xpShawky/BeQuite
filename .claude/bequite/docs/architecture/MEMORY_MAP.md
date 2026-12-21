# Memory map: who writes each memory file, who reads it, and when

The `.bequite/` scaffold (`templates/bequite/` in the BeQuite repo) is one set. This page lists, for each state, log and DNA file, who writes it, who reads it and when. A file with no reader, or no writer, is a gap to wire or to retire; the gaps found on 2026-12-12 are listed at the end. Nothing here is deleted by this page.

"Every action command" means the standard contract block at the top of each command (`PIPELINE.md` stages 1 and 10). "The hook" means a hook that is turned on (a plugin install turns on the context hooks; a script install needs `/bq-pack hooks enable`).

## Work and session

| File | Written by, when | Read by, when |
|---|---|---|
| `ACTIVE.md` | `/bequite work new`, `switch`, `close`; every agent writes its Next step line before a long step and after each finished step | every action command at stage 1; the SessionStart hook; another agent continuing the work |
| `gold/`, `~/.bequite/gold/` | the session in which the owner approves a piece, in the same turn | every visual job, before building |
| `work/<id>/brief.md` | stage 0 of the loop (job card); `/bq-plan clarify` | every later stage of that work; the judge (the effect to rank for) |
| `work/<id>/references.md` | creative stage 1 | directions (stage 2), system (stage 3), the judge (stage 6) |
| `work/<id>/directions.md` | creative stage 2 | the owner's pick; the build; the judge (fields and declared deviations) |
| `work/<id>/research.md`, `spec.md`, `plan.md`, `tasks.md` | `/bq-plan research`, `/bq-plan spec`, `/bq-plan scope`, `/bq-plan`, `/bq-plan tasks` | the next phase command; `/bq-check verify` converge |
| `work/<id>/gates.md` | the command that closes each gate; `/bequite work new` sets the creative gates to pending; `bq-migrate.sh` adds the two newer creative gates to open work | every action command before it acts |
| `work/<id>/evidence.md` | every check, with command and output | `/bq-check verify`, `/bequite work close`, the owner |
| `work/<id>/prompts.md` | the build, when a route is to generate | the finish; the next round; `MODEL_NOTES.md` lines |
| `work/<id>/verdict.md` | the `bq-judge` subagent (stage 6) | the builder for the repair target; the owner (stage 7) |
| `work/<id>/log.md` | every action command on that work | `/bequite recover`, `/bequite work status`, another agent continuing |
| `work/<id>/retro.md` | `/bequite work close` | the first plan of the next work of the same type |
| `state/LAST_RUN.md` | every action command | the SessionStart hook; `/bequite`; another agent continuing |
| `logs/AGENT_LOG.md` | every action command | `/bequite memory`, `/bequite recover` (history) |
| `skills/SKILL_USAGE_LOG.md` | every action command (skills it selected) | `/bq-pack skills` (reach in practice) |
| `commands/NEXT_COMMAND_LOG.md` | `/bequite suggest` | `/bq-pack skills` drift check |

## Project state

| File | Written by, when | Read by, when |
|---|---|---|
| `state/PROJECT_STATE.md` | `/bequite init`, `/bequite mode`, `/bq-check audit` | `/bequite`, `/bequite suggest`, `/bq-ship handoff` |
| `state/CURRENT_MODE.md`, `CURRENT_PHASE.md` | `/bequite init`, `/bequite mode`, `/bq-auto`, phase commands | `/bequite`, `/bequite suggest`, `/bequite recover` |
| `state/MODE_HISTORY.md` | `/bq-auto` (mode used) | `/bq-pack budget set` (comparable past work) |
| `state/WORKFLOW_GATES.md` | `/bequite init`, project-level gate commands | every action command before it acts |
| `state/DECISIONS.md` | `/bq-plan`, `/bq-plan spec`, `/bq-plan clarify`, team and lead sessions | `/bq-plan`, `/bq-ship changelog`, `/bequite explain` |
| `state/OPEN_QUESTIONS.md` | `/bequite init`, `/bq-plan clarify`, the missing-capability block | `/bequite`, `/bq-plan research`, `/bq-plan`, `/bequite memory` |
| `state/ASSUMPTIONS.md` | `/bq-plan scope` and `bequite-presentation-builder` when they assume | the owner only |
| `state/CAPABILITIES.md` | `/bequite init` (first pass), `/bequite doctor` (programs, image tools, other agents' CLIs) | the options board and the route field of `directions.md`; `/bq-plan`; the SessionStart hook. Missing: run `/bequite doctor` first |
| `state/MODEL_NOTES.md` | the builder after each image model round; the judge's level beside the owner's (stage 8) | `bequite-image-direction` before a model is used; the route field of `directions.md`. Missing: copy the template and treat every model as untested |
| `state/MISTAKE_MEMORY.md` | any command when a lesson surfaced; `/bequite work close` | stage 1 of every action command (top lessons); the SessionStart hook |
| `state/PROJECT_DNA.md` | `/bequite discover` (code conventions) | `/bq-plan`, `/bq-check review`, `bequite-context-engineer` |
| `state/WORKING_NOTES.md`, `CONTEXT_SUMMARY.md` | `bequite-context-engineer` at step boundaries and compaction | the same session after compaction |
| `state/FRONTEND_CONTEXT_SUMMARY.md` | `bequite-frontend-design-system` after each section | `/bq-auto feature` before the next section |
| `state/AUTO_MODE_RULES.md` | the scaffold only | `/bq-auto` |
| `state/REMOTES.md` | the user, `/bq-ship remote targets` | `/bq-ship remote`, `bequite-devops-cloud` |
| `state/TRUSTED_SOURCES.md` | the user only | `/bq-pack skills find` (install without a yes) |
| `state/OTHER_AGENTS.md`, `PACKS.md` | the installers | the installers, `bq-update.sh`, `bq-migrate.sh` |
| `state/UPDATE_SOURCE.md` | the user | `bq-update.sh` |
| `state/BEQUITE_VERSION.md`, `UPDATE_CHECK.md`, `UPDATE_NOTICE.md` | `bq-update.sh`, `bq-migrate.sh` | the same scripts; `/bq-pack update` |
| `logs/UPDATE_LOG.md` | `bq-update.sh`, `bq-migrate.sh` | `/bq-pack update` (history), the owner |
| `research/EVIDENCE_LOG.md` | `/bq-auto implement` (strict sources) | `/bq-check verify`, the owner |

## Taste and DNA

| File | Written by, when | Read by, when |
|---|---|---|
| `state/TASTE_RULES.md` | `/bq-pack taste review` (each approved rule, one line) | the SessionStart hook (prints the last rules) |
| `state/LOOKS.md` | the builder, one line after each visual piece | the seven decisions before the next one; the judge (repetition) |
| `~/.bequite/looks.md`, `~/.bequite/habits.md` | the builder after each visual piece; at once when the owner says something looks like AI; `/bq-pack taste probe` | every visual job in every project, before deciding |
| `state/TASTE_INBOX.md` | the UserPromptSubmit hook (corrections); `/bq-pack taste add`; the owner's words at stage 7 | `/bq-pack taste review`; the SessionStart hook (count of open entries) |
| `design/DESIGN_DNA.md` | stage 3 of the loop; `/bq-pack taste review` after the owner's yes | stages 2 and 3 of the next visible job; `/bq-ui edit`, `/bq-check review`, continuity checks |
| `writing/WRITING_DNA.md` and its rule, sample and pattern files | `/bq-content voice`; stage 3 for copy; `/bq-pack taste review` | the next piece of copy; the team's writer and editor roles |
| the work's Motion DNA in `spec.md` | `/bq-motion` M3 | the build rounds and the judge of that film |
| `uiux/SECTION_MAP.md`, `LIVE_EDIT_LOG.md`, `UIUX_VARIANTS_REPORT.md`, `selected-variant.md` | `/bq-ui edit`, `/bq-ui variants` | the same commands on the next edit |
| `presentations/*` | `/bq-design deck` | `/bq-design deck` |
| `design/DESIGN_CONTINUITY_REPORT.md`, `audits/VISUAL_QA_REPORT.md` | `/bq-check verify` for UI work | `/bq-check verify`, the owner |

## Gaps found (2026-12-12)

Written, never read by any command or skill:
- `design/MOTION_DNA.md` (project-wide motion rules): `/bq-pack taste review` writes it; it is not in the scaffold and `bequite-motion-director` does not open it.
- `state/ASSUMPTIONS.md`: written by `/bq-plan scope` and the presentation skill; no command opens it before acting.

Neither written nor read by a command or skill (docs mention some of them):
- `state/FRONTIER_REASONING_SUMMARY.md`, `LOW_COST_MODEL_RULES.md`, `CONFIDENCE_RULES.md`, `FILE_RISK_RULES.md`, `CONTEXT_COMPACTION_RULES.md` (cited by architecture docs only).
- `design/FRONTEND_SKILL_MAP.md`.
- `jobs/AI_ASSISTED_WORK.md`, `jobs/COMMUNITY_SIGNALS.md`, `jobs/HIDDEN_GEMS.md`, `money/AI_ASSISTED_PATHS.md`, `money/COMMUNITY_SIGNALS.md`, `money/HIDDEN_GEMS.md`.

Created by a command or hook, not shipped in the scaffold (by design): `state/TASTE_INBOX.md`, `state/OTHER_AGENTS.md`, `state/PACKS.md`, `state/UPDATE_CHECK.md`, `state/UPDATE_NOTICE.md`, and the per-work creative files (`references.md`, `directions.md`, `prompts.md`, `verdict.md`, `retro.md`), which are not in `work/_template/`.
