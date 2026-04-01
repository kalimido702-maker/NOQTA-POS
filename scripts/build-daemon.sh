#!/usr/bin/env bash
# Build the Go print daemon for all target platforms.
# Output: resources/print-daemon/
#
# Usage:
#   npm run build:daemon           — build for current OS only
#   npm run build:daemon -- --all  — cross-compile for all platforms
#
# Requirements:
#   - Go 1.22+ in PATH
#   - For Windows cross-build on macOS/Linux: GOOS=windows GOARCH=amd64 CGO_ENABLED=1 with mingw-w64
#   - For macOS build on Linux: requires macOS SDK (impractical — build on macOS)

set -euo pipefail

DAEMON_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../print-daemon" && pwd)"
OUTPUT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../resources/print-daemon" && pwd)"
mkdir -p "$OUTPUT_DIR"

echo "==> Building Go print daemon from $DAEMON_DIR"
echo "==> Output: $OUTPUT_DIR"

# Ensure dependencies are downloaded and go.sum is up-to-date
cd "$DAEMON_DIR"
go mod download
go mod tidy

BUILD_ALL=false
for arg in "$@"; do
  [[ "$arg" == "--all" ]] && BUILD_ALL=true
done

build() {
  local GOOS="$1"
  local GOARCH="$2"
  local CGO="$3"
  local OUT="$4"

  echo "--> $GOOS/$GOARCH  →  $OUT"
  env GOOS="$GOOS" GOARCH="$GOARCH" CGO_ENABLED="$CGO" \
    go build -trimpath -ldflags="-s -w" -o "$OUTPUT_DIR/$OUT" .
}

if $BUILD_ALL; then
  build "windows" "amd64" "0" "print-daemon.exe"
  build "darwin"  "amd64" "0" "print-daemon-mac-x64"
  build "darwin"  "arm64" "0" "print-daemon-mac-arm64"
  build "linux"   "amd64" "0" "print-daemon-linux"
  echo "==> All builds done"
else
  case "$(uname -s)" in
    Darwin*)
      ARCH="$(uname -m)"
      [[ "$ARCH" == "arm64" ]] && \
        build "darwin" "arm64" "0" "print-daemon-mac" || \
        build "darwin" "amd64" "0" "print-daemon-mac"
      ;;
    Linux*)
      build "linux" "amd64" "0" "print-daemon-linux"
      ;;
    CYGWIN*|MINGW*|MSYS*)
      build "windows" "amd64" "0" "print-daemon.exe"
      ;;
    *)
      echo "Unknown OS — building for linux/amd64"
      build "linux" "amd64" "0" "print-daemon-linux"
      ;;
  esac
  echo "==> Build done"
fi

ls -lh "$OUTPUT_DIR/"
