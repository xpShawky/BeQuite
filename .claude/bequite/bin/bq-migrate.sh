#!/usr/bin/env bash
# BeQuite migration and the "what is new" notice. Run from the project root (bq-update.sh and the
# session-start hook call it; safe to run any number of times).
#   bash .claude/bequite/bin/bq-migrate.sh [--source DIR] [--backup DIR] [--before FILE]
#        carry the project's memory to the installed version, once per version
#   bash .claude/bequite/bin/bq-migrate.sh --notice
#        print the WHATS_NEW.md note for the installed version, once per version (one line)
#
# The migration, for the version in .bequite/state/BEQUITE_VERSION.md (from = its "Previous version"):
#   1. scaffold files new in the templates and missing here are added (with --source); nothing that
#      exists is overwritten;
#   (since v5.8 the new gates are added as n/a: an update never blocks work that was already open)
#   2. every open work folder whose gates.md has a "Creative" section without DIRECTION_SELECTED and
#      JUDGE_DONE gets them: pending when REFERENCES_STUDIED is anything but n/a (the output is
#      visible), n/a otherwise; one line in that work's log.md says what and why;
#   3. the BeQuite block in CLAUDE.md is refreshed (with --source; only between both markers);
#   4. .claude/bequite/bin/bq-mirror.sh runs when .bequite/state/OTHER_AGENTS.md names other agents;
#   5. the record: a section on stdout for .bequite/logs/UPDATE_LOG.md, and "Migrated" in
#      .bequite/state/UPDATE_NOTICE.md.
# Every existing file is copied into the backup folder before it changes (--backup, or a new
# .bequite/backups/<time>-migrate-<version>/). On any failure those copies are put back, files this
# run added are moved into the backup folder (never deleted), the marker is not written, and it exits 1.
# A fresh install (Previous version: none) is marked as migrated and noticed, silently.
# Standard tools only (bash, awk, sed, cp, find).

main() {
  mode="migrate"; src=""; backup=""; before=""
  while [ $# -gt 0 ]; do
    case "$1" in
      --notice) mode="notice"; shift ;;
      --source) src="${2:-}"; shift 2 ;;
      --backup) backup="${2:-}"; shift 2 ;;
      --before) before="${2:-}"; shift 2 ;;
      *) shift ;;
    esac
  done
  here="$(cd "$(dirname "$0")" && pwd)"
  root="$(cd "$here/../../.." && pwd)"
  cd "$root" || return 0
  [ -d .bequite/state ] || return 0
  if [ -d templates/bequite ] && [ -f scripts/install-bequite.sh ]; then return 0; fi   # the BeQuite source repo

  ver_md=".bequite/state/BEQUITE_VERSION.md"; mark=".bequite/state/UPDATE_NOTICE.md"
  to="$(word "$(field "$ver_md" "Version")")"; to="v${to#v}"
  from="$(word "$(field "$ver_md" "Previous version")")"
  case "$to" in v[0-9]*) ;; *) return 0 ;; esac
  case "$from" in ""|none|"(none)") set_mark "Migrated" "$to"; set_mark "Notice shown" "$to"; return 0 ;; esac
  from="v${from#v}"

  if [ "$mode" = "notice" ]; then notice; return 0; fi
  [ "$(field "$mark" "Migrated")" = "$to" ] && return 0
  migrate
}

field() { [ -f "$1" ] && sed -n "s/^\*\*$2:\*\* *//p" "$1" | head -n 1 | tr -d '\r' | sed 's/[[:space:]]*$//'; }
word() { printf '%s' "$1" | awk '{print $1}'; }
clean() { printf '%s' "$1" | tr -d '\r' | tr -cd '\11\12\40-\176'; }

set_mark() {  # field value
  if [ ! -f "$mark" ]; then
    printf '%s\n' "# BeQuite update notice" "" \
      "Written by \`.claude/bequite/bin/bq-migrate.sh\`: the last version whose migration ran and the last version whose \"what is new\" note was shown, so each happens once. Deleting this file shows the note once more; the migration changes nothing twice." "" \
      "**Migrated:** " "**Notice shown:** " > "$mark" || return 1
  fi
  BQ_F="$1" BQ_V="$2" awk 'BEGIN{p="**" ENVIRON["BQ_F"] ":**"} index($0, p)==1 {print p " " ENVIRON["BQ_V"]; next} {print}' "$mark" > "$mark.t" && mv "$mark.t" "$mark"
}

