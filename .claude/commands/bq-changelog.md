---
description: Update CHANGELOG.md with a new entry. Reads recent commits + open feature specs. Categorizes Added / Changed / Fixed / Deprecated / Removed / Security.
---

# /bq-changelog — update CHANGELOG.md

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it, say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production, or a check failed twice): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

You are keeping the project's CHANGELOG sharp. Format: Keep a Changelog v1.1.0 + Semantic Versioning.

## Step 1 — Detect the existing CHANGELOG

Look for (in order):
1. `CHANGELOG.md` at repo root
2. `CHANGELOG.md` (BeQuite's project changelog)
3. `docs/CHANGELOG.md`

If none exists, create one at repo root with the standard header:

```markdown
# Changelog

All notable changes to this project are documented here. Format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/). Versioning is [Semantic Versioning](https://semver.org/).

## [Unreleased]

(no entries yet)
```

## Step 2 — Get the new entries

The user may have invoked this directly OR as part of `/bq-release`. Either way:

- Read all unreleased changes: `git log <last-tag>..HEAD --oneline`
- Read recently-added feature specs: the `spec.md` of recent work in `.bequite/work/` and `.bequite/archive/`
- Read `ERROR_LOG.md` (recent fixes)
- Read `DECISIONS.md` (recent decisions affecting users)

## Step 3 — Categorize each entry

| Category | Use for |
|---|---|
| **Added** | New features, new commands, new endpoints |
| **Changed** | Behavior changes that aren't breaking |
| **Deprecated** | Features still working but marked for removal |
| **Removed** | Features that no longer exist |
| **Fixed** | Bug fixes |
| **Security** | Vulnerability patches (CVE if applicable) |

For each entry, write **one line** describing what changed from the user's perspective. Not from the developer's. "Renamed lib/x.ts → lib/y.ts" is not a changelog entry; "Renamed CLI command `--old` to `--new`" is.

## Step 4 — Write or update the entry

If called standalone (not from `/bq-release`): append to `## [Unreleased]` section.

If called from `/bq-release`: move `[Unreleased]` content under a new `## [<version>] — <date>` heading + recreate empty `[Unreleased]`.

Template:

```markdown
## [Unreleased]

(or)

## [1.3.0] — 2026-05-15

### Added
- New `/bq-multi-plan` slash command (manual-paste multi-model planning, ToS-clean).
- Studio dashboard now shows real recent receipts in the AgentPanel.

### Changed
- `/bq-doctor` now also probes Node, Bun, Docker, and ports 3000-3002.
- `bequite-frontend-quality` skill expanded with the 15 AI-slop patterns from Impeccable.

### Fixed
- Marketing site Hero star particles no longer sit static (the `@keyframes glint` was missing).
- Dashboard `BEQUITE_DASHBOARD_MODE` env var is now read on every request (was cached at build time).

### Security
- (none this release)

### Deprecated
- (none)

### Removed
- (none)
```

## Step 5 — Verify the entry

Read the entry. Does each line:
- Describe the change from the USER'S perspective?
- Use past tense? ("Added support for X" not "Adding support")
- Not contain banned weasel words? (no "should", "probably", "seems to")
- Cite a spec file or PR if applicable?

If yes, you're done. If no, rewrite.

## Step 6 — Update state + log

- `.bequite/state/LAST_RUN.md`
- `.bequite/logs/AGENT_LOG.md` appended

## Step 7 — Report back

```
✓ CHANGELOG updated

Entries added: <count>
Section:       <Unreleased | <version>>

CHANGELOG: <path>

Next: /bq-release  (if you were prepping a release)
      back to /bq-implement (if you were mid-development)
```

## Rules

- **User-facing language.** "Bumped `eslint` from 9.13 to 9.14" is rarely a CHANGELOG entry. "Updated lint rules" is, IF the user sees the difference.
- **Keep a Changelog v1.1.0 categories** — Added / Changed / Deprecated / Removed / Fixed / Security. Don't invent new ones.
- **Date in ISO 8601** (`YYYY-MM-DD`).
- **Version in semver** (`MAJOR.MINOR.PATCH`).
- **Link compare URLs at the bottom** (`[1.3.0]: https://github.com/.../compare/v1.2.0...v1.3.0`) if the project uses GitHub.

## Gates and failure behaviour

**Phase:** P4 — Release
**When NOT to use:** no commits since last CHANGELOG entry; cosmetic-only commits (typos, comment fixes) with no user impact.
**Preconditions:** `BEQUITE_INITIALIZED`
**Required previous gates:** `BEQUITE_INITIALIZED`
**Quality gate:**
- Commits since last tag categorized per Keep a Changelog v1.1
- Sections: Added / Changed / Deprecated / Removed / Fixed / Security (each present if applicable)
- Entries are user-visible (no "Refactored lib/csv.ts" — that's internal)
- No banned weasel words in entries
- Marks `CHANGELOG_UPDATED ✅`
**Failure behavior:**
- Commits have weak messages → suggest user re-message via `git commit --amend` (don't auto-edit)
- Breaking change detected but not in CHANGELOG under `### Removed` / `### Changed` → flag as quality issue
**Memory updates:** Sets `CHANGELOG_UPDATED ✅`. Updates `CHANGELOG.md`.
**Log updates:** `AGENT_LOG.md`.

## Memory files this command reads

- `CHANGELOG.md` (or wherever it lives)
- `git log <last-tag>..HEAD`
- the `spec.md` of recent work in `.bequite/work/` and `.bequite/archive/`
- `.bequite/work/<id>/log.md`
- `.bequite/state/DECISIONS.md`

## Memory files this command writes

- `CHANGELOG.md` (or wherever it lives — updated)
- `.bequite/state/LAST_RUN.md`
- `.bequite/logs/AGENT_LOG.md`

## Usual next command

- `/bq-release` (if you were prepping a release)
- `/bq-implement` (if you were mid-development and just wanted to keep CHANGELOG current)
