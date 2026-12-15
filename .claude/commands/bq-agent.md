---
description: 'Agent design (C26). Designs an agent, a multi-agent system or an expert agent for any purpose, on paper first: study how people who do the job well work, state the job and what done means, one agent first, the spec (tools, capability table, brief, checker, regression set, memory, budget, stop conditions, failure modes), checks before the builder, a pilot with a cost reading. Modes - design, review, team. Plan first; nothing is scheduled, posted or connected without a yes.'
---

# /bq-agent: design the agent before anyone builds it (C26)

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it (something people see: look at it rendered), say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

## Modes with their own playbook

When the first word he typed after the command is in this table, open that playbook (in a plugin install the path starts at `${CLAUDE_PLUGIN_ROOT}/`) and follow it in place of the steps below; the words after it are its arguments (`$ARGUMENTS` in the playbook). `team from-spec` is the hand-off step below; `team` alone or with another verb is the playbook.

| First word | For | Playbook |
|---|---|---|
| `team` | run a standing team: `init`, `now`, `ask`, `beat`, `board`, `approve`, `schedule`, `status` ... | `.claude/bequite/playbooks/team.md` |
| `operator` | text your own computer from Telegram | `.claude/bequite/playbooks/operator.md` |

Skill: `bequite-agent-builder` (read its SKILL.md first). Doctrine: `.claude/bequite/docs/architecture/ORCHESTRA.md` (single agent first, the cast, the three scales, budgets, the retro). One delegated job is `bequite-delegation`; running a team that exists is `/bq-agent team`. Model roles only (strong, balanced, fast), never model names.

## Syntax

```
/bq-agent design "<purpose>"         study the domain, then write the spec and run one pilot
/bq-agent review <folder|spec>       check an existing agent or team against the patterns and failure modes
/bq-agent team from-spec             hand the finished spec to /bq-agent team init
/bq-agent                            status of the active agent work and the next step
```

Examples: `/bq-agent design "a research desk that reads ten sources a week on our market"` · `/bq-agent review .bequite/team/` · `/bq-agent review agents/bq-worker.md`.

## Steps (design)

1. **Skills.** Load `bequite-agent-builder`, with `bequite-researcher` for the study, `bequite-delegation` for briefs and routing, `bequite-security-reviewer` when an agent reads untrusted content or holds a way out.
2. **Work.** Start one if needed (`/bequite work new "<purpose>" type=agent`).
3. **Learn the domain first.** How do people who do this job well work this year: what they check, in what order, what goes wrong, which tools they trust. Use the study method (`.claude/skills/bequite-researcher/references/study-method.md`). Write a short "how experts do this" note in `research.md`. An agent built from a task description alone encodes a guess.
4. **The job and done.** One sentence for the job; one line "after this runs, <who> can <do or decide what>"; a testable stop condition. Without a reader and a "can now do", stop and ask.
5. **One agent first.** Sketch it as one agent with tools. Split only for an independent check, parallel independent pieces, or context isolation. Write the reason for every extra agent, and the end-to-end reliability (the product of the steps) next to the design.
6. **The spec** in `spec.md`, the twelve fields of `bequite-agent-builder/references/design-method.md`: job, inputs and outputs, shape, tools and the capability table (no agent reads untrusted content, reaches private data and can send data out at once), the brief, the independent check, the regression set, memory, budget and stop conditions, known failure modes, human gates, model roles. The non-negotiable lines go at the top of every role.
7. **Checks before the builder.** The pass bar and the first regression cases (real failures, five to start) are written in `spec.md` before any result exists. Plant errors to test the checker; plant one attack and one harmless look-alike for the injection drill.
8. **Stop for approval.** Show the spec, the estimate in the user's limiting unit (`/bq-pack budget`), and what the pilot will do. Tick `PLAN_APPROVED` only on a yes.
9. **Pilot with a cost reading.** One job. The pilot log in `log.md` holds the estimate beside the actual. The owner reads the first real output before a second is made. Then run the regression set once and record it in `evidence.md`.
10. **Hand off.** A standing team: `/bq-agent team from-spec`. One reusable role: a subagent file in the shape of `agents/bq-worker.md` (name, when to use, a short tool list, a model role, the non-negotiable lines first, the reply shape). A one-time job: a brief through `bequite-delegation`.

## Steps (review)

1. Read every file of the agent or team: role files, briefs, scripts, memory, budget, logs, the last retro.
2. Check it against the twelve spec fields and the patterns, then walk the ten recorded failure modes one by one (`bequite-agent-builder/references/failure-modes.md`): an unchecked angle from a search title, a task useless to its reader, no estimate, tokens as the ruler on a subscription, a platform rule read too late, too many parallel builders, a reviewer's misreading carried into the next round, a visual job briefed in words only, worker-reported counts, a batch made before the owner read the first. Also: a capability table that lets one agent read untrusted text and send data out, a self-grading checker, a hop that adds cost and no check.
3. Write `review.md`: findings with `file:line` and the quoted text, rated HIGH, MEDIUM or LOW, and one proposed change per finding. Report only; edits wait for the owner's yes.

## Steps (team from-spec)

Needs an approved spec. Map the spec to a starting cast (core: conductor, desk, the independent check; specialists on call), then run `/bq-agent team init` with the niche line. The spec's budget, checks and non-negotiable lines go into the team folder's files. Nothing is scheduled at this step.

## Hard stops (even in auto mode)

- The spec waits for the owner's yes before the pilot and before any build.
- Nothing is scheduled (`/bq-agent team schedule`), posted, messaged or bought by a designed agent; a person does every irreversible step.
- No connector, plugin, MCP server or outside skill is connected or installed without the owner's yes, after they read it.
- No secret in any agent's reach. A cost ceiling reached stops the run with the numbers.

## Quality gate

- The spec names the job, the reader and what they can do after, and a testable stop condition.
- Every agent beyond the first names one of the three reasons.
- The pass bar and the regression set predate the first result; the checker's catch rate on planted errors is recorded.
- The pilot's estimate and actual cost sit side by side; the owner read the first output.

## Write back

`work/<id>/research.md`, `spec.md`, `log.md`, `evidence.md`, `review.md` · `gates.md` · `.bequite/state/DECISIONS.md` for each split or tool choice · `.bequite/state/LAST_RUN.md` · `.bequite/logs/AGENT_LOG.md` · `.bequite/state/MISTAKE_MEMORY.md` on a lesson.

## What usually comes next
After `design`: `/bq-agent team` for a standing team, or `/bq-pack budget` to set the ceiling. After `review`: `/bq-agent design` for the redesign, or `/bq-fix` for one finding. After `team`: `/bq-agent team status`.
