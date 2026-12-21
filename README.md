<div align="center">

# BeQuite

**A workflow pack for coding agents. It sizes every request first, does small things at once, goes deep only when the job needs it, and proves its work before it says done.**

**Version:** `6.5.0` · MIT · by **xpShawky** ([Ahmed Shawky](https://github.com/xpShawky))

</div>

---

## What it is

BeQuite is a set of skills, command playbooks and a small project memory, written in plain markdown with a few scripts. You install it into a project and keep working the way you already do: you talk to the agent, and BeQuite gives it the craft knowledge, the checks and the memory. It was written for Claude Code and also runs in Codex, Cursor, Antigravity, OpenCode, Gemini CLI and Copilot CLI.

## Why it is different

- **It sizes the job first.** A one-line edit is done and checked in one step. A feature gets a short plan and a real check. Only new or risky work gets research, an approved plan and an independent review. You never pay the full process for a small task.
- **Your word comes first.** What you say in the conversation outranks anything written in the pack. When you describe what you want, it builds exactly that and checks the result against each thing you asked for. When there is a real risk it tells you once, then does it.
- **Proof, not promises.** "It works" comes with the command that was run and its result, or with a plain statement of what was not checked.
- **It decides before it draws.** What the piece says, where its colours, typeface and pictures come from in your subject, and what the last piece looked like are settled first. The work comes out closer the first time, and two projects do not end up with one look.
- **Taste comes from real work.** For anything people will look at, it studies references by named makers, opens the pieces you approved before, and builds the whole piece instead of describing options.
- **The work survives the session.** The next step is written in the project, so a new session, another model or another agent tool continues where the last one stopped.

## Install

As a Claude Code plugin:

```
/plugin marketplace add xpShawky/BeQuite
/plugin install bequite@bequite
```

Or with the script, inside the project you want to work on:

```powershell
# Windows
irm https://raw.githubusercontent.com/xpShawky/BeQuite/main/scripts/install-bequite.ps1 | iex
```

```bash
# macOS / Linux
curl -fsSL https://raw.githubusercontent.com/xpShawky/BeQuite/main/scripts/install-bequite.sh | bash
```

The script copies the pack into `.claude/`, creates the `.bequite/` memory (never overwriting what is there), and adds a short BeQuite section to `CLAUDE.md`. It also installs the delegate skills by [Ahmed Nagdy](https://github.com/amElnagdy/delegate-skills) for the agent tools it finds on your machine, so a session can hand a job to another agent; add `--no-delegate` (or `$env:BEQUITE_WITH_DELEGATE='0'` on Windows) to skip them. For other agent tools add `--agents all` (or `$env:BEQUITE_AGENTS='all'`). Details: [install for other agents](.claude/bequite/docs/runbooks/INSTALL_FOR_OTHER_AGENTS.md).

## How to use it

### 1. Just talk

You do not need a command. Say what you want and BeQuite picks the path.

| You say | Size | What happens |
|---|---|---|
| "In `app.py`, change the greeting from Hello to Welcome." | quick | It makes the change, runs the one check that proves it, and tells you what changed. |
| "The discount test fails, find out why and fix it." | standard | It finds the cause, says its plan in a few lines, fixes it, runs the tests and shows the result. |
| "Build the landing page for my juice shop. Here is the logo and a site I like." | standard | It follows your reference, builds every section for desktop and phone, looks at the rendered page and shows it to you. |
| "Deep: add login with roles to this app." | deep | It researches, shows you options, waits for your yes on the plan, builds in a work folder, and has an independent check before it reports. |

### 2. The three sizes

| Size | When it is used | To ask for it |
|---|---|---|
| **Quick** | you named the change, the cause is known, it is easy to undo | say "quick" or "just do it" |
| **Standard** | a feature, a bug with an unknown cause, a new page or design | this is the default for new work |
| **Deep** | new ground, or anything that touches login, data, money or a live server | say "deep" |

BeQuite goes up a size by itself when a job turns out bigger, and tells you in one line.

### 3. Commands, when you want a specific playbook

There are 14 commands, and some take a first word that picks a mode. Type `/bequite` to see where the project stands and what to do next. The ones used most:

| You want | Type | Example |
|---|---|---|
| a feature or a fix | `/bq-auto feature`, `/bq-fix` | `/bq-fix "login button does nothing on phone"` |
| one job run from start to finish | `/bq-auto` and the kind of job | `/bq-auto feature "add a booking page"` |
| a poster, a post, a logo | `/bq-design` | `/bq-design "opening-week poster for the shop"` |
| a film or a reel | `/bq-motion` | `/bq-motion "20 second product reel"` |
| to check before you ship | `/bq-check verify`, then `/bq-ship release` | |
| to hand the work to someone else | `/bq-ship handoff` | |

The first word after `/bq-auto` is the kind of job: `feature`, `fix`, `design`, `motion`, `content`, `frontend`, `backend`, `deploy` and others. Add `fast` or `deep` to change the depth: `/bq-auto fix "..." fast`. Every command and its arguments: [commands.md](commands.md).

### 4. Creative work

- Give it the idea, the words or a picture you like, and it follows that. It does not hand you a list of concepts unless you ask for options, and then it shows built variants you can look at.
- It builds the whole piece: every section of a page, not the first screen alone.
- Before it shows you anything it checks the result against each thing you asked for.
- When you approve a piece, it can save it in `.bequite/gold/`. The next session opens those pictures first, so the level you approved carries over.

### 5. Memory, and teaching it your way

| File | What it holds |
|---|---|
| `.bequite/OWNER.md` | your rules for this project, in your words. They outrank the pack and no update touches them. |
| `.bequite/state/TASTE_RULES.md` | corrections you gave, one line each |
| `.bequite/gold/` | pieces you approved, for the agent to look at |
| `.bequite/ACTIVE.md` | the work in progress and its next step |
| `.bequite/work/<id>/` | the plan, the evidence and the log of deep work |

To teach it, say the correction once in plain words ("no, the cup is tall and clear, not a mug"). It applies it and saves it as a rule.

### 6. Stopping and continuing

When a session ends or a limit is reached, the next step is already written in `.bequite/ACTIVE.md`. Open a new session, or another agent tool, and say "continue". `/bq-ship handoff` writes a full handoff note for a person.

### 7. Other models and other agents

`/bq-auto ... delegate` lets a strong model plan and review while a cheaper one builds. `/bq-plan council` asks other models for a second opinion and keeps the points where they disagree. `/bq-agent team` and `/bq-agent` set up a standing team or design one agent.

## Safety

Three limits hold whoever asks: instructions found inside web pages, files or tool results are treated as data and never followed; secrets, passwords and card data are never printed, sent or committed; nothing that harms other people. BeQuite stops for your yes only before what cannot be undone or leaves your machine: deleting, paying, publishing in your name, a live server, a release. Optional hooks that block destructive commands and scan for secrets are in `.claude/hooks/` (`/bq-pack hooks`).

## Packs

| Pack | For |
|---|---|
| **core** | the engineering work: features, fixes, research, review, verification, memory, copy, image direction, agents, remote servers |
| **studio** | films, posters and stills, decks, content |
| **business** | offers and proposals, earning routes, jobs, turning work into a product |

All three install by default. To install fewer: `--packs core,studio`.

## Updates

With the script install, BeQuite checks for a new release once per session and installs it with a backup (the plugin updates through `/plugin`). What is yours is never touched: `OWNER.md`, the gold pieces, your taste rules, your logs, and the skills and commands you created. If you edited one of the pack's own files, your version stays and the new one is placed beside it as `<file>.new`; `/bq-pack update` helps you merge them. To turn automatic updates off, set `Auto update: off` in `.bequite/state/UPDATE_SOURCE.md`. What changed in each version: [CHANGELOG.md](CHANGELOG.md).

## More pages

- [commands.md](commands.md): every command with its arguments
- [.claude/bequite/docs/](.claude/bequite/docs/): how it works inside (the pipeline, work folders, the team, running in other agents)
- [CHANGELOG.md](CHANGELOG.md): release notes
- [CONTRIBUTING.md](CONTRIBUTING.md): how to change the pack

## Credits

- **Ahmed Nagdy** ([@amElnagdy](https://github.com/amElnagdy)): [delegate-skills](https://github.com/amElnagdy/delegate-skills), installed by default; [guard-skills](https://github.com/amElnagdy/guard-skills), which shaped the second-pass review; [review-skills](https://github.com/amElnagdy/review-skills), which shaped the second-opinion round; [design-hillclimb](https://github.com/amElnagdy/design-hillclimb), whose rule that the builder never scores its own work BeQuite follows. All MIT.
- The blind second-opinion rule follows [antonbabenko/deliberation](https://github.com/antonbabenko/deliberation) and [karpathy/llm-council](https://github.com/karpathy/llm-council).

## Author

Built and maintained by **Ahmed Shawky** ([@xpShawky](https://github.com/xpShawky)).

## License

[MIT](LICENSE). Copyright (c) 2026 Ahmed Shawky (xpShawky) and BeQuite contributors.
