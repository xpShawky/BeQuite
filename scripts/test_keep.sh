#!/usr/bin/env bash
# Does an update keep what the owner changed? One matrix, run through both installers. Offline; CI runs it.
#   bash scripts/test_keep.sh [bash|powershell]     (default: bash, and powershell where it exists)
set -uo pipefail
REPO="$(cd "$(dirname "$0")/.." && pwd)"
T="$(mktemp -d)"; trap 'rm -rf "${T:?}"' EXIT
pass=0; fail=0
t() { if eval "$2"; then pass=$((pass + 1)); echo "  PASS  $1"; else fail=$((fail + 1)); echo "  FAIL  $1"; fi; }
winpath() { if command -v cygpath >/dev/null 2>&1; then cygpath -w "$1"; else printf '%s' "$1"; fi; }
inst() {  # source project  (output in $T/out)
  if [ "$ENGINE" = bash ]; then (cd "$2" && BEQUITE_WITH_DELEGATE=0 bash "$1/scripts/install-bequite.sh" --from-local "$1" --force --agents codex) > "$T/out" 2>&1
  else (cd "$2" && BEQUITE_WITH_DELEGATE=0 BEQUITE_FORCE=1 BEQUITE_AGENTS=codex BEQUITE_FROM_LOCAL="$(winpath "$1")" BQ_PS1="$(winpath "$1/scripts/install-bequite.ps1")" \
    powershell -NoProfile -ExecutionPolicy Bypass -Command '[Text.Encoding]::UTF8.GetString([IO.File]::ReadAllBytes($env:BQ_PS1)) | iex') > "$T/out" 2>&1; fi
}
copy_src() {
  mkdir -p "$1/.claude"
  for p in templates scripts agents commands.md VERSION; do cp -R "$REPO/$p" "$1/"; done
  for p in commands skills bequite hooks settings.json.example settings.windows.json.example; do cp -R "$REPO/.claude/$p" "$1/.claude/"; done
}
sha() { if command -v sha256sum >/dev/null 2>&1; then sha256sum "$@"; else shasum -a 256 "$@"; fi; }
tree() { (cd "$1" && find . -type f ! -path './.bequite/backups/*' ! -name INSTALL_MANIFEST.txt | LC_ALL=C sort | while IFS= read -r f; do sha "$f"; done); }

