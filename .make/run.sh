#!/usr/bin/env bash
set -euo pipefail

JAR_FILE="$1"

cd "$(dirname "$0")/.."

java -jar "$JAR_FILE"
