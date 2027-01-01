#!/bin/bash
# search recursively for hardcoded passwords
grep -Rl "password =" "$1" 2>/dev/null || true
