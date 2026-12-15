#!/usr/bin/env bash
# bq-place.sh - put pack files into a project without ever destroying the owner's changes.
# Sourced by install-bequite.sh and bq-mirror.sh (it defines functions and runs nothing by itself).
# install-bequite.ps1 holds the same rules in PowerShell; scripts/test_keep.sh runs one matrix over both.
#
# The manifest (.bequite/state/INSTALL_MANIFEST.txt) holds the sha256 of every file as the pack wrote it.
# For each file: N = the new version, D = the file on disk, M = the manifest (for an install older than the
# manifest: any hash of that path in a released version, from .claude/bequite/baseline.txt).
#   D missing         write N
#   D = N             nothing to do
#   D = M             the owner did not touch it: replace it with N
#   anything else     the owner's: keep D, and write N beside it as <file>.new when N is news
# A file the pack no longer ships is moved to .bequite/backups/ when D = M, and kept when the owner changed it.
# An edited script in .claude/bequite/bin/ is the one exception: those scripts do the protecting, so yours is
# saved beside it as <file>.yours and the new one takes its place. A symlinked file counts as the owner's.
# With BQ_UNDO set to a folder, everything done is journaled there and bq_undo puts it all back.
# A path the pack never wrote is never touched. Hashes ignore CR, so a CRLF checkout is not "a change".
# Installs older than v5 have no baseline (BQ_TRUST=0): their differing files are copied to .bequite/backups/
# first and then replaced, so nothing is lost there either.

BQ_MANIFEST=".bequite/state/INSTALL_MANIFEST.txt"
BQ_KEPT=""; BQ_GONE=""; BQ_BIN=""; BQ_WROTE=0; BQ_REPLACED=0; BQ_MOVED=0; BQ_SAVED=0

bq_sha_ok() { command -v sha256sum >/dev/null 2>&1 || command -v shasum >/dev/null 2>&1; }

bq_hash_tree() {  # dir -> "<sha256>  <path>" per file
  ( cd "$1" || exit 1
    if command -v sha256sum >/dev/null 2>&1; then find . -type f -exec sha256sum {} +
    else find . -type f -exec shasum -a 256 {} +; fi ) 2>/dev/null \
  | awk 'length($1) == 64 { p = substr($0, 67); sub(/^\.\//, "", p); print $1 "  " p }'
}

bq_strip_cr() {  # dir: remove CR from every file in it
  local list="$1.cr" f u=""
  printf 'x\n' | grep -qU x 2>/dev/null && u="-U"   # without -U, grep on Windows hides CR from the search
  ( cd "$1" && grep -rl $u "$(printf '\r')" . 2>/dev/null ) > "$list" || true
  if [ -s "$list" ]; then
    if sed --version >/dev/null 2>&1; then ( cd "$1" && tr '\n' '\0' < "$list" | xargs -0 sed -b -i 's/\r//g' )
    else while IFS= read -r f; do tr -d '\r' < "$1/$f" > "$list.t" && cat "$list.t" > "$1/$f"; done < "$list"; fi
  fi
  rm -f "$list" "$list.t"
}

bq_hash_one() {  # file -> sha256 with CR ignored
  if command -v sha256sum >/dev/null 2>&1; then tr -d '\r' < "$1" | sha256sum; else tr -d '\r' < "$1" | shasum -a 256; fi | cut -c1-64
}

bq_count() { grep -c '' "$1" || true; }

bq_free_name() {  # a name nothing uses yet: file, file-2, file-3 ...
  local n="$1" i=2
  while [ -e "$n" ] || [ -L "$n" ]; do n="$1-$i"; i=$((i + 1)); done
  printf '%s' "$n"
}

