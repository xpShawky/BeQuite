# /bq-pack update: the careful, manual update

**Usually you do not need it.** Step 1 of every command runs `.claude/bequite/bin/bq-update.sh`, which installs a new **official GitHub Release** (or the pinned tag) by itself when **Auto update** is `on` in `.bequite/state/UPDATE_SOURCE.md`, migrates the project to it and says once what is new. That automatic path never follows a branch, another repo, or a path inside the project; it only reports those. Use this command when Auto update is `off`, for a fork, a branch or a local clone, to preview, or to merge around your own edits file by file. Plugin installs update through `/plugin` instead. Procedure: `bequite-updater`.

## Syntax

```
/bq-pack update                                   install the new version; files you edited stay yours
/bq-pack update merge                             go through the .new files left beside your edits
/bq-pack update check                             show what would change; touch nothing
/bq-pack update force                             replace pack files (still backs up)
/bq-pack update source=github tag=v5.5.0          a release tag of the official repo
/bq-pack update source=github repo="owner/name" branch=main    a fork or unreleased commits
/bq-pack update source=local path="C:/dev/BeQuite"             a local clone (its last commit)
```

Arguments apply to this run only; add `save=true` to write them to `UPDATE_SOURCE.md`. Not for a first install (use the installer) and not in the middle of a critical task.

## Gates

Needs `BEQUITE_INITIALIZED` and git. A source other than the official repo's releases runs someone's unreleased code on this machine: name the source and the commit, and wait for the user's yes before installing.

## Steps

1. **Installed version and source:** `.bequite/state/BEQUITE_VERSION.md`, `UPDATE_SOURCE.md`, `PACKS.md`.
2. **Resolve the source** from the arguments or the file, then fetch it once into a temp folder: `git clone --depth 1 --branch <tag or branch>` for GitHub, `git archive HEAD` for a local clone (committed files only). Read its `VERSION`. `bash .claude/bequite/bin/bq-update.sh --check` answers "is there a new release" without changing anything.
3. **`check` mode:** list what would be added, changed, removed (the source's `.claude/bequite/REMOVED.txt`) and which changed files you edited locally. Stop.
4. **Back up** to `.bequite/backups/<time>-v<old>/`: `.claude/commands`, the `bequite-*` skills, `.claude/bequite`, `.claude/hooks`, `.claude/agents`, `CLAUDE.md`, `commands.md`, the version file. If the backup fails, stop.
5. **Install:** `BEQUITE_INSTALLED_FROM="<source>" bash <temp copy>/scripts/install-bequite.sh --from-local <temp copy> --force`. It compares every file with the hash recorded in `.bequite/state/INSTALL_MANIFEST.txt`:
   - a pack file you did not edit is replaced;
   - a pack file you edited stays, and the new version is written beside it as `<file>.new`; the same for an edited BeQuite section (its new text lands beside `CLAUDE.md`, also as `.new`);
   - files the new version removed are moved to `.bequite/backups/<time>-removed/`, never deleted; one you edited, or a hook your settings still run, is kept;
   - your own skills, commands and files inside pack folders are never touched.
   Then offer to merge each `.new`: show what the pack changed and what you changed, write the merged file, and delete the `.new` after your yes. `/bq-pack update merge` does only this step, at any time.
6. **Never touched:** everything you or the agent wrote in `.bequite/` (state, logs, work folders, audits, plans, research, knowledge, jobs, money, DNA files), `CHANGELOG.md`, and `CLAUDE.md` outside the `<!-- BEQUITE -->` block.
7. **Version and log:** rewrite the version lines in `BEQUITE_VERSION.md`, append the run to `.bequite/logs/UPDATE_LOG.md` (from, to, source and commit, counts, files kept with a sibling, the backup path).
8. **Check the result:** `.claude/commands/bequite.md` and `.claude/bequite/bin/bq-update.sh` exist and the version matches. If not, copy the backup back and report the failure.
9. **Migrate to the new concept:** `bash .claude/bequite/bin/bq-migrate.sh --source <temp copy> --backup <backup>`, output appended to `UPDATE_LOG.md`. Once per version, safe to run twice:
   - template files missing in `.bequite/` are added (for example `state/MODEL_NOTES.md`, `REMOTES.md`, `TRUSTED_SOURCES.md`); nothing that exists is overwritten;
   - each open work folder whose `gates.md` has a "Creative" section without `DIRECTION_SELECTED` and `JUDGE_DONE` gets both, `pending` when `REFERENCES_STUDIED` is not n/a (visible output), `n/a` otherwise, and one line in its `log.md` saying what and why;
   - the BeQuite block in `CLAUDE.md` is refreshed; `bq-mirror.sh` runs when `.bequite/state/OTHER_AGENTS.md` names other agents;
   - the log gets "Migration v<old> -> v<new>". Exit 1 means it failed: restore the backup (step 8) and report a failed update.
10. **Tell the user once:** `bash .claude/bequite/bin/bq-migrate.sh --notice` prints what is new for this version (`.claude/bequite/WHATS_NEW.md`) and marks it shown in `.bequite/state/UPDATE_NOTICE.md`; say that line. The automatic path does both steps by itself, and a version an older updater installed is migrated on the next run.

## Output

```
BeQuite v<old> -> v<new> from <source>@<tag or commit>
Updated <n>, added <n>, moved aside <n>, kept with a sibling to merge <n>
Migrated: <n> new scaffold files, gates added in <n> open work folders
Backup: .bequite/backups/<time>-v<old>/    Log: .bequite/logs/UPDATE_LOG.md
New in v<new>: <the WHATS_NEW summary and what to do>
Next: /bequite short
```

## Quality gate

A backup exists before any change; no memory file was overwritten (the migration only adds files, gate rows and log lines); every file you edited is still your version, with the new one beside it; the version file matches what is installed; the migration ran once and the notice was shown once; a failed update or migration was rolled back and reported as failed.

## What usually comes next
`/bequite short` to confirm the state is intact · `/bequite help` for new commands · merge any `.new` files.
