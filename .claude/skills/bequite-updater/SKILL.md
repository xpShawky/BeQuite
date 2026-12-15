---
name: bequite-updater
description: Use for /bq-pack update, when the automatic update check reports a new version it will not install by itself (Auto update off, a fork, a branch, a local clone), when an update or its migration failed, or when the user asks how BeQuite updates itself or what a new version changed. Fetches one commit, backs up, merges around local edits, migrates the project's memory to the new concept without overwriting it, shows what is new once, and rolls back on failure.
last_verified: 2026-12-12
sources:
  - https://docs.github.com/en/rest/releases/releases  # "latest release" = most recent non-prerelease, non-draft release
  - https://docs.github.com/en/rest/using-the-rest-api/rate-limits-for-the-rest-api  # 60 unauthenticated requests per hour per address
  - https://git-scm.com/docs/git-clone  # --depth 1 --branch <tag> (a tag detaches HEAD at that commit)
  - https://git-scm.com/docs/git-archive  # exports the tree of a named commit, not the working tree
  - https://semver.org/  # MAJOR, MINOR, PATCH
  - https://keepachangelog.com/en/1.1.0/  # Added, Changed, Deprecated, Removed, Fixed, Security
  - https://code.claude.com/docs/en/plugins-reference  # plugin installs are versioned and updated by the harness
allowed-tools: Read, Glob, Grep, Edit, Write, Bash
---

# bequite-updater

Two paths update BeQuite. The **automatic** one is a script and needs no judgement; this skill is the **manual** one, for everything the script refuses to do by itself.

## When to use

- `/bq-pack update`, in any mode.
- The update line says "available" (Auto update is off, the source is a fork, a branch or a path the script will not run).
- The update line says "failed", or files look half-updated.
- The user edited BeQuite's own commands or skills and wants to keep those edits through an update.

Not for: a first install (the installers in the README); plugin installs (the harness updates them through `/plugin`); the user's own project code.

## What the automatic path does (so you can explain and debug it)

`.claude/bequite/bin/bq-update.sh` runs as step 1 of every command, at most once an hour (a failed install waits a day).

| It installs by itself | It only reports |
|---|---|
| the latest published GitHub Release of the official repo (prereleases and drafts do not count) | any other repo |
| the tag in "Pinned tag" | a branch (unreleased commits) |
| the last commit of a local BeQuite clone at an absolute path outside the project | a path inside the project, a relative path, a value that fails validation |

It clones or archives **one commit**, checks that commit's `VERSION`, backs up, runs that commit's installer, runs the new version's migration, checks the result, and copies the backup back if anything failed. A lock stops two sessions updating at once. Results and the reason for a skip are in `.bequite/state/UPDATE_CHECK.md`; every install is in `.bequite/logs/UPDATE_LOG.md`. In the BeQuite source repo itself it always skips.

## After an update: the migration and the notice

`.claude/bequite/bin/bq-migrate.sh` carries a project to the new concept. The updater runs the new version's copy right after the install; a version an older updater installed (one without this step) is migrated on the next run. Once per version (`**Migrated:**` in `.bequite/state/UPDATE_NOTICE.md`); a second run changes nothing.

1. **Scaffold:** template files missing in `.bequite/` are added (for example `state/MODEL_NOTES.md`, `REMOTES.md`, `TRUSTED_SOURCES.md`). An existing file is never overwritten.
2. **Gates:** each open work folder (status not `done` or `archived`) whose `gates.md` has a "Creative" section without `DIRECTION_SELECTED` and `JUDGE_DONE` gets them beside `REFERENCES_STUDIED`: `pending` when `REFERENCES_STUDIED` is anything but n/a (the output is visible), `n/a` otherwise. One line at the top of that work's `log.md` says what was added and why.
3. **Blocks:** the BeQuite block in `CLAUDE.md` is refreshed between its two markers; when `.bequite/state/OTHER_AGENTS.md` names other agents, `bq-mirror.sh` refreshes `.agents/skills/` and the block in `AGENTS.md`.
4. **Record:** a "Migration v<from> -> v<to>" section in `.bequite/logs/UPDATE_LOG.md` lists the new files, the work folders changed, the blocks and the mirror.

Every file it changes is copied into the update's backup folder first. If any step fails, the migration puts those files back, the updater restores the whole backup (version file included) and reports a failed update, and nothing is marked, so the next run tries again.

**The notice.** `bq-migrate.sh --notice` prints the installed version's section of `.claude/bequite/WHATS_NEW.md` (its `Summary:` and `What to do:`, or the `Unreleased` section when no heading matches) as one line, then writes `**Notice shown:**`. The update line carries it, so it reaches the user with hooks off; the session-start hook prints it only if the update line did not. A fresh install is marked silently. When the user asks "what changed", read `WHATS_NEW.md`, then `CHANGELOG.md`.

