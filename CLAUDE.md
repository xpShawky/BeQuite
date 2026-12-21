# CLAUDE.md

Operating instructions for working **on the BeQuite repository** (the source of the pack). Read on every session start. Keep this file lean: detail lives in skills and `.claude/bequite/docs/`.

## What this repo is

BeQuite is a lightweight workflow pack for Claude Code (and other agents): slash commands, skills, a `.bequite/` memory scaffold, gates and evidence rules, all markdown. Current version: **v6.5.0** (decide before drawing, looks that vary, the creative loop with a judge and a level ladder, the orchestra rules for more than one agent, and running in other agents; it follows the v5.0.0 relaunch after v4.0.0 "Titan"). Direction: lightweight only. No Studio, no heavy CLI/TUI, no hosted or heavy dashboard (an optional local status page is described and not built), no Docker, no database (ADR-001, ADR-004).

## Layout

| Path | What it is | Ships to user projects |
|---|---|---|
| `.claude/commands/` | 14 commands in three packs, core, studio and business | yes |
| `.claude/bequite/playbooks/` | one playbook per mode of a command (`/bq-check verify` opens `verify.md`); a new procedure is a mode here, not a new command (catalog IDs in `templates/bequite/commands/COMMAND_ID_MAP.md`) | yes |
| `.claude/skills/bequite-*/` | 41 skills in the same packs (registry: `templates/bequite/skills/SKILL_REGISTRY.md`) | yes |
| `.claude/bequite/docs/` | reference docs commands cite: `architecture/`, `specs/`, `decisions/` (ADRs), `runbooks/` | yes |
| `.claude/hooks/`, `.claude/settings*.json.example` | opt-in safety hooks (never active by default in a script install) | yes |
| `agents/` | 7 subagents (`bq-researcher`, `bq-verifier`, `bq-judge`, `bq-red-team`, `bq-scout`, `bq-reader`, `bq-worker`); a script install copies them into `.claude/agents/` | yes |
| `.claude/bequite/bin/` | `bq-update.sh`, `bq-migrate.sh` (runs after each update), `bq-mirror.sh` (other agents), `bq-place.sh` (places files without overwriting what the owner changed; `install-bequite.ps1` carries the same rules); `.claude/bequite/WHATS_NEW.md` is the note shown once after an update | yes |
| `.claude-plugin/`, `hooks/hooks.json` | the plugin manifest and the hooks a plugin install turns on | plugin only |
| `evals/` | eval scenarios for `/bq-pack eval` | no |
| `templates/bequite/` | the clean `.bequite/` scaffold (incl. `work/_template/`) | yes, never overwriting |
| `templates/CLAUDE.bequite.md`, `templates/AGENTS.bequite.md` | the BeQuite blocks the installers write into a project's CLAUDE.md and AGENTS.md | yes |
| `scripts/install-bequite.{ps1,sh}` | installers | entry point |
| `scripts/bq_check.py` | self-check: rules as failing checks (CI runs it) | no |
| `motion-library/` | studied reference films for `/bq-motion` (media gitignored; breakdowns tracked) | no |
| `commands.md`, `README.md`, `CHANGELOG.md`, `AGENTS.md` | public docs | `commands.md` yes |
| `.bequite/` | **this repo's own working memory, local only (gitignored)**; Titan plan + research live there | no |

## Rules for changing the pack

