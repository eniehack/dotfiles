if (( $+commands[go] )); then
    export GOPATH="$HOME/go"
    export PATH="$PATH:/usr/local/go/bin"
    export PATH="$PATH:$(go env GOPATH)/bin"
fi
