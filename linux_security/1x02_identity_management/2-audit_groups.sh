#!/bin/bash
awk -F: '$3 >= 1000 {print $1}' "${1:-/etc/passwd}" | while read -r u; do for g in disk docker shadow; do id -nG "$u" 2>/dev/null | tr ' ' '\n' | grep -qx "$g" && echo "$u:$g"; done; done
