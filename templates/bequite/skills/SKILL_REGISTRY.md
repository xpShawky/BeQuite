# Skill Registry (v5)

> **The compact routing index over all BeQuite skills.** The Skill Router reads this first; a full SKILL.md loads only after selection. Each skill's own file is the source of truth for when to use it, its procedure and its sources; this registry holds routing metadata only.
>
> **Refreshed:** 2026-12-12 (creative loop, version 2; the orchestra layer) · **41 skills** in three packs: core 29 · studio 10 · business 2. Refreshed by `/bq-skill-audit`; adding or removing a skill without updating this file in the same commit is a drift violation.

Legend: **Cost** (weight when loaded): L under 80 lines · M 80-150 · H has `references/` or scripts. **Risk**: L docs and advice · M writes project files · H touches security, production or money.

## Routing table

| Skill | Pack | Domains | Trigger keywords / intents | Usual commands | Pairs with | Cost | Risk |
|---|---|---|---|---|---|---|---|
| `orchestrator` | core | routing, conflicts, missing capability, subagent cost | which command, where to start, conflict, nothing fits | bequite, suggest, auto, plan, discover, implement, review, verify, skill-audit | context-engineer, all | M | L |
| `context-engineer` | core | context, memory, long tasks | multi-step, resume, compaction, lost context | plan, implement, auto, recover | all | M | L |
| `anti-hallucination` | core | evidence, claims | verify, prove, is this true, done claims, package check | review, verify, audit, red-team | all | M | L |
| `guard-pass` | core | second pass on generated work | after implementation or tests, before verify or release | implement, feature, fix, test, review, verify, release | anti-hallucination, testing-gate | M | L |
| `researcher` | core | research, sources | research, compare, what's best, competitors, versions, prices, how experts do this job, study a course or a document set | research, plan, knowledge, agent | all | H | L |
| `project-architect` | core | architecture, stack | stack choice, ADR, options board, scale tier | plan, research, scope | all specialists | M | M |
| `product-strategist` | core | product, scope, price | MVP, persona, job to be done, differentiation, pricing | clarify, scope, plan, offer | project-architect | M | L |
| `backend-architect` | core | server code | API, errors, retries, queues, idempotency, webhooks | plan, feature, fix, knowledge integrate | database-architect, security-reviewer | M | M |
| `database-architect` | core | data | schema, migration, index, N+1, transactions, pooling | plan, feature, fix | backend-architect | M | H |
| `security-reviewer` | core | security, agents, supply chain | auth, input, secrets, OWASP, prompt injection, MCP, CI | plan, feature, fix, audit, review, red-team | devops-cloud, anti-hallucination | M | H |
| `devops-cloud` | core | CI, deploy, infra, remote targets | CI, deploy, env vars, secrets, VPS, rollback, server logs, deploy to my server, ssh | plan, feature, verify, release, remote | release-gate, security-reviewer | H | H |
| `testing-gate` | core | tests | test, coverage, regression, flaky, fail-first | test, feature, fix | all build skills | M | L |
| `release-gate` | core | release | version, tag, changelog, publish, ready to ship | verify, release, changelog | devops-cloud, testing-gate | M | M |
| `problem-solver` | core | debugging | bug, error, crash, regression, bisect, root cause | fix | testing-gate | M | L |
| `frontend-design-system` | core | multi-section UI and web motion; the web craft for the creative loop | landing page, redesign the homepage, make the hero better, the header looks cheap, scroll animation, feel premium, looks generic, looks AI-made | feature, fix, auto, uiux-variants, live-edit, audit | human-taste, ux-ui-designer, frontend-quality, live-edit, hooks-and-copy | H | M |
| `ux-ui-designer` | core | design decisions as tokens, each with a source line | pick the fonts, type scale, spacing feels off, hierarchy, empty state, design tokens, dark mode, headings look loose, everything looks bold | plan, feature, audit, uiux-variants | frontend-design-system | M | L |
| `frontend-quality` | core | checks on a rendered page | review the page, is it ready to ship, looks AI-made, looks generic, accessibility, slow on my phone, animations feel cheap, dead buttons, fake data | audit, review, verify | frontend-design-system | H | L |
| `live-edit` | core | measured UI edits | fix this section, spacing, button does nothing | live-edit, auto live-edit | frontend-design-system | M | M |
| `localization-rtl` | core | Arabic, MENA, RTL; Arabic type, markets, copy register | Arabic, Egypt, Gulf, Saudi, RTL, bilingual, dialect, reads like a translation, letters look broken | any (auto-attach) | human-taste, hooks-and-copy, graphic-design, frontend-design-system, writing-dna | H | L |
| `automation` | core | scraping, bots, workflows | scrape, crawl, bot, webhook, schedule, n8n, Telegram | knowledge automation, offer local-business, feature | backend-architect, security-reviewer | M | M |
| `delegation` | core | the brief contract, lean workers, routing, lead sessions, CLI lanes, the council | delegate, split into agents, parallel, cheaper model, second opinion, ask another model, council, lead sessions, subagents cost too much | auto/plan/assign/review delegate, multi-plan | orchestrator, researcher | H | M |
| `writing-dna` | core | voice | write like me, posts, captions, human writing | writing-dna, content script, offer, presentation notes | human-taste, localization-rtl | H | L |
| `human-taste` | core | the creative loop, the ladder, the judge | not AI-looking, generic, no design, from references, taste, directions, level | every creative command (design, motion, content, presentation, uiux-variants, taste judge) | image-direction, graphic-design, writing-dna, frontend-design-system, motion-director | H | L |
| `image-direction` | core | art-directing an image model | generate a hero image, write the prompt, key visual, plate, looks like stock or AI | any command whose direction says generate | human-taste, graphic-design, frontend-design-system, motion-director | H | M |
| `agent-team` | core | standing agent team (core and on call, solo lane, governor, drill, retro), phone operator | run the team, content desk, agents that work while I'm away, heartbeat, the team costs too much, drill the team, Telegram | team, operator | agent-builder, delegation, publish-prep | H | M |
| `agent-builder` | core | designing an agent, a multi-agent system or an expert agent | build me an agent, design a multi-agent system, an expert agent for X, one agent or several, my agents cost too much, the agent forgets its rules | agent, team, auto agent | researcher, delegation, agent-team, security-reviewer | H | M |
| `skill-auditor` | core | pack health, reach in practice, outside skills | skill audit, stale skills, sources, unused references, find a skill for this, install a skill | skill-audit, eval, forge | anti-hallucination, security-reviewer | H | M |
| `updater` | core | BeQuite updates | update BeQuite | update | - | M | M |
| `graphic-design` | studio | posters, covers, social graphics, ads, key visuals, marks, illustration sets | poster, cover, social post design, ad, logo, brand mark, key visual, print-ready, looks pasted | design, content, auto design | human-taste, image-direction, localization-rtl, hooks-and-copy | H | M |
| `motion-director` | studio | films, promos, ads, reels; the film craft for the creative loop | make a video, promo, ad, reel, launch film, animate the logo, like the Apple ad, motion looks cheap, looks AI-made, not smooth | motion, auto motion | kinetic-type, sound-voice, render-pipeline | H | M |
| `kinetic-type` | studio | moving type, Arabic and RTL kinetic type; BQ Kinetic engine | kinetic typography, text animation, text feels cheap, static, too fast, late on the voice, Apple or keynote-style type, chat-directed AE film | motion, feature (animated web sections) | motion-director, render-pipeline | H | L |
| `sound-voice` | studio | voice-over, music, mix | voice-over, TTS, music, SFX, loudness | motion, knowledge recording | motion-director | H | M |
| `render-pipeline` | studio | engines, render, QC, delivery | After Effects, aerender, Remotion, Blender, Resolve, ffmpeg | motion | motion-director | H | M |
| `presentation-builder` | studio | decks | slides, deck, PPTX, keynote | presentation, content course | ux-ui-designer, writing-dna | H | M |
| `video-intel` | studio | understanding videos | watch, YouTube, TikTok, Reels, transcript, breakdown | watch, dna, content study, motion | format-dna, trend-radar | H | L |
| `trend-radar` | studio | what is moving in a niche | trend, trending, radar, outlier, what to post | content radar | video-intel, format-dna | H | L |
| `format-dna` | studio | the form of winning videos | format, top videos, shorts format, what works | dna, content study | video-intel | H | L |
| `hooks-and-copy` | core | page and product copy; openings, titles, captions | write the hero, page copy, headings sound like AI, menu items, button text, words on a poster, hook, first 3 seconds, title, caption | content script, feature (pages), auto (copy) | human-taste, writing-dna, localization-rtl | H | L |
| `publish-prep` | studio | packages and approvals | post, publish, schedule, package, can we auto-post | content package, content queue | agent-team | H | M |
| `make-money` | business | earning routes | make money, income, which platform pays in Egypt | make-money, offer | job-finder, product-strategist | M | L |
| `job-finder` | business | jobs, freelance | job, freelance, remote work | job-finder | make-money | M | L |

## Memory-write hotspots

- frontend-design-system: `design/DESIGN_DNA.md`, continuity and visual QA reports · writing-dna: `writing/WRITING_DNA.md` · presentation-builder: `presentations/`
- guard-pass: `audits/GUARD_PASS_REPORT.md` · researcher: `research/` · anti-hallucination: evidence entries
- job-finder / make-money: `jobs/`, `money/` · skill-auditor: `audits/` and this registry · context-engineer: `state/{PROJECT_DNA,WORKING_NOTES,CONTEXT_SUMMARY}.md`
- agent-team: the team folder (`.bequite/team/` by default) · agent-builder: the work's `research.md` and `spec.md` · devops-cloud: `state/REMOTES.md` · skill-auditor: `.bequite/skills/vendor/` · publish-prep: `work/<id>/package/` and `APPROVAL.md`

## Retired in v5

delegate-planner and multi-model-planning became `delegation`; scraping-automation and automation-engineer became `automation`; frontier-reasoning-coach and workflow-advisor folded into `orchestrator`. Updates move the old folders to `.bequite/backups/`.
