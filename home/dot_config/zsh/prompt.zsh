# prompt.zsh — Starship prompt (skipped on dumb terminals)

if [[ "$TERM" != "dumb" ]] && (( $+commands[starship] )); then
  eval "$(starship init zsh)"
fi
