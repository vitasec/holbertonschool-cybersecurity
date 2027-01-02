#!/bin/bash
awk -F: '$3 >= 1000 {print $1}' "${1:-/etc/passwd}" | while read -r u; do for g in $(id -nG "$u" 2>/dev/null); do case "$g" in disk|docker|shadow) echo "$u:$g";; esac; done; done
