#!/usr/bin/env bash
# Install BeQuite (lightweight Claude Code workflow pack) into the current project.
#
# Usage (run inside the project you want to enhance):
#   curl -fsSL https://raw.githubusercontent.com/xpShawky/BeQuite/main/scripts/install-bequite.sh | bash
# From a local clone:
#   /path/to/BeQuite/scripts/install-bequite.sh --from-local /path/to/BeQuite [--force]
#
# --force re-installs commands and skills over an existing install.
# --packs core,studio,business picks the packs (core is always installed; default: all three, or the
#   choice saved in .bequite/state/PACKS.md by an earlier install, so updates keep the same packs).
# --agents claude|all|codex,cursor,antigravity,opencode,copilot,gemini also sets the project up for other
#   agents (skills in .agents/skills/, a BeQuite block in AGENTS.md); default: claude alone, or the
#   choice saved in .bequite/state/OTHER_AGENTS.md, so updates repeat it.
# Delegate skills are installed by default: the delegate-skills of the agent command-line tools found on this
#   machine (amElnagdy/delegate-skills by Ahmed Nagdy, MIT), through npx; a failure only warns.
#   --no-delegate (or BEQUITE_WITH_DELEGATE=0) skips them. BEQUITE_DELEGATE_DRYRUN=1 prints the command and runs nothing.
# A file you changed is NEVER overwritten: it stays, and the new version is written beside it as <file>.new.
# The hashes that tell the two apart are in .bequite/state/INSTALL_MANIFEST.txt.

set -uo pipefail

BEQUITE_VERSION="v6.1.0"
REPO_URL="https://github.com/xpShawky/BeQuite.git"
TARGET="$(pwd)"
FROM_LOCAL=""
FORCE=false
PACKS=""
AGENTS=""
WITH_DELEGATE=true
[[ "${BEQUITE_WITH_DELEGATE:-}" == "0" ]] && WITH_DELEGATE=false

while [[ $# -gt 0 ]]; do
  case "$1" in
    --from-local) FROM_LOCAL="${2:-}"; shift 2 ;;
    --force) FORCE=true; shift ;;
    --packs) PACKS="${2:-}"; shift 2 ;;
    --agents) AGENTS="${2:-}"; shift 2 ;;
    --with-delegate) WITH_DELEGATE=true; shift ;;
    --no-delegate) WITH_DELEGATE=false; shift ;;
    -h|--help) sed -n '2,18p' "$0"; exit 0 ;;
    *) echo "unknown arg: $1" >&2; exit 1 ;;
  esac
done

yellow() { printf '\033[33m%s\033[0m' "$*"; }
green()  { printf '\033[32m%s\033[0m' "$*"; }
red()    { printf '\033[31m%s\033[0m' "$*"; }
section() { echo; echo "$(yellow "==> $1")"; }

echo
echo "  $(yellow "BeQuite installer ($BEQUITE_VERSION)")"
echo "  Target: $TARGET"

# --- 1. Existing install? ---------------------------------------------------
if [[ -f "./.claude/commands/bequite.md" && "$FORCE" != true ]]; then
  echo
  echo "$(yellow "BeQuite is already installed here.")"
  echo "Re-run with --force to refresh commands and skills. Your .bequite/ memory is never overwritten."
  exit 1
fi

# --- 2. Source ----------------------------------------------------------------
TMP=""
STAGE=""
cleanup() { [[ -n "$TMP" && -d "$TMP" ]] && rm -rf "$TMP"; [[ -n "$STAGE" && -d "$STAGE" ]] && rm -rf "$STAGE"; return 0; }
trap cleanup EXIT

if [[ -n "$FROM_LOCAL" ]]; then
  [[ -d "$FROM_LOCAL" ]] || { echo "$(red "FATAL:") '$FROM_LOCAL' does not exist." >&2; exit 1; }
  SOURCE="$(cd "$FROM_LOCAL" && pwd)"
  section "Using local BeQuite source at $SOURCE"
else
  command -v git >/dev/null 2>&1 || { echo "$(red "FATAL:") git not found. Install git or use --from-local <path>." >&2; exit 1; }
  section "Downloading BeQuite from $REPO_URL"
  TMP="$(mktemp -d -t bequite-installer-XXXXXX)"
  git clone --quiet --depth 1 "$REPO_URL" "$TMP" || { echo "$(red "FATAL:") clone failed." >&2; exit 1; }
  SOURCE="$TMP"
