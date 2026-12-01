# all them history configurations
HISTFILE="$HOME/.zsh_history"
HISTSIZE=2000
SAVEHIST=2000
export VISUAL=vim
export EDITOR="$VISUAL"

setopt BANG_HIST                 # Treat the '!' character specially during expansion.
setopt EXTENDED_HISTORY          # Write the history file in the ":start:elapsed;command" format.
setopt INC_APPEND_HISTORY        # Write to the history file immediately, not when the shell exits.
setopt SHARE_HISTORY             # Share history between all sessions.
setopt HIST_EXPIRE_DUPS_FIRST    # Expire duplicate entries first when trimming history.
setopt HIST_IGNORE_DUPS          # Don't record an entry that was just recorded again.
setopt HIST_IGNORE_ALL_DUPS      # Delete old recorded entry if new entry is a duplicate.
setopt HIST_FIND_NO_DUPS         # Do not display a line previously found.
setopt HIST_IGNORE_SPACE         # Don't record an entry starting with a space.
setopt HIST_SAVE_NO_DUPS         # Don't write duplicate entries in the history file.
setopt HIST_REDUCE_BLANKS        # Remove superfluous blanks before recording entry.
setopt HIST_VERIFY               # Don't execute immediately upon history expansion.
setopt HIST_BEEP                 # Beep when accessing nonexistent history.

# jazzing everything up
PROMPT='%n%f@%m %~%f %# '
RPROMPT='%t'

export LSCOLORS=AxFxhxhxBxhxhxababagacBd
export CLICOLOR=1

# test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"


# aliases for colorls
#alias lc='colorls -lA --sd'
#alias ls='colorls'

#alias ll='colorls -l'

alias tkp="tmux kill-pane"
alias tkw="tmux kill-window"

# look at pickle file
#alias pvw="python3 -mpickle "

# Replace ".bash" with your shell if you're not using bash
# Possible values are: setup.bash, setup.sh, setup.zsh

bindkey -v
bindkey '^R' history-incremental-search-backward

# zsh builtin autocomplete
autoload -Uz compinit && compinit

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
export NVM_DIR="$([ -z "${XDG_CONFIG_HOME-}" ] && printf %s "${HOME}/.nvm" || printf %s "${XDG_CONFIG_HOME}/nvm")"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

export CLAUDE_CODE_USE_BEDROCK=1

export PATH="$HOME/.local/bin:$PATH"


# AWN Claude Code - managed by setup_claudecode_llmgateway.sh
source "$HOME/.config/awn-claudecode-support/shell.include"

source ~/.apikeys
