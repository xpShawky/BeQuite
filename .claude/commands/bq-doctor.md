---
description: Environment health check - Node / Python / Docker / package managers / ports / scripts / env files / CI / hooks - and the capability inventory of this machine (.bequite/state/CAPABILITIES.md). Reports blockers and the next recommended command.
---

# /bq-doctor: can this machine build and run it, and what does it have

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it, say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

Read-only probes. It never installs a tool and never opens `.env`. Safe to run at any time.

## Gates

Needs `BEQUITE_INITIALIZED`. Sets `DOCTOR_COMPLETE` (also when blockers were found: the report is the result).

## Steps

1. **Read** `.bequite/audits/DISCOVERY_REPORT.md` for the stack (run `/bq-discover` first if it is missing and the folder has code).
2. **Probe the tools the stack needs** with `command -v <tool>` (`where.exe` on Windows) and note each version: Node and its package manager, Python and pip, Rust, Go, Bun, Docker with a reachable daemon, Playwright when it is a dependency. Warn when a version is below what the project documents.
3. **Ports:** which ports the project uses and whether something already listens there.
4. **Env clarity:** which variables the code reads, whether an example file documents them. Names only.
5. **Scripts and README:** do the run, build and test scripts exist, and could a new person start the project from the README alone.
6. **CI:** which workflows exist and what they run.
7. **BeQuite hooks:** present (`.claude/hooks/`) and active (a `hooks` block in `.claude/settings.json` or `settings.local.json`, or the plugin). Not active: say "run `/bq-hooks status`". Never enable them here.
8. **Capability inventory** into `.bequite/state/CAPABILITIES.md`, so every plan's options board offers routes that can run on this machine:
   - **Detect, do not ask:** programs on PATH or in their usual folders (git, Python, Node, ffmpeg, yt-dlp, Whisper; After Effects, Premiere, Blender, DaVinci Resolve, Photoshop, Illustrator), browsers, the browser and computer-use tools this session has, the MCP servers connected. Each with its version or "found, version unknown".
   - **Other agents' command-line tools, for lanes** (`bequite-delegation`, `references/lanes-and-council.md`): Codex, Cursor's agent, OpenCode, the Antigravity CLI, Claude Code, Gemini's CLI and any similar tool on PATH, each with its version and whether it can run read-only. Record them under "Lanes"; `/bq-multi-plan` and `council=on` read this list.
   - **Delegate skills:** for each of `codex`, `cursor-agent`, `agy`, `opencode`, `copilot`, `aider` and `claude` found, note whether its `<tool>-delegate` skill is installed (`cursor-delegate` for `cursor-agent`), in `~/.claude/skills/` or the project's `.agents/skills/`, and whether `delegate-setup` is there. Record it in the same "Lanes" list. When a tool is present without its skill, print one line: `npx --yes skills add amElnagdy/delegate-skills --skill <tool>-delegate --skill delegate-setup --global --agent claude-code --copy --yes` (or re-run the installer with `--with-delegate`). Print it only; never run it. They are another author's code: the user reviews them first.
   - **Image tools:** image generators reachable from this session (connectors, MCP servers, local programs) and image editors, under "Image tools", for the route field of a direction (`bequite-image-direction`).
   - **Ask once, then never again:** paid tools and subscriptions the user already has, accounts the work may use, and anything they do not want used. Names only: never a password, key or token.
   - Refresh it when the user says something changed, or a plan needs a capability the file does not list. In a public repository, ask before committing it.
9. **Connector suggestions.** When a step in the active plan would be much faster with a connector that is not connected, add one line per connector to the report: its name, what it could read or do for this step ("one call in place of N manual searches"), and what it costs. Suggest only: never connect, sign in or accept terms; the user does that.
10. **Write `.bequite/audits/DOCTOR_REPORT.md`:** each probe with a status (ok, warning, missing) and an install hint, then blockers, recommendations, and the next command.

## Output

```
Doctor: <n> ok, <n> warnings, <n> missing    blockers: <list or none>
Capabilities: .bequite/state/CAPABILITIES.md (<n> programs, <n> tools)
Report: .bequite/audits/DOCTOR_REPORT.md
Next: /bq-clarify
```

## Quality gate

Every probe has an explicit status; a probe that fails marks that one tool and the rest continue; nothing was installed; no secret was read or written.

## What usually comes next
Blockers: fix the environment, then re-run. Clean: `/bq-clarify` or `/bq-plan`.
