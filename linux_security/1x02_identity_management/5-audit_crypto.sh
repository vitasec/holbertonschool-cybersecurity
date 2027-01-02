#!/bin/bash
# list users with MD5 password hashes
awk -F: '$2~/^\$1\$/ {print $1}' "$1"
