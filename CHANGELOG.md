# BeQuite changelog

Format: [Keep a Changelog v1.1](https://keepachangelog.com/en/1.1.0/). Versioning: [Semantic Versioning](https://semver.org/). The history before the v5 relaunch is in [docs/history/CHANGELOG-before-v5.md](docs/history/CHANGELOG-before-v5.md).

## [Unreleased]

## [6.5.1] - 2026-12-22

What full builds of real sites taught after 6.5.0: phones, real products, films on a page, and a computer that stays usable.

### Added
- **Films on a page** (`web-motion.md`): they start by themselves when reached, one after another; a film of something being made ends on the real, approved picture with nothing swapped at the end; footage is never shown larger than its own pixels.
- **A phone check that Chrome cannot give** (`bequite-frontend-quality/references/real-phone-check.md`): each page is opened once in Safari's engine, at the height a person really sees, after it has stood still. Four of ten finished pages that passed in Chrome were broken there; the causes and fixes are listed.
- **A client's real products as a set** (`bequite-image-direction/references/real-products.md`): their own straight photo is cut out before anything is generated, the truth table is written first, the vessel is measured, each product is made from its own newest photo on one common frame, and colours are compared with numbers.
- **Poured liquid and falling pieces in Blender, fast and quiet** (`adapter-blender.md`): simulate on the graphics card, model only what the lens sees, render the contents with alpha behind the client's own photographed container.
- **What a list in a shop shows** (`product-type-rules.md`): one product, one picture, one price, one button; size on the product's page; the show once for each load, then everything instant.
- **The client's own lettering comes before any typeface list** (`choosing-type.md`), and the weight-range mistake that silently drops one script.
- Three lessons for runs with several sessions (`mistakes-and-lessons.md`): a new session for each round, a clean test is proven on a broken copy, and the owner's computer stays usable.
- `/bq-ui variants` puts all first screens on one sheet before showing them, and changes one when two share a product, a headline, a room or a light.

### Changed
- Worked examples use neutral trades.

## [6.5.0] - 2026-12-22

Decide before drawing. The pack knew what bad work looks like and checked for it at the end; now the decisions that prevent it come first, and each piece is kept from looking like the last one.

### Added
- **Seven decisions before any visual work** (`bequite-human-taste/references/decide-first.md`), at every size: the sentence the piece says, the asset that carries it, where ground, colour, type and picture come from, what an effect sits on, the one thing that shouts, where it peaks and how it ends, and what was used last time. With the mistakes most designers make, as questions asked before drawing.
- **A named style has a maker.** Asked for Apple's glass, or any style somebody makes, the agent studies the maker's own screens and takes the whole system: what lies underneath in light and dark, what stays plain, how a button, a switch and a tab change look and move. It no longer does one part well and makes up the rest.
- `apple-glass.md`: Apple's glass collected from its guidance and session frames, with the grounds, the parts that are never glass, the timings, and the user's own clearer-to-tinted control.
- **An effect with no maker asks for a stage** taken from the subject, so glass, glow and 3D stop bringing gradients back.
- **The world does not stop after the cover:** what carries the first screen also draws the labels, buttons, dividers and the last screen.
- **Your own ideas first:** the agent writes three ideas before it opens a guide, because guides lift the finish and pull the idea toward the safe one (seen in a side-by-side of the same briefs with and without the pack).
- **How loud:** the register comes from the company, so a flagship brand gets restraint and a small food shop gets warmth; and a concept for a famous brand keeps what never changes and adds one thing it lacks.
- **A thin brief gets better questions:** look the business up first, then ask at most three things a person can answer from life, in place of "which tone?".
- **The agent looks at what the machine has** (Blender, Cinema 4D, Photoshop, Illustrator, After Effects) before settling for a drawing in code, says what it used, and offers one step up in a line, with its price and size, when it would clearly lift the piece.
- `references/ideas.md`: twenty ways to find an idea, and a five-question test that tells an idea from a layout.
- `references/choosing-type.md`: choosing a typeface by voice, Latin and Arabic, with free faces compared side by side. When a paid face would lift the project, the agent builds with a free one and names the paid one with its foundry page and licence.
- `references/model-defaults.md` and `/bq-pack taste probe`: slop lists age with the model that made them, so the pack now measures what the current model repeats when nobody decides, and dates it.
- `.bequite/state/LOOKS.md`: one line per visual piece, so the next one changes its ground and picture technique while the brand's constants stay.
- The rendered-page check (`tell-sweep.js`) finds soft colour blobs used as a background and reports a page's grounds and inks.

### Changed
- **Each piece better than the last:** an approved piece is saved to the gold folder in the same turn, with what he liked and what is still wrong, and the next piece opens it first; a correction is fixed in the guide that allowed it.
- **It learns what is becoming slop.** Every visual piece is logged in `~/.bequite/looks.md` for all your projects; what repeats across unrelated subjects, or what you say looks like AI, goes to `~/.bequite/habits.md` and needs a reason to appear again. `/bq-pack taste habits` shows and recounts the list.
- `/bq-ui variants` takes its directions from three sources when none are named: the pack's decisions, the model alone with no guides, and a style studied for the first time.
- `/bequite doctor` also finds Cinema 4D, Unreal, the graphics card and free disk, and looks for a newer tool or repository when a planned step is done badly here.
- `sources.md`: a teaching feed gives lessons and never a look; sort by caption, then read to the last slide.
- `product-type-rules.md` no longer gives each trade a colour and a typeface mood. That table sent every clinic to teal and every law firm to navy and gold; it now says what colour and type have to do for each kind of product.
- The judge also checks the source of each choice, invented stages, and repetition of the last looks.
- The always-loaded block carries the decisions in one sentence, and opens with the first action: for anything people see, the skills are opened before the project's own notes, for a plan or an opinion too. In a project with long notes a "finish this site" request used to open its skill at step 14; now it is step 1.

### Removed
- Two old research notes in `bequite-frontend-design-system` whose advice had aged (`superpowers-notes.md`, `ui-ux-pro-max-notes.md`). An update moves them to `.bequite/backups/`.

### Fixed
- Four links to reference files that did not exist, in the design checklists.

## [6.1.0] - 2026-12-15

An update never overwrites what you changed, and 56 commands became 14.

### Added
- **Your edits survive updates.** The installers record the hash of every file they write (`.bequite/state/INSTALL_MANIFEST.txt`). On an update a file you did not touch is replaced; a file you changed stays, and the new version is written beside it as `<file>.new`; a file the pack no longer ships is moved to `.bequite/backups/`, or kept if you changed it. The same rule holds for the BeQuite section of `CLAUDE.md` and `AGENTS.md`, the copies in `.agents/skills/` and the reference files in `.bequite/` (an untouched one now follows the pack, which it never did before). Both installers follow the same rules (`.claude/bequite/bin/bq-place.sh`, and the PowerShell functions). Installs from 5.0.0 to 6.0.0, which have no record, are recognised from the published hashes (`.claude/bequite/baseline.txt`).
- `/bq-pack update merge` walks through the `.new` files.
- `scripts/test_keep.sh`: one test matrix run through both installers, in CI on Linux and Windows.
- Self-checks: at most 15 commands, every mode has its playbook, and an installer that deletes a project folder fails.

### Changed
- **14 commands:** `/bequite`, `/bq-auto`, `/bq-fix`, `/bq-plan`, `/bq-check`, `/bq-ship`, `/bq-ui`, `/bq-design`, `/bq-motion`, `/bq-content`, `/bq-knowledge`, `/bq-agent`, `/bq-business`, `/bq-pack`. The other 47 are modes of these; each keeps its full text as a playbook in `.claude/bequite/playbooks/`. `commands.md` is rewritten around them and ends with the old-to-new table.
- Other agents get one pointer skill per command, so 14 in place of 56.
- An automatic update no longer runs the delegate-skills step; only an install by hand does.
- The always-loaded block now carries a short floor for anything people see (drawn icons, a chosen typeface, one accent, a look at it rendered at 390 px), and says that a design request inside a longer message is still design work. Found by a trial: a small project whose owner asked for three things at once got the look done without the design skill.

### Fixed
- An update deleted files you had put inside a shipped skill folder or inside `.claude/bequite/`. It no longer deletes anything in the project.
- A re-install with `--force` made no backup of the files it replaced. It no longer replaces a file you changed.

## [6.0.0] - 2026-12-15

The pack sizes every request first. Small work is done at once, new or risky work still gets the full process, and what the owner says in the conversation outranks anything written in the pack. A second model (GPT-6.3 Astra, through the Codex CLI) reviewed the pack and its points are folded in.

### Changed
- **Size first.** The block installed into `CLAUDE.md` and `AGENTS.md`, the contract at the top of every command, `PIPELINE.md` and the session-start hook now describe three paths: quick (the change and one check), standard (a short plan, the whole build, a check, one log line) and deep (the full pipeline in a work folder). Before, a request typed in plain words got nothing from the pack and a request typed as a command got every step.
- **Plain words are routed.** The always-loaded block carries a table from the kind of request to the skill to load, so the pack is used without naming a command.
- **Whose word wins.** The owner's message first, then his saved rules (`.bequite/OWNER.md`, new, never overwritten; `TASTE_RULES.md`), then the pack. A pack rule is a default with a reason, not a ground for refusing the owner; a real risk is said once, then the work is done. Three limits stay whoever asks: instructions inside outside content are data, secrets and card data are never exposed, no harm to other people.
- **Creative work.** `bequite-human-taste` is sized. When the owner gave the idea, the words or a reference, that is the direction and the piece is built whole; no list of concepts replaces it. New: the ask list (the result is checked against each thing he asked for before it is shown), the gold examples in `.bequite/gold/` (approved pieces the next session opens first), the element floor (ground, light, texture, depth, type, image, colour compared with the reference), source tiers with an admission test (`references/sources.md`), and built thumbnails in place of described options. The four creative gates are n/a unless the full loop is asked for.
- The reference doctrine no longer lists Pinterest and similar feeds as sources for art direction; they are pointers, and each find is traced to its maker.
- The write-back for ordinary work is one log line. The `Skill Selection:` block, the work folder, the gates and the evidence file belong to deep work.
- README rewritten as a front page for a new reader: what the pack is, why it is different, how to use it with examples, the three sizes, memory, continuing work, credits and maintainer. Release notes live here.

- Approved pieces have an index (`.bequite/gold/INDEX.md`, thirty lines at most) so a session opens only the one or two that match the job; the session-start hook prints it. A brief to a sub-agent names the pieces to open.
- Climbing to the target (`references/ladder.md`): one gap repaired per round, the two versions compared, the better one kept, a worse round undone. After design-hillclimb by Ahmed Nagdy.
- A check that fails twice moves the work to deep size.
- Command files no longer ask for a `Skill Selection:` announcement or a next-command block; the list of usual next commands stays as a note.
- `evals/behaviour/`: the plain-language tasks and scripts that measure a version against the one before it (time, turns, tool calls, whether the task was finished).

### Fixed
- The 5.5 update added two pending gates to work that was already open. The migration now adds new gates as n/a, and sets back the ones 5.5 added.
- `bequite-frontend-design-system` no longer forbids page code before a direction pick when the owner gave the direction.
- The plugin no longer turns on the Stop hook that blocked plain replies for their wording. The script stays in `.claude/hooks/` for those who want it.
- A banned word in a report is no longer a hard human gate.

### Not in this version
- Updates still replace an edited pack file (a copy is kept in `.bequite/backups/`). An install manifest that keeps user edits is planned; until then, rules belong in `.bequite/OWNER.md`.
- Fewer commands, merged documents and merged skills are planned.

## [5.5.1] - 2026-12-12

The delegate skills now install by default, and the README says so in the install section.

### Changed
- The installers add Ahmed Nagdy's delegate skills (`amElnagdy/delegate-skills`, MIT) for every agent command-line tool on the PATH by default. Skip with `--no-delegate` or `$env:BEQUITE_WITH_DELEGATE='0'`. A failure only warns.
- README: the install section lists what the installer does by default; a Credits section names Ahmed Nagdy's delegate-skills, guard-skills and review-skills, and the projects the council follows.

## [5.5.0] - 2026-12-12

Visible work now runs through a creative loop: research the job, real directions the owner picks, a build by the route each tool is good at, an independent judge beside real references and a level ladder on which correct is not the same as premium. More than one agent now follows one set of rules (the orchestra), and the pack can run in other agents, work on remote servers, design agents and migrate a project when it updates.

### Added
- **A choice of directions before anything is built** (`bequite-human-taste`, `references/directions.md`): as many as are truly different and good, each with an idea sentence, a named style, a mindset card, two references and a route; the owner picks. New gate `DIRECTION_SELECTED`.
- **The ladder** (`references/ladder.md`): checks (pass or fail) and level (machine-made, correct, professional, premium) as two separate marks. Correct but generic is level 2 and is not delivered as finished; only the owner confirms level 4; deliberate deviations are declared before judging.
- **An independent judge** (`agents/bq-judge.md`, `references/judge-protocol.md`): a blind line-up and a ranking beside the five kept references, the craft's checks, a field audit, a proposed level and one repair target per round. New gate `JUDGE_DONE`. `/bq-taste judge` runs it on any piece.
- **Route by strength** (`references/route-by-strength.md`): each tool for the part it is good at; generation first for plates, exact parts by hand; the list of what is never generated.
- **Rules every craft repeated** (`references/shared-rules.md`) and a project file for dated model notes and judge calibration (`templates/bequite/state/MODEL_NOTES.md`).
- **Graphic design for stills** (`bequite-graphic-design`, studio pack): posters, covers, social graphics, ads, key visuals, marks and illustration sets. Method per job family, 16 mindset cards, live styles with their AI imitations, failure modes, measured floors with sample and date, the ladder for stills, marks, and the production finish.
- **Art direction of image models** (`bequite-image-direction`, core): the design-framed prompt (artefact and medium first), short rounds with one change at a time, judging a plate, the finish in layers, failure modes, and the list of what is never generated.
- **`/bq-design`** (C25, studio): the stills studio. Posters, covers, social graphics, ads, key visuals, marks and illustration sets through the creative loop, with `bequite-graphic-design`, `bequite-image-direction` when a direction's route is to generate, `bequite-localization-rtl` for Arabic and `bequite-hooks-and-copy` for the words. Modes: the full loop, `sketch`, `finish <file>`, `judge <file>`. It stops for the owner's pick, before any paid credit and for the verdict.
- **The orchestra layer** (`.claude/bequite/docs/architecture/ORCHESTRA.md`): one doctrine for more than one agent, from three weeks of running a real agent team. Single agent first, the cast and what each never does, three scales (inside a command, lead sessions, a standing team), the eight-field brief, the estimate and the pilot job, budgets in limit points, the retro, security by capability. Two lean subagents, `bq-reader` and `bq-worker`.
- **The council and CLI lanes** (`bequite-delegation`, `references/lanes-and-council.md`): other agents' command-line tools as lanes. Several models are asked blind for a second opinion, with our own verdict written first; each reply is checked and accepted, dismissed with a reason or deferred, and dissent is kept.
- **`/bq-agent`** (C26, core) and the skill **`bequite-agent-builder`** (core): design an agent, a multi-agent system or an expert agent on paper first. Study how people who do the job well work, the job and what done means, one agent first, the twelve-field spec with the capability table, the regression set and its pass bar before any result, a pilot with the estimate beside the actual. Modes: `design`, `review` (the ten recorded failure modes), `team` (hand-off to `/bq-team init`).
- **`/bq-remote`** (C27, core): work on a remote server from the local session. Targets live in `.bequite/state/REMOTES.md` as ssh aliases (never keys, passwords or addresses; template `templates/bequite/state/REMOTES.md`). `status`, `logs` and `diff` run without a yes; `apply` runs only after local verification, with the exact commands and the diff shown and a yes per action on production, then a health check, the log and the record. `bequite-devops-cloud` gains `references/remote-targets.md` (three layers, the rule for running commands, deploy by `git push`, drift).
- **Outside skills** (`bequite-skill-auditor`, `references/outside-skills.md`; `/bq-skill-audit find "<need>"`): search, a written review, and install only into the project's shelf `.bequite/skills/vendor/<name>/` with a provenance file. Each install needs a yes, except instruction-only skills from an author on the trusted list (template `templates/bequite/state/TRUSTED_SOURCES.md`, empty; only the user edits it).
- **Other agents**: installer option `--agents` / `$env:BEQUITE_AGENTS` (saved in `.bequite/state/OTHER_AGENTS.md`) runs the new `.claude/bequite/bin/bq-mirror.sh`: skills into `.agents/skills/`, one pointer skill per command, and a BeQuite block in `AGENTS.md` (`templates/AGENTS.bequite.md`). Vendor facts checked 2026-12-12; tested in the Codex CLI, which loaded the mirrored skills.
- **Delegate skills, optional**: installer option `--with-delegate` / `$env:BEQUITE_WITH_DELEGATE='1'` installs the `<tool>-delegate` skills (another author's, MIT) for the agent command-line tools found on the PATH. Off by default and never copied into the pack; `/bq-doctor` lists them, and lanes use them first.
- **A "Next step" line** in `.bequite/ACTIVE.md`, with a rule in the CLAUDE.md and AGENTS.md blocks to write it before a long step and after every finished step, so any agent can continue a session that was cut.
- **An update path for existing projects**: `.claude/bequite/bin/bq-migrate.sh` runs after every update, once per version, and is safe to run twice. It adds missing scaffold files without overwriting any, adds `DIRECTION_SELECTED` and `JUDGE_DONE` to open creative work (pending when the output is visible) with a log line, refreshes the `CLAUDE.md` block, runs `bq-mirror.sh` when other agents were chosen, and logs from and to. A failure restores the backup. The update line, with the session-start hook as a fallback, shows the `.claude/bequite/WHATS_NEW.md` note once.

### Changed
- `REFERENCE_FIRST.md` is version 2: four creative gates set to pending when the output is visible, references picked by job with current juried work as the bar, the loop in nine stages, the ladder. In the doctrine, "generated images are a last resort" is replaced by route by strength.
- The BeQuite block in `CLAUDE.md` gains "learn, then plan" and the creative-loop rule.
- **Film motion follows the loop**: `bequite-motion-director` and `bequite-kinetic-type` follow the creative loop, and each phase writes a file whose fields name the reference they came from. New references for the motion method, mindset cards, styles, failure modes, checks, the ladder and logo animation.
- `/bq-motion` maps its phases to the loop: the owner's pick of a direction is `DIRECTION_SELECTED`; `bq-judge` runs on a frame strip before picture lock (`JUDGE_DONE`); directions and styleframes are as many as are truly different and good; one gold-example shot is approved before any batch.
- The web skills (`bequite-frontend-design-system`, `bequite-ux-ui-designer`, `bequite-frontend-quality`) follow the loop and gain a web method, mindset cards, live styles, hero and header patterns (the header as part of the hero, three measured scroll behaviours), a ladder for pages and web-motion choices. Measured corrections: display line height 0.95 to 1.1 and body 1.4 to 1.55; the hero size limit becomes a line-count check; product pages and award sites are two separate targets; the page tell sweep gains six product-page checks.
- `bequite-localization-rtl` gains eight references (Arabic type and layout, markets, mindset cards, styles, failure modes, checks, copy register and transcreation, the ladder) and four measured corrections: Western digits by default for Egyptian and Gulf commercial work, one bilingual family, line height tested from 1.5, and no letter-spacing on Arabic.
- `bequite-hooks-and-copy` now owns page and product copy (hero, headings, item descriptions, buttons, words on images) with a concept stage before any line, beside social hooks. It moved from the studio pack to core, because every page needs it. The tell files of `bequite-writing-dna` gain page-level checks.
- `/bq-uiux-variants`: each variant carries the direction fields; as many variants as are truly different and good; the judge runs before the owner picks. `/bq-presentation`, `/bq-feature` and `/bq-live-edit`: visible output follows the loop; small edits use the quick loop.
- `/bq-auto` gains the intents `design`, `copy`, `agent` and `remote`; every creative intent stops at `DIRECTION_SELECTED`; before a job of a new kind it learns, then plans.
- `/bq-work`: `new` sets the four creative gates to pending for visible output (new types `design` and `agent`); `close` writes a retro (estimate against actual, what worked, what wasted credit, failure tags, one change) that the next work of the same kind reads.
- `bequite-delegation` is rebuilt around the brief contract, routing up and down, step down by teaching, and the leads protocol.
- `/bq-multi-plan` runs the council by itself when another agent's CLI is a lane (our plan first, the neutral briefing, each reply saved, each point ruled in `delegation/MERGE.md`, dissent kept); manual paste stays the fallback. `/bq-review` and `/bq-verify` gain `council=on` for an after-task second opinion.
- `/bq-team` gains a budget check before every run (`BUDGET_STOP`), a `now` mode (one agent now), `init --template content|research|study|build|design` and a lane setting (solo by default, or full), `drill`, `retro` (reading the last retro first), a state file after every step, and a `status-page` mode that only explains the optional page. The solo lane and the injection-scan script are not built yet in the shipped ledger script, and the command says so where it matters.
- `/bq-budget plan`: a subscription mode in limit points, with the usage read before and after, a pilot when the cost is unknown, and hard stops the user sets.
- `/bq-doctor` detects other agents' CLIs (lanes) and image tools into `CAPABILITIES.md`, and suggests a connector when it would make a step faster, without ever connecting, signing in or accepting terms.
- `/bq-skill-audit` checks reach in practice: a reference no work opened is flagged, then stale, then archived, never deleted.
- `/bq-forge` and `/bq-taste review` refuse a learned rule or skill that would relax a safety gate or contradict a hard rule.
- **Security model:** `bequite-devops-cloud` no longer only prints server commands. Reading commands run without a yes; anything that changes a server runs only after an explicit yes that showed the exact commands and the diff, per action on production; every command is logged.
- `PIPELINE.md` describes two more modes: `study` (a course, a long document or a batch of sources into lessons) and `teach` as an argument of `delegate`. Neither is built yet as a `/bq-auto` mode. The orchestrator routes stills to `/bq-design`, agents to `/bq-agent` and servers to `/bq-remote`.
- The agent compatibility matrix and both other-agent runbooks are rewritten from the vendors' own docs.
- Registry and router rows for the web skills, the film skills, the agent team, devops-cloud and the skill auditor now use the trigger words of their new descriptions.
- Counts: 56 commands (core 45, studio 6, business 5), 41 skills (core 29, studio 10, business 2) and 7 subagents.

### Fixed
- `motion-grammar.md`: linear glides cut at both ends, overshoot is rare and about 4% at most on products, stagger goes by group, and curve families are named.
- The repository's `AGENTS.md` described an older version; it now describes v5.

## [5.0.0] - 2026-11-22

BeQuite relaunched (the version after 4.0.0 "Titan"). One pipeline instead of a pile of commands, three packs, a plugin, hooks that hold the rules, subagents where they pay, and skills rewritten from dated sources.

### Added
- **The pipeline** (`.claude/bequite/docs/architecture/PIPELINE.md`): up to date, orient, references (creative work), research, options board, plan, approval, build, guard, verify, write back. `/bq-auto`, `/bq-feature`, `/bq-fix`, `/bq-motion` and `/bq-content` are routes into it; each command carries a three-line pointer instead of an eight-line contract.
- **Plugin** (`.claude-plugin/plugin.json`, `marketplace.json`): install with `/plugin marketplace add xpShawky/BeQuite` then `/plugin install bequite@bequite`. `claude plugin validate .` passes.
- **Hooks**: SessionStart injects the active work, open gates, the last run, the five newest lessons, the taste rules and the capability summary; Stop refuses a "done" with no evidence or with a banned weasel word; UserPromptSubmit logs the user's corrections to `TASTE_INBOX.md`. Automatic in the plugin, opt-in for script installs (`/bq-hooks`).
- **Subagents** (`agents/`): `bq-researcher`, `bq-verifier`, `bq-red-team`, `bq-scout`, with the cost rule in the orchestrator (a subagent only when the reading is wider than five sources, a check must be independent, or the output would flood the context).
- **Packs**: core (43 commands, 26 skills), studio (5, 10), business (5, 2). `install-bequite.sh --packs core,studio` or `$env:BEQUITE_PACKS`; the choice is remembered for updates.
- **Automatic updates**: every command first runs `.claude/bequite/bin/bq-update.sh` (hourly); when a new official GitHub Release is published (the owner tags it and the strict self-check passes), it backs up, installs that release from one clone, puts the old files back if anything fails, and carries on; a push to `main` never reaches users by itself; other repos and paths inside the project are reported, never run; offline it continues; memory is never overwritten. `scripts/test_update.sh` tests this path in CI. Pack files a version removes are moved to `.bequite/backups/`, never deleted.
- **Content studio** (studio): `/bq-content` (radar, study, script, produce, package, queue, from-work, brand-kit, community, course), `/bq-watch`, `/bq-dna`; skills `bequite-video-intel`, `bequite-trend-radar`, `bequite-format-dna`, `bequite-hooks-and-copy`, `bequite-publish-prep`.
- **Agent team** (core): `/bq-team` (roles on heartbeats, per-role budgets, an editor that can reject, approvals before any post or spend) and `/bq-operator` (a Telegram bridge with an allow-list, read-only runs and Approve/Decline); skill `bequite-agent-team` with its ledger and 56 offline tests.
- **Harness commands** (core): `/bq-budget` (a credit ceiling per work), `/bq-taste` (corrections into DNA rules, saved only on a yes), `/bq-forge` (a proven procedure becomes a skill after three evidenced uses), `/bq-eval` (scenarios per skill; scripted ones cost nothing, model ones run on the fast model).
- **`bequite-human-taste`** (core): creative work starts from studied human references and passes the human test.
- **BQ Kinetic** in `bequite-kinetic-type`: a chat model directs kinetic type as JSON and an After Effects panel builds it; ChatGPT directed a 15-second film in five rounds without a single edit to its JSON.
- **`/bq-productize`** (business): finished work into a sellable asset built from its own evidence.
- **Capability inventory**: `/bq-doctor` writes `.bequite/state/CAPABILITIES.md`; every plan's options board is built from it.
- `bq_check.py`: nine checks that fail the run (installer safety, plugin JSON and version, shell scripts LF and bash, packs against the catalogs, command files cited by name, skill-relative paths, git-ignored paths) and two that warn (size budgets, skill sources).

### Changed
- 21 skills rewritten to the v5 rubric with dated sources (engineering, frontend, research and context, business, writing); the orchestrator absorbed the routing table and the operating card.
- `/bq-auto` 527 to 102 lines; `/bq-feature` 288 to 55; `/bq-fix` 406 to 55.
- Model names replaced by roles (strong, balanced, fast) in one file, `MODEL_ROLES.md`.
- Ten small capability commands folded into modes of `/bq-knowledge`, `/bq-content` and `/bq-offer`.
- `/bq-new` and `/bq-existing` folded into `/bq-mode new` and `/bq-mode existing`.
- Every command is within its size budget: the 21 longest were rewritten to the v5 shape and the repeated alpha-era sections were removed from all of them (10,691 lines down to about 4,200).
- All 38 skills carry `last_verified` and at least five sources that were read; `bequite-updater` and `bequite-skill-auditor` were rewritten.
- `WORKFLOW_GATES.md` and `AUTO_MODE_STRATEGY.md` rewritten; reports go to the work folder (`review.md`, `verify.md`), not to loose files.

### Removed
- The seven phase redirects (`/bq-now`, `/bq-p0` to `/bq-p5`).
- Six skills merged into `bequite-delegation`, `bequite-automation` and `bequite-orchestrator`.
- The PowerShell version of the Stop hook (the bash hook covers Windows through Git Bash).
- 17 v3/v4 reference docs that nothing cited (they stay in the repository under `docs/history/v4-docs/` and no longer ship).

### Upgrading from v4
Run the installer once with `--force` (`$env:BEQUITE_FORCE=1` on Windows): v4 has no update check, so it cannot update itself to v5. After that, updates are automatic. Your `.bequite/` memory is never overwritten.
