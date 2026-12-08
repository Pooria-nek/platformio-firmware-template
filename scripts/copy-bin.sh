#!/usr/bin/env bash
# Copy the built firmware.bin into dist/
# Usage: ./scripts/copy-bin.sh [env-name]

set -euo pipefail

ENV="${1:-esp32dev}"
SRC=".pio/build/${ENV}/firmware.bin"
DEST="dist"

if [[ ! -f "$SRC" ]]; then
  echo "Binary not found: $SRC"
  echo "Run 'pio run' first."
  exit 1
fi

mkdir -p "$DEST"
cp "$SRC" "$DEST/firmware.bin"
echo "Copied to $DEST/firmware.bin"
ls -lh "$DEST/firmware.bin"
