#!/bin/bash
set -- "${1:-/opt/hr/to_delete.txt}"
while IFS= read -r user || [ -n "$user" ]; do
    user="${user%$'\r'}"
    [ -z "$user" ] && continue
    if id "$user" &>/dev/null; then
        usermod -L "$user" && echo "User $user locked"
    else
        echo "User $user not found"
    fi
done < "$1"
