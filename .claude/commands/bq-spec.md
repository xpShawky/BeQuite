---
description: 'Write a one-page product or feature spec into the active work (.bequite/work/<id>/spec.md) in a Spec Kit-compatible shape. Optional export=speckit also writes specs/NNN-<slug>/spec.md for teams that use Spec Kit.'
---

# /bq-spec: one page that says what done means

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it, say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

Part of stage 5 of `PIPELINE.md`. The spec describes the user-visible change; the plan (`/bq-plan`) says how to build it. `/bq-scope` owns the "In scope / Out of scope / Non-goals" section of the same file; this command writes the rest and never overwrites that section. Skills: `bequite-product-strategist`, `bequite-ux-ui-designer` when there is a screen.

## Syntax

```
/bq-spec "<feature or product idea in one sentence>" [export=speckit]
```

No argument: ask for the one sentence. Not for a bug (`/bq-fix`) or a change small enough to describe in a commit message.

## Gates

Needs `BEQUITE_INITIALIZED` (`MODE_SELECTED` recommended). Sets `FEATURE_SPEC_APPROVED` when the user confirms the spec.

## Steps

1. **Read** `work/<id>/brief.md` and `research.md` if they exist, `.bequite/state/DECISIONS.md`, `OPEN_QUESTIONS.md`.
2. **Detect Spec Kit:** a `specs/` or `.specify/` folder at the root. If present, follow its path and naming for the export; if not, offer `export=speckit` only when asked.
3. **Write `work/<id>/spec.md`** with these sections, in plain language and with no stack names:
   - **What** (two or three sentences) and **Why** (the value to the user and the business).
   - **Who:** the primary user as a concrete role, secondary users, stakeholders.
   - **What changes for the user:** before and after, as the user's steps.
   - **Acceptance criteria:** concrete and testable, each one an observable behaviour. These are what `/bq-verify` converges against.
   - **Out of scope** (at least one item), **Constraints** (time, budget, platforms, compliance), **Open questions** (real ones, not "TBD"), **Success metric**, **How** in two or three high-level sentences, **Related** (plan, decisions).
4. **Export** the same content to `specs/NNN-<slug>/spec.md` when `export=speckit` is set, and note the path in the work log. The work spec stays the source of truth.
5. **Confirm with the user**, then append unresolved questions to `OPEN_QUESTIONS.md` and the decision to `DECISIONS.md`.

## Output

```
Spec: .bequite/work/<id>/spec.md  (export: specs/NNN-<slug>/spec.md)
Acceptance criteria: <n>   Open questions: <n>   Status: draft | confirmed
Next: /bq-plan
```

## Quality gate

What, Why, Who and the acceptance criteria are concrete (no weasel words); out of scope is explicit; open questions are real; the user confirmed it.

## What usually comes next
`/bq-plan` · `/bq-feature "<name>"` when the spec is small · `/bq-clarify` for the open questions.
