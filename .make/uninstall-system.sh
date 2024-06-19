#!/usr/bin/env bash
set -euo pipefail

BINARY_NAME="${BINARY_NAME:-grc}"
DEST="/usr/local/bin/$BINARY_NAME"

if [ ! -e "$DEST" ]; then
  echo "Not installed: $DEST"
  exit 0
fi

SUDO=""
[ "$(id -u)" -eq 0 ] || [ -w "$(dirname "$DEST")" ] || SUDO="sudo"

$SUDO rm -f "$DEST"
echo "Removed: $DEST"
