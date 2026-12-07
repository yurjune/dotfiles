#!/bin/bash
# Claude Code status line: model | context tokens used / window (percent)
input=$(cat)

model=$(jq -r '.model.display_name // .model.id // "?"' <<<"$input")
used=$(jq -r '
  .context_window.current_usage as $u
  | if $u then ($u.input_tokens // 0) + ($u.cache_creation_input_tokens // 0) + ($u.cache_read_input_tokens // 0)
    else empty end' <<<"$input")
size=$(jq -r '.context_window.context_window_size // empty' <<<"$input")
pct=$(jq -r '.context_window.used_percentage // empty' <<<"$input")
week=$(jq -r '.rate_limits.seven_day.used_percentage // empty' <<<"$input")

fmt() { awk -v n="$1" 'BEGIN { if (n >= 1000) printf "%.1fk", n/1000; else printf "%d", n }'; }

if [ -n "$used" ] && [ -n "$size" ]; then
  [ -z "$pct" ] && pct=$(awk -v u="$used" -v s="$size" 'BEGIN { printf "%d", u*100/s }')
  printf '\033[36m%s\033[0m | %s / %s (%s%%)' "$model" "$(fmt "$used")" "$(fmt "$size")" "${pct%.*}"
else
  printf '\033[36m%s\033[0m | 0 tokens' "$model"
fi

if [ -n "$week" ]; then printf ' | 주간 잔여 %s%%' "$(awk -v u="$week" 'BEGIN { r = 100 - u; if (r < 0) r = 0; printf "%.0f", r }')"; fi
