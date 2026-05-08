#!/usr/bin/env bash
set -euo pipefail

echo "[check-docs] Checking core docs..."

required=(
  "AGENTS.md"
  "MIGRATION.md"
  "CONVERSION_AUDIT.md"
)

missing=0
for path in "${required[@]}"; do
  if [[ ! -f "$path" ]]; then
    echo "Missing doc: $path"
    missing=1
  fi
done

if [[ "$missing" -ne 0 ]]; then
  echo "[check-docs] FAILED"
  exit 1
fi

echo "[check-docs] OK"

