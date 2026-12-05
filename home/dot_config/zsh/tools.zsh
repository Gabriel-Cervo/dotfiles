# tools.zsh — runtime manager and modern CLI integrations (graceful if absent)

# mise runtime manager (replaces fnm, rbenv, pyenv, etc.)
if (( $+commands[mise] )); then
  eval "$(mise activate zsh)"
fi

# zoxide — smarter cd
if (( $+commands[zoxide] )); then
  eval "$(zoxide init zsh)"
fi

# fzf — fuzzy search keybindings (Ctrl+R history, Ctrl+T files, Alt+C dirs)
if (( $+commands[fzf] )); then
  source <(fzf --zsh)
fi

# eza — modern ls (no Nerd Font icons; pure text/Unicode)
if (( $+commands[eza] )); then
  alias ls='eza --group-directories-first'
  alias ll='eza -l --git --group-directories-first'
  alias la='eza -la --git --group-directories-first'
  alias lt='eza --tree --level=2 --group-directories-first'
fi

# bat — cat with syntax highlighting
if (( $+commands[bat] )); then
  alias cat='bat --paging=never'
fi
