# Installing BeQuite for other agents

BeQuite is written for Claude Code and installs the same files everywhere. To use it in Codex, Cursor, Antigravity, Gemini CLI, OpenCode or GitHub Copilot CLI as well (for example to continue a project when one agent's usage runs out), add the agents option to the normal install. What each agent reads, with sources and dates: `.claude/bequite/docs/specs/AGENT_COMPATIBILITY_MATRIX.md` (checked 2026-12-12). Day-to-day use: `USING_BEQUITE_OUTSIDE_CLAUDE_CODE.md`.

## 1. Install with the agents option

Inside the project:

```bash
# macOS / Linux / Git Bash: every supported agent
curl -fsSL https://raw.githubusercontent.com/xpShawky/BeQuite/main/scripts/install-bequite.sh | bash -s -- --agents all
# or only some of them
curl -fsSL https://raw.githubusercontent.com/xpShawky/BeQuite/main/scripts/install-bequite.sh | bash -s -- --agents codex,cursor
```
```powershell
# Windows
$env:BEQUITE_AGENTS = 'all'      # or 'codex,cursor,antigravity,opencode,copilot,gemini'
irm https://raw.githubusercontent.com/xpShawky/BeQuite/main/scripts/install-bequite.ps1 | iex
```

From a local clone: `install-bequite.sh --from-local <clone> --agents all`, or set `$env:BEQUITE_FROM_LOCAL` as well. On a project that already has BeQuite, add `--force` (or `$env:BEQUITE_FORCE=1`); memory in `.bequite/` is never overwritten.

Names: `claude` (the default, always included), `codex`, `cursor`, `antigravity`, `opencode`, `copilot`, `gemini`, or `all`. All six other agents read the same folder, so any name other than `claude` writes the same files; the names are saved in `.bequite/state/OTHER_AGENTS.md` and an update repeats them.

## 2. What gets written

| Path | What | Safe to run again |
|---|---|---|
| `.agents/skills/bequite-*/` | a copy of `.claude/skills/bequite-*/` | the pack's folders are replaced; other folders there are left alone |
| `.agents/skills/<command>/SKILL.md` | one pointer skill per command (`bq-auto`, `bq-help`, `bequite`, ...): the command's name and description, and a body that says "open `.claude/commands/<command>.md` and follow it exactly" | rewritten each time; a skill of yours with the same name is skipped, never overwritten |
| `AGENTS.md` | the BeQuite block between `<!-- BEQUITE -->` and `<!-- /BEQUITE -->` (source: `templates/AGENTS.bequite.md`) | only the text between the markers changes |

The command files stay the single source: editing `.claude/commands/bq-fix.md` changes what `$bq-fix` does in Codex too, with no second copy to keep in step.

To refresh the mirror by hand (after editing skills, for example), from the project root:

```bash
bash .claude/bequite/bin/bq-mirror.sh --agents all
```

## 2b. Delegate skills (installed by default)

Ahmed Nagdy's skills (`amElnagdy/delegate-skills`, MIT) let this session hand a job to another agent's command-line tool and review the result. BeQuite uses them and never copies them into the pack. The installer adds them by default; to skip them:

```bash
install-bequite.sh --no-delegate
```
```powershell
$env:BEQUITE_WITH_DELEGATE = '0'
```

After the normal install it looks for `codex`, `cursor-agent`, `agy`, `opencode`, `copilot`, `aider` and `claude` on the PATH. For the ones it finds, it runs one `npx --yes skills add amElnagdy/delegate-skills --skill <tool>-delegate ... --skill delegate-setup --global --agent claude-code --copy --yes`. If `npx` is missing, it prints the command and goes on. If the step fails, it warns and the BeQuite install still succeeds. These skills run with your agent's permissions, so review them before use. To see the command without running it, set `BEQUITE_DELEGATE_DRYRUN=1`. `/bequite doctor` shows which delegate skills are installed.

## 3. Per agent

| Agent | After the install | Call a command |
|---|---|---|
| **Codex** (CLI, IDE extension, ChatGPT desktop app) | nothing more: it reads `AGENTS.md` and `.agents/skills/` | `$bq-auto <task>` or `/skills`; in ChatGPT type `@` |
| **Cursor** | nothing more | `/` in Agent chat, pick `bq-auto` |
| **Antigravity** (app, IDE, CLI) | nothing more: it reads `AGENTS.md` (and `GEMINI.md`) and `.agents/skills/` | `/bq-auto <task>` in the app and the CLI |
| **Gemini CLI** | add `"context": {"fileName": ["AGENTS.md", "GEMINI.md"]}` to `.gemini/settings.json` so it reads `AGENTS.md` (the installer prints this line and does not edit your settings) | no explicit call is documented: ask for the skill by name and approve its activation |
| **OpenCode** | nothing more | `@bq-auto <task>` |
| **GitHub Copilot CLI** | nothing more | `Use the /bq-auto skill to <task>` |
| **Any other agent with file access** | point it at `AGENTS.md` | "Open `.claude/commands/bq-auto.md` and follow it exactly; my task is: ..." |

Plain chat models without file access: paste the BeQuite block from `AGENTS.md`, the command file and the state files, and copy the results back by hand.

## 4. Several agents on one project

`.bequite/` is the shared memory. One agent works at a time on a task. Each one reads the BeQuite block in `AGENTS.md`, `.bequite/ACTIVE.md` (with its Next step line), the tail of the active work's `log.md` and `.bequite/state/LAST_RUN.md` before acting, and writes the next step back before a long step and after every finished step. All of them obey the same gates.

## 5. What does not carry over yet

- The pack's safety hooks run only in Claude Code. Other agents have their own hook systems (listed in the matrix); BeQuite ships no hooks for them.
- Subagents are Claude Code's. Elsewhere the independent judge and verifier run as a fresh session that did not do the work.
- Cursor, OpenCode and Copilot CLI also read `.claude/skills/`, so the `bequite-*` skills can be listed twice there (behaviour UNVERIFIED).
- Removing an agent later does not delete `.agents/skills/`; delete the folders yourself if you no longer want them.
