# The core pack

Always installed. The engineering pipeline and everything that keeps work honest: memory, research, plans, review, verification, the agent team and agent design, remote servers and the harness commands. 45 commands and 29 skills; the authoritative lists are `templates/bequite/commands/COMMAND_ID_MAP.md` and `templates/bequite/skills/SKILL_REGISTRY.md` (Pack column).

## What it does

- **Setup and memory:** `/bequite`, `/bq-init`, `/bq-discover`, `/bq-doctor` (also writes `CAPABILITIES.md`), `/bq-mode` (with `new` and `existing`), `/bq-work`, `/bq-memory`, `/bq-recover`, `/bq-handoff`.
- **Framing:** `/bq-clarify`, `/bq-research`, `/bq-scope`, `/bq-spec`, `/bq-plan` (with the options board), `/bq-multi-plan`.
- **Build:** `/bq-assign`, `/bq-implement`, `/bq-feature`, `/bq-fix`, `/bq-uiux-variants`, `/bq-live-edit`, `/bq-auto`.
- **Quality and release:** `/bq-test`, `/bq-audit`, `/bq-review`, `/bq-red-team`, `/bq-verify`, `/bq-release`, `/bq-changelog`.
- **Knowledge:** `/bq-knowledge` (build, ask, rag-plan, export, recording, reference, integrate, automation), `/bq-writing-dna`.
- **Agents:** `/bq-agent` (design an agent, a multi-agent system or an expert agent on paper first), `/bq-team`, `/bq-operator`.
- **Servers:** `/bq-remote` (targets, status, logs, diff, apply; reading is free, every change waits for a yes).
- **Harness:** `/bq-budget`, `/bq-taste`, `/bq-forge`, `/bq-eval`, `/bq-update`, `/bq-skill-audit`, `/bq-hooks`, `/bq-help`, `/bq-explain`, `/bq-suggest`.
- **Skills:** orchestrator, context-engineer, anti-hallucination, guard-pass, researcher, project-architect, product-strategist, backend-architect, database-architect, security-reviewer, devops-cloud, testing-gate, release-gate, problem-solver, frontend-design-system, ux-ui-designer, frontend-quality, live-edit, localization-rtl, automation, delegation, writing-dna, hooks-and-copy, human-taste, image-direction, agent-team, agent-builder, skill-auditor, updater.
- **Subagents:** `bq-researcher`, `bq-verifier`, `bq-judge`, `bq-red-team`, `bq-scout`, and the lean workers `bq-reader` and `bq-worker`.
- **Hooks:** SessionStart (session context), Stop (evidence before done), UserPromptSubmit (taste inbox).

## Install alone

`install-bequite.sh --packs core` or `$env:BEQUITE_PACKS="core"`. Routes into studio or business commands (for example a request for a reel) then say which pack to add instead of running.