bq_note_old() {  # before changing a file: keep its bytes, or note that it is new
  [ -n "${BQ_UNDO:-}" ] || return 0
  mkdir -p "$BQ_UNDO/files" || return 1
  if [ -e "$1" ] || [ -L "$1" ]; then
    [ -e "$BQ_UNDO/files/$1" ] && return 0
    grep -qsxF "$1" "$BQ_UNDO/added" && return 0
    mkdir -p "$(dirname "$BQ_UNDO/files/$1")" && cp -p "$1" "$BQ_UNDO/files/$1"
  else printf '%s\n' "$1" >> "$BQ_UNDO/added"; fi
}

bq_undo() {  # folder-for-what-was-added: put back every file as it was before this run
  local f; [ -n "${BQ_UNDO:-}" ] && [ -d "$BQ_UNDO" ] || return 0
  if [ -f "$BQ_UNDO/added" ]; then
    while IFS= read -r f; do [ -f "$f" ] && mkdir -p "$(dirname "$1/$f")" && mv "$f" "$1/$f"; done < "$BQ_UNDO/added"
  fi
  [ -d "$BQ_UNDO/files" ] && ( cd "$BQ_UNDO/files" && tar -cf - . ) | tar -xf -
  rm -rf "$BQ_UNDO"
}

# bq_sidecar FILE NEW-FILE LAST-HASH: write NEW-FILE beside FILE as .new. An older .new is replaced only when it is
# still exactly what the pack wrote last time (LAST-HASH); one the owner is working in stays, and a free name is used.
bq_sidecar() {
  local to="$1.new"
  if [ -e "$to" ] || [ -L "$to" ]; then
    if [ -L "$to" ] || [ -z "$3" ] || [ "$(bq_hash_one "$to")" != "$3" ]; then to="$(bq_free_name "$to")"; fi
  fi
  bq_note_old "$to" && cp "$2" "$to"
}

bq_copy_list() {  # from-dir to-dir list-file
  [ -s "$3" ] || return 0
  ( cd "$1" && tar -chf - -T "$3" ) | ( cd "$2" && tar -xf - )
}

