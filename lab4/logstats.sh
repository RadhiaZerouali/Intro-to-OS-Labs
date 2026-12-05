#!/bin/bash
if [ $# -ne 1 ] || [ ! -f "$1" ]; then
    echo "Usage: $0 logfile" >&2
    exit 2
fi
echo "Requests: $(wc -l < "$1")"
echo "Top IP: $(cut -d' ' -f2 "$1" | sort | uniq -c | sort -rn | head -n 1 | awk '{print $2 " (" $1 ")"}')"
echo "Errors: $(awk '$5>=400' "$1" | wc -l)"
