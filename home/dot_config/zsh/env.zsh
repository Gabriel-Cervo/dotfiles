# env.zsh — deduplicated PATH and environment setup

# Automatically keep PATH entries unique
typeset -U path PATH fpath FPATH

# Ensure Homebrew is on PATH even in non-login interactive shells
if (( ! $+commands[brew] )); then
  if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  elif [[ -x /usr/local/bin/brew ]]; then
    eval "$(/usr/local/bin/brew shellenv)"
  fi
fi

# User-local bin
[[ -d "$HOME/.local/bin" ]] && path=("$HOME/.local/bin" $path)

# Optional app CLIs (only added if present on this machine)
[[ -d "/Applications/Obsidian.app/Contents/MacOS" ]] && \
  path=($path "/Applications/Obsidian.app/Contents/MacOS")

# fzf default search using fd when available
if (( $+commands[fd] )); then
  export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
  export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
fi
