#!/bin/sh
set -eu

if ! command -v jj >/dev/null 2>&1; then
    echo "Jujutsu is missing. Check your VS Code default Features setting." >&2
    exit 1
fi

jj config set --user working-copy.exec-bit-change ignore
jj config set --user working-copy.eol-conversion none
