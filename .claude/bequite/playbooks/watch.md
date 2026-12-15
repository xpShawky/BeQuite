# /bq-knowledge watch: give the agent eyes on a video

Skill: `bequite-video-intel` (procedure, routes, costs). Scripts: `.claude/skills/bequite-video-intel/scripts/watch.py`.

## Syntax

```
/bq-knowledge watch <url> [question]            breakdown (template T1) unless a question narrows it
/bq-knowledge watch steps <url> "<effect>"      a tutorial's exact steps and values (T2)
/bq-knowledge watch claims <url1> <url2> ... "<topic>"   what several videos claim, agree on, contradict (T4)
/bq-knowledge watch measure <url>               cut list, shot lengths, loudness, sound at cuts (L3 --study)
/bq-knowledge watch test                        run the watch-or-transcript test for route G on this machine
```

## Preconditions

`BEQUITE_INITIALIZED`. yt-dlp and ffmpeg on PATH (`/bequite doctor` checks). Route G only if `.bequite/state/CAPABILITIES.md` says the user allowed it and the route passed `/bq-knowledge watch test`; otherwise ask once, or use the ladder.

## Steps

1. **Question → level.** Write the question in one line and pick the cheapest level that answers it (skill table). Show the choice and the expected bytes in one line before fetching anything over 5 MB.
2. **L0 receipt** for every URL: `watch.py meta URL work/<id>/research/video/<slug>/`.
3. **Route G** when allowed (public YouTube): template from `references/route-g.md`, grounding off, one video per message except `claims`. Save the answer verbatim to `research/video/<slug>.md`.
4. **Check** each value, quote or visual you will use: captions or Whisper at the cited time for speech, an L2b frame for anything on screen. Record match / wrong / UNVERIFIED.
5. **Ladder** for anything route G cannot give (`measure`, private files, TikTok, a 429 on captions).
6. **Breakdown** with `references/breakdown-template.md`, the ledger table pasted in.
7. **Clean up**: media stay in the work folder, never in git; delete them when the work closes.

## Output

`work/<id>/research/video/<slug>.md` (breakdown) and `<slug>/ledger.jsonl`. In chat: the answer in a few lines, the checks that failed, the cost.

## Never

Re-post or re-upload anyone's video. Sign in, accept terms, create an API key or change account settings in the user's browser without a yes. Use a transcript to claim what a video shows.

## What usually comes next
- `/bq-content dna <niche>` to measure the format of the top videos.
- `/bq-content study` to turn a breakdown into a format sheet for production.
