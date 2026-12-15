---
description: "Work on an existing interface in a real browser: edit one section with a before and after, or build several design variants to pick from. Use when the user wants to change, polish or redesign a page or a screen."
argument-hint: "[edit | variants] ..."
---

# /bq-ui: change what people see

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it (something people see: look at it rendered), say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

## Modes

When the first word he typed after the command is in this table, open that playbook (in a plugin install the path starts at `${CLAUDE_PLUGIN_ROOT}/`) and follow it in place of this page; the words after it are its arguments (`$ARGUMENTS` in the playbook). A playbook missing from the folder belongs to a pack that is not installed.

| First word | For | Playbook |
|---|---|---|
| `edit` | change one section in a real browser, measured before and after | `.claude/bequite/playbooks/edit.md` |
| `variants` | several built designs, you pick one | `.claude/bequite/playbooks/variants.md` |

Examples: `/bq-ui edit` or in plain words: "the pricing cards feel crowded on phone".

## No mode given

No first word: a change to something that exists is `edit`; "show me options" is `variants`. When he described the result he wants, build exactly that (`edit`), never variants of it. A whole new page is `/bq-auto feature`.
