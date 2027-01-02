#!/bin/bash
set -- "${1:-localhost}"
until (echo > "/dev/tcp/$1/80") 2>/dev/null; do
    echo "Waiting..."
    sleep 1
done
echo "Service UP!"
