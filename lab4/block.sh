#!/bin/bash
if [ $# -ne 1 ]; then
    echo "Usage: $0 IP" >&2
    exit 2
fi
if grep -q "^$1 " "$HOME/lab4/suspects.txt"; then
    echo "$1 is a suspect: BLOCK"
    exit 0
else
    echo "$1 is not a suspect"
    exit 1
fi