# bq_place STAGE DOMAIN BASELINE BACKUP
#   STAGE     a folder holding every file to install, at its project-relative path (CR is stripped in place)
#   DOMAIN    main | agents (.agents/ only); the other domain's manifest lines are left as they are
#   BASELINE  baseline.txt; BACKUP  folder for moved and replaced files
bq_place() {
  local stage="$1" domain="$2" base="$3" backup="$4" w root p a m
  root="$(pwd)"
  w="$(mktemp -d)" || return 1
  mkdir -p "$w/disk" .bequite/state || return 1
  bq_strip_cr "$stage"
  bq_hash_tree "$stage" > "$w/n"
  # every staged file must have a hash: a run cut short must never look like "that file does not exist"
  if [ ! -s "$w/n" ] || [ "$(bq_count "$w/n")" != "$(find "$stage" -type f | grep -c '')" ]; then echo "bq-place: could not hash the new files" >&2; rm -rf "$w"; return 1; fi
  if [ -f "$BQ_MANIFEST" ]; then tr -d '\r' < "$BQ_MANIFEST" | grep -E '^[0-9a-f]{64}  ' > "$w/m"; else : > "$w/m"; fi
  : > "$w/b"
  [ -n "$base" ] && [ -f "$base" ] && tr -d '\r' < "$base" | grep -E '^[0-9a-f]{64}  ' > "$w/b"
  # a mirrored skill has the hash of the skill it was copied from
  [ "$domain" = agents ] && awk '{ p = substr($0, 67) } p ~ /^\.agents\// { print } p ~ /^\.claude\/skills\// { sub(/^\.claude/, ".agents", p); print $1 "  " p }' "$w/b" > "$w/b2" && mv "$w/b2" "$w/b"

  # the files that matter and exist on disk, copied once and hashed in one go
  cat "$w/n" "$w/m" "$w/b" | awk -v d="$domain" '
    { p = substr($0, 67); ag = (p ~ /^\.agents\//) }
    p ~ /#block$/ { next }
    (d == "agents") == ag && !seen[p]++ { print p }' > "$w/all"
  : > "$w/l"
  while IFS= read -r p; do
    if [ -L "$p" ]; then printf '%s\n' "$p" >> "$w/l"
    elif [ -f "$p" ]; then printf '%s\n' "$p"
    elif [ -e "$p" ]; then printf '%s\n' "$p" >> "$w/l"; fi
  done < "$w/all" > "$w/have"
  bq_copy_list "$root" "$w/disk" "$w/have" || { rm -rf "$w"; return 1; }
  bq_strip_cr "$w/disk"
  bq_hash_tree "$w/disk" > "$w/d"
  if [ "$(bq_count "$w/d")" != "$(bq_count "$w/have")" ]; then echo "bq-place: could not read every file in the project" >&2; rm -rf "$w"; return 1; fi

  awk -v trust="${BQ_TRUST:-1}" -v domain="$domain" -v had="$([ -s "$w/m" ] && echo 1 || echo 0)" '
    function known(p, h) { return (p in M) ? (M[p] == h) : ((p SUBSEP h) in B) }
    { h = $1; p = substr($0, 67) }
    FILENAME ~ /\/n$/ { N[p] = h; order[++k] = p; next }
    FILENAME ~ /\/m$/ { M[p] = h; old[p] = 1; next }
    FILENAME ~ /\/b$/ { B[p, h] = 1; old[p] = 1; next }
    FILENAME ~ /\/l$/ { L[$0] = 1; next }
    { D[p] = h }
    END {
      for (i = 1; i <= k; i++) {
        p = order[i]; mem = (p ~ /^\.bequite\//)
        if (p in L) print (mem ? "" : "link " p)
        else if (!(p in D)) print "write " p
        else if (D[p] == N[p]) continue
        else if (p ~ /^\.bequite\/(OWNER\.md|ACTIVE\.md|gold\/|state\/(BEQUITE_VERSION|UPDATE_SOURCE)\.md)/) continue
        else if (known(p, D[p])) print "replace " p
        else if (mem) continue
        else if (p ~ /^\.claude\/bequite\/bin\//) print "bin " p
        else if (trust == 0) print "over " p
        else print ((p in M) && M[p] == N[p] ? "keep " : "news ") p
      }
      for (p in old) {
        if ((p in N) || !(p in D) || p ~ /^\.bequite\// || p ~ /#block$/) continue
        if (known(p, D[p])) print "gone " p
        else if ((p in M) || (had == 0 && trust == 1)) print "mine " p
      }
    }' "$w/n" "$w/m" "$w/b" "$w/l" "$w/d" > "$w/do" || { rm -rf "$w"; return 1; }

  for a in write replace over bin gone; do sed -n "s/^$a //p" "$w/do" > "$w/$a"; done
  # the journal first, then the changes
  if [ -n "${BQ_UNDO:-}" ]; then
    mkdir -p "$BQ_UNDO/files" && cat "$w/replace" "$w/over" "$w/bin" "$w/gone" > "$w/touch" && bq_copy_list "$root" "$(cd "$BQ_UNDO/files" && pwd)" "$w/touch" \
      && cat "$w/write" >> "$BQ_UNDO/added" && bq_note_old "$BQ_MANIFEST" || { rm -rf "$w"; return 1; }
  fi
  while IFS= read -r p; do
    a="$(bq_free_name "$p.yours")"; bq_note_old "$a" && cp -p "$p" "$a" || { rm -rf "$w"; return 1; }
    BQ_BIN="$BQ_BIN$a
"
  done < "$w/bin"
  if [ -s "$w/over" ]; then mkdir -p "$backup-replaced" && bq_copy_list "$root" "$(cd "$backup-replaced" && pwd)" "$w/over" || { rm -rf "$w"; return 1; }; fi
  cat "$w/write" "$w/replace" "$w/over" "$w/bin" > "$w/put"
  bq_copy_list "$stage" "$root" "$w/put" || { rm -rf "$w"; return 1; }
  while IFS=' ' read -r a p; do
    case "$a" in
      news) m="$(awk -v k="$p" 'substr($0, 67) == k { print $1; exit }' "$w/m")"
        bq_sidecar "$p" "$stage/$p" "$m" || { rm -rf "$w"; return 1; }; BQ_KEPT="$BQ_KEPT$p
" ;;
      link) BQ_KEPT="$BQ_KEPT$p (a link, or a folder in the way)
" ;;
      keep) BQ_KEPT="$BQ_KEPT$p
" ;;
      mine) BQ_GONE="$BQ_GONE$p
" ;;
      gone)
        case "$p" in .claude/hooks/*) if grep -qsF "${p#.claude/}" .claude/settings.json .claude/settings.local.json; then
          echo "  kept $p: your Claude Code settings still run it (remove it from the settings, then delete the file)"; printf '%s\n' "$p" >> "$w/stay"; continue; fi ;; esac
        mkdir -p "$(dirname "$backup-removed/$p")" && mv "$p" "$backup-removed/$p" || { rm -rf "$w"; return 1; }
        BQ_MOVED=$((BQ_MOVED + 1))
        rmdir "$(dirname "$p")" 2>/dev/null; rmdir "$(dirname "$(dirname "$p")")" 2>/dev/null ;;
    esac
  done < "$w/do"
  BQ_WROTE=$((BQ_WROTE + $(wc -l < "$w/write"))); BQ_REPLACED=$((BQ_REPLACED + $(wc -l < "$w/replace"))); BQ_SAVED=$((BQ_SAVED + $(wc -l < "$w/over")))

  # the manifest: this domain from the stage, everything else as it was
  touch "$w/stay"
  { cat "$w/n"
    awk -v d="$domain" 'FILENAME ~ /\/stay$/ { stay[$0] = 1; next }
      { p = substr($0, 67); ag = (p ~ /^\.agents\//) }
      p ~ /#block$/ || (p in stay) || (d == "agents") != ag { print }' "$w/stay" "$w/m"
  } > "$w/new"
  bq_write_manifest "$w/new"; a=$?
  rm -rf "$w"
  return $a
}

bq_write_manifest() {  # file with the lines
  bq_note_old "$BQ_MANIFEST" || return 1
  { echo "# BeQuite ${BQ_VERSION:-}"
    echo "# BeQuite install manifest: the sha256 (CR ignored) of every file as the pack wrote it."
    echo "# An update replaces only files that still match. Do not edit; deleting it makes the next update cautious."
    sort -k2 "$1"; } > "$BQ_MANIFEST.t" && mv "$BQ_MANIFEST.t" "$BQ_MANIFEST"
}

# bq_place_block FILE BLOCK-FILE BASELINE BACKUP: the text between the two marker lines, under the same rule.
# The status line is left in BQ_STATUS.
bq_place_block() {
  local file="$1" blockf="$2" base="$3" backup="$4" w key a b nh dh mh
  key="$file#block"
  w="$(mktemp -d)" || return 1
  mkdir -p "$w/h" .bequite/state
  tr -d '\r' < "$blockf" | awk '/^<!-- BEQUITE -->[ \t]*$/ { on = 1 } on { print } on && /^<!-- \/BEQUITE -->[ \t]*$/ { exit }' > "$w/h/n"
  [ "$(tail -n 1 "$w/h/n")" = "<!-- /BEQUITE -->" ] || { echo "bq-place: $blockf has no BeQuite block" >&2; rm -rf "$w"; return 1; }
  if [ -L "$file" ]; then
    bq_sidecar "$file.bequite-block" "$w/h/n" "" || { rm -rf "$w"; return 1; }
    BQ_STATUS="$file is a link: left alone, the section is in $file.bequite-block.new"; BQ_KEPT="$BQ_KEPT$file (a link)
"
    rm -rf "$w"; return 0
  fi
  bq_note_old "$file" || { rm -rf "$w"; return 1; }
  if [ ! -f "$file" ]; then
    { printf '# %s\n\n' "$file"; cat "$w/h/n"; } > "$file" || { rm -rf "$w"; return 1; }
    BQ_STATUS="created $file"
  else
    set -- $(tr -d '\r' < "$file" | awk '!a && /^<!-- BEQUITE -->[ \t]*$/ { a = NR } a && /^<!-- \/BEQUITE -->[ \t]*$/ { print a, NR; exit }')
    a="${1:-}"; b="${2:-}"
    if [ -z "$a" ] || [ -z "$b" ]; then
      { printf '\n---\n\n'; cat "$w/h/n"; } >> "$file" || { rm -rf "$w"; return 1; }
      BQ_STATUS="appended the BeQuite section to $file"
    else
      sed -n "${a},${b}p" "$file" | tr -d '\r' > "$w/h/d"
      bq_hash_tree "$w/h" > "$w/hashes"
      nh="$(awk '$2 == "n" { print $1 }' "$w/hashes")"; dh="$(awk '$2 == "d" { print $1 }' "$w/hashes")"
      mh="$([ -f "$BQ_MANIFEST" ] && tr -d '\r' < "$BQ_MANIFEST" | awk -v k="$key" 'substr($0, 67) == k { print $1; exit }')"
      if [ "$nh" = "$dh" ]; then BQ_STATUS="the BeQuite section in $file is current"
      elif { [ -n "$mh" ] && [ "$mh" = "$dh" ]; } || { [ -z "$mh" ] && [ -f "$base" ] && tr -d '\r' < "$base" | grep -qxF "$dh  $key"; } || { [ -z "$mh" ] && [ "${BQ_TRUST:-1}" = 0 ]; }; then
        if [ "${BQ_TRUST:-1}" = 0 ]; then mkdir -p "$backup-replaced" && cp "$file" "$backup-replaced/$file"; fi
        { [ "$a" -gt 1 ] && head -n $((a - 1)) "$file"; cat "$w/h/n"; tail -n +$((b + 1)) "$file"; } > "$w/out" && cat "$w/out" > "$file" || { rm -rf "$w"; return 1; }
        BQ_STATUS="refreshed the BeQuite section in $file"
      else
        [ "$mh" = "$nh" ] || bq_sidecar "$file.bequite-block" "$w/h/n" "$mh" || { rm -rf "$w"; return 1; }
        BQ_KEPT="$BQ_KEPT$file (the BeQuite section)
"
        BQ_STATUS="kept your edited BeQuite section in $file (the new one: $file.bequite-block.new)"
      fi
    fi
  fi
  nh="$(bq_hash_tree "$w/h" | awk '$2 == "n" { print $1 }')"
  { [ -f "$BQ_MANIFEST" ] && tr -d '\r' < "$BQ_MANIFEST" | grep -E '^[0-9a-f]{64}  ' | awk -v k="$key" 'substr($0, 67) != k'
    echo "$nh  $key"; } > "$w/new"
  bq_write_manifest "$w/new"; a=$?
  rm -rf "$w"
  return $a
}

bq_report_kept() {
  local n
  if [ -n "$BQ_KEPT" ]; then
    n="$(printf '%s' "$BQ_KEPT" | grep -c .)"
    echo "  kept $n file(s) you changed; where the pack has a newer version it is beside yours as .new:"
    printf '%s' "$BQ_KEPT" | sed 's/^/    /'
  fi
  if [ -n "$BQ_BIN" ]; then echo "  the pack's own scripts were refreshed; your edited copies:"; printf '%s' "$BQ_BIN" | sed 's/^/    /'; fi
  if [ -n "$BQ_GONE" ]; then echo "  no longer part of the pack, kept because you changed them:"; printf '%s' "$BQ_GONE" | sed 's/^/    /'; fi
  [ "$BQ_MOVED" -gt 0 ] && echo "  $BQ_MOVED file(s) the pack no longer ships moved to .bequite/backups/"
  [ "$BQ_SAVED" -gt 0 ] && echo "  $BQ_SAVED file(s) of an older install replaced; the old copies are in .bequite/backups/"
  return 0
}