# --- the notice: one line, once per version -----------------------------------------------------
section_of() {  # heading -> the lines of that WHATS_NEW.md section
  BQ_H="$1" awk '/^## /{h=$0; sub(/^## +/, "", h); sub(/[ \t\r]+$/, "", h); s=(h==ENVIRON["BQ_H"]); next} s{print}' "$wn"
}
notice() {
  [ "$(field "$mark" "Notice shown")" = "$to" ] && return 0
  [ "$(field "$mark" "Migrated")" = "$to" ] || return 0   # the note follows a finished migration
  wn=".claude/bequite/WHATS_NEW.md"; sec=""
  if [ -f "$wn" ]; then
    for h in "$to" "${to#v}" "Unreleased"; do sec="$(section_of "$h")"; [ -n "$sec" ] && break; done
  fi
  summary="$(printf '%s\n' "$sec" | tr -d '\r' | awk '/^Summary:/{s=1; sub(/^Summary: */, "")} s && /^[ \t]*$/{exit} s{printf "%s%s", sep, $0; sep=" "}')"
  todo="$(printf '%s\n' "$sec" | tr -d '\r' | awk '/^What to do:/{w=1; next} w && /^- /{sub(/^- /, ""); printf "%s%s", sep, $0; sep=" "} w && /^## /{exit}')"
  if [ -n "$summary" ]; then
    echo "$(clean "New in BeQuite $to (was $from): $summary What to do: $todo (Shown once; the note is .claude/bequite/WHATS_NEW.md.)")"
  else
    echo "$(clean "BeQuite $to is installed (was $from). See CHANGELOG.md for what changed.")"
  fi
  set_mark "Notice shown" "$to"
}

# --- the migration ---------------------------------------------------------------------------------
save() {  # copy an existing file into the backup once, before it changes
  [ -f "$1" ] || return 0
  [ -e "$backup/$1" ] || { mkdir -p "$(dirname "$backup/$1")" && cp "$1" "$backup/$1"; } || return 1
  saved="$saved$1
"
}
undo() {
  printf '%s' "$saved" | while IFS= read -r f; do [ -n "$f" ] && [ -f "$backup/$f" ] && cp "$backup/$f" "$f"; done
  printf '%s' "$added" | while IFS= read -r f; do
    [ -n "$f" ] && [ -f "$f" ] && mkdir -p "$(dirname "$backup/added/$f")" && mv "$f" "$backup/added/$f"
  done
  echo "- FAILED at: $1. The files it changed were put back from $backup; files it added were moved to $backup/added/. Not marked as migrated, so the next run tries again."
  return 1
}

