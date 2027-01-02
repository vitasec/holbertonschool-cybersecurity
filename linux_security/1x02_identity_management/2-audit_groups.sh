#!/bin/bash
while IFS=: read -r user _ uid _; do
    [ "$uid" -ge 1000 ] 2>/dev/null || continue
    for g in $(id -nG "$user" 2>/dev/null); do
        case "$g" in disk|docker|shadow) echo "$user:$g";; esac
    done
done < "${1:-/etc/passwd}"