## Procedure (manual update)

1. **Read** `.bequite/state/BEQUITE_VERSION.md`, `UPDATE_SOURCE.md`, `PACKS.md`, and the last entries of `UPDATE_LOG.md`.
2. **Name the source and get a yes when it is not an official release.** A fork, a branch or a local clone means running code nobody released: say which repo and which commit, and wait.
3. **Fetch one commit into a temp folder:** `git clone --depth 1 --branch <tag or branch> <url>` or, for a local clone, `git -C <path> archive HEAD | tar -x -C <tmp>` (committed files only). Read its `VERSION`.
4. **`check` mode:** list files that would be added, changed and removed and which files the user edited (their hash differs from `INSTALL_MANIFEST.txt`). Stop there.
5. **Back up** to `.bequite/backups/<time>-v<old>/`: `.claude/commands`, the `bequite-*` skills, `.claude/bequite`, `.claude/hooks`, `.claude/agents`, `CLAUDE.md`, `commands.md`, `BEQUITE_VERSION.md`. No backup, no update.
6. **Merge:**
   - not edited locally: replace;
   - edited locally: keep the user's file and write the new one beside it as `<file>.new`; the installer does this by itself from the hashes in `.bequite/state/INSTALL_MANIFEST.txt` (`bq-place.sh`). List these for the user and offer to merge them;
   - removed upstream: move to `.bequite/backups/<time>-removed/`; a hook the user's settings still run stays where it is;
   - missing `.bequite/` templates: add; packs: follow `PACKS.md`.
7. **Never touch:** anything the user or the agent wrote in `.bequite/` (state, logs, work folders, audits, plans, research, DNA files), `CHANGELOG.md`, and `CLAUDE.md` outside the `<!-- BEQUITE -->` block. The block is replaced only when both markers exist.
8. **Check and record:** `.claude/commands/bequite.md` and `.claude/bequite/bin/bq-update.sh` exist and the version file matches the source's `VERSION`. Then write `UPDATE_LOG.md` (from, to, source and commit, counts, files kept with a sibling, the backup path). If the check fails, copy the backup back and report a failed update.
9. **Migrate and tell:** `bash .claude/bequite/bin/bq-migrate.sh --source <tmp> --backup <backup>` (output appended to `UPDATE_LOG.md`; exit 1 means restore the backup and report a failure), then `bash .claude/bequite/bin/bq-migrate.sh --notice` and say its line.

## Worked example (real runs, 2026-11-22)

- **A v4 project moved to v5 by hand:** the project had `**Version:** v4.0.0` and GitHub as its source; v4 has no update script, so it cannot update itself. One forced install from a local clone: exit 0, "55 commands, 38 skills, 4 subagents", 17 files that v1 removed moved to `.bequite/backups/<time>-removed/`, version line `v4.0.0 -> v1.0.0` (the relaunch was numbered 1.0.0 then), memory and the user's own folders untouched. The next check printed "no release found" (nothing was released yet), exit 0.
- **The automatic path under test** (`scripts/test_update.sh`, 21 checks, exit 0): an old version line containing `/` is rewritten correctly; uncommitted files in the source are not installed; a held lock stops a second install; a failing installer ends with the previous files put back and no retry the same day; a source inside the project, a relative path, another repo and a malformed repo are all refused.

- **The migration under test** (2026-12-12, a scratch project that looked like v5.0.0, updated from a local source at 5.1.0, 23 checks, exit 0): three new state files added, a hand-written memory line intact, the two gates added as pending to the visible work and as n/a to the other, a done work untouched, one log line, the notice once in the update line and never again, a second run with all 564 files identical, a failing migration rolled back to v5.0.0, and a version installed by an older updater migrated on the next run. The source was served by a stand-in for `git` (no real git ran), so the git calls themselves were not exercised.

## Quality gate

- A backup existed before the first changed file.
- No memory file changed; every edited file is still the user's version, with the new one beside it as `.new`.
- The installed version equals the fetched commit's `VERSION`, and that commit is named in the log.
- A failed update or migration was rolled back and reported as failed, never as done.
- The migration ran once for the new version, changed no memory file beyond the gates and log lines it lists, and the notice was shown once.

## Boundaries

No install from a source the user did not approve when it is not an official release. No deletion: removed files are moved. No change to `.gitignore`, hooks settings or anything outside BeQuite's own files without a yes. Backups are never pruned automatically: they may hold the user's edits.
