<div align="center">

# BeQuite

**A workflow pack for Claude Code that makes the agent research and plan before it builds, and prove its work before it says done.**

**Version:** `5.5.1` · MIT · by [@xpShawky](https://github.com/xpShawky)

<a href="commands.md"><img alt="56 commands" src="https://img.shields.io/badge/slash_commands-56-7c3aed?style=flat-square"></a>
<a href="#skills"><img alt="41 skills" src="https://img.shields.io/badge/skills-41-10b981?style=flat-square"></a>
<img alt="zero runtime deps" src="https://img.shields.io/badge/runtime_deps-0-0ea5e9?style=flat-square">
<img alt="markdown only" src="https://img.shields.io/badge/install-markdown_only-f59e0b?style=flat-square">

</div>

---

## What it is

BeQuite is a set of slash commands, skills, subagents and hooks for Claude Code, written in plain markdown with a few small scripts. It gives every piece of work the same path: find out what is true, choose between real options, get your yes on the plan, build in small steps, have something independent check it, and write down what happened. A project keeps its memory in a `.bequite/` folder, so the next session, the next model or another agent starts where the last one stopped.

## New in 5.5

- **The creative loop.** Visible work (a page, a still, a film, a deck) starts by researching the job. Then the agent shows real directions, as many as are truly different and good, and you pick one. It builds by the route each tool is good at: generation for plates, exact parts by hand. A judge that did not build the piece ranks it beside real references. A level ladder (machine-made, correct, professional, premium) keeps "correct" apart from "premium"; correct but generic is not delivered as finished, and only you confirm the top level.
- **Craft skills.** Stills (`bequite-graphic-design`, used by the new `/bq-design`), pages (the web skills), film motion (`bequite-motion-director`, `bequite-kinetic-type`), Arabic and regional work (`bequite-localization-rtl`) and copy for pages and products (`bequite-hooks-and-copy`). Each has its method, mindset cards, live styles, failure modes, checks and a ladder.
- **Art direction of image models** (`bequite-image-direction`): a design-framed prompt, short rounds with one change at a time, judging a plate, and a finish in layers.
- **The orchestra rules** (`ORCHESTRA.md`) for more than one agent: one agent first, a clear cast, an eight-field brief, an estimate and a pilot job, budgets, a retro after each work. The council asks other models blind for a second opinion through their command-line tools; our own verdict is written first and every reply is ruled on.
- **Agent design** (`/bq-agent`): an agent, a multi-agent system or an expert agent, designed on paper first, with checks before the build and a pilot with a cost reading.
- **Remote targets** (`/bq-remote`): work on a server from the local session. Reading runs freely; every change waits for a yes that showed the exact commands and the diff.
- **Other agents.** The installer can set a project up for Codex, Cursor, Antigravity, Gemini CLI, OpenCode and Copilot CLI, so they run the same commands as skills and continue a project another agent started.
- **Updates that migrate.** After an update, BeQuite adds the new memory files, adds the two new creative gates to open work, refreshes its blocks, and says once what is new.

## The workflow

```
 0 up to date   1 orient   2 references   3 research   4 options board
 (update check) (memory)   (creative work) (dated sources) (built from what you have)
        |                                                        |
        v                                                        v
 10 write back  <-  9 verify  <-  8 guard  <-  7 build  <-  6 approval  <-  5 plan
 (log, lessons)    (evidence)    (second pass) (one task at a time)  (your yes)
```

Every command is an entry point into this one pipeline ([PIPELINE.md](.claude/bequite/docs/architecture/PIPELINE.md)). `/bq-auto` runs all of it for one intent; `/bq-feature`, `/bq-fix`, `/bq-motion`, `/bq-design` and `/bq-content` preset the stages; the phase commands (`/bq-plan`, `/bq-verify` and the rest) run one stage by hand. A missing gate stops the command and names the step that has to come first. Some steps always wait for you: deleting things, touching production or a shared database, secrets, paid services, a release, and for creative work the pick of a direction, the script, the style, the render plan and the final verdict.

## Five-minute start

As a plugin:

```
/plugin marketplace add xpShawky/BeQuite
/plugin install bequite@bequite
```

Plugin commands carry the plugin's name: `/bequite:bq-auto`, `/bequite:bq-plan`. The hooks are on from the start.

With the script installer, inside the project you want to work on:

```powershell
# Windows
irm https://raw.githubusercontent.com/xpShawky/BeQuite/main/scripts/install-bequite.ps1 | iex
```

```bash
# macOS / Linux
curl -fsSL https://raw.githubusercontent.com/xpShawky/BeQuite/main/scripts/install-bequite.sh | bash
```

What the installer does by default:

- Installs BeQuite into `.claude/` and the `.bequite/` memory, never overwriting your memory.
- **Installs the delegate skills** for every agent command-line tool it finds on your PATH (Codex, Cursor, Antigravity, OpenCode, Copilot, Aider, Claude), so a session can hand a job to another agent and review the result. They come from [amElnagdy/delegate-skills](https://github.com/amElnagdy/delegate-skills) by Ahmed Nagdy (MIT) through `npx skills`. Needs Node; if it fails, BeQuite is still installed. They run with your agent's permissions, so read them once. To skip: `... | bash -s -- --no-delegate`, or on Windows `$env:BEQUITE_WITH_DELEGATE='0'` before the line.

Optional:

- **Other agents:** `... | bash -s -- --agents all` (or a list such as `codex,cursor`); on Windows set `$env:BEQUITE_AGENTS='all'` before the line. This writes the skills to `.agents/skills/`, one pointer skill per command, and a BeQuite block in `AGENTS.md`, so Codex, Cursor, Antigravity, Gemini CLI, OpenCode and Copilot CLI can run the same commands and continue the same project.

Then, in Claude Code:

```
/bequite                                  the menu: where the project stands and the next three commands
/bq-doctor                                checks the environment and records what this machine can do
/bq-auto feature "Add a booking page"     one feature through the whole pipeline
/bq-suggest "what I want to do"           not sure where to start
```

The installer copies the commands, skills, subagents, docs and hooks into `.claude/`, adds a `.bequite/` scaffold and a section in `CLAUDE.md`. Your project memory is never overwritten, not by a re-install and not by an update.

**Coming from v4?** Run the installer once more with `--force` (`$env:BEQUITE_FORCE=1` on Windows). v4 has no update check, so it cannot move itself to v5; from v5 on, updates are automatic.

## Packs

| Pack | Commands | Skills | For |
|---|---|---|---|
| **core** | 45 | 29 | the engineering pipeline, memory, research, review and verification, copy, image direction, the agent team and agent design, remote servers, the harness commands |
| **studio** | 6 | 10 | films (`/bq-motion`), stills (`/bq-design`), decks (`/bq-presentation`), content (`/bq-content`, `/bq-watch`, `/bq-dna`) |
| **business** | 5 | 2 | offers and proposals (`/bq-offer`), earning routes, jobs, turning work into a product |

56 commands, 41 skills and 7 subagents in all. All three packs install by default. To install fewer: `install-bequite.sh --packs core,studio`, or `$env:BEQUITE_PACKS="core"` before the PowerShell line. Core is always included and the choice is remembered for updates. What each pack holds: [core](.claude/bequite/docs/packs/core.md), [studio](.claude/bequite/docs/packs/studio.md), [business](.claude/bequite/docs/packs/business.md).

## What keeps it honest

- **Evidence before done.** A claim of done needs the command, its exit code and the output, or the word `UNVERIFIED:` with a reason. The Stop hook refuses a "done" that has neither, and one that leans on "should work" or "probably fixed".
- **Independent checks.** `bq-verifier` re-runs the evidence without having built the work; `bq-judge` compares a creative piece with real references and proposes its level; `bq-red-team` attacks risky plans and diffs. Research and wide reading go to `bq-researcher` and `bq-scout`; delegated jobs run in lean workers (`bq-reader`, `bq-worker`) under the orchestra rules. On this repository, the verifier found five stale pointers that the self-check had missed; both the pointers and the check were fixed.
- **A second opinion on request.** `/bq-multi-plan` runs the council when another agent's command-line tool is installed (manual paste otherwise); `/bq-review` and `/bq-verify` take `council=on`.
- **Memory at every session start.** The SessionStart hook hands the agent the active work, its open gates, the last run, the five newest lessons and your taste rules before the first message. A "Next step" line in `.bequite/ACTIVE.md` lets any agent continue a session that was cut.
- **Corrections become rules.** When you correct the agent ("no, not like that"), the correction goes to an inbox, and `/bq-taste` turns it into a rule you approve, with the example that caused it. A learned rule that would relax a safety gate is refused.
- **A self-check in CI.** `python scripts/bq_check.py` checks installer safety, the plugin, the command contract, every path and command a file cites, counts, gates, packs and stale model names. Releases run it in strict mode.

## The human test

Creative work starts from real references, not from a model's defaults: sites, films, posts and decks people made, measured before anything is drafted. Before delivery it is checked against lists of things that make work look machine-made (for pages and decks, among others: decorative gradients, "01 / 02 / 03" section labels, thin body text under all-bold headings, coloured left-border note boxes). Writing in someone's voice is learned from their real samples and checked with a blind pick.

## Off-label uses

People use the same pipeline for things that are not software:

- **A film without spending Claude credits.** A chat model (ChatGPT, Gemini or Claude) writes a kinetic-type film as JSON from six short files; the BQ Kinetic panel builds it in After Effects and makes a contact sheet the model reviews. In our test ChatGPT directed a 15-second intro in five rounds without a single edit to its JSON. See [examples/chat-directed-kinetic-film](examples/chat-directed-kinetic-film/).
- **A content desk.** `/bq-content radar` finds what is moving in a niche, with links and numbers; `study` measures the top five videos' format; `script` writes in your voice; `package` checks every platform limit; nothing is posted without a yes per post.
- **An agent team in a folder.** `/bq-team` runs a small core (one desk agent and an independent check) with specialists on call, on heartbeats or one ask at a time, with a budget check before every run. One post through the full team cost about 634,000 tokens in our first test, which is why heartbeats are off until you turn them on.
- **Selling the work.** `/bq-offer` builds an honest offer, a proposal for one client or a minimum digital system for a local business; `/bq-productize` turns a finished project into a product from its own evidence.

## Staying up to date

Every command starts with a short update check (at most once an hour). When a new BeQuite release is published on GitHub, BeQuite backs up its own files, installs the release, migrates the project once for that version and carries on with your command; if the install or the migration fails, the old files are put back. The first line after an update says what is new ([WHATS_NEW.md](.claude/bequite/WHATS_NEW.md)), once. Only tagged releases that passed the strict self-check install this way, never unreleased commits; offline it simply continues. Set `**Auto update:** off` in `.bequite/state/UPDATE_SOURCE.md` to be told instead, and run `/bq-update` when you want. Plugin installs update through `/plugin`.

## Commands

The full list with arguments is in [commands.md](commands.md); `/bq-help` prints it inside Claude Code. The most used:

| Need | Command |
|---|---|
| start here | `/bequite`, `/bq-suggest "<goal>"` |
| one feature or fix | `/bq-feature "<title>"`, `/bq-fix "<symptom>"` |
| run a whole intent | `/bq-auto <intent> "<task>"` |
| check before shipping | `/bq-verify`, then `/bq-release` |
| a film, a deck, a post | `/bq-motion`, `/bq-presentation`, `/bq-content` |
| a poster, cover, ad or mark (new) | `/bq-design "<brief>"` |
| design an agent (new), then a standing team | `/bq-agent design "<purpose>"`, `/bq-team init` |
| a remote server (new) | `/bq-remote status` |
| understand a video | `/bq-watch "<link>"` |
| watch the spend | `/bq-budget set 500k tokens` |

## Skills

41 skills hold the procedures: architecture and research, backend, database, security, DevOps and release, testing and debugging, a frontend design system with its quality checks, localization for Arabic and right-to-left layouts, automation (official API first, Scrapling as the scraping default), delegation between models, the human-taste loop with its level ladder and judge, graphic design for stills, art direction of image models, copy and the writing-voice skills, the film team (director, kinetic type, sound and voice, render pipeline), the content skills, the agent team and the agent builder, and the business skills. Every skill names its sources and the date they were last read, and the self-check fails a skill whose sources are older than 120 days. Registry: [SKILL_REGISTRY.md](templates/bequite/skills/SKILL_REGISTRY.md).

## Not built or not verified yet

- The optional local status page for `/bq-team` is described, not built.
- `study` and `delegate teach` are described in the pipeline, not built as modes. The team's solo lane is run by the session; the shipped ledger script does not have it yet.
- Other agents: the setup was tested with one of them only (the Codex CLI, which loaded the mirrored skills).
- The judge and the ladder are not yet proven on a finished piece.

## Credits

- **Ahmed Nagdy** ([@amElnagdy](https://github.com/amElnagdy)): [delegate-skills](https://github.com/amElnagdy/delegate-skills), installed by default to hand jobs to other agents; [guard-skills](https://github.com/amElnagdy/guard-skills), whose AI failure modes and three-mode guard shaped `bequite-guard-pass` and the craft failure-mode files; [review-skills](https://github.com/amElnagdy/review-skills), whose two-model debate shaped the council. All MIT.
- The council's blind-verdict rule follows [antonbabenko/deliberation](https://github.com/antonbabenko/deliberation) and [karpathy/llm-council](https://github.com/karpathy/llm-council).

## Docs and contributing

Reference docs live in `.claude/bequite/docs/` (architecture, specs, runbooks, decisions). [CONTRIBUTING.md](CONTRIBUTING.md) explains how to change the pack and keep the self-check green; [CHANGELOG.md](CHANGELOG.md) lists what changed. BeQuite is MIT licensed.
