---
description: The content studio. One piece from what is moving to a packaged draft that waits for your yes. Modes - radar / study / script / produce / package / queue / from-work, plus brand-kit, community and course. Every mode starts from measured human references and ends with evidence; nothing is posted without approval per post.
---

# /bq-content: from radar to a packaged draft

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it (something people see: look at it rendered), say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

## Modes with their own playbook

When the first word he typed after the command is in this table, open that playbook (in a plugin install the path starts at `${CLAUDE_PLUGIN_ROOT}/`) and follow it in place of the steps below; the words after it are its arguments (`$ARGUMENTS` in the playbook).

| First word | For | Playbook |
|---|---|---|
| `dna` | measure how the winners of a niche make their videos | `.claude/bequite/playbooks/dna.md` |
| `voice` | learn a voice from real samples and write in it | `.claude/bequite/playbooks/voice.md` |

## Syntax

```
/bq-content radar "<niche>" [--country EG]        what is moving this week, with links and numbers
/bq-content study "<niche>"                        the format sheet of the niche's top five (same as /bq-content dna)
/bq-content script "<topic>" [--voice <name>]      hook + beats + captions in the measured format and voice
/bq-content produce                                hand the script to the production route (motion, screen, face cam)
/bq-content package                                per-platform files and texts, checked against the platform limits
/bq-content queue                                  APPROVAL.md per post; posts only on your yes
/bq-content from-work <work-id>                    turn a closed work's evidence into posts (receipts, not opinions)
/bq-content brand-kit "<niche + audience + what the brand does>"   brand identity: name directions, brand DNA, visuals, voice
/bq-content community "<who it is for + purpose>"                  platform, onboarding, calendar, engagement loops, moderation
/bq-content course "<idea>" | course validate|curriculum|launch "<idea>"   a course from validation to launch
```

## Modes and the skills they run

| Mode | Skill | Output in `work/<id>/` | Gate |
|---|---|---|---|
| radar | `bequite-trend-radar` | `research/radar/brief-*.md` | - |
| study | `bequite-format-dna` (+ `bequite-video-intel`) | `research/format/format-sheet-*.md` | `REFERENCES_STUDIED` (owner approves the five) |
| script | `bequite-hooks-and-copy`, `bequite-writing-dna` | `script.md`, `captions.srt`, `hooks.md`, blind-pick record | needs `REFERENCES_STUDIED` |
| produce | `bequite-motion-director` / `bequite-render-pipeline` | the video, a contact sheet | needs `DIRECTION_SELECTED`; `JUDGE_DONE` and `HUMAN_TEST_PASSED` before package |
| package | `bequite-publish-prep` | `package/<piece>/` + `package_check.py` output | - |
| queue | `bequite-publish-prep` | `APPROVAL.md` PENDING | the owner's yes, per post |
| from-work | `bequite-writing-dna` + this command's from-work steps | `drafts/from-work-*.md` | `HUMAN_TEST_PASSED` |
| brand-kit | `bequite-human-taste`, `bequite-ux-ui-designer`, `bequite-writing-dna`; spec `.claude/bequite/docs/specs/BRAND_KIT_ENGINE.md` | `.bequite/brand/` | `REFERENCES_STUDIED` (every visual choice says why it fits the niche) |
| community | `bequite-product-strategist`, `bequite-writing-dna`; spec `.claude/bequite/docs/specs/COMMUNITY_PACK.md` | `.bequite/community/` | - |
| course | `bequite-product-strategist`, `bequite-presentation-builder`, `bequite-writing-dna`; spec `.claude/bequite/docs/specs/COURSE_ENGINE.md` | `.bequite/courses/` | validation before curriculum (one painful specific problem) |

## Steps (any mode)

1. Name the mode and the piece; read the work's gates.
2. Run the mode's skill procedure; refuse a later mode whose gate is open (name the gate).
3. Every number and claim carries its source; every creative output carries its human-test record.
4. Stop at `APPROVAL.md`. The owner's "yes" names the post and the platform.

## from-work

Read the closed work's `evidence.md` and `log.md`; list moments worth a post (a failure and its fix, a before/after, a number); for each, a draft in the owner's voice that quotes the real command, number or output; the human test; then package. Never invent a result; every number appears verbatim in the evidence.

## Never

Post, schedule, like, follow or message without a yes per action. Automate a platform's app or website. Put credentials in files the agent writes.

## What usually comes next
- After radar: `/bq-content study`. After study: `/bq-content script`. After package: read `APPROVAL.md` and answer yes or no per post.
