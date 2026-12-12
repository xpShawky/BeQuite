# Memory map: who writes each memory file, who reads it, and when

The `.bequite/` scaffold (`templates/bequite/` in the BeQuite repo) is one set. This page lists, for each state, log and DNA file, who writes it, who reads it and when. A file with no reader, or no writer, is a gap to wire or to retire; the gaps found on 2026-12-12 are listed at the end. Nothing here is deleted by this page.

"Every action command" means the standard contract block at the top of each command (`PIPELINE.md` stages 1 and 10). "The hook" means a hook that is turned on (a plugin install turns on the context hooks; a script install needs `/bq-hooks enable`).

## Work and session

| File | Written by, when | Read by, when |
|---|---|---|
| `ACTIVE.md` | `/bq-work new`, `switch`, `close`; every agent writes its Next step line before a long step and after each finished step | every action command at stage 1; the SessionStart hook; another agent continuing the work |
| `work/<id>/brief.md` | stage 0 of the loop (job card); `/bq-clarify` | every later stage of that work; the judge (the effect to rank for) |
| `work/<id>/references.md` | creative stage 1 | directions (stage 2), system (stage 3), the judge (stage 6) |
| `work/<id>/directions.md` | creative stage 2 | the owner's pick; the build; the judge (fields and declared deviations) |
| `work/<id>/research.md`, `spec.md`, `plan.md`, `tasks.md` | `/bq-research`, `/bq-spec`, `/bq-scope`, `/bq-plan`, `/bq-assign` | the next phase command; `/bq-verify` converge |
| `work/<id>/gates.md` | the command that closes each gate; `/bq-work new` sets the creative gates to pending; `bq-migrate.sh` adds the two newer creative gates to open work | every action command before it acts |
| `work/<id>/evidence.md` | every check, with command and output | `/bq-verify`, `/bq-work close`, the owner |
| `work/<id>/prompts.md` | the build, when a route is to generate | the finish; the next round; `MODEL_NOTES.md` lines |
| `work/<id>/verdict.md` | the `bq-judge` subagent (stage 6) | the builder for the repair target; the owner (stage 7) |
| `work/<id>/log.md` | every action command on that work | `/bq-recover`, `/bq-work status`, another agent continuing |
| `work/<id>/retro.md` | `/bq-work close` | the first plan of the next work of the same type |
| `state/LAST_RUN.md` | every action command | the SessionStart hook; `/bequite`; another agent continuing |
| `logs/AGENT_LOG.md` | every action command | `/bq-memory`, `/bq-recover` (history) |
| `skills/SKILL_USAGE_LOG.md` | every action command (skills it selected) | `/bq-skill-audit` (reach in practice) |
| `commands/NEXT_COMMAND_LOG.md` | `/bq-suggest` | `/bq-skill-audit` drift check |

## Project state

