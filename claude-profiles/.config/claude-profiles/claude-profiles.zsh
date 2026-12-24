# Pick the Claude Code profile (account) from the folder `claude` is started in.
# Mapping lives in ~/.config/claude-profiles/profiles.conf; see `cprofile help`.
#
# An explicit CLAUDE_CONFIG_DIR in the environment always wins.
# Bypass the wrapper entirely with `command claude`.
claude() {
  if [[ -z ${CLAUDE_CONFIG_DIR-} ]] && (( $+commands[cprofile] )); then
    local cfg
    cfg=$(cprofile config-dir 2>/dev/null)
    if [[ -n $cfg && $cfg != "$HOME/.claude" ]]; then
      CLAUDE_CONFIG_DIR=$cfg command claude "$@"
      return
    fi
  fi
  command claude "$@"
}