migrate() {
  now="$(date -u +%Y-%m-%dT%H:%M:%SZ)"; saved=""; added=""
  [ -n "$backup" ] || backup=".bequite/backups/$(date +%Y%m%d-%H%M%S)-$$-migrate-$to"
  mkdir -p "$backup" || { echo "BeQuite migration skipped: could not create $backup."; return 1; }
  echo
  echo "### Migration $from -> $to ($now)"
  echo
  echo "Backup of every file it changes: $backup"

  # 1. scaffold files that are new in the templates and missing here (never overwrites)
  new_files=""
  if [ -n "$src" ] && [ -d "$src/templates/bequite" ]; then
    while IFS= read -r t; do
      [ -n "$t" ] || continue
      rel="${t#"$src/templates/bequite/"}"; dst=".bequite/$rel"
      if [ ! -e "$dst" ]; then
        mkdir -p "$(dirname "$dst")" && sed "s/{{VERSION}}/$to/g" "$t" > "$dst" || { undo "adding $dst"; return 1; }
        added="$added$dst
"
        new_files="$new_files $dst"
      elif [ -n "$before" ] && [ -f "$before" ] && ! grep -qxF "$dst" "$before"; then
        new_files="$new_files $dst"   # added a moment ago by the installer of this update
      fi
    done <<EOF
$(find "$src/templates/bequite" -type f 2>/dev/null)
EOF
  fi
  if [ -n "$new_files" ]; then echo "- New scaffold files:$new_files"
  elif [ -n "$src" ]; then echo "- New scaffold files: none missing"
  else echo "- New scaffold files: added by the installer of this version (see the update entry above)"; fi

  # 2. the two creative gates in open work folders
  rows_dir='| `DIRECTION_SELECTED` | %s | directions.md: the truly different directions (idea, style, mindset, references, route); the owner picked |'
  rows_judge='| `JUDGE_DONE` | %s | verdict.md: checks, line-up and ranking beside the references, proposed level, by a judge that did not build the piece |'
  works=0
  for d in .bequite/work/*/; do
    [ -d "$d" ] || continue
    id="$(basename "$d")"; [ "$id" = "_template" ] && continue
    st="$(word "$(field "$d/README.md" "Status")")"
    case "$st" in done|archived) continue ;; esac
    g="${d}gates.md"; [ -f "$g" ] || continue
    grep -q '^## Creative' "$g" || continue
    creative="$(awk '/^## /{s=($0 ~ /^## Creative/); next} s{print}' "$g")"
    need_dir=1; need_judge=1
    printf '%s' "$creative" | grep -q 'DIRECTION_SELECTED' && need_dir=0
    printf '%s' "$creative" | grep -q 'JUDGE_DONE' && need_judge=0
    [ $need_dir = 0 ] && [ $need_judge = 0 ] && continue
    refs="$(printf '%s\n' "$creative" | grep 'REFERENCES_STUDIED' | head -n 1 | awk -F'|' '{gsub(/^[ \t]+|[ \t]+$/, "", $3); print $3}')"
    if ! printf '%s\n' "$creative" | grep -q 'REFERENCES_STUDIED\|HUMAN_TEST_PASSED'; then
      echo "- $id: the Creative section has no REFERENCES_STUDIED or HUMAN_TEST_PASSED row to place the new gates by; add DIRECTION_SELECTED and JUDGE_DONE by hand"
      continue
    fi
    case "$refs" in n/a*|"") state="n/a"; why="its output is not visible (REFERENCES_STUDIED is n/a)" ;;
      *) state="n/a"; why="new gates never block work that was already open; set them to pending by hand to run the full creative loop on this work" ;; esac
    new_rows=""
    [ $need_dir = 1 ] && new_rows="$(printf "$rows_dir" "$state")"
    [ $need_judge = 1 ] && new_rows="$new_rows${new_rows:+
}$(printf "$rows_judge" "$state")"
    save "$g" || { undo "backing up $g"; return 1; }
    BQ_ROWS="$new_rows" awk '
      /^## /{ s=($0 ~ /^## Creative/) }
      s && !done && /HUMAN_TEST_PASSED/ { print ENVIRON["BQ_ROWS"]; done=1 }
      { print }
      s && !done && /REFERENCES_STUDIED/ { print ENVIRON["BQ_ROWS"]; done=1 }
    ' "$g" > "$g.bqmig" && mv "$g.bqmig" "$g" || { rm -f "$g.bqmig" 2>/dev/null; undo "adding the gates to $g"; return 1; }
    names=""; [ $need_dir = 1 ] && names="DIRECTION_SELECTED"; [ $need_judge = 1 ] && names="$names${names:+ and }JUDGE_DONE"
    entry="## $now - bq-update migration - added $names as $state (BeQuite $from -> $to: $why)"
    l="${d}log.md"
    if [ -f "$l" ]; then
      save "$l" || { undo "backing up $l"; return 1; }
      BQ_E="$entry" awk '!done && /^## /{print ENVIRON["BQ_E"]; print ""; done=1} {print} END{if(!done){print ""; print ENVIRON["BQ_E"]}}' "$l" > "$l.bqmig" \
        && mv "$l.bqmig" "$l" || { rm -f "$l.bqmig" 2>/dev/null; undo "writing $l"; return 1; }
    else
      printf '# Log\n\n%s\n' "$entry" > "$l" || { undo "writing $l"; return 1; }
      added="$added$l
"
    fi
    works=$((works + 1))
    echo "- $id: added $names as $state; one line in its log.md"
  done
  [ $works = 0 ] && echo "- Work folders: none needed the new gates"

  # 2b. v5.5 set these two gates to pending on work that was already open. An update never blocks open work:
  #     a gate goes back to n/a only when this work's log says the migration added that gate as pending,
  #     the work is still open, and the row is still pending inside the Creative section.
  for d in .bequite/work/*/; do
    [ -d "$d" ] || continue
    id="$(basename "$d")"; [ "$id" = "_template" ] && continue
    st="$(word "$(field "$d/README.md" "Status")")"
    case "$st" in done|archived) continue ;; esac
    g="${d}gates.md"; l="${d}log.md"
    [ -f "$g" ] && [ -f "$l" ] || continue
    relax=""
    for gate in DIRECTION_SELECTED JUDGE_DONE; do
      grep 'bq-update migration - added .* as pending' "$l" | grep -q "$gate" && relax="$relax $gate"
    done
    [ -n "$relax" ] || continue
    tmp="$(mktemp "${g}.XXXXXX" 2>/dev/null)" || continue
    BQ_RELAX="$relax" awk '
      BEGIN { n = split(ENVIRON["BQ_RELAX"], want, " ") }
      /^## / { s = ($0 ~ /^## Creative/) }
      s { for (i = 1; i <= n; i++) if (index($0, "| `" want[i] "` | pending |") == 1) { sub(/\| pending \|/, "| n/a |"); changed = 1 } }
      { print }
      END { exit changed ? 0 : 3 }
    ' "$g" > "$tmp"
    rc=$?
    if [ $rc = 3 ]; then rm -f "$tmp"; continue; fi
    if [ $rc != 0 ]; then rm -f "$tmp"; undo "relaxing the gates in $g"; return 1; fi
    save "$g" || { rm -f "$tmp"; undo "backing up $g"; return 1; }
    mv "$tmp" "$g" || { rm -f "$tmp"; undo "relaxing the gates in $g"; return 1; }
    echo "- $id:$relax back to n/a (an update never blocks work that was already open)"
  done

  # 3. the BeQuite block in CLAUDE.md (only between both markers; text outside is never touched)
  tpl="$src/templates/CLAUDE.bequite.md"
  if [ -n "$src" ] && [ -f "$tpl" ] && [ -f CLAUDE.md ] && grep -q '<!-- BEQUITE -->' CLAUDE.md && grep -q '<!-- /BEQUITE -->' CLAUDE.md; then
    block="$(sed "s/{{VERSION}}/$to/g" "$tpl" | tr -d '\r')"
    BQ_BLOCK="$block" awk '/<!-- BEQUITE -->/{print ENVIRON["BQ_BLOCK"]; skip=1; next} /<!-- \/BEQUITE -->/{skip=0; next} !skip{print}' CLAUDE.md > CLAUDE.md.bqmig \
      || { rm -f CLAUDE.md.bqmig; undo "refreshing CLAUDE.md"; return 1; }
    if cmp -s CLAUDE.md CLAUDE.md.bqmig; then rm -f CLAUDE.md.bqmig; echo "- CLAUDE.md: the BeQuite block is current"
    else save CLAUDE.md && mv CLAUDE.md.bqmig CLAUDE.md || { undo "refreshing CLAUDE.md"; return 1; }; echo "- CLAUDE.md: refreshed the BeQuite block"; fi
  else
    echo "- CLAUDE.md: the block is refreshed by the installer (or has no closing marker; text outside it is never touched)"
  fi

  # 4. other agents: mirror the pack when the project chose them
  agents="$(field .bequite/state/OTHER_AGENTS.md "Agents" | tr -d ' ')"
  if [ -n "$agents" ] && [ "$agents" != "claude" ] && [ -f .claude/bequite/bin/bq-mirror.sh ]; then
    save AGENTS.md || { undo "backing up AGENTS.md"; return 1; }
    bash .claude/bequite/bin/bq-mirror.sh --agents "$agents" >/dev/null 2>&1 || { undo "bq-mirror.sh"; return 1; }
    echo "- Other agents ($(clean "$agents")): mirrored with bq-mirror.sh"
  else
    echo "- Other agents: none chosen (Claude Code only)"
  fi

  # 5. the record
  set_mark "Migrated" "$to" || { undo "writing $mark"; return 1; }
  echo "- Done: $from -> $to"
  return 0
}

main "$@"
exit $?
