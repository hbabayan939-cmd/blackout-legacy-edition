#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "$(readlink -f -- "${BASH_SOURCE[0]}")")"

printf '\n  DEAD SIGNAL   /   RELAY 07\n\n'

if ! command -v node >/dev/null 2>&1; then
  echo 'Node.js 24 or newer is required. Install Node.js, then run this launcher again.' >&2
  exit 1
fi

node_major="$(node -p 'Number(process.versions.node.split(".")[0])')"
if (( node_major < 24 )); then
  echo "Node.js 24 or newer is required (found $(node --version))." >&2
  exit 1
fi

exec node tests/launch.mjs
