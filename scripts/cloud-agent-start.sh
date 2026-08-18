#!/usr/bin/env bash
set -euo pipefail

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "Repository checkout is not available" >&2
  exit 1
fi

if [[ ! -f public/index.html ]]; then
  echo "Run ./scripts/cloud-agent-install.sh before starting" >&2
  exit 1
fi

node --version >/dev/null
python3 --version >/dev/null

echo "Environment ready"
