#!/usr/bin/env bash
set -euo pipefail

repo="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
output="${1:-$repo/dist/DEAD-SIGNAL-Linux.tar.gz}"
output_dir="$(dirname -- "$output")"
mkdir -p -- "$output_dir"
output="$(cd -- "$output_dir" && pwd)/$(basename -- "$output")"

stage="$(mktemp -d)"
trap 'rm -rf -- "$stage"' EXIT
game="$stage/DEAD-SIGNAL-Linux"
mkdir -p -- "$game/tests"
cp -a "$repo/index.html" "$repo/style.css" "$repo/START_DEAD_SIGNAL.sh" \
  "$repo/src" "$repo/vendor" "$repo/LICENSE" "$repo/NOTICE" "$repo/README.md" "$game/"
cp -a "$repo/tests/server.mjs" "$repo/tests/launch.mjs" "$game/tests/"

tar -czf "$output" -C "$stage" DEAD-SIGNAL-Linux
printf 'Created %s\n' "$output"
