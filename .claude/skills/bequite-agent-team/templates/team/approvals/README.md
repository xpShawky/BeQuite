# Approvals

Every publish, every spend over a cap and every "the editor rejected it twice" decision waits here as
`A-xxxx.md` with `status: pending`. Only the owner changes the status:

- `python <skill>/scripts/heartbeat.py decide --team <team> --approval A-0001 --yes` (or `--no --note "why"`)
- `/bq-agent team approve A-0001` / `/bq-agent team decline A-0001 "why"`
- the Approve / Decline buttons from the Telegram bridge (`/bq-agent operator`)

An approved publish only copies the package to `outbox/`. The publish step asks again for each post.
