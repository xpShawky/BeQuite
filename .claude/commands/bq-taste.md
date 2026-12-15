---
description: Learn from the user's corrections. Turns the entries in .bequite/state/TASTE_INBOX.md (written by the UserPromptSubmit hook when a prompt says "no", "not like that", "لا", "مش كده", or added by hand) into proposed rules for the Design, Writing or Motion DNA, each with the example that caused it, shows them to the user, and saves only the approved ones. Modes - review, add, list.
---

# /bq-taste: every "no, like this" becomes a rule

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it, say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

The agent stops repeating the same mistake of taste. Corrections land in `.bequite/state/TASTE_INBOX.md` (the plugin's UserPromptSubmit hook appends them; `/bq-taste add` does it by hand). This command proposes rules; the user decides. Skill: `bequite-human-taste` (with writing-dna, frontend-design-system, graphic-design and motion-director for where each rule lives). A saved rule records the conditions it holds under (medium, job family, market), so one project's answer does not become the default for all.

## Syntax

```
/bq-taste                      same as review
/bq-taste review               propose rules from the unprocessed inbox entries
/bq-taste add "<correction>" [about=<what it corrected>]
/bq-taste list                 the rules already saved, by DNA file
/bq-taste judge <file|work>    run the independent judge on an existing piece (level, line-up, one repair target)
```

## Steps (review)

1. Read the unprocessed entries in `TASTE_INBOX.md` and, for each, the work and output it corrected (the work log around its time).
2. Group entries that say the same thing. One group = one proposed rule.
3. Write each rule so it can be checked: what to do, with a number where there is one ("camera zoom at most 15% closer than the whole block", not "less zoom"), the medium (design, writing, motion), the example that caused it (date, work, the user's words in their language), and the DNA file it belongs in: `.bequite/design/DESIGN_DNA.md`, `.bequite/writing/WRITING_DNA.md`, or the work's Motion DNA in `spec.md` (project-wide motion rules: `.bequite/design/MOTION_DNA.md`).
4. Show the proposals as a numbered list and wait. Save only what the user approves (all, some numbers, or edited text); write "declined" next to the rest. Each approved rule is also appended in its one-line form to `.bequite/state/TASTE_RULES.md`, the short list the session-start hook shows. A correction the owner states outright in the conversation is his approval already: the agent writes it to `TASTE_RULES.md` at once, in his words; this review is for what the hook collected in the inbox and for turning single corrections into general rules.
5. Mark the inbox entries processed with the rule they became (or "declined", or "one-off").
6. A rule that contradicts an existing rule is shown next to it; the user picks.
7. **Safety check when saved.** A proposed rule is refused, even with the user's yes to the batch, if it would relax a safety gate (a hard human gate, an approval, a paid-credit stop, a security boundary) or contradicts a hard rule in `CLAUDE.md`. Show the refusal with the line and the rule; the user can change the rule in `CLAUDE.md` by hand.

## Steps (judge)

For a piece that already exists (a page, a poster, a mark, a film as frames, copy), whoever made it.

1. Find or collect its references: the work's `references.md` if there is one; otherwise run stage 1 of `bequite-human-taste` for this job (five current references and one weaker piece as the low anchor).
2. Run the `bq-judge` subagent in its own context with the piece, the references, `directions.md` if it exists and the craft's files. Never judge in the session that built the piece. Protocol: `.claude/skills/bequite-human-taste/references/judge-protocol.md`.
3. Show the verdict in five lines: picked or not in the line-up, the rank among the references, failed checks, the proposed level, the one repair target. State the level and the evidence only; the top level is the owner's to confirm.
4. Write `verdict.md` in the work folder and tick `JUDGE_DONE` when the judged version is the delivered one. The owner's reply goes to the inbox like any correction.

## Quality gate

No rule is saved without the user's yes; every saved rule quotes its example and date; a rule is specific enough that a reviewer could fail a piece of work against it.

## What usually comes next
Re-run the work's review (`/bq-review`, or the motion or content QA) against the new rules.
