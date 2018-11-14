#!/usr/bin/env bash
set -euo pipefail

BUILD_DIR="$1"
JAR_FILE="$2"

cd "$(dirname "$0")/.."

rm -rf "$BUILD_DIR" "$JAR_FILE"
echo "Removed $BUILD_DIR/ and $JAR_FILE"
