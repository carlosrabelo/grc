#!/usr/bin/env bash
set -euo pipefail

BINARY_NAME="${BINARY_NAME:-grc}"
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
TARGET_DIR="${TARGET_DIR:-$ROOT_DIR/target}"
SRC="$TARGET_DIR/release/$BINARY_NAME"
DEST="/usr/local/bin/$BINARY_NAME"

if [ ! -x "$SRC" ]; then
  echo "error: missing binary: $SRC" >&2
  echo "hint:  run make build-linux first" >&2
  exit 1
fi

SUDO=""
[ "$(id -u)" -eq 0 ] || [ -w "$(dirname "$DEST")" ] || SUDO="sudo"

$SUDO install -D -m 755 "$SRC" "$DEST"
echo "Installed: $DEST"
