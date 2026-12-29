#!/usr/bin/env bash
set -euo pipefail
URL=${1:-https://theegget.github.io/APT}
URL=${URL%/}
TMP=$(mktemp)
trap 'rm -f "$TMP"' EXIT
wget -O "$TMP" "$URL/tc.gpg"
gpg --show-keys --fingerprint "$TMP"
read -r -p 'Does this match the official TC signing key fingerprint? [y/N] ' answer
[[ "$answer" == y || "$answer" == Y ]] || exit 1
sudo install -D -m 0644 "$TMP" /etc/apt/keyrings/tc.gpg
printf 'deb [signed-by=/etc/apt/keyrings/tc.gpg] %s/ ./\n' "$URL" | sudo tee /etc/apt/sources.list.d/tc.list
sudo apt update
