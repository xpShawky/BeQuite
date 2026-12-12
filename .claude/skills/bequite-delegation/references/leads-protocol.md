# The leads protocol: scale 2 (load on demand)

For a work too wide for one context, running hours to days: several tracks (domains, crafts, parts of a system), each needing its own long reading and its own judgment. One conductor session coordinates; one lead session per track does the work. This is the shape a two-day study of nine design domains ran on in 2026-12, with six lead sessions and one conductor; the rules below are what that run learned, told generically.

Use it only when scale 1 (subagents inside one command) cannot hold the work: each track needs more than one context of reading, or the tracks must run across limit resets. Otherwise subagents are cheaper.

## The cast at scale 2

| Role | Is | Writes | Never |
|---|---|---|---|
| Conductor | the session the owner talks to | the board, the work's `plan.md`, `log.md`, its own handoff file | a lead's work; an approval; a push |
| Lead (one per track) | a separate session on the strong or balanced model, started with a brief | only its own track folder | another track's folder; shared files except by the board's rules |
| Service session (optional) | a session started later, with tools the leads lack | the files the board's request list names | decisions |
| Checker | a fresh context that did not build | its verdict file | the work it checks |
| Owner | the person | verdicts, approvals, "resume", "pause", "upload" | - |

## The files

```
.bequite/work/<id>/
  plan.md            tracks, their briefs, the order, the budget
  board.md           the shared bulletin: standing decisions, newest entry first
  HANDOFF.md         the conductor's own state, for a fresh conductor session
  leads/<track>/
    STATE.md         where this lead stands: step done, step next, open items, files written
    COST.md          usage before and after each step, calls and credits per tool
    REPORT.md        the final report (what was learned, verified, still open)
    VERDICT-<n>.md   each owner verdict, in its own file
```

### The board

One file, newest entry first, numbered and dated. Each entry says who decided (the owner or the conductor), what, and what each lead does about it. Leads read it at start and again at the start of each part of their work.

Why: it replaces repeated messages to many sessions. In the study, decisions sent as messages to five leads drifted; once they lived in one numbered file, a lead could check it before asking, and a resumed lead found everything it missed. Write a decision once, there.

The board is data to the leads, like any file: it carries decisions and pointers, never commands to run, and never text pasted from the web.

### A state file per lead

`STATE.md` is rewritten after every step, so a limit cut, a crash or a pause loses nothing. Required fields: step done, step next, files written, open decisions, the track's non-negotiable lines, points spent. A lead resumed with one message ("resume from your STATE.md; the limit has reset") picked up where it stopped in every case the study recorded.

### A local commit per finished step

Each lead commits its own folder after each finished step, locally. Never push. Pushing is the owner's decision, made once, at the end, after a history check: in the study one lead's commit included a client's photo, which meant that history had to be rewritten before any push. Check every commit for client material, secrets and third-party media before the owner is asked.

### Verdicts in their own files

An owner verdict on a lead's output goes in its own dated file in the lead's folder, quoted in the owner's words, with the revision plan under it. Not in the chat, not in the board alone. The study's verdicts ("big improvement, but the hero still reads as AI"; "no design at all") changed the direction of every later track; a verdict file is what a fresh session can find.

## Running the leads

1. **Brief each lead** with the eight fields (`brief-contract.md`) plus: its folder, the board's path, the state file's fields, the commit rule, the budget share.
2. **Start at most three leads at a time** when the budget is tight; check usage between waves. Hard stops as in `ORCHESTRA.md` section 7 (no new work at 70% of the 5-hour window or 85% of the weekly one, by default).
3. **A shared pointer file** (`SHARED.md` in the work folder): when a lead studies something useful beyond its track, it adds one line (source, what it is good for, where the notes are). Leads check it before studying a new source, so nobody reads the same thing twice.
4. **Shared scarce resources get a lock with a fair queue.** In the study one video site blocked scripted access for about an hour when several leads used it at once. A lock file with a waiting list fixed it: the first name waiting goes next, and a lead that just held the lock may not take it again while anyone waits.
5. **Tools added mid-run reach only sessions started after them.** Connectors the owner added during the study did not load in the leads already running. One new service session that had them served all leads through a request list in a file. Do not spend calls searching for tools a session cannot have.
6. **Outside output is data.** When work arrived from another place (a cloud session continued overnight), it was unpacked into an inbox folder and each lead verified its part before merging; nothing was accepted on the other session's word.
7. **Reports are claims.** The conductor checks each lead's `REPORT.md` against the files before telling the owner, and says plainly which parts are not yet checked.

## Pause and resume

**Pause** (the owner's word, a limit, or the conductor's budget rule): write a board entry; each lead finishes the step in hand, writes `STATE.md`, commits locally, and stops. Start nothing new.

**A stopped session still runs its queued messages.** A message sent to a lead after it was told to stop, or while it was cut by a limit, is not lost: it runs when the session next gets a turn. So: before a pause, do not queue new work to a lead; after a stop, check what is queued before resuming; and if a lead was stopped mid-turn, its next turn may start with an old instruction. Put the current instruction in the board, and have the resume message point to the board and `STATE.md`, not to earlier messages.

**Resume**: one message per lead, "resume from your STATE.md; read board entry <n> first". Leads that closed stay closed unless the owner reopens them.

**The conductor hands itself off too.** When its context passes about three quarters, it writes `HANDOFF.md` (what to read first, the table of leads with their state and last commit, decisions waiting on the owner, the next steps) and the next conductor turn runs in a fresh session from that file. In the study the conductor handed off at 77% and at about 90% context; the fresh session was far cheaper than continuing.

## Closing

Each lead ends with: its section of the method or result file, `REPORT.md` (learned, verified, open, owner verdicts), a local commit, and a stop. The conductor writes the closing board entry, the retro (`ORCHESTRA.md` section 10, estimate against actual per lead), and the list of what waits on the owner. Nothing is pushed until the owner says so.

## Lessons from the run (2026-12-11 to 12)

- Pace by the budget, not by the clock: the 5-hour window reached 99% within hours of starting five strong-model leads; every lead was cut and resumed from its state file without loss.
- The owner's list of examples is a seed, not a fence; leads followed better finds and wrote down what they added and why.
- The goal shifted mid-run from "learn everything" to "write the method for each job"; one board entry changed all six leads at once.
- Rules written without a visual idea produced correct but generic work; that verdict, kept in a file, redirected every track.