| File | Written by, when | Read by, when |
|---|---|---|
| `state/PROJECT_STATE.md` | `/bq-init`, `/bq-mode`, `/bq-audit` | `/bequite`, `/bq-suggest`, `/bq-handoff` |
| `state/CURRENT_MODE.md`, `CURRENT_PHASE.md` | `/bq-init`, `/bq-mode`, `/bq-auto`, phase commands | `/bequite`, `/bq-suggest`, `/bq-recover` |
| `state/MODE_HISTORY.md` | `/bq-auto` (mode used) | `/bq-budget set` (comparable past work) |
| `state/WORKFLOW_GATES.md` | `/bq-init`, project-level gate commands | every action command before it acts |
| `state/DECISIONS.md` | `/bq-plan`, `/bq-spec`, `/bq-clarify`, team and lead sessions | `/bq-plan`, `/bq-changelog`, `/bq-explain` |
| `state/OPEN_QUESTIONS.md` | `/bq-init`, `/bq-clarify`, the missing-capability block | `/bequite`, `/bq-research`, `/bq-plan`, `/bq-memory` |
| `state/ASSUMPTIONS.md` | `/bq-scope` and `bequite-presentation-builder` when they assume | the owner only |
| `state/CAPABILITIES.md` | `/bq-init` (first pass), `/bq-doctor` (programs, image tools, other agents' CLIs) | the options board and the route field of `directions.md`; `/bq-plan`; the SessionStart hook. Missing: run `/bq-doctor` first |
| `state/MODEL_NOTES.md` | the builder after each image model round; the judge's level beside the owner's (stage 8) | `bequite-image-direction` before a model is used; the route field of `directions.md`. Missing: copy the template and treat every model as untested |
| `state/MISTAKE_MEMORY.md` | any command when a lesson surfaced; `/bq-work close` | stage 1 of every action command (top lessons); the SessionStart hook |
| `state/PROJECT_DNA.md` | `/bq-discover` (code conventions) | `/bq-plan`, `/bq-review`, `bequite-context-engineer` |
| `state/WORKING_NOTES.md`, `CONTEXT_SUMMARY.md` | `bequite-context-engineer` at step boundaries and compaction | the same session after compaction |
| `state/FRONTEND_CONTEXT_SUMMARY.md` | `bequite-frontend-design-system` after each section | `/bq-feature` before the next section |
| `state/AUTO_MODE_RULES.md` | the scaffold only | `/bq-auto` |
| `state/REMOTES.md` | the user, `/bq-remote targets` | `/bq-remote`, `bequite-devops-cloud` |
| `state/TRUSTED_SOURCES.md` | the user only | `/bq-skill-audit find` (install without a yes) |
| `state/OTHER_AGENTS.md`, `PACKS.md` | the installers | the installers, `bq-update.sh`, `bq-migrate.sh` |
| `state/UPDATE_SOURCE.md` | the user | `bq-update.sh` |
| `state/BEQUITE_VERSION.md`, `UPDATE_CHECK.md`, `UPDATE_NOTICE.md` | `bq-update.sh`, `bq-migrate.sh` | the same scripts; `/bq-update` |
| `logs/UPDATE_LOG.md` | `bq-update.sh`, `bq-migrate.sh` | `/bq-update` (history), the owner |
| `research/EVIDENCE_LOG.md` | `/bq-implement` (strict sources) | `/bq-verify`, the owner |

## Taste and DNA

| File | Written by, when | Read by, when |
|---|---|---|
| `state/TASTE_RULES.md` | `/bq-taste review` (each approved rule, one line) | the SessionStart hook (prints the last rules) |
| `state/TASTE_INBOX.md` | the UserPromptSubmit hook (corrections); `/bq-taste add`; the owner's words at stage 7 | `/bq-taste review`; the SessionStart hook (count of open entries) |
| `design/DESIGN_DNA.md` | stage 3 of the loop; `/bq-taste review` after the owner's yes | stages 2 and 3 of the next visible job; `/bq-live-edit`, `/bq-review`, continuity checks |
| `writing/WRITING_DNA.md` and its rule, sample and pattern files | `/bq-writing-dna`; stage 3 for copy; `/bq-taste review` | the next piece of copy; the team's writer and editor roles |
| the work's Motion DNA in `spec.md` | `/bq-motion` M3 | the build rounds and the judge of that film |
| `uiux/SECTION_MAP.md`, `LIVE_EDIT_LOG.md`, `UIUX_VARIANTS_REPORT.md`, `selected-variant.md` | `/bq-live-edit`, `/bq-uiux-variants` | the same commands on the next edit |
| `presentations/*` | `/bq-presentation` | `/bq-presentation` |
| `design/DESIGN_CONTINUITY_REPORT.md`, `audits/VISUAL_QA_REPORT.md` | `/bq-verify` for UI work | `/bq-verify`, the owner |

## Gaps found (2026-12-12)

Written, never read by any command or skill:
- `design/MOTION_DNA.md` (project-wide motion rules): `/bq-taste review` writes it; it is not in the scaffold and `bequite-motion-director` does not open it.
- `state/ASSUMPTIONS.md`: written by `/bq-scope` and the presentation skill; no command opens it before acting.

Neither written nor read by a command or skill (docs mention some of them):
- `state/FRONTIER_REASONING_SUMMARY.md`, `LOW_COST_MODEL_RULES.md`, `CONFIDENCE_RULES.md`, `FILE_RISK_RULES.md`, `CONTEXT_COMPACTION_RULES.md` (cited by architecture docs only).
- `design/FRONTEND_SKILL_MAP.md`.
- `jobs/AI_ASSISTED_WORK.md`, `jobs/COMMUNITY_SIGNALS.md`, `jobs/HIDDEN_GEMS.md`, `money/AI_ASSISTED_PATHS.md`, `money/COMMUNITY_SIGNALS.md`, `money/HIDDEN_GEMS.md`.

Created by a command or hook, not shipped in the scaffold (by design): `state/TASTE_INBOX.md`, `state/OTHER_AGENTS.md`, `state/PACKS.md`, `state/UPDATE_CHECK.md`, `state/UPDATE_NOTICE.md`, and the per-work creative files (`references.md`, `directions.md`, `prompts.md`, `verdict.md`, `retro.md`), which are not in `work/_template/`.
