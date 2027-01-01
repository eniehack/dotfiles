#!/bin/sh

LOCAL_BIN_DIR="$HOME/.local/bin"
mkdir -p "$LOCAL_BIN_DIR"
curl -o "$LOCAL_BIN_DIR/mitamae" -sSL https://github.com/itamae-kitchen/mitamae/releases/latest/download/mitamae-aarch64-darwin
chmod +x "$LOCAL_BIN_DIR/mitamae"
