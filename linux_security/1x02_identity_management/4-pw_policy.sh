#!/bin/bash
dpkg -s "$1" >/dev/null 2>&1 || apt-get install -y "$1" >/dev/null 2>&1
grep -q pam_pwquality.so "$2" && sed -i -E '/pam_pwquality\.so/ { s/[[:space:]]+(minlen|minclass)=[^[:space:]]+//g; s/$/ minlen=12 minclass=3/ }' "$2" || sed -i '1i password requisite pam_pwquality.so retry=3 minlen=12 minclass=3' "$2"
