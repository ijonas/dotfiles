#!/bin/bash
# Claude Code status line: company › project/subfolder │ model │ context.
# Company mapping comes from ~/.config/claude-profiles/profiles.conf via cprofile.
input=$(cat)
IFS=$'\t' read -r proj cur model ctx < <(echo "$input" | jq -r '[
  (.workspace.project_dir // .cwd // ""),
  (.workspace.current_dir // .cwd // ""),
  (.model.display_name // ""),
  ((.context_window.used_percentage // "") | tostring)
] | @tsv')

CP="$HOME/.local/bin/cprofile"
esc=$'\033'; reset="${esc}[0m"; dim="${esc}[2m"; bold="${esc}[1m"

loc=""; warn=""
if line=$("$CP" resolve "$cur" 2>/dev/null) || line=$("$CP" resolve "$proj" 2>/dev/null); then
  IFS=$'\t' read -r name root _cfg colour <<<"$line"
  case "$cur/" in
    "$root"/*) rel="${cur#"$root"}" ;;
    *) pcur=$(cd "$cur" 2>/dev/null && pwd -P); proot=$(cd "$root" 2>/dev/null && pwd -P)
       rel="${pcur#"$proot"}" ;;
  esac
  rel="${rel#/}"
  loc="${esc}[38;5;${colour}m${bold}● ${name}${reset}"
  [ -n "$rel" ] && loc="$loc ${dim}›${reset} ${esc}[38;5;${colour}m${rel}${reset}"
  # Warn when this session's account is not the folder's company.
  active=$("$CP" active-name 2>/dev/null)
  if [ "${active:-}" != "$name" ]; then
    warn=" ${esc}[1;31m⚠ account: ${active:-${CLAUDE_CONFIG_DIR:-~/.claude}}${reset}"
  fi
else
  active=$("$CP" active-name 2>/dev/null)
  loc="${dim}○ ${active:-no company}${reset} ${cur/#$HOME/~}"
fi

out="$loc$warn"
[ -n "$model" ] && out="$out ${dim}│${reset} $model"
[ -n "$ctx" ] && [ "$ctx" != "null" ] && out="$out ${dim}│ ctx ${ctx%.*}%${reset}"
printf '%s' "$out"
