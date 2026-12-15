# The core pack

Always installed. The engineering pipeline and everything that keeps work honest: memory, research, plans, review, verification, the agent team and agent design, remote servers and the harness commands. 10 commands, their modes, and 29 skills; the authoritative lists are `templates/bequite/commands/COMMAND_ID_MAP.md` and `templates/bequite/skills/SKILL_REGISTRY.md` (Pack column).

## What it does

- **Setup and memory:** `/bequite`, `/bequite init`, `/bequite discover`, `/bequite doctor` (also writes `CAPABILITIES.md`), `/bequite mode` (with `new` and `existing`), `/bequite work`, `/bequite memory`, `/bequite recover`, `/bq-ship handoff`.
- **Framing:** `/bq-plan clarify`, `/bq-plan research`, `/bq-plan scope`, `/bq-plan spec`, `/bq-plan` (with the options board), `/bq-plan council`.
- **Build:** `/bq-plan tasks`, `/bq-auto implement`, `/bq-auto feature`, `/bq-fix`, `/bq-ui variants`, `/bq-ui edit`, `/bq-auto`.
- **Quality and release:** `/bq-check test`, `/bq-check audit`, `/bq-check review`, `/bq-check red-team`, `/bq-check verify`, `/bq-ship release`, `/bq-ship changelog`.
- **Knowledge:** `/bq-knowledge` (build, ask, rag-plan, export, recording, reference, integrate, automation).
- **Agents:** `/bq-agent` (design an agent, a multi-agent system or an expert agent on paper first), `/bq-agent team`, `/bq-agent operator`.
- **Servers:** `/bq-ship remote` (targets, status, logs, diff, apply; reading is free, every change waits for a yes).
- **Harness:** `/bq-pack budget`, `/bq-pack taste`, `/bq-pack forge`, `/bq-pack eval`, `/bq-pack update`, `/bq-pack skills`, `/bq-pack hooks`, `/bequite help`, `/bequite explain`, `/bequite suggest`.
- **Skills:** orchestrator, context-engineer, anti-hallucination, guard-pass, researcher, project-architect, product-strategist, backend-architect, database-architect, security-reviewer, devops-cloud, testing-gate, release-gate, problem-solver, frontend-design-system, ux-ui-designer, frontend-quality, live-edit, localization-rtl, automation, delegation, writing-dna, hooks-and-copy, human-taste, image-direction, agent-team, agent-builder, skill-auditor, updater.
- **Subagents:** `bq-researcher`, `bq-verifier`, `bq-judge`, `bq-red-team`, `bq-scout`, and the lean workers `bq-reader` and `bq-worker`.
- **Hooks:** SessionStart (session context), UserPromptSubmit (taste inbox).

## Install alone

`install-bequite.sh --packs core` or `$env:BEQUITE_PACKS="core"`. Routes into studio or business commands (for example a request for a reel) then say which pack to add instead of running.
