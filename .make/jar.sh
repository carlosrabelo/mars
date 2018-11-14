#!/usr/bin/env bash
set -euo pipefail

JAR_FILE="$1"
BUILD_DIR="$2"

cd "$(dirname "$0")/.."

# Copy resource files into build dir so they're available in the JAR classpath
cp -r Config.properties Syscall.properties Settings.properties PseudoOps.txt *.xml "$BUILD_DIR/" 2>/dev/null || true
cp -r help images "$BUILD_DIR/" 2>/dev/null || true

echo "Creating $JAR_FILE..."
jar cfe "$JAR_FILE" Mars -C "$BUILD_DIR" .
echo "Done: $JAR_FILE"
