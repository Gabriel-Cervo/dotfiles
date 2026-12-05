# completions.zsh — fast cached zsh completion system

() {
  local cache_dir="${XDG_CACHE_HOME:-$HOME/.cache}/zsh"
  local comp_dir="$cache_dir/completions"
  local zcompdump="$cache_dir/zcompdump"
  mkdir -p "$comp_dir"

  # Cache rex completions (only regenerates when rex binary updates)
  if (( $+commands[rex] )); then
    local rex_comp="$comp_dir/_rex"
    if [[ ! -f "$rex_comp" || "$commands[rex]" -nt "$rex_comp" ]]; then
      rex completion zsh > "$rex_comp" 2>/dev/null
    fi
  fi

  # Register completion directories before compinit
  [[ -d "$HOME/.zsh/plugins/zsh-completions/src" ]] && \
    fpath=("$HOME/.zsh/plugins/zsh-completions/src" $fpath)
  fpath=("$comp_dir" $fpath)

  if [[ -d /opt/homebrew/share/zsh/site-functions ]]; then
    fpath=(/opt/homebrew/share/zsh/site-functions $fpath)
  elif [[ -d /usr/local/share/zsh/site-functions ]]; then
    fpath=(/usr/local/share/zsh/site-functions $fpath)
  fi

  autoload -Uz compinit
  # Rebuild zcompdump only once every 24h; use fast cached load otherwise
  local -a stale=( ${zcompdump}(Nmh+24) )
  if [[ ! -f "$zcompdump" || ${#stale} -gt 0 ]]; then
    compinit -u -d "$zcompdump"
  else
    compinit -C -d "$zcompdump"
  fi
}

# Interactive selection menu with arrow keys and colors
zstyle ':completion:*' menu select
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# Case- and hyphen-insensitive completion
zstyle ':completion:*' matcher-list \
  'm:{a-zA-Z}={A-Za-z}' \
  'r:|[._-]=* r:|=*' \
  'l:|=* r:|=*'

# Group completion matches by category
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{yellow}-- %d --%f'
