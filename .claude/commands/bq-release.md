---
description: Final release prep after /bq-verify passed. Updates CHANGELOG, suggests tag, shows the push command. Never auto-pushes; the user confirms.
---

# /bq-release — release prep

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it, say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

You are preparing the **ship** step. Verify has passed. Now: update CHANGELOG, propose a tag, hand the user the exact commands to push.

## Step 1 — Read context

- `.bequite/work/<id>/verify.md` (must exist + must say PASS)
- `CHANGELOG.md` (this project's changelog)
- `.bequite/work/<id>/spec.md`
- `.bequite/work/<id>/tasks.md` (every task `[x] done`?)
- `package.json` / `pyproject.toml` / `Cargo.toml` (current version)

## Step 2 — Block if not ready

Don't proceed unless:
- `work/<id>/verify.md` exists AND says PASS
- No `[!] blocked` tasks
- No `[~] in-progress` tasks

If any block: print why + suggest the right next command. Exit.

## Step 3 — Propose the version bump

Based on the kind of changes (read recent commit messages):

- Bug fixes only → patch bump (`v1.2.3` → `v1.2.4`)
- New features, backwards-compatible → minor bump (`v1.2.3` → `v1.3.0`)
- Breaking changes → major bump (`v1.2.3` → `v2.0.0`)
- Pre-1.0 → looser; suggest patch unless a major change happened

Ask the user:
> "Propose `v1.3.0` (minor — new features, backwards-compat). OK? (y/n/custom)"

## Step 4 — Update CHANGELOG.md

Run `/bq-changelog` internally (or invoke the same logic):

- Read all `[Unreleased]` section
- Move it under `## [<new-version>] — <today>` heading
- Re-create an empty `## [Unreleased]` at top

For each entry, ensure:
- It has Added / Changed / Fixed / Deprecated / Removed / Security section
- It cites the spec file or commit if relevant

## Step 5 — Update version in manifests

Bump:
- `package.json::version` (Node)
- `pyproject.toml::version` (Python)
- `Cargo.toml::version` (Rust)
- Per-app manifests if monorepo

Show the diff. Don't commit yet — the user confirms.

## Step 6 — Print the release commands

Don't run these. Print them for the user to copy:

```
✓ Release prep ready

Version:  v<new>
Changes:  <summary> (see CHANGELOG.md)

To finish the release:

  git add -A
  git commit -m "release(v<new>): <summary line>"
  git tag -a v<new> -m "<short tag message>"
  git push origin main
  git push origin v<new>

To publish to PyPI / npm (if applicable):

  npm publish                  # or
  python -m build && twine upload dist/*

(Don't auto-publish — these are one-way doors. The user runs them.)
```

## Step 7 — Update state + log

- `.bequite/state/CURRENT_PHASE.md` → "Phase 4 — Ship → release prep"
- `.bequite/state/LAST_RUN.md`
- `.bequite/logs/AGENT_LOG.md` appended

## Step 8 — Report back (above)

## Rules

- **Never auto-push or auto-publish.** Tags and publishes are one-way doors. The user does them.
- **CHANGELOG must be sharp.** No "(no changes yet)". If you don't know what changed, read the commit log.
- **Verify must have passed.** Don't release if `work/<id>/verify.md` is FAIL or stale (>7 days old).
- **No "should be ready" claims.** Either verify passed or it didn't.

See `.claude/skills/bequite-release-gate/SKILL.md` for the deeper procedure (CI parity, signing, npm 2FA, etc.).

## Gates and failure behaviour

**Phase:** P4 — Release
**When NOT to use:** verify hasn't passed yet (run `/bq-verify` first); CHANGELOG `[Unreleased]` is empty (nothing to release).
**Preconditions:** `BEQUITE_INITIALIZED`, `VERIFY_PASSED`, `CHANGELOG_UPDATED`
**Required previous gates:** `BEQUITE_INITIALIZED`, `VERIFY_PASSED`, `CHANGELOG_UPDATED`
**Quality gate:**
- Version bumped in manifest (per semver: patch / minor / major matches CHANGELOG content)
- CHANGELOG `[Unreleased]` moved to `[vX.Y.Z]` with date
- Release commands printed (NOT executed — user runs `git push` + `git tag`)
- Marks `RELEASE_PREPPED ✅` after user confirms they ran the commands
**Failure behavior:**
- Verify > 24h old → recommend re-running `/bq-verify` first (stale verify is a risk)
- Manifest unreadable → ask user which file holds the version
- Pre-1.0 with breaking change → require explicit user OK before bumping minor (per release-gate skill)
**Memory updates:** Bumps version in manifest(s). Moves CHANGELOG entry. Sets `RELEASE_PREPPED ✅` after user confirmation.
**Log updates:** `AGENT_LOG.md`. CHANGELOG section header updated.

**Hard human gate (#17):** the actual `git push origin main`, `git tag -a vX.Y.Z`, and `git push origin vX.Y.Z` commands are user-run. Auto-mode prints them; never executes them.

## Memory files this command reads

- `.bequite/work/<id>/verify.md`
- `CHANGELOG.md`
- `.bequite/work/<id>/spec.md`
- `.bequite/work/<id>/tasks.md`
- All version manifests

## Memory files this command writes

- `CHANGELOG.md` (Unreleased section moved into a versioned section)
- Version manifests (bumped)
- `.bequite/state/CURRENT_PHASE.md`
- `.bequite/state/LAST_RUN.md`
- `.bequite/logs/AGENT_LOG.md`

## Usual next command

- (Manual git commands, then) `/bq-handoff` (if handing off) or `/bequite` (back to the menu)

---

## Argument workflows

- **`/bq-release readiness`** — Ship-readiness Scorecard (V1 #4): verify status · open P0/P1s · docs/install accuracy · rollback path · support plan · honest GO / NO-GO with reasons. Answers "should this ship?", complementing `/bq-verify`'s "does it work?".
- **`/bq-release announce`** — CHANGELOG → announcement kit: X thread, LinkedIn/Facebook post, email, in-app banner, YouTube short/TikTok script, release notes. **Drafts only — publishing is a hard human gate; BeQuite never posts.**
- **`/bq-release proof`** — finished project → case study / before-after / evidence pack / metrics / walkthrough script / portfolio copy (feeds C8 `/bq-offer proposal`).
- **`/bq-release demo-video`** — Product Movie plan (V1 #11): product story, script, scene list, demo flow, voiceover lines, thumbnail ideas, launch-video plan. **Planning artifacts only — no video rendering.**

## What usually comes next
Per contract step 12: Required next = user-run `git push` / `git tag` (gate 17 — never auto). Set: W5.1 `/bq-memory` · `announce`/`proof` args when launching publicly · W5.3 `/bq-handoff client` for client work. Router block per `COMMAND_ROUTER.md`.

## Addendum (2026-06-12)

`demo-video` supports two profiles: **launch-video** (product story for launch) and **demo-script** (live click-by-click screen-recording walkthrough: what to click, what to say, before/after moment, CTA, short/long + platform variants). `template` (project → reusable starter pack) is approved as a **V2** argument — not yet built; requires secret-scan discipline first.

## Argument: template

`/bq-release template` — turn a finished project into a reusable starter/template/product (spec `.claude/bequite/docs/specs/RELEASE_TEMPLATE.md`; outputs `.bequite/templates/`). Produces TEMPLATE_BRIEF · TEMPLATE_SCOPE · CUSTOMIZATION_GUIDE · DEMO_DATA_PLAN · SECURITY_AND_SECRET_SCAN · TENANCY_AND_DATA_ISOLATION · INSTALL_GUIDE · LICENSING_NOTES · SUPPORT_NOTES · RELEASE_CHECKLIST. **Hard rules:** remove secrets (scan) · seed/demo data only (never real client data) · **explicit multi-tenant-vs-single-tenant decision + named, tested data-isolation mechanism** (two clients on one template must never see each other's data) · no hardcoded branding · licensing + support boundaries stated.
