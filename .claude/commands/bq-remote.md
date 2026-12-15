---
description: 'Remote targets (C27). Work on a remote server from the local session, read-only first. Modes - targets (list, add or remove a server from your ssh aliases in .bequite/state/REMOTES.md; never keys, passwords or addresses), status, logs, diff (local against what is deployed), apply (only after local verification; shows the exact commands and the diff, waits for a yes per action on production, runs, checks health, tails the log, writes the record). The local folder stays the working copy.'
---

# /bq-remote: one session, local and server (C27)

<!-- bq:contract -->
> **Size first** (the BeQuite block in `CLAUDE.md` or `AGENTS.md`; the paths are in `.claude/bequite/docs/architecture/PIPELINE.md`). What the owner says in the conversation outranks this file.
> 1. **Quick** (the change is small and clear and easy to undo: an edit, a flag, a small fix whose cause is known): do it, run the one check that proves it, say what changed. Skip every step below that does not serve that.
> 2. **Standard**: load only the skills this task needs, say a plan of a few lines, build all of it, verify, add one line to `.bequite/logs/AGENT_LOG.md`. Once per session, if `.claude/bequite/bin/bq-update.sh` exists, run it with bash and say its one line.
> 3. **Deep** (he asks for it, or new ground, or auth, data, money, production): the work folder (`.bequite/ACTIVE.md`, `.bequite/work/<id>/`), research, his approval of the plan, the gates in `work/<id>/gates.md`, evidence in `work/<id>/evidence.md`, an independent check, `.bequite/state/MISTAKE_MEMORY.md` on a lesson.
> A claim that something works carries the command and its result, or says what was not checked. Stop for a yes only at the hard human gates. A plugin install keeps the files this command cites under `${CLAUDE_PLUGIN_ROOT}`.
<!-- /bq:contract -->

Skill: `bequite-devops-cloud` (read `references/remote-targets.md` and `references/prod-safety.md`). The local folder stays the working copy, so every edit is visible here. The server receives changes only through `apply`. Reading from a server needs no yes; anything that changes a server needs an explicit yes that showed the exact commands and the diff, per action on production. Every command run on a server is logged.

## Syntax

```
/bq-remote targets                         list the targets in .bequite/state/REMOTES.md
/bq-remote targets add <ssh-alias>         add a target from an alias in ~/.ssh/config (asks the fields below)
/bq-remote targets remove <ssh-alias>      remove a target (the record of past runs stays)
/bq-remote status [<alias>]                health check, service state, disk, memory, the deployed version
/bq-remote logs [<alias>] [lines=200] [since=1h]   tail the app's log
/bq-remote diff [<alias>]                  local working copy against what is deployed
/bq-remote apply [<alias>]                 deploy the verified local state (the steps below)
```

## The target file: `.bequite/state/REMOTES.md`

One row per target: ssh alias, role (`staging` or `production`), app path on the server, deploy method (`git push` to a bare repository with a hook, `git pull` over ssh, or the platform's own command), health check (a URL or a command), permission level (`read` or `apply`). **Never keys, passwords, addresses or tokens:** the alias in `~/.ssh/config` holds the connection. A target with level `read` refuses `apply`.

## Steps (every mode)

1. **Skills first.** Announce `Skill Selection:`: `bequite-devops-cloud`, with `bequite-security-reviewer` when the change touches auth, secrets or the network, and `bequite-release-gate` before an `apply` to production.
2. **Resolve the target.** Read `REMOTES.md`. Unknown alias: refuse and suggest `targets add`. No alias given and more than one target: ask which one.
3. **Log every command** run on a server in the work's `log.md` and `.bequite/logs/AGENT_LOG.md`: time, alias, the exact command, exit code, and the first lines of output. Secret values never go in a log.

## targets add

Read the alias list from `~/.ssh/config` (names only). Ask the role, app path, deploy method, health check and permission level, then check the alias with one read-only command (`ssh <alias> true`). Write the row. Adding a target is a standing configuration: show the row and wait for a yes.

## status, logs, diff (read only, no yes needed)

- `status`: the health check, `systemctl status <service>` or the platform's status, `df -h`, `free -m`, the deployed commit.
- `logs`: `journalctl -u <service> --since <since> -n <lines>` or the app's log file, read with `tail`.
- `diff`: the deployed commit against the local `HEAD` (`git log --oneline` and `git diff --stat`), plus files changed by hand on the server (`git status` there). A hand edit on the server is reported as drift, never overwritten silently.

## apply (changes a server)

1. **Local verification first.** `VERIFY_PASSED` in the active work, or `/bq-verify` runs now. A failure stops here.
2. **Show the plan:** the exact commands in order, the diff against what is deployed, the rollback (previous commit or build id, or roll forward), and any migration (a migration on a shared or production database is its own hard gate).
3. **Wait for an explicit yes.** On production: one yes per action, never one yes for a batch. On staging: one yes for the shown list.
4. **Run** the commands, one at a time, stopping on the first non-zero exit.
5. **Check health** with the target's health check, then **tail the log** for errors since the deploy.
6. **Write the record** in `work/<id>/evidence.md`: commands, exit codes, health result, log excerpt, the new deployed commit. A failed health check stops and offers the rollback, which needs its own yes.

## Hard stops (even in auto mode)

- Every change on a server, per the rule above. DNS, TLS, firewall, Nginx or proxy config, users and keys, and package upgrades on production are always their own yes.
- Never `rm -rf`, never edit files on the server by hand, never open a two-way sync or mount the server folder unless the user asks for it by name, and then only after saying why it is not the default (it means editing production directly).
- Never print, copy or move a secret; refer to it by name.

## Write back

`work/<id>/log.md` (every server command) · `evidence.md` (each `apply`) · `.bequite/state/REMOTES.md` (targets) · `.bequite/state/LAST_RUN.md` · `.bequite/logs/AGENT_LOG.md` · `.bequite/state/MISTAKE_MEMORY.md` when a deploy taught a lesson.

## Next Command Recommendations

Before `apply`: `/bq-verify`, then `/bq-remote diff`. After `apply`: `/bq-remote logs` a while later, then `/bq-release` if a release is due. For CI or deploy design: `/bq-plan` with `bequite-devops-cloud`.
