#!/bin/bash
f="${1:-/etc/ssh/sshd_config}"
for kv in "PermitRootLogin no" "PasswordAuthentication no" "PubkeyAuthentication yes"; do
    k="${kv%% *}"
    sed -i -E "/^[[:space:]]*#?[[:space:]]*$k[[:space:]]/d" "$f"
    sed -i "1i $kv" "$f"
done
sshd -t -f "$f" && systemctl reload ssh
