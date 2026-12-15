#!/usr/bin/env bash
# BeQuite hook - SessionStart - inject what the agent must know before the first prompt.
# Plain stdout on exit 0 becomes context (Claude Code caps it at 10,000 characters; we stay under 9,000).
# Prints nothing outside a BeQuite project (no .bequite/ folder). Never blocks, never fails the session.
# Plugin installs run it from ${CLAUDE_PLUGIN_ROOT}; script installs enable it through /bq-pack hooks.
set -u
INPUT=""; [ -t 0 ] || INPUT="$(cat 2>/dev/null || true)"   # run by hand in a terminal: no input
PROJECT="${CLAUDE_PROJECT_DIR:-$(pwd)}"
cd "$PROJECT" 2>/dev/null || exit 0
if [ ! -d .bequite ]; then
  # a plugin install in a project with no memory yet: one line, so /bequite:bequite init knows where the scaffold is
  [ -n "${CLAUDE_PLUGIN_ROOT:-}" ] && echo "BeQuite plugin: this project has no .bequite/ memory yet. /bequite:bequite init creates it from $CLAUDE_PLUGIN_ROOT/templates/bequite (nothing is written until you run it)."
  exit 0
fi

HOME_DIR="${CLAUDE_PLUGIN_ROOT:-$PROJECT}"
first() { [ -f "$1" ] && head -n "$2" "$1" | tr -d '\r' | grep -v '^[[:space:]]*$'; }
field() { [ -f "$1" ] && sed -n "s/^\*\*$2:\*\* *//p" "$1" | head -n 1 | tr -d '\r'; }

{
  echo "## BeQuite session context"
  echo
  if [ -n "${CLAUDE_PLUGIN_ROOT:-}" ]; then
    echo "BeQuite runs as a plugin: its docs, templates and scripts live under $CLAUDE_PLUGIN_ROOT. When a command cites \`.claude/bequite/...\`, \`templates/...\` or a skill's \`scripts/...\`, read it there. Updates come through /plugin."
  else
    if [ -f .claude/bequite/bin/bq-update.sh ]; then
      echo "Update check: $(bash .claude/bequite/bin/bq-update.sh 2>/dev/null | head -n 1)"
    fi
    # after an update: the WHATS_NEW.md note, once per version (the update line above usually carries it already)
    if [ -f .claude/bequite/bin/bq-migrate.sh ]; then
      note="$(bash .claude/bequite/bin/bq-migrate.sh --notice 2>/dev/null | head -n 1)"
      [ -n "$note" ] && echo "$note Work continues on the new concept: follow the new gates and commands from here."
    fi
  fi
  echo "Size every request first (the BeQuite block in CLAUDE.md): quick work is the change and one check; standard work is a short plan, the whole build and a check; deep work, on the owner's word or on risky ground, is the pipeline in \`.claude/bequite/docs/architecture/PIPELINE.md\`. The owner's words in the conversation outrank the pack."
  for f in .bequite/OWNER.md "${HOME:+$HOME/.bequite/OWNER.md}"; do
    [ -n "$f" ] || continue
    if [ -f "$f" ] && grep -q '^- ' "$f"; then echo; echo "### The owner's rules ($f)"; grep '^- ' "$f" | head -n 30 | cut -c1-300 | head -c 1500; fi
  done
  for f in .bequite/gold/INDEX.md "${HOME:+$HOME/.bequite/gold/INDEX.md}"; do
    [ -n "$f" ] || continue
    if [ -f "$f" ] && grep -q '^- ' "$f"; then echo; echo "### Approved pieces to open before creative work ($f)"; grep '^- ' "$f" | head -n 30 | cut -c1-200 | head -c 1200; fi
  done
  nxt="$(field .bequite/ACTIVE.md "Next step")"; [ -n "$nxt" ] && [ "$nxt" != "none" ] && { echo; echo "Next step (from ACTIVE.md): $(printf '%s' "$nxt" | cut -c1-300)"; }
  echo
  id="$(field .bequite/ACTIVE.md Id)"
  if [ -n "$id" ] && [ "$id" != "none" ]; then
    folder="$(field .bequite/ACTIVE.md Folder)"
    echo "### Active work: $id $(field .bequite/ACTIVE.md Title) (phase: $(field .bequite/ACTIVE.md Phase))"
    gates="${folder%/}/gates.md"
    [ -f "$gates" ] || gates=".bequite/work/$id/gates.md"
    if [ -f "$gates" ]; then
      open="$(grep -i 'pending\|open\|not set' "$gates" 2>/dev/null | head -n 8)"
      [ -n "$open" ] && { echo "Open gates:"; echo "$open"; }
    fi
  else
    echo "### Active work: none (new work starts with /bequite work new)"
  fi
  echo
  if [ -f .bequite/state/LAST_RUN.md ]; then echo "### Last run"; first .bequite/state/LAST_RUN.md 6; echo; fi
  if [ -f .bequite/state/MISTAKE_MEMORY.md ]; then
    echo "### Five most recent lessons (MISTAKE_MEMORY.md)"
    grep '^- ' .bequite/state/MISTAKE_MEMORY.md | tail -n 5 | cut -c1-400
    echo
  fi
  if [ -f .bequite/state/TASTE_RULES.md ]; then
    echo "### Taste rules (the owner's approved corrections)"
    grep '^- ' .bequite/state/TASTE_RULES.md | tail -n 12 | cut -c1-300
    echo
  fi
  n="$(grep -c '| new |' .bequite/state/TASTE_INBOX.md 2>/dev/null)"
  case "$n" in ''|*[!0-9]*) n=0 ;; esac
  [ "$n" -gt 0 ] && { echo "Taste inbox: $n new correction(s); /bq-pack taste review turns them into rules."; echo; }
  if [ -f .bequite/state/CAPABILITIES.md ] && ! grep -q 'Last updated:\*\* never' .bequite/state/CAPABILITIES.md; then
    echo "### Capabilities (CAPABILITIES.md)"
    grep '^| ' .bequite/state/CAPABILITIES.md | grep -v '^| *|\|---\|^| Program\|^| Browser\|^| Server\|^| Tool' | cut -d'|' -f2 | tr -s ' ' | paste -sd ',' - | cut -c1-600
  else
    echo "Capabilities: not recorded yet (/bequite doctor writes .bequite/state/CAPABILITIES.md)."
  fi
} 2>/dev/null | head -c 9000
exit 0
