# history.zsh — shared, clean zsh history

HISTSIZE=100000
SAVEHIST=100000
HISTFILE="$HOME/.zsh_history"

setopt SHARE_HISTORY        # share history across sessions in real time
setopt HIST_IGNORE_ALL_DUPS # remove older duplicate entries from history
setopt HIST_FIND_NO_DUPS    # do not display duplicates when searching history
setopt HIST_IGNORE_SPACE    # ignore commands prefixed with a space
setopt HIST_REDUCE_BLANKS   # strip superfluous whitespace from commands
setopt HIST_VERIFY          # show expanded !! history commands before running
