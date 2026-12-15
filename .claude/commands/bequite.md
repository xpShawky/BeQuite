---
description: BeQuite root menu — shows project state, current mode, current phase, gate status, last command, blockers, and the next 3 recommended commands. Gate-aware — refuses to recommend commands whose required gates aren't met.
---

# /bequite: where the project stands and what to run next

With no argument it is read-only: it reads state, shows the menu and recommends. Routing knowledge: `bequite-orchestrator`.

## Modes with their own playbook

When the first word he typed after the command is in this table, open that playbook (in a plugin install the path starts at `${CLAUDE_PLUGIN_ROOT}/`) and follow it in place of the steps below; the words after it are its arguments (`$ARGUMENTS` in the playbook).

| First word | For | Playbook |
|---|---|---|
| `init` | create the `.bequite/` memory in this project | `.claude/bequite/playbooks/init.md` |
| `discover` | look through the repo before planning | `.claude/bequite/playbooks/discover.md` |
| `doctor` | can this machine build and run it, and which tools it has | `.claude/bequite/playbooks/doctor.md` |
| `mode` | say what kind of work this is (new project, audit, feature, fix, research, release) | `.claude/bequite/playbooks/mode.md` |
| `work` | work folders: `new`, `list`, `switch`, `status`, `close` | `.claude/bequite/playbooks/work.md` |
| `memory` | inspect or snapshot the memory | `.claude/bequite/playbooks/memory.md` |
| `recover` | pick the work up after a break | `.claude/bequite/playbooks/recover.md` |
| `suggest` | which route fits a goal | `.claude/bequite/playbooks/suggest.md` |
| `help` | the full reference, or one command explained | `.claude/bequite/playbooks/help.md` |
| `explain` | a file, a decision or a term in plain words | `.claude/bequite/playbooks/explain.md` |

## Step 0: up to date

If `.claude/bequite/bin/bq-update.sh` exists, run `bash .claude/bequite/bin/bq-update.sh` and put its one line at the top of the menu (hourly check; it installs a new official release by itself, never blocks, and says "skipped" offline). Plugin installs have no such file and update through `/plugin`.

## Step 1: read the state (silently)

`.bequite/state/PROJECT_STATE.md`, `CURRENT_MODE.md`, `CURRENT_PHASE.md`, `WORKFLOW_GATES.md`, `LAST_RUN.md`, `OPEN_QUESTIONS.md`, `PACKS.md`; `.bequite/ACTIVE.md` and the active work's `gates.md`; and in the folder: a manifest (existing repo), `.git/`, `.bequite/`. A missing file is a signal, not an error.

## Step 2: show the menu

```
BeQuite v<version> by xpShawky
<the update line>

Status
  Project:        <existing repo | new project | unknown>
  BeQuite:        <not initialized | fresh | initialized | mid-workflow>
  Mode / phase:   <mode or "not selected"> / <P0..P5 or "not set">
  Active work:    <id - title (type), or "none">   open work items: <n>
  Last run:       <from LAST_RUN.md, or "none">
  Open questions: <n>      Blockers: <open gates that block, or "none">
  Packs:          <core, studio, business as installed>

Phase gates
  P0 Setup <done | partial | pending>   P1 Framing <...>   P2 Build <...>
  P3 Quality <...>   P4 Release <...>   P5 Memory <...>

Recommended next
  1. /<command>   <why>
  2. /<command>   <why>
  3. /<command>   <why>

Commands (14; the modes of each: /bequite help)
  Do it       /bq-auto "<task>"   /bq-fix "<symptom>"   /bq-ui edit|variants
  Think       /bq-plan research|scope|spec|tasks|council
  Check, ship /bq-check verify|test|review|audit|red-team   /bq-ship release|changelog|handoff|remote
  Create      /bq-design (deck)   /bq-motion   /bq-content (dna, voice)
  Learn       /bq-knowledge (watch)
  Agents      /bq-agent design|team|operator
  Business    /bq-business offer|start|earn|jobs|productize
  This pack   /bequite init|doctor|work|memory|recover   /bq-pack update|hooks|taste|skills

Describe the goal and BeQuite picks the skills. Not sure where to start: /bequite suggest "<what you want>".
```

Show only the packs that are installed; a pack that is missing gets one line saying how to add it.

## Step 3: recommend three commands, gate-aware

Never recommend a command whose required gate is open; recommend the command that closes the gate.

| State | Recommend |
|---|---|
| No `.bequite/`, or state files missing | `/bequite init`, then `/bequite mode`, then `/bq-auto phase=P0` |
| Mode not selected | `/bequite mode`, `/bequite help` |
| P0 open | the next pending of `/bequite discover`, `/bequite doctor`; or `/bq-auto phase=P0` |
| P1 open | the next pending of `/bq-plan clarify`, `/bq-plan research`, `/bq-plan scope`, `/bq-plan`; `/bq-auto phase=P1`; `/bq-plan council` when research left a tie |
| P2 open | `/bq-auto implement` (new project), `/bq-auto feature` (add feature) or `/bq-fix` (fix); `/bq-check test` after each task; `/bq-auto phase=P2` |
| P3 open | `/bq-check test` if not green, `/bq-check review`, `/bq-auto phase=P3` |
| P4 open | `/bq-check verify`, `/bq-ship changelog`, `/bq-ship release` |
| P5 open | `/bequite memory snapshot`, `/bq-ship handoff` when someone else takes over, `/bequite work close` |
| Back after a break | `/bequite recover` first |
| Corrupted or contradictory state | `/bequite recover` |

If `LAST_RUN.md` shows a command that was refused for an open gate, say so above the recommendations: which command, which gate, and what closes it.

## `/bequite short`: one line

Same reads, same logic, exactly one line and nothing else:

```
P2 build · work 0007 launch-film (motion) · last: /bq-motion M5 done · next: /bq-motion M6
blocked: PLAN_APPROVED pending (work 0007) · run /bq-plan
BeQuite not initialized · run /bequite init
```

## Quality gate

The status, the phase gates and three recommendations are shown; every recommendation is allowed by the gates; nothing was written.
