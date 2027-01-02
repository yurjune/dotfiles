#!/bin/bash
# Claude Code status line: project folder | session name (max 20 chars) | model | context tokens used (percent)
input=$(cat)

name=$(jq -r '.session_name // "" | if length > 20 then .[:19] + "…" else . end' <<<"$input")

dir=$(jq -r '.workspace.project_dir // .cwd // "" | split("/") | last // ""' <<<"$input")

model=$(jq -r '.model.display_name // .model.id // "?"' <<<"$input")
used=$(jq -r '
  .context_window.current_usage as $u
  | if $u then ($u.input_tokens // 0) + ($u.cache_creation_input_tokens // 0) + ($u.cache_read_input_tokens // 0)
    else empty end' <<<"$input")
size=$(jq -r '.context_window.context_window_size // empty' <<<"$input")
pct=$(jq -r '.context_window.used_percentage // empty' <<<"$input")

fmt() { awk -v n="$1" 'BEGIN { if (n >= 1000) printf "%.1fk", n/1000; else printf "%d", n }'; }

if [ -n "$dir" ]; then printf '\033[32m%s\033[0m | ' "$dir"; fi
if [ -n "$name" ]; then printf '\033[33m%s\033[0m | ' "$name"; fi
printf '\033[36m%s\033[0m' "$model"

if [ -n "$used" ] && [ -n "$size" ]; then
  [ -z "$pct" ] && pct=$(awk -v u="$used" -v s="$size" 'BEGIN { printf "%d", u*100/s }')
  printf ' | \033[35m%s (%s%%)\033[0m' "$(fmt "$used")" "${pct%.*}"
else
  printf ' | \033[35m0 tokens\033[0m'
fi