fi
[[ -d "$SOURCE/templates/bequite" ]] || { echo "$(red "FATAL:") $SOURCE has no templates/bequite (old or wrong source)." >&2; exit 1; }
# the source's VERSION file is the version being installed (the constant above is only the fallback)
if [[ -f "$SOURCE/VERSION" ]]; then BEQUITE_VERSION="v$(tr -d ' \r\n' < "$SOURCE/VERSION" | sed 's/^v//')"; fi
STAMP="$(date +%Y%m%d-%H%M%S)"
# packs: the flag, else the choice saved by an earlier install, else all three; core is always in
if [[ -z "$PACKS" && -f ./.bequite/state/PACKS.md ]]; then PACKS="$(sed -n 's/^\*\*Packs:\*\* *//p' ./.bequite/state/PACKS.md | head -n 1 | tr -d '\r ')"; fi
[[ -z "$PACKS" ]] && PACKS="core,studio,business"
PACKS="core,$(printf '%s' "$PACKS" | tr -d ' ' | sed 's/core,\{0,1\}//g; s/,$//')"; PACKS="${PACKS%,}"
EXCLUDE=""
if [[ -f "$SOURCE/.claude/bequite/PACKS.txt" ]]; then
  while read -r pk path || [[ -n "$pk" ]]; do
    pk="$(printf '%s' "$pk" | tr -d '\r')"; path="$(printf '%s' "$path" | tr -d '\r')"
    [[ -z "$pk" || "$pk" == \#* ]] && continue
    case ",$PACKS," in *",$pk,"*) ;; *) EXCLUDE="$EXCLUDE|$path|" ;; esac
  done < "$SOURCE/.claude/bequite/PACKS.txt"
fi
# agents: the flag, else the choice saved by an earlier install, else Claude Code alone
ALL_AGENTS="claude,codex,cursor,antigravity,opencode,copilot,gemini"
if [[ -z "$AGENTS" && -f ./.bequite/state/OTHER_AGENTS.md ]]; then AGENTS="$(sed -n 's/^\*\*Agents:\*\* *//p' ./.bequite/state/OTHER_AGENTS.md | head -n 1 | tr -d '\r ')"; fi
AGENTS="$(printf '%s' "${AGENTS:-claude}" | tr 'A-Z' 'a-z' | tr -d ' ')"
case ",$AGENTS," in *,all,*) AGENTS="$ALL_AGENTS" ;; esac
agents_ok="claude"
for ag in $(printf '%s' "$AGENTS" | tr ',' ' '); do
  case ",$ALL_AGENTS," in
    *",$ag,"*) case ",$agents_ok," in *",$ag,"*) ;; *) agents_ok="$agents_ok,$ag" ;; esac ;;
    *) echo "$(red "unknown agent:") $ag (known: $ALL_AGENTS, all)" >&2 ;;
  esac
done
AGENTS="$agents_ok"
excluded() { case "$EXCLUDE" in *"|$1|"*) return 0 ;; esac; return 1; }

# --- 3. Commands, skills, hooks, memory scaffold ------------------------------
# Everything is staged first, then placed by bq-place.sh, which never overwrites a file the owner changed.
section "Installing commands and skills"
. "$SOURCE/.claude/bequite/bin/bq-place.sh" || { echo "$(red "FATAL:") $SOURCE has no bq-place.sh." >&2; exit 1; }
bq_sha_ok || { echo "$(red "FATAL:") sha256sum or shasum is needed to tell your edits from the pack's files. Nothing was changed." >&2; exit 1; }
BASELINE="$SOURCE/.claude/bequite/baseline.txt"
BACKUP="./.bequite/backups/$STAMP"
# BQ_TRUST=0 only for a project that says it is v1 to v4 (no hash record exists for those): what differs there is
# copied to backups, then replaced. Anything unknown counts as yours and is kept.
export BQ_TRUST=1 BQ_VERSION="$BEQUITE_VERSION"
was="$(sed -n 's/^\*\*Version:\*\* *//p' ./.bequite/state/BEQUITE_VERSION.md 2>/dev/null | head -n 1 | awk '{print $1}' | tr -d '\r')"
if [[ -f "$BQ_MANIFEST" ]]; then
  # a failed update by an older updater puts the old files back but not the record: a record of another version is no record
  rec="$(sed -n 's/^# BeQuite \(v[0-9][^ ]*\).*/\1/p' "$BQ_MANIFEST" | head -n 1 | tr -d '\r')"
  if [[ -n "$was" && "$was" != "$rec" ]] && grep '^# versions:' "$BASELINE" | tr -d '\r' | tr ' ' '\n' | grep -qxF "$was"; then
    mkdir -p ./.bequite/backups && mv "$BQ_MANIFEST" "$BACKUP-stale-manifest.txt"
  fi
