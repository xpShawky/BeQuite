# Remote targets

Servers this project can reach from the local session through `/bq-ship remote`. One row per target. The local folder stays the working copy.

**Never write keys, passwords, IP addresses, host names or tokens here.** The ssh alias in `~/.ssh/config` holds the connection; the user's ssh agent holds the key.

Rule: reading (status, logs, diff) runs without a yes. Anything that changes a server runs only after an explicit yes that showed the exact commands and the diff, one yes per action on production. Every command run on a server is logged in the work log. Procedure: `bequite-devops-cloud`, `references/remote-targets.md`.

| Alias | Role | App path | Deploy method | Health check | Permission | Added |
|---|---|---|---|---|---|---|
| | staging / production | | git push to a bare repo with a hook / git pull over ssh / the platform's command | URL or command | read / apply | date |

## Notes

- A target with permission `read` refuses `/bq-ship remote apply`.
- Removing a target keeps the record of past runs in the work logs.
