bindkey -v

autoload -Uz promptinit
promptinit

autoload -U compinit
compinit

export HISTFILE="$XDG_DATA_HOME/zsh/history"
export HISTSIZE=1000
export SAVEHIST=100000
setopt hist_ignore_dups
setopt hist_save_no_dups
setopt hist_ignore_all_dups
setopt hist_ignore_space
setopt hist_reduce_blanks
setopt EXTENDED_HISTORY
setopt append_history
setopt share_history
bindkey '^R' history-incremental-search-backward
bindkey '^S' history-incremental-search-forward
bindkey '^P' history-beginning-search-backward
bindkey '^N' history-beginning-search-forward

ZSH_CONFIG="$XDG_CONFIG_HOME/zsh/conf.d"
for file in "$ZSH_CONFIG"/*.zsh(N); do
  source "$file"
done
