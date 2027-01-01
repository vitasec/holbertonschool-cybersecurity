#!/bin/bash
mkdir -p "$1" && chown ":$2" "$1" && chmod 2750 "$1" && printf '%s/*.log {\n    weekly\n    rotate 4\n    missingok\n    create 0640 root %s\n}\n' "$1" "$2" > /etc/logrotate.d/app
