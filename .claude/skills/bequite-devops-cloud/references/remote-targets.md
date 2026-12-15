# Remote targets: working on a server from the local session (2026-12-12)

Used by `/bq-ship remote`. The aim: one session that edits locally and deploys to a server with the same discipline as a local change. A search on 2026-12-12 found no mature tool that does "verify locally, then apply on the server with a diff preview" as a skill, so this is BeQuite's own procedure, built from `ssh`, `scp` and `git`.

## The three layers

1. **Default, works in any agent.** The local folder stays the working copy, so every edit is visible to the user. The server receives changes through a deploy step run from the same session: verify locally, show the diff against what is deployed, wait for a yes, then `git push` to a bare repository on the server with a post-receive hook (or `git pull` over `ssh`), then check health and tail the log, then write the record. Reading from the server (status, logs, disk, diff) needs no yes. Anything that changes the server needs a yes that showed the exact commands.
2. **In a desktop app that can open a linked session on the server.** A second session on the server is the worker, opened side by side and driven from the local session, the way lead sessions are driven (`bequite-delegation`, leads protocol). It needs the SSH connection saved in the app by the user.
3. **Only on request.** Mounting the server folder as a drive, or a two-way sync. Not the default: idle connections drop, sync conflicts happen, and it means editing production directly.

## The target file

`.bequite/state/REMOTES.md` (template: `templates/bequite/state/REMOTES.md`). Fields: ssh alias, role (`staging` or `production`), app path, deploy method, health check, permission level (`read` or `apply`). Never keys, passwords, addresses or tokens: the alias in `~/.ssh/config` carries the connection, and the user's ssh agent holds the key.

## The rule for running commands

| Kind | Examples | Needs |
|---|---|---|
| Read | `systemctl status`, `journalctl ... -n 200`, `tail`, `df -h`, `free -m`, `ss -tlnp`, `git log`, `git status`, a health URL | nothing; logged |
| Change on staging | deploy, restart the app's own service, run a reviewed migration on a staging database | one yes for the shown list of exact commands and the diff |
| Change on production | deploy, restart, a migration, anything that writes | one yes per action, after the exact command and the diff were shown |
| Always its own yes | DNS, TLS, firewall, Nginx or proxy config, users and keys, package upgrades, anything under `/etc/` | a separate yes even inside an approved deploy |
| Never | `rm -rf` on the server, hand edits on the server, printing a secret | refused |

Every command run on a server goes to the work log with time, alias, the exact command, exit code and the first output lines.

## Deploy by `git push` (the default method)

One-time setup on the server, shown to the user and run only after their yes: a bare repository (`git init --bare <path>.git`) and a `post-receive` hook that checks the pushed commit out into the app path and restarts the app's service. Locally: `git remote add <alias> <alias>:<path>.git`. Each deploy is then `git push <alias> <branch>`, and the deployed commit is readable with `git --git-dir=<path>.git rev-parse <branch>` over ssh. `rsync` is not assumed to exist; check before using it.

## Drift

Before every `apply`, compare the deployed commit with the local one and run `git status` in the app path on the server. A file changed by hand on the server is drift: report it, and ask whether to bring it into the local copy first. Never overwrite it silently.

## After the deploy

Health check, then the log since the deploy for errors, compared with the hour before. A failed check stops the run and offers the rollback (the previous commit, or roll forward), which needs its own yes. The record goes to the work's `evidence.md`.
