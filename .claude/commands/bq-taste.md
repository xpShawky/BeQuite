---
description: Learn from the user's corrections. Turns the entries in .bequite/state/TASTE_INBOX.md (written by the UserPromptSubmit hook when a prompt says "no", "not like that", "لا", "مش كده", or added by hand) into proposed rules for the Design, Writing or Motion DNA, each with the example that caused it, shows them to the user, and saves only the approved ones. Modes - review, add, list.
---

# /bq-taste: every "no, like this" becomes a rule

<!-- bq:contract -->
> **This command runs inside the BeQuite pipeline** (`.claude/bequite/docs/architecture/PIPELINE.md`):
> 1. **Up to date:** if `.claude/bequite/bin/bq-update.sh` exists, first run `bash .claude/bequite/bin/bq-update.sh` and say its one line (hourly; never blocks). A plugin install has no such file: it updates through `/plugin`, and the docs, templates and scripts this command cites are under `${CLAUDE_PLUGIN_ROOT}`.
> 2. **Orient:** announce the `Skill Selection:` block; resolve the work (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`, or `/bq-work new`); refuse and name any missing gate (`.bequite/state/WORKFLOW_GATES.md`, `work/<id>/gates.md`).
> 3. **Prove and write back:** plan first for non-trivial work and stop at hard human gates; every check goes to `work/<id>/evidence.md` or is `UNVERIFIED:`; write back (work log, `.bequite/state/LAST_RUN.md`, `.bequite/logs/AGENT_LOG.md`, `.bequite/skills/SKILL_USAGE_LOG.md`, `.bequite/state/MISTAKE_MEMORY.md` on a lesson) and end with the Next Command Recommendations.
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
4. Show the proposals as a numbered list and wait. Save only what the user approves (all, some numbers, or edited text); write "declined" next to the rest. Each approved rule is also appended in its one-line form to `.bequite/state/TASTE_RULES.md`, the short list the session-start hook shows.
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

## Next Command Recommendations (typical)

Re-run the work's review (`/bq-review`, or the motion or content QA) against the new rules.
