# The status page (optional, not built yet in this pack)

A small local web page that shows what the team is doing while a run is going: who is working, on which ticket, what each agent said in one line, where the work moved, what waits for the owner, and how much of the limit is spent. It is a design for whoever builds it; nothing here ships as code yet. The pack's rule is no hosted or heavy dashboard (ADR-004); whether this small page ships is the owner's decision (it is proposed as decision 7 of the taste-academy work). Default if built: optional, off unless started.

The owner's team ran one for three weeks. It changed how the runs felt: the owner could watch a run instead of waiting for a report, and silent hours became visible at once.

## What it is

Three small files on the standard runtime (Python's standard library, no package to install), inside the team folder:

| File | Job | Writes |
|---|---|---|
| event writer | a command-line tool the conductor calls around every step | appends one JSON line to the team's daily log |
| server | serves the page and one JSON state on `127.0.0.1` only | nothing, except two optional actions below |
| page | one HTML file with its own script; polls the state every few seconds and draws it | nothing |

Local only: bound to the loopback address, never to all interfaces, no tunnel, no account, no database. Off unless the owner starts it in a terminal; stopping the terminal stops it.

## The event writer

The same daily log the ledger already writes (`log/YYYY-MM-DD.jsonl`), one object per line, with these event kinds:

| Event | Fields | When the conductor writes it |
|---|---|---|
| run start, run end | note | the first and last step of a run |
| usage | weekly, 5-hour, team spent this week, today's allowance, spent today | after every budget check |
| job start | role, model role, ticket, note ("what it is doing") | before starting an agent |
| job end | role, ok or fail, tokens, ticket, note ("what it produced") | after recording it |
| say | role, one line | the agent's plan or finding, taken from its output, never invented |
| handoff | from, to, ticket, note | when work moves on |

The writer refuses a role name that is not a role file in the team (plus the conductor and the owner), and cuts notes to a few hundred characters. The ledger's own events (ticket created, state changed, approval filed) already sit in the same log.

## What the server returns

One read-only state, built fresh on each request from the team folder:

- **Roles**, grouped by tier (core, on call, study), each with: status (idle, working, done today, failed today, paused at its cap), the ticket in hand and since when, the last thing done, the last line said, jobs and tokens today, its budget use, its learning stage (teach if no recipe, recipe, promoted) and whether a proposed recipe waits for the owner.
- **Tickets** with state, rounds and last update; **approvals** with kind and status, and the count pending.
- **Inbox** and reply files waiting.
- **Flows**: the last few dozen hand-offs, from explicit handoff events and from ledger state changes (brief to writer, draft to editor, rejected back, passed to producer, waiting for the owner).
- **Feed**: the last sixty events, newest first.
- **Usage**: the last usage line, beside the governor's marks (team share, hard stops).
- The conductor shows as working while a run is open or any role is working; a pending job from the ledger marks its role as working.

The server never writes to the team folder on a read, never decides an approval and never posts.

## The page

- A row of cards per tier; each card shows the role, its model role, its status colour, the ticket, the last line said and the time since.
- Arrows or a strip for recent hand-offs; a feed column; a usage bar with the hard-stop marks drawn on it; a short list of approvals waiting, each with its file name so the owner opens it in the editor.
- Polls every two to three seconds; shows "last update" and turns grey when the server stops answering.
- No external fonts, scripts or images: everything inline, so it works offline and leaks nothing.

## Two optional actions (each guarded)

The owner's version added two buttons. Both are optional; a read-only build is complete without them.

1. **Ask a role.** The owner types a question to one role; the server runs one headless read-only job for that role (its role file as the prompt, read, search and list tools only; shell, write, edit and web disallowed) and shows the answer. A role asked for work answers what it would do and suggests sending it as a task. One question per role at a time.
2. **Send a task.** The owner's text becomes one inbox file for triage, named with the time and the role, and a handoff event.

Guards on both: a random key made when the server starts and written into the page, required on every write request; the request's origin must be the loopback address; a size cap on the body; role names checked against the role files. Nothing an action writes can approve, spend, post or schedule.

## Rules for whoever builds it

- Standard library only; no new dependency without the 10 decision questions in `CLAUDE.md`.
- Loopback only; never started by an agent; never started by a schedule.
- Read the team folder, never the user's secrets; the deny rules still apply to the headless runs it starts.
- Every line the page shows comes from a file or an event; the page invents nothing.
- Add a mode to `/bq-agent team` that prints the command to start it and says how to stop it, rather than starting it itself.

## What it is not

Not a control panel: it cannot approve, decline, raise a budget, change a role or start a heartbeat. Not hosted, not shared, not a replacement for `board.md`, which stays the record.
