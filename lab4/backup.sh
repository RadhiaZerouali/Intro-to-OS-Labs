#!/bin/bash
if [ $# -eq 0 ]; then
    echo "Usage: $0 folder..." >&2
    exit 1
fi
mkdir -p "$HOME/backups"
count=0
for dir in "$@"; do
    if [ -d "$dir" ]; then
        if tar -czf "$HOME/backups/$(basename "$dir").tar.gz" "$dir"; then
            count=$((count + 1))
        fi
    fi
done
echo "$count folder(s) archived"
[ "$count" -gt 0 ]
