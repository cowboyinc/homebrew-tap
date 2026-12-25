#!/usr/bin/env bash
# check-cowboy.sh FORMULA KEYS: fails unless every archive that FORMULA
# installs is one of its Cowboy CLI release, with the checksum that Cowboy
# signed. KEYS is a directory with the public keys, one PEM file each.
# Needs OpenSSL 3.5 or later for ML-DSA-65.
set -euo pipefail

formula=$(realpath "$1")
keys=$(realpath "$2")
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work"

version=$(sed -nE 's/^  version "([0-9]+\.[0-9]+\.[0-9]+)"$/\1/p' "$formula")
release="https://github.com/cowboyinc/cowboy-cli/releases/download/cli-v${version:?the formula has no version}"
curl -fsSL --retry 3 --remote-name-all "$release/SHA256SUMS" "$release/SHA256SUMS.sig"

signed=
for key in "$keys"/*.pem; do
  if openssl pkeyutl -verify -pubin -inkey "$key" -rawin -in SHA256SUMS -sigfile SHA256SUMS.sig; then signed=yes; fi
done
[ -n "$signed" ] || { echo "SHA256SUMS of cli-v$version is not signed with a key of Cowboy's" >&2; exit 1; }

# Each url with the sha256 that follows it, as a line of SHA256SUMS.
awk -F'"' -v release="$release/" '
  $1 ~ /^ *url $/ { url = $2; if (index(url, release) != 1) { print "not of this release: " url; next } }
  $1 ~ /^ *sha256 $/ { print $2 "  " substr(url, length(release) + 1); url = "" }
' "$formula" | sort > installed
sort SHA256SUMS | diff - installed || { echo "the formula does not have the signed checksums" >&2; exit 1; }
echo "cowboy $version has the signed checksums"