matrix() {
  ENGINE="$1"; echo "== $ENGINE installer"
  A="$T/$1/a"; B="$T/$1/b"; P="$T/$1/p"; mkdir -p "$P"; copy_src "$A"; copy_src "$B"
  C=.claude/commands; K=.claude/skills; M=.bequite/state/INSTALL_MANIFEST.txt; G=.agents/skills
  # version B: changed, removed and new files
  echo 9.9.9 > "$B/VERSION"
  for f in bq-fix bq-plan; do echo "UPSTREAM" >> "$B/$C/$f.md"; done
  echo "UPSTREAM" >> "$B/$K/bequite-researcher/SKILL.md"; echo "UPSTREAM" >> "$B/$K/bequite-orchestrator/SKILL.md"
  echo "UPSTREAM" >> "$B/templates/bequite/state/WORKFLOW_GATES.md"; echo "UPSTREAM" >> "$B/templates/bequite/state/ORCHESTRATION_MAP.md"; echo "UPSTREAM" >> "$B/templates/bequite/ACTIVE.md"
  rm "$B/$C/bq-ship.md" "$B/$C/bq-ui.md"; echo "new upstream" > "$B/$C/my-cmd.md"
  mkdir -p "$B/$K/bequite-mine"; printf -- '---\nname: bequite-mine\ndescription: upstream\n---\n' > "$B/$K/bequite-mine/SKILL.md"

  printf '# CLAUDE.md\n\nmine above, quoting `<!-- BEQUITE -->` inline\n' > "$P/CLAUDE.md"
  inst "$A" "$P"; t "fresh install writes the manifest" '[ "$(grep -c "^[0-9a-f]" "$P/$M")" -gt 300 ]'
  t "fresh install keeps nothing aside" '! find "$P" -name "*.new" | grep -q .'
  t "a quoted marker is not taken for the block" 'grep -q "mine above" "$P/CLAUDE.md" && [ "$(grep -c "^<!-- BEQUITE -->" "$P/CLAUDE.md")" = 1 ]'
  tree "$P" > "$T/1"; inst "$A" "$P"; tree "$P" > "$T/2"
  t "installing the same version again changes nothing" 'cmp -s "$T/1" "$T/2" || { diff "$T/1" "$T/2" | head -5; false; }'

  # the owner's changes
  echo "MY EDIT" >> "$P/$C/bq-fix.md"; echo "MY EDIT" >> "$P/$C/bq-design.md"; echo "MY EDIT" >> "$P/$C/bq-ui.md"
  echo "MY EDIT" >> "$P/$K/bequite-researcher/SKILL.md"; echo mine > "$P/$K/bequite-researcher/my-notes.md"; echo mine > "$P/.claude/bequite/docs/my-doc.md"
  mkdir -p "$P/$K/bequite-mine" "$P/$G/mine"; echo "my skill" > "$P/$K/bequite-mine/SKILL.md"; echo "my cmd" > "$P/$C/my-cmd.md"; echo "my now" > "$P/$C/bq-now.md"; echo mine > "$P/$G/mine/SKILL.md"
  echo "MY EDIT" >> "$P/.bequite/state/ORCHESTRATION_MAP.md"; echo "MY EDIT" >> "$P/.bequite/ACTIVE.md"; echo "- my rule" >> "$P/.bequite/OWNER.md"
  echo "MY EDIT" >> "$P/$G/bq-plan/SKILL.md"; echo "mine below" >> "$P/CLAUDE.md"; echo "my agents line" >> "$P/AGENTS.md"
  sed -i.t 's/^### Size first$/### Size first, MY WAY/' "$P/AGENTS.md"; rm -f "$P/AGENTS.md.t"
  echo "my note" >> "$P/.bequite/state/PACKS.md"
  inst "$B" "$P"
  t "edited command kept, new one beside it" 'grep -q "MY EDIT" "$P/$C/bq-fix.md" && ! grep -q UPSTREAM "$P/$C/bq-fix.md" && grep -q UPSTREAM "$P/$C/bq-fix.md.new"'
  t "edited command the pack did not change: kept, no .new" 'grep -q "MY EDIT" "$P/$C/bq-design.md" && [ ! -e "$P/$C/bq-design.md.new" ]'
  t "untouched command updated, no .new" 'grep -q UPSTREAM "$P/$C/bq-plan.md" && [ ! -e "$P/$C/bq-plan.md.new" ]'
  t "edited skill kept, untouched skill updated" 'grep -q "MY EDIT" "$P/$K/bequite-researcher/SKILL.md" && [ -e "$P/$K/bequite-researcher/SKILL.md.new" ] && grep -q UPSTREAM "$P/$K/bequite-orchestrator/SKILL.md"'
  t "own files inside pack folders survive" '[ -e "$P/$K/bequite-researcher/my-notes.md" ] && [ -e "$P/.claude/bequite/docs/my-doc.md" ]'
  t "own skill and command survive a name collision" 'grep -q "my skill" "$P/$K/bequite-mine/SKILL.md" && grep -q "my cmd" "$P/$C/my-cmd.md" && [ -e "$P/$C/my-cmd.md.new" ]'
  t "own command with a retired name is left alone" 'grep -q "my now" "$P/$C/bq-now.md"'
  t "removed upstream, untouched: moved to backups" '[ ! -e "$P/$C/bq-ship.md" ] && ls "$P"/.bequite/backups/*-removed/$C/bq-ship.md >/dev/null 2>&1'
  t "removed upstream, edited: kept" 'grep -q "MY EDIT" "$P/$C/bq-ui.md"'
  t "untouched memory reference file updated" 'grep -q UPSTREAM "$P/.bequite/state/WORKFLOW_GATES.md"'
  t "edited memory files kept, no .new in memory" 'grep -q "MY EDIT" "$P/.bequite/state/ORCHESTRATION_MAP.md" && grep -q "MY EDIT" "$P/.bequite/ACTIVE.md" && grep -q "my rule" "$P/.bequite/OWNER.md" && ! find "$P/.bequite" -name "*.new" | grep -q .'
  t "CLAUDE.md: block refreshed, own text kept" 'grep -q "BeQuite v9.9.9" "$P/CLAUDE.md" && grep -q "mine above" "$P/CLAUDE.md" && grep -q "mine below" "$P/CLAUDE.md"'
  t "AGENTS.md: edited block kept, new one beside it" 'grep -q "MY WAY" "$P/AGENTS.md" && grep -q "my agents line" "$P/AGENTS.md" && grep -q "v9.9.9" "$P/AGENTS.md.bequite-block.new"'
  t "mirror: edited pointer kept, others updated, own skill untouched" 'grep -q "MY EDIT" "$P/$G/bq-plan/SKILL.md" && grep -q UPSTREAM "$P/$G/bequite-orchestrator/SKILL.md" && grep -q mine "$P/$G/mine/SKILL.md" && [ ! -e "$P/$G/bq-ship/SKILL.md" ]'
  t "a note in PACKS.md survives" 'grep -q "my note" "$P/.bequite/state/PACKS.md"'
  t "the report names the kept files" 'grep -q "kept [0-9]* file(s) you changed" "$T/out" && grep -q "bq-fix.md" "$T/out"'
  tree "$P" > "$T/1"; rm "$P/$C/bq-fix.md.new"; inst "$B" "$P"
  t "a .new you deleted does not come back until there is news" '[ ! -e "$P/$C/bq-fix.md.new" ] && grep -q "MY EDIT" "$P/$C/bq-fix.md"'

  echo "MERGING" >> "$P/$C/my-cmd.md.new"; echo "NEWS" >> "$B/$C/my-cmd.md"; echo "MY SCRIPT EDIT" >> "$P/.claude/bequite/bin/bq-mirror.sh"; inst "$B" "$P"
  t "a .new you are working in is not overwritten" 'grep -q MERGING "$P/$C/my-cmd.md.new" && grep -q NEWS "$P/$C/my-cmd.md.new-2"'
  t "an edited pack script: the new one works, yours is beside it" '! grep -q "MY SCRIPT" "$P/.claude/bequite/bin/bq-mirror.sh" && grep -q "MY SCRIPT" "$P/.claude/bequite/bin/bq-mirror.sh.yours"'
  rm "$P/$M"; echo "MORE" >> "$B/$C/bq-fix.md"; printf '# mine\n' > "$P/.bequite/state/PACKS.md"; inst "$A" "$P"
  t "a deleted manifest never means permission to overwrite" 'grep -q "MY EDIT" "$P/$C/bq-fix.md" && grep -q "my skill" "$P/$K/bequite-mine/SKILL.md"'
  t "a PACKS.md without its line gets the line, not a new file" 'grep -q "^# mine" "$P/.bequite/state/PACKS.md" && grep -q "^.*Packs:" "$P/.bequite/state/PACKS.md"'

  # an install that breaks half-way leaves nothing behind
  X="$T/$1/broken"; cp -R "$B" "$X"; echo "no markers here" > "$X/templates/AGENTS.bequite.md"; echo NEWS2 >> "$X/$C/bq-plan.md"; echo n > "$X/$C/zz-new.md"
  P="$T/$1/half"; mkdir -p "$P"; inst "$A" "$P"; tree "$P" > "$T/1"; cp "$P/$M" "$T/m"; inst "$X" "$P"; tree "$P" > "$T/2"
  t "an install that fails half-way puts everything back" 'cmp -s "$T/1" "$T/2" && cmp -s "$T/m" "$P/$M" || { diff "$T/1" "$T/2" | head -5; false; }'
  t "and says so" 'grep -q "files are as they were" "$T/out"'

  # a project of the owner's, never seen by BeQuite
  P="$T/$1/fresh"; mkdir -p "$P/$C"; echo "my now" > "$P/$C/bq-now.md"; echo "my fix" > "$P/$C/bq-fix.md"; inst "$A" "$P"
  t "a first install keeps commands that were already there" 'grep -q "my now" "$P/$C/bq-now.md" && grep -q "my fix" "$P/$C/bq-fix.md" && [ -e "$P/$C/bq-fix.md.new" ]'
  if [ "$ENGINE" = bash ] && ln -s "$T/elsewhere" "$T/l" 2>/dev/null && [ -L "$T/l" ]; then
    P="$T/$1/link"; mkdir -p "$P/$C"; echo "outside" > "$T/elsewhere"; ln -s "$T/elsewhere" "$P/$C/bq-fix.md"; inst "$A" "$P"
    t "a symlinked command is left alone" '[ -L "$P/$C/bq-fix.md" ] && grep -qx outside "$T/elsewhere"'
  fi

  # CRLF is not an edit
  P="$T/$1/crlf"; mkdir -p "$P"; inst "$A" "$P"
  find "$P/.claude" "$P/CLAUDE.md" "$P/commands.md" -type f -print0 | while IFS= read -r -d '' f; do awk '{ printf "%s\r\n", $0 }' "$f" > "$T/c" && cat "$T/c" > "$f"; done
  inst "$B" "$P"; t "a CRLF checkout is not taken for edits" '! find "$P" -name "*.new" | grep -q . && grep -q UPSTREAM "$P/$C/bq-fix.md"'

  # v4: no hash record at all
  P="$T/$1/v4"; mkdir -p "$P/$C" "$P/.bequite/state"; echo "old v4 text" > "$P/$C/bq-fix.md"; echo x > "$P/$C/bq-p0.md"; echo "my own" > "$P/$C/own.md"
  printf '**Version:** v4.0.0\n' > "$P/.bequite/state/BEQUITE_VERSION.md"
  inst "$A" "$P"
  t "v4 install: updated, the old copies are in backups, own files stay" 'grep -q "Size first" "$P/$C/bq-fix.md" && grep -rq "old v4 text" "$P/.bequite/backups" && [ ! -e "$P/$C/bq-p0.md" ] && grep -q "my own" "$P/$C/own.md" && ! find "$P" -name "*.new" | grep -q .'

  # a real 5.5.1 install, made before the manifest existed
  if git -C "$REPO" rev-parse -q --verify v5.5.1 >/dev/null 2>&1; then
    O="$T/$1/v551"; P="$T/$1/up551"; mkdir -p "$O" "$P"; git -C "$REPO" -c core.autocrlf=false archive v5.5.1 | tar -x -C "$O"
    inst "$O" "$P"; [ -e "$P/$M" ] && echo "  (unexpected manifest)"; echo "MY EDIT" >> "$P/$C/bq-fix.md"; echo "MY EDIT" >> "$P/$G/bq-auto/SKILL.md"
    inst "$A" "$P"
    t "5.5.1 upgrade: only the two edited files are kept aside" '[ "$(find "$P" -name "*.new" | wc -l)" -eq 2 ] && grep -q "MY EDIT" "$P/$C/bq-fix.md" && grep -q "MY EDIT" "$P/$G/bq-auto/SKILL.md" && grep -q "Size first" "$P/CLAUDE.md" "$P/$C/bq-plan.md"'
    t "5.5.1 upgrade: retired commands are gone, in both folders" '[ ! -e "$P/$C/bq-verify.md" ] && [ ! -e "$P/$G/bq-verify" ]'
    find "$P" -name "*.new" | head -5
  else echo "  SKIP  5.5.1 upgrade (tag not in this clone)"; fi
}

case "${1:-}" in
  bash|powershell) matrix "$1" ;;
  *) matrix bash; if command -v powershell >/dev/null 2>&1; then matrix powershell; fi ;;
esac
echo "$pass passed, $fail failed"
[ "$fail" -eq 0 ]
