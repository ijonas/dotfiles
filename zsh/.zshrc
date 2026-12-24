# Homebrew (must be early for pyenv, starship, etc.)
eval "$(/opt/homebrew/bin/brew shellenv)"

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
COMPLETION_WAITING_DOTS="true"

# Oh My Zsh is installed by bin/install. Keep startup usable when it is absent.
# Completion dirs must be on fpath before Oh My Zsh runs compinit (once).
fpath=("$HOME/.docker/completions" $fpath)
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME=""
plugins=(git)
if [[ -r "$ZSH/oh-my-zsh.sh" ]]; then
    source "$ZSH/oh-my-zsh.sh"
fi

# User configuration

HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi
export EDITOR="nvim"

if [[ -e ~/.secret-env ]]; then
    source ~/.secret-env
fi

# pyenv: shims only. virtualenv-init is omitted because its hook runs before every prompt.
export PYENV_ROOT="$HOME/.pyenv"
if command -v pyenv >/dev/null 2>&1; then
    eval "$(pyenv init - --no-rehash zsh)"
fi
if [[ -e ~/.aliases ]]; then
    source ~/.aliases
fi
if [[ -e ~/dotfiles/julia ]]; then
    source ~/dotfiles/julia
fi
if [[ -e ~/dotfiles/golang ]]; then
    source ~/dotfiles/golang
fi
if [[ -e ~/dotfiles/path ]]; then
    source ~/dotfiles/path
fi
if [[ -e ~/dotfiles/k0s ]]; then
    source ~/dotfiles/k0s
fi
if [[ -e ~/dotfiles/aws ]]; then
    source ~/dotfiles/aws
fi

if command -v starship >/dev/null 2>&1; then
    eval "$(starship init zsh)"
fi

# Added by Windsurf - Next
export PATH="/Users/ijonas/.codeium/windsurf/bin:$PATH"

export NVM_DIR="$HOME/.nvm"
# Load nvm on first use; the default Node is put on PATH directly further down.
nvm() {
    unfunction nvm
    source "$NVM_DIR/nvm.sh" --no-use
    [[ -s "$NVM_DIR/bash_completion" ]] && source "$NVM_DIR/bash_completion"
    nvm "$@"
}

# bun completions
[ -s "/Users/ijonas/.bun/_bun" ] && source "/Users/ijonas/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# macOS: mise
eval "$(/opt/homebrew/bin/mise activate)" 2>/dev/null

# Linux: Google Cloud SDK
if [ -f '/home/ijonas/proj/shapeshifters/google-cloud-sdk/path.zsh.inc' ]; then . '/home/ijonas/proj/shapeshifters/google-cloud-sdk/path.zsh.inc'; fi
if [ -f '/home/ijonas/proj/shapeshifters/google-cloud-sdk/completion.zsh.inc' ]; then . '/home/ijonas/proj/shapeshifters/google-cloud-sdk/completion.zsh.inc'; fi

CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1

# Prefer package-manager OpenCode; retain the standalone install as a fallback.
# Remove inherited copies before appending so reloading also fixes existing PATHs.
path=("${(@)path:#$HOME/.opencode/bin}" "$HOME/.opencode/bin")

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/ijonas/proj/google-cloud-sdk/path.zsh.inc' ]; then . '/Users/ijonas/proj/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/Users/ijonas/proj/google-cloud-sdk/completion.zsh.inc' ]; then . '/Users/ijonas/proj/google-cloud-sdk/completion.zsh.inc'; fi
export PATH="$HOME/.plamen:$PATH"

# Hermes Agent — ensure ~/.local/bin is on PATH
export PATH="$HOME/.local/bin:$PATH"

# Keep nvm's selected Node ahead of tools that prepend their own node binaries.
if [[ -r "$NVM_DIR/alias/default" ]]; then
    _node_bins=("$NVM_DIR"/versions/node/v${$(<"$NVM_DIR/alias/default")#v}*/bin(N/nOn))
    if (( $#_node_bins )); then
        path=("$_node_bins[1]" "${(@)path:#$NVM_DIR/versions/node/*}")
        export NVM_BIN="$_node_bins[1]"
    fi
    unset _node_bins
fi
# >>> plamen toolchain PATH >>>
export PATH="/Users/ijonas/.foundry/bin:/Users/ijonas/go/bin:/Users/ijonas/bin:/Users/ijonas/.cargo/bin:/Users/ijonas/.local/bin:/Users/ijonas/.local/share/solana/install/active_release/bin:/Users/ijonas/.avm/bin:/Users/ijonas/.npm-global/bin:/Users/ijonas/.aptoscli/bin:$PATH"
# <<< plamen toolchain PATH <<<

# Per-company Claude Code profiles (see ~/dotfiles/claude-profiles, `cprofile help`)
[ -f "$HOME/.config/claude-profiles/claude-profiles.zsh" ] && source "$HOME/.config/claude-profiles/claude-profiles.zsh"

# Added by Kiri: its docker and kiri commands (kiri setup --uninstall removes this)
case ":$PATH:" in *":$HOME/.kiri/bin:"*) ;; *) export PATH="$PATH:$HOME/.kiri/bin" ;; esac

# Ring: run a Ring function from the nearest workspace's .ring/ (needs Homebrew bash 5)
ring() {
  local d=$PWD
  while [[ $d != / && ! -f $d/.ring/scripts/ring.sh ]]; do d=${d:h}; done
  [[ -f $d/.ring/scripts/ring.sh ]] || { echo "ring: no .ring/ found" >&2; return 2; }
  /opt/homebrew/bin/bash "$d/.ring/scripts/ring.sh" "ring-$@"
}
