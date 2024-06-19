#!/usr/bin/env bash
set -euo pipefail

BINARY_NAME="grc"
CMD_PATH="./grc/cmd/grc"
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
TARGET_DIR="${TARGET_DIR:-$ROOT_DIR/target}"
VERSION="$(git -C "$ROOT_DIR" describe --tags --always --dirty 2>/dev/null || echo dev)"
BUILD_TIME="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
LDFLAGS="-s -w -X github.com/carlosrabelo/grc/grc/internal/app.Version=$VERSION -X github.com/carlosrabelo/grc/grc/internal/app.BuildTime=$BUILD_TIME"

mkdir -p "$TARGET_DIR/release"
cd "$ROOT_DIR"
CGO_ENABLED=0 GOOS=linux go build -trimpath -ldflags="$LDFLAGS" -o "$TARGET_DIR/release/$BINARY_NAME" "$CMD_PATH"
echo "Release binary ready at: $TARGET_DIR/release/$BINARY_NAME"