1. **Run `python3 scripts/bq_check.py` before every commit** and keep it green. It checks installer safety, frontmatter, references, counts, the contract block and gate names.
2. **Installers:** `install-bequite.ps1` must stay pure ASCII, no BOM, no `param()` / `CmdletBinding`, no `exit` (it runs through `irm | iex`). Never write it with `utf-8-sig` or PowerShell's default encoding. A change to how files are placed goes into both `bq-place.sh` and the PowerShell functions, and `bash scripts/test_keep.sh` (one matrix, both installers) passes. Test both installers end to end (bash, and PowerShell via `[Text.Encoding]::UTF8.GetString([IO.File]::ReadAllBytes(...)) | iex`) when they change.
3. **Every action command carries the standard contract block.** Don't hand-edit it; change it in `bq_check.py` and run `python3 scripts/bq_check.py --fix contract`.
4. **Memory paths:** per-work artifacts live in `.bequite/work/<id>/` (spec: `.claude/bequite/docs/architecture/WORK_FOLDERS.md`). Never point a command at the old flat files (`SCOPE.md`, `IMPLEMENTATION_PLAN.md`, `TASK_LIST.md`, `VERIFY_REPORT.md`).
5. **New gate?** Add it to `templates/bequite/state/WORKFLOW_GATES.md` (project) or `templates/bequite/work/_template/gates.md` (work) first.
6. **New command or skill:** a new procedure is a mode with a playbook; `bq_check` refuses a sixteenth command. For either: justify the shape (command vs argument vs skill, `FEATURE_TYPE_TAXONOMY.md`), then update in the same commit: `COMMAND_ID_MAP.md` / `SKILL_REGISTRY.md` / `SKILL_ROUTER.md`, `ORCHESTRATION_MAP.md`, `commands.md`, `README.md`, `/bequite help`, the `/bequite` menu, and `CHANGELOG.md`.
7. **Never commit third-party media** (reference films, frames, audio). `.gitignore` covers `motion-library/`.
8. **Releases:** a `v*.*.*` tag runs `bq_check` and creates a GitHub Release from `CHANGELOG.md`. Tags and pushes to a release are the owner's decision; ask first.

## Core operating rules

1. **Tool neutrality.** Named tools are examples. Research, compare and justify with the 10 decision questions below.
2. **Size first.** Quick work is done and checked at once; standard work gets a plan of a few lines and a real check; research → plan → approval is for deep work (new ground, risk, or the owner asks). The owner's words outrank the pack.
3. **Skills when they help.** Load the skills a task needs; the `Skill Selection:` block is printed in deep work only.
4. **Evidence over claims.** No "done" without command + exit code + output; otherwise `UNVERIFIED:`. Banned in completion reports: should, probably, seems to, appears to, I think it works, might, hopefully, in theory.
5. **Verify each phase** before starting the next; failures go to `/bq-fix`.
6. **Write back** after real actions: `AGENT_LOG`, `LAST_RUN`, the work `log.md`, `MISTAKE_MEMORY` when a lesson surfaced, and `CHANGELOG.md` when behaviour changed.
7. **Iron Law X:** every change ships operationally complete.
8. **PhantomRaven defense:** never add a package without verifying it in its registry in this session.
9. **Read before editing; reproduce before fixing.**
10. **Gates belong to deep work.** In deep work a missing gate stops the command and names the prerequisite; quick and standard work have no gate order.
11. **No auto-installed dependencies** (scraping tools, frontend libs, Docker, test frameworks, deploy or auth libs) without the 10 decision questions.
12. **Frontend quality promise:** every visible section meets the Design DNA; motion pages pass the performance budget (`bequite-frontend-design-system`, `references/web-motion.md`).
13. **Models:** BeQuite recommends a model per task; it never switches models. Report the model actually running.
14. **BeQuite eats its own food:** when discipline drifts, audit before adding features.

### The 10 decision questions

1. What is the project type? 2. What is the actual problem? 3. What scale is expected? 4. What constraints exist? 5. What stack already exists? 6. What user experience is required? 7. What failure risks exist? 8. What tools are proven for this case? 9. What tools are overkill? 10. What gives the best output with the least complexity?

Don't say "Use X." Say "X is one candidate; compare it with the alternatives and use it only if it fits."

## Hard human gates

Even in auto mode, stop for an explicit yes before: destructive deletion · migrations on shared/production DBs · production server, VPS, Nginx or SSL changes · paid services or paid credits · secret/key handling · auth or security model changes · architecture changes · deleting implementations with live callers · scope contradictions · explicit manual-approval requests · cost or time ceilings · 3 consecutive failures · UI variant winner selection · in deep creative work the pick of a direction and the owner's verdict · release push/tag · and, for creative work, the script, style and render plan (`/bq-motion` M2-M4).

## History

v0.1 → v2.0.0-alpha.6 was a heavy direction (Studio, Docker, CLI), retired by ADR-004; it lives on the `archive/v2` branch. v3 alphas built the lightweight pack. v4 "Titan" added work folders, enforcement, the motion studio, web motion and clean installs. See `CHANGELOG.md`.