elif [[ "$was" =~ ^v?[1-4]\. ]]; then BQ_TRUST=0; fi
STAGE="$(mktemp -d -t bequite-stage-XXXXXX)" || { echo "$(red "FATAL:") no temp folder." >&2; exit 1; }
# everything from here on is journaled; leaving before the end (an error, Ctrl-C) puts the project back as it was
DONE=false
export BQ_UNDO="${BEQUITE_UNDO_DIR:-$STAGE.undo}"
trap 'if [[ "$DONE" != true ]]; then bq_undo "$BACKUP-failed"; echo "BeQuite was not installed; your files are as they were." >&2; fi; cleanup' EXIT
trap 'exit 130' INT TERM
mkdir -p "$STAGE/.claude/commands" "$STAGE/.claude/skills" "$STAGE/.claude/agents" "$STAGE/.bequite"
for cmd in "$SOURCE"/.claude/commands/*.md; do
  excluded "commands/$(basename "$cmd")" || cp -p "$cmd" "$STAGE/.claude/commands/"
done
for skill in "$SOURCE"/.claude/skills/bequite-*/; do
  name="$(basename "$skill")"
  excluded "skills/$name" || cp -Rp "${skill%/}" "$STAGE/.claude/skills/$name"
done
cp -p "$SOURCE"/agents/bq-*.md "$STAGE/.claude/agents/" 2>/dev/null || true
cp -Rp "$SOURCE/.claude/bequite" "$STAGE/.claude/bequite"
for book in "$STAGE"/.claude/bequite/playbooks/*.md; do
  excluded "bequite/playbooks/$(basename "$book")" && rm -f "$book"
done
[[ -d "$SOURCE/.claude/hooks" ]] && cp -Rp "$SOURCE/.claude/hooks" "$STAGE/.claude/hooks"
for ex in settings.json.example settings.windows.json.example; do
  [[ -f "$SOURCE/.claude/$ex" ]] && cp -p "$SOURCE/.claude/$ex" "$STAGE/.claude/$ex"
done
[[ -f "$SOURCE/commands.md" ]] && cp -p "$SOURCE/commands.md" "$STAGE/commands.md"
# the block source travels with the install, so the updater and a hand-run mirror find it
sed "s/{{VERSION}}/$BEQUITE_VERSION/g" "$SOURCE/templates/AGENTS.bequite.md" > "$STAGE/.claude/bequite/AGENTS.bequite.md"
cp -Rp "$SOURCE/templates/bequite/." "$STAGE/.bequite/"
( cd "$STAGE/.bequite" && grep -rl '{{VERSION}}' . 2>/dev/null ) | while IFS= read -r f; do
  sed "s/{{VERSION}}/$BEQUITE_VERSION/g" "$STAGE/.bequite/$f" > "$STAGE/v.tmp" && cat "$STAGE/v.tmp" > "$STAGE/.bequite/$f"
done
rm -f "$STAGE/v.tmp"
find "$STAGE" -type d -name __pycache__ -prune -exec rm -rf {} + 2>/dev/null || true

had_source_md=false; [[ -f ./.bequite/state/UPDATE_SOURCE.md ]] && had_source_md=true
bq_place "$STAGE" main "$BASELINE" "$BACKUP" || { echo "$(red "FATAL:") could not place the pack files." >&2; exit 1; }

# v3 and v4 files that later versions removed (no hash record exists for them): moved aside, never deleted
moved=0
if [[ "$BQ_TRUST" == 0 && -f "$SOURCE/.claude/bequite/REMOVED.txt" ]]; then
  while IFS= read -r p || [[ -n "$p" ]]; do
    p="$(printf '%s' "$p" | tr -d '\r' | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')"
    [[ -z "$p" || "$p" == \#* || "$p" == *..* ]] && continue
    if [[ "$p" == hooks/* ]] && grep -qsF "$p" ./.claude/settings.json ./.claude/settings.local.json; then
      echo "  kept .claude/$p: your Claude Code settings still run it (remove it from the settings, then delete the file)"
      continue
    fi
    if [[ -e "./.claude/$p" ]]; then
      [[ -f "./.claude/$p" ]] && bq_note_old "./.claude/$p"
      mkdir -p "$(dirname "$BACKUP-removed/.claude/$p")"
      mv "./.claude/$p" "$BACKUP-removed/.claude/$p" && moved=$((moved + 1))
    fi
  done < "$SOURCE/.claude/bequite/REMOVED.txt"
fi
echo "  $(green "$(ls -1 ./.claude/commands/*.md | wc -l | tr -d ' ') commands, $(ls -d ./.claude/skills/bequite-*/ | wc -l | tr -d ' ') skills, $(ls -1 ./.claude/agents/bq-*.md 2>/dev/null | wc -l | tr -d ' ') subagents (packs: $PACKS)")"
echo "  $BQ_WROTE files added, $BQ_REPLACED refreshed (a file you changed is never overwritten)"
[[ $moved -gt 0 ]] && echo "  $moved file(s) of an old version moved to $BACKUP-removed/"
echo "  safety hooks are copied but NOT active"

