if (( $+commands[mise] )); then
    MISE_PATH="$(which mise)"
    eval "$($MISE_PATH activate zsh)"
fi
