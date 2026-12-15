---
description: Find real work opportunities — full-time / part-time / remote / freelance / tasks / AI-assisted gigs — based on country, skills, languages, AI tools, payment methods, and availability. Supports worldwide_hidden mode for overlooked opportunities. Live research at runtime; safety-first; no scams.
---

# /bq-job-finder: real openings, checked before you see them

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it, say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

A business-pack command. It searches live in the user's languages, checks every listing for scams and for whether the user's country is admitted, and writes short pitches from the user's real proof. The procedure, where to look and the worked example are in `bequite-job-finder`; payout paths for freelance platforms come from `bequite-make-money`.

## Syntax

```
/bq-job-finder ["<situation or filter>"] [worldwide_hidden=true]
```

`worldwide_hidden=true` also searches regional boards and non-English sites in the user's languages; each find gets the full check and a line on why it is overlooked.

Not for earning routes without an employer or client (`/bq-make-money`). It never invents experience: a CV or pitch uses only the user's facts.

## Gates

Needs `BEQUITE_INITIALIZED`. BeQuite never applies, messages a recruiter, fills a form or accepts terms. Reading a professional network in the user's own browser needs their OK each time, and stays read-only.

## Steps

1. **Profile:** read `.bequite/jobs/JOB_PROFILE.md` (if under 30 days old), or ask once and save it: country and city, languages and level, role and seniority, skills with one proof each (a link, a repo, a portfolio), the kind of work, remote or on-site, minimum pay and currency, payout methods, time zone.
2. **Search strings** from the profile in each language: role synonyms, seniority, the variants of "remote".
3. **Collect** 15 to 30 raw listings with URL, company, date posted, location rule, and pay if stated.
4. **Check each** and record it in `.bequite/jobs/TRUST_CHECKS.md`: the company exists outside the post; the post is on its own careers page or a reputable board; no fee to apply, train or be placed, no cheque to forward, no reshipping; the location rule admits the user's country; contractor or employee and how they pay; posted within 30 days.
5. **Classify:** best fit, easy start, high pay, fast apply, needs a portfolio first, needs learning first, risky or unclear, not recommended (with the failed check), hidden gem.
6. **Write** `OPPORTUNITIES.md` (the top 10 to 15 with their check rows) and `PITCH_TEMPLATES.md` (one per kind of opening, under 200 words: the deliverable first, then the proof link, then availability). `APPLICATION_TRACKER.md` is the user's to maintain.
7. **Repeat runs:** mark new, still open, expired, risk increased, and append the changes to `JOB_SEARCH_LOG.md`.

## Output

```
Listings checked: <n>    shown: <n>    not recommended: <n> (reasons in TRUST_CHECKS.md)
Best fit: 1. <role, company, location rule, posted <date>>  2. ...  3. ...
Pitches: .bequite/jobs/PITCH_TEMPLATES.md
```

## Quality gate

Every listing shown has its URL, date posted, location rule and check row; anything that asks the candidate for money appears only as a warning; pitches contain only the user's real facts; results are in the user's languages, not English only; at least five verified openings or an honest smaller number.

## What usually comes next
Pick two or three and apply yourself · `/bq-make-money` for income alongside the search · re-run weekly.