# --- 4. Choices and version ---------------------------------------------------
section "Preparing .bequite/ memory"

# the pack choice is remembered so updates install the same packs
mkdir -p ./.bequite/state
set_line() {  # file label value: rewrite the one `**Label:**` line, keep every other line
  BQ_L="**$2:**" BQ_V="$3" awk 'index($0, ENVIRON["BQ_L"]) == 1 { print ENVIRON["BQ_L"] " " ENVIRON["BQ_V"]; next } { print }' "$1" > "$1.bqtmp.$$" && mv "$1.bqtmp.$$" "$1"
}
for f in PACKS OTHER_AGENTS BEQUITE_VERSION UPDATE_SOURCE; do bq_note_old ".bequite/state/$f.md" || exit 1; done
if grep -qs '^\*\*Packs:\*\*' ./.bequite/state/PACKS.md; then set_line ./.bequite/state/PACKS.md Packs "$PACKS"; elif [[ -s ./.bequite/state/PACKS.md ]]; then printf '\n**Packs:** %s\n' "$PACKS" >> ./.bequite/state/PACKS.md; else
  printf '# BeQuite packs\n\n**Packs:** %s\n\nChange with: install-bequite.sh --force --packs core,studio,business (or $env:BEQUITE_PACKS on Windows).\n' "$PACKS" > ./.bequite/state/PACKS.md; fi
# the agents choice too (the file name avoids AGENTS.md: several agents read every AGENTS.md they find)
if grep -qs '^\*\*Agents:\*\*' ./.bequite/state/OTHER_AGENTS.md; then set_line ./.bequite/state/OTHER_AGENTS.md Agents "$AGENTS"; elif [[ -s ./.bequite/state/OTHER_AGENTS.md ]]; then printf '\n**Agents:** %s\n' "$AGENTS" >> ./.bequite/state/OTHER_AGENTS.md; else
  printf '# BeQuite agents\n\n**Agents:** %s\n\nChange with: install-bequite.sh --force --agents all (or codex,cursor,...); $env:BEQUITE_AGENTS on Windows.\n' "$AGENTS" > ./.bequite/state/OTHER_AGENTS.md; fi
# version metadata is not memory: it always says what is installed now
vf=./.bequite/state/BEQUITE_VERSION.md
if [[ -f "$vf" ]]; then
  old_v="$(sed -n 's/^\*\*Version:\*\* *//p' "$vf" | head -n 1 | tr -d '\r' | sed 's/[[:space:]]*$//')"
  if [[ "$old_v" != "$BEQUITE_VERSION" ]]; then
    # awk takes the values from the environment, so no program is ever built from file contents
    if BQ_NEW="$BEQUITE_VERSION" BQ_OLD="$old_v" awk '
         /^\*\*Version:\*\*/ {print "**Version:** " ENVIRON["BQ_NEW"]; next}
         /^\*\*Previous version:\*\*/ {print "**Previous version:** " ENVIRON["BQ_OLD"]; next}
         /^\(none yet\)/ {next}
         {print}
       ' "$vf" > "$vf.bqtmp.$$" && mv "$vf.bqtmp.$$" "$vf"; then
      printf -- '- %s: %s -> %s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$old_v" "$BEQUITE_VERSION" >> "$vf"
      echo "  version metadata: $old_v -> $BEQUITE_VERSION"
    else
      rm -f "$vf.bqtmp.$$"; echo "  $(red "could not rewrite") $vf" >&2; exit 1
    fi
  fi
fi
# a first install from a local clone keeps updating from that clone (change it in UPDATE_SOURCE.md)
sf=./.bequite/state/UPDATE_SOURCE.md
# (not when the automatic update runs this installer from its own temporary copy)
if [[ "$had_source_md" == false && -n "$FROM_LOCAL" && -z "${BEQUITE_INSTALLED_FROM:-}" && -f "$sf" ]]; then
  BQ_SRC="$SOURCE" awk '
    /^\*\*Source type:\*\*/ {print "**Source type:** local"; next}
    /^\*\*Repo URL or local path:\*\*/ {print "**Repo URL or local path:** " ENVIRON["BQ_SRC"]; next}
    {print}
  ' "$sf" > "$sf.bqtmp.$$" && mv "$sf.bqtmp.$$" "$sf"
  echo "  updates will come from $SOURCE (UPDATE_SOURCE.md)"
