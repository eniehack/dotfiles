if (( $+commands[go] )); then
    export PATH="$(ruby -e 'print Gem.user_dir')/bin:$PATH"
fi
