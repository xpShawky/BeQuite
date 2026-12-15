# Skill Router (v5)

> The domain map + selection algorithm. Read AFTER `SKILL_REGISTRY.md`. Strategy: `.claude/bequite/docs/architecture/AUTO_SKILL_ROUTING_STRATEGY.md`.

## Domain → skill map

| Domain | Primary skill(s) | Usual companions |
|---|---|---|
| frontend / UI/UX / landing page / hero / header / "looks generic" or "AI-made" page | **frontend-design-system** (coordinates ux-ui-designer + frontend-quality + live-edit; with human-taste for the loop) | hooks-and-copy (the words) · testing-gate · context-engineer (multi-section) |
| motion film / video / promo / ad / reel / logo animation / "the motion looks cheap" | **motion-director** (via C18 /bq-motion; with human-taste for the loop) | kinetic-type · sound-voice · render-pipeline · writing-dna (script) · localization-rtl (Arabic) · presentation-builder (making-of guide) |
| website motion / scroll animation / 3D web | **frontend-design-system** (`references/web-motion.md`) | frontend-quality · live-edit · ux-ui-designer |
| presentation | **presentation-builder** | ux-ui-designer · writing-dna (speaker notes) · researcher (sources) · frontend-design-system (HTML decks) |
| writing / content / brand voice | **writing-dna** | anti-hallucination (strict) · researcher (factual claims) |
| academic writing | **writing-dna (strict)** + **researcher** | anti-hallucination · EVIDENCE_LOG mandatory |
| automation / workflow / bot / "make X happen automatically" | **automation** (via C12 /bq-knowledge automation, C13 local-business) | backend-architect (services/queues) · security-reviewer (secrets/webhooks) |
| Arabic / MENA / RTL / bilingual; Arabic type and layout; Egyptian or Gulf market; Arabic copy register and transcreation | **localization-rtl** (auto-attach, beside the craft's skill) | frontend-design-system (UI) · graphic-design (stills) · hooks-and-copy (copy) · writing-dna (a voice) |
| visual reference / competitor style / screenshot-to-design | **frontend-design-system** + **ux-ui-designer** (via C3 /bq-knowledge reference) | frontend-quality · researcher (url mode) · localization-rtl (Arabic UI) |
| knowledge pack / FAQ / RAG / chatbot KB | **researcher** + **anti-hallucination** (via C4 /bq-knowledge) | context-engineer · writing-dna (strict prose) |
| course / teaching / curriculum | **researcher** + **writing-dna** (via C5 /bq-content course) | presentation-builder · product-strategist (paid) · localization-rtl (Arabic) · anti-hallucination (academic) |
| niche pain / market mining | **researcher** + **make-money** (via C6 /bq-business offer pain-radar) | automation (public, polite) · anti-hallucination |
| API integration | **backend-architect** (via C7 /bq-knowledge integrate) | security-reviewer · testing-gate · anti-hallucination |
| proposal / RFP / client pitch | **writing-dna** + **product-strategist** (via C8 /bq-business offer proposal) | job-finder/make-money safety intake · anti-hallucination |
| productized offer / "package my skill into a product" | **product-strategist** + **make-money** (via C11 /bq-business offer) | writing-dna (outreach voice) · anti-hallucination (no invented demand) · researcher (market claims) · localization-rtl (Arabic/MENA) |
| post-work quality gate / AI-diff review | **guard-pass** (auto-attach after implement/test, before verify/release) | anti-hallucination · testing-gate |
| security / auth review | **security-reviewer** | anti-hallucination · testing-gate · FILE_RISK rules · devops-cloud (if infra) |
| prompt injection / agent safety | **security-reviewer** (LLM Top-10 + red-team angle 10) | anti-hallucination · context-engineer (memory-poisoning review) |
| backend / API | **backend-architect** | database-architect · security-reviewer · testing-gate |
| database | **database-architect** | backend-architect · devops-cloud (migrations = R3 gate) |
| devops / deploy / release-ship | **devops-cloud** + **release-gate** | testing-gate · security-reviewer |
| automation / scraping / crawling / browser automation | **automation** | backend-architect · security-reviewer (politeness + legality) |
| data analysis | **researcher** + **database-architect** (data modeling) | product-strategist (data-to-insight) |
| research | **researcher** | anti-hallucination · domain specialist for the topic |
| business / make-money | **make-money** | product-strategist · researcher |
| job finding | **job-finder** | writing-dna (pitches) |
| testing | **testing-gate** | problem-solver (failing tests) |
| documentation | context-engineer + writing-dna (long-form) | — |
| product strategy | **product-strategist** | project-architect · researcher |
| debugging / fix | **problem-solver** + per-bug-type specialist | testing-gate |
| new feature | per 12-type router in `/bq-auto feature` | testing-gate · context-engineer |
| existing project audit | researcher + security-reviewer + frontend-quality (if UI) | anti-hallucination |
| new project build | **project-architect** + product-strategist | per-discovery specialists |
| delegation / cost control / second independent plan / a second opinion from another model (the council) / lead sessions | **delegation** (via W1.6 /bq-plan council and `delegate` arguments; doctrine in `ORCHESTRA.md`) | researcher (phase 1) · orchestrator (subagent cost rule) |
| any creative output that must not look machine-made | **human-taste** (the creative loop: references, directions, the ladder, the judge) | the craft's skill · image-direction · writing-dna |
| poster / cover / social graphic / ad / key visual / logo or mark / illustration set | **graphic-design** (via C25 /bq-design; with human-taste for the loop) | image-direction (generated plates) · localization-rtl (Arabic) · hooks-and-copy (words on the piece, light path) |
| generating an image for designed work / writing the prompt / a generated image that looks like stock or AI | **image-direction** | human-taste · graphic-design · frontend-design-system (page heroes) · motion-director (in-between shots) |
| understand a video (YouTube, Shorts, TikTok, Reels, a file) | **video-intel** (via C20 /bq-knowledge watch) | format-dna · sound-voice (audio) · localization-rtl (Arabic captions) |
| what is trending in a niche / what to post | **trend-radar** (via C19 /bq-content radar) | video-intel · anti-hallucination (every item sourced) |
| the format of a niche's winning videos | **format-dna** (via C21 /bq-content dna, /bq-content study) | video-intel · trend-radar |
| hooks, titles, captions, script beats | **hooks-and-copy** (via /bq-content script) | writing-dna · human-taste |
| page and product copy: hero, subhead, section headings, item descriptions, buttons, words on an image | **hooks-and-copy** (the copy concept stage; with human-taste for the loop) | localization-rtl (Arabic register) · writing-dna (a voice) · frontend-design-system (the page) |
| package, schedule, publish a piece | **publish-prep** (via /bq-content package, queue) | agent-team (approved outbox) · anti-hallucination |
| a standing agent team / phone control / drill / retro | **agent-team** (via C23 /bq-agent team, C24 /bq-agent operator) | publish-prep · writing-dna · security-reviewer (operator) |
| design an agent / a multi-agent system / an expert agent / "one agent or several" / agents that cost too much | **agent-builder** (via C26 /bq-agent) | researcher (how experts do the job) · delegation · agent-team (hand-off) · security-reviewer (capability table) |
| a remote server: status, logs, diff, deploy over ssh | **devops-cloud** (via C27 /bq-ship remote; `references/remote-targets.md`) | release-gate · security-reviewer |
| text that moves / "the text animation feels cheap" / Arabic kinetic type | **kinetic-type** | motion-director · frontend-design-system (animated web sections) · localization-rtl |
| a skill the pack lacks / find or install an outside skill | **skill-auditor** (via M2 /bq-pack skills find; `references/outside-skills.md`) | security-reviewer · researcher |
| kinetic type directed by a chat model, no Claude credits | **kinetic-type** (`kinetic-engine/`: BQ Kinetic panel + director pack) | motion-director · render-pipeline |
| turning finished work into a product | **product-strategist** + **make-money** (via C22 /bq-business productize) | human-taste (landing, demo) · writing-dna |
| BeQuite self-maintenance | **updater** / **skill-auditor** | anti-hallucination |

Outside skills installed on the project's shelf (`.bequite/skills/vendor/`) are listed after the pack's own skills and never outrank them.

## Selection algorithm

```
1. classify(request, command, files, mode, phase, memory, risk, output_type) → domains[]
2. for each domain: add primary skill(s) from map
3. apply cross-cutting auto-attach (anti-hallucination on claims · testing-gate on code
   · context-engineer on >1 session or >5 files · security-reviewer on R3 paths
   · frontend-design-system on >1 UI section)
4. apply mode sizing (fast=smallest safe · deep=broader · token-saver=lazy-load
   · delegate=names skills in task pack)
5. arbitrate (master beats member · specialist beats generalist · 2-skill cap on trivial)
6. in deep work, emit the Skill Selection section (selected + reasons; notable not-selected + reasons); quick and standard work load silently
7. load only selected SKILL.md files
8. at writeback: append SKILL_USAGE_LOG entry
```

## Worked routings (canonical examples)

**"Build a cinematic animated landing page"** → frontend-design-system (coordinator: ux-ui-designer + frontend-quality + live-edit) · testing-gate · context-engineer (multi-section) · [brand assets present? → brand extraction via design-system DNA flow]. Not selected: security-reviewer (no R3 paths).

**"Build a restaurant ordering app"** → product-strategist · project-architect · frontend-design-system · backend-architect · database-architect · testing-gate · [release-gate when shipping].

**"Rewrite this to sound like a real human and match this style"** → writing-dna · [brand exists? + brand voice via DNA profile] · [source material? → strict mode + anti-hallucination] · [factual claims? → researcher]. *Goal = human-quality + fidelity, never detector evasion.*

**"Write a literature review from these papers"** → writing-dna (strict) · researcher · anti-hallucination (citation fidelity → EVIDENCE_LOG) · academic-integrity constraints from writing-dna ethics.

**"Create a beginner YouTube lecture presentation about BeQuite"** → presentation-builder · ux-ui-designer · writing-dna (script/notes register) · [HTML deck? → frontend-design-system] · researcher (source handling) · brand identity via DESIGN_DNA.

**"Review my auth flow for vulnerabilities"** → security-reviewer · anti-hallucination (evidence per finding) · testing-gate · FILE_RISK R3 awareness · devops-cloud if deploy configs touched. Output: severity-tagged findings, each `file:line`-cited.

**"Test this agent workflow against prompt injection"** → security-reviewer (angle 10: injection vectors, tool-permission review, memory poisoning) · anti-hallucination · context-engineer (memory-poisoning surface).

## Output block template (every non-trivial command)

```
Skill Selection:
- Selected: bequite-<skill> — <one-line reason tied to the task>
- Selected: bequite-<skill> — <reason>
- Not selected: bequite-<skill> — <reason it was considered and skipped>
```

## Notes

- "Professional Expert", "Security Lab", "Prompt Injection Lab" intents route to **security-reviewer + anti-hallucination (+ deep mode)** — those labels are compositions, not separate skills (see GAME_CHANGER tracker).
- Explicit user skill choice overrides routing; log the override.

## Addendum routes (2026-06-12)

| Domain | Primary skill(s) | Usual companions |
|---|---|---|
| pricing / "how much to charge" | **product-strategist** (pricing extension, V3 #11) | make-money (market rates) · writing-dna (negotiation script) — surfaces via `/bq-business offer proposal price` |
| persona usability simulation | **ux-ui-designer** (persona-walkthrough checklist) | frontend-quality · localization-rtl (Arabic persona) — surfaces via `/bq-check review persona` |
| demo data / "app looks empty" | **frontend-design-system** + **database-architect** (realistic shapes) | testing-gate (fixtures profile) — surfaces via `/bq-auto feature demo-data` |

## Conflict rule

Overlapping skills / unclear selection / no skill fits: defer to .bequite/state/ORCHESTRATION_MAP.md (section 6 skill one-liners + section 12 missing-capability) via bequite-orchestrator. The orchestrator skill auto-attaches on: bequite · suggest · discover · plan · auto · implement · review · verify · skill-audit + any conflict signal.
