#!/usr/bin/env bash
set -euo pipefail

BINARY_NAME="grc"
CMD_PATH="./grc/cmd/grc"
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
TARGET_DIR="${TARGET_DIR:-$ROOT_DIR/target}"
VERSION="$(git -C "$ROOT_DIR" describe --tags --always --dirty 2>/dev/null || echo dev)"
BUILD_TIME="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
LDFLAGS="-X github.com/carlosrabelo/grc/grc/internal/app.Version=$VERSION -X github.com/carlosrabelo/grc/grc/internal/app.BuildTime=$BUILD_TIME"

mkdir -p "$TARGET_DIR/debug"
cd "$ROOT_DIR"
go build -gcflags="all=-N -l" -ldflags="$LDFLAGS" -o "$TARGET_DIR/debug/$BINARY_NAME" "$CMD_PATH"
echo "Debug binary ready at: $TARGET_DIR/debug/$BINARY_NAME"
