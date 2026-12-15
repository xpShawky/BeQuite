#!/usr/bin/env bash
# run_case.sh <arm> <case-id> <model|default> <effort|default> <variant> <prompt...>
# variant: std | nosp (superpowers plugin off for this run only)
# Copies the arm to a fresh run folder, runs one headless session there, and saves the event stream.
set -uo pipefail
B="$(cd "$(dirname "$0")" && pwd)"
arm="$1"; case_id="$2"; model="$3"; effort="$4"; variant="$5"; shift 5
prompt="$*"
tag="$model"; [ "$variant" != "std" ] && tag="$model-$variant"
run="$B/runs/$arm--$case_id--$tag"
rm -rf "$run" "$run.jsonl" "$run.err"; mkdir -p "$B/runs"; cp -r "$B/arms/$arm" "$run"
cd "$run"
args=()
[ "$model" != "default" ] && args+=(--model "$model")
[ "$effort" != "default" ] && args+=(--effort "$effort")
[ "$variant" = "nosp" ] && args+=(--settings '{"enabledPlugins":{"superpowers@claude-plugins-official":false}}')
start=$(date +%s)
timeout 1500 claude -p "$prompt" "${args[@]}" \
  --output-format stream-json --verbose \
  --permission-mode acceptEdits --allowedTools "Bash" "Read" "Edit" "Write" "Glob" "Grep" "Skill" "Agent" "TodoWrite" \
  --max-budget-usd 5 > "$run.jsonl" 2> "$run.err"
code=$?
end=$(date +%s)
echo "$(date +%H:%M:%S) $arm $case_id $tag exit=$code wall=$((end-start))s" | tee -a "$B/runs/_done.log"
