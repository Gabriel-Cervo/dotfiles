# options.zsh — sensible zsh shell options

setopt AUTO_CD              # type a directory name to cd into it
setopt AUTO_PUSHD           # push previous directory onto the directory stack
setopt PUSHD_IGNORE_DUPS    # avoid duplicate entries in directory stack
setopt PUSHD_SILENT         # do not print directory stack after pushd/popd
setopt INTERACTIVE_COMMENTS # allow # comments in interactive commands
setopt EXTENDED_GLOB        # enable #, ~, ^ pattern matching
setopt COMPLETE_IN_WORD     # allow completion from within a word
setopt ALWAYS_TO_END        # move cursor to end of word after completion
setopt NO_BEEP              # disable terminal bell