fi
# the automatic update switch is always visible (older memory files have no such line)
if [[ -f "$sf" ]] && ! grep -q '^\*\*Auto update:\*\*' "$sf"; then
  printf '\n**Auto update:** on (BeQuite installs new official releases by itself; set to off to be told instead)\n' >> "$sf"
  echo "  added the Auto update switch to UPDATE_SOURCE.md (on)"
fi

# --- 5. CLAUDE.md -------------------------------------------------------------
section "Updating CLAUDE.md"
sed "s/{{VERSION}}/$BEQUITE_VERSION/g" "$SOURCE/templates/CLAUDE.bequite.md" > "$STAGE/block.md"
bq_place_block CLAUDE.md "$STAGE/block.md" "$BASELINE" "$BACKUP" || { echo "$(red "FATAL:") could not update CLAUDE.md." >&2; exit 1; }
echo "  $BQ_STATUS"
bq_report_kept

# --- 6. Other agents (AGENTS.md + .agents/skills/) --------------------------
if [[ "$AGENTS" != "claude" ]]; then
  section "Setting up other agents (${AGENTS#claude,})"
  bash "$SOURCE/.claude/bequite/bin/bq-mirror.sh" --agents "$AGENTS" || { echo "$(red "FATAL:") the mirror for other agents failed." >&2; exit 1; }
fi

DONE=true
[[ -z "${BEQUITE_UNDO_DIR:-}" ]] && rm -rf "$BQ_UNDO"

# --- 7. Delegate skills (optional) -------------------------------------------
# amElnagdy/delegate-skills (MIT): one skill per agent command-line tool, so this session can hand it a job.
# BeQuite uses them when installed and never copies them into the pack. A failure here never fails the install.
delegate_found=""
# (an automatic update installs BeQuite only, never another author's code)
[[ -n "${BEQUITE_INSTALLED_FROM:-}" ]] && WITH_DELEGATE=false
for t in codex cursor-agent agy opencode copilot aider claude; do
  command -v "$t" >/dev/null 2>&1 && delegate_found="$delegate_found $t"
done
if [[ "$WITH_DELEGATE" == true ]]; then
  section "Delegate skills"
  if [[ -z "$delegate_found" ]]; then
    echo "  no supported agent command-line tool found on the PATH (codex, cursor-agent, agy, opencode, copilot, aider, claude); nothing to install"
  else
    dcmd=(npx --yes skills add amElnagdy/delegate-skills)
    for t in $delegate_found; do
      case "$t" in cursor-agent) dcmd+=(--skill cursor-delegate) ;; *) dcmd+=(--skill "$t-delegate") ;; esac
    done
    dcmd+=(--skill delegate-setup --global --agent claude-code --copy --yes)
    echo "  tools found:$delegate_found"
    if [[ "${BEQUITE_DELEGATE_DRYRUN:-}" == "1" ]]; then
      echo "  dry run, would run: ${dcmd[*]}"
    elif ! command -v npx >/dev/null 2>&1; then
      echo "  $(yellow "npx not found.") Install Node.js, then run: ${dcmd[*]}"
    elif "${dcmd[@]}"; then
      echo "  $(green "delegate skills installed")"
    else
      echo "  $(yellow "warning:") the delegate skills step failed; BeQuite itself is installed. To retry: ${dcmd[*]}" >&2
    fi
  fi
  echo "  These skills are another author's code and run with your agent's permissions: review them before use."
else
  for t in $delegate_found; do
    if [[ "$t" != "claude" ]]; then
      echo
      echo "  Tip: agent command-line tools found here. Delegate skills were skipped (--no-delegate); re-run without it to install them."
      break
    fi
  done
fi

# --- 8. Done ------------------------------------------------------------------
section "BeQuite $BEQUITE_VERSION installed"
echo
echo "  In Claude Code, start with:"
echo "    /bequite        menu: project state + next recommended commands"
echo "    /bequite help   the 14 commands and their modes (also commands.md)"
echo "    /bq-auto \"..\"   autonomous runner; stops only at hard gates"
if [[ "$AGENTS" != "claude" ]]; then
  echo "  In other agents: \$bq-auto (Codex), /bq-auto (Cursor, Antigravity), @bq-auto (OpenCode); AGENTS.md lists them all."
fi
echo "  BeQuite checks for a new official release once per session and installs it (off switch: .bequite/state/UPDATE_SOURCE.md)."
echo
