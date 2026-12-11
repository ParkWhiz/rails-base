#!/bin/sh
set -eu

if [ "$(id -u)" -eq 0 ]; then
  SUDO=""
else
  SUDO="sudo"
fi

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

TAR_FILE="${TMP_DIR}/tzdata-latest.tar.gz"

curl --retry 3 -fsSL \
  https://data.iana.org/time-zones/tzdata-latest.tar.gz \
  -o "$TAR_FILE"

tar -xzf "$TAR_FILE" -C "$TMP_DIR"
echo "Building with IANA tzdata version: $(cat "$TMP_DIR/version")"

ZIC_FLAGS=""
if zic --help 2>&1 | grep -q -- "-b "; then
  ZIC_FLAGS="-b fat"
fi

# shellcheck disable=SC2086
$SUDO zic $ZIC_FLAGS -d /usr/share/zoneinfo \
  "$TMP_DIR/africa" \
  "$TMP_DIR/antarctica" \
  "$TMP_DIR/asia" \
  "$TMP_DIR/australasia" \
  "$TMP_DIR/etcetera" \
  "$TMP_DIR/europe" \
  "$TMP_DIR/northamerica" \
  "$TMP_DIR/southamerica" \
  "$TMP_DIR/backward"
