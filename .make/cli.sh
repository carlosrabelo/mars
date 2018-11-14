#!/usr/bin/env bash
set -euo pipefail

JAR_FILE="$1"
ARGS="$2"

cd "$(dirname "$0")/.."

if [ -z "$ARGS" ]; then
  echo "Usage: make cli ARGS=\"program.asm [program2.asm ...]\""
  exit 1
fi

java -jar "$JAR_FILE" $ARGS
