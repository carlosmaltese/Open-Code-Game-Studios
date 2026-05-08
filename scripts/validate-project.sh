#!/usr/bin/env bash
set -euo pipefail

echo "[validate-project] Checking required migration files..."

required=(
  "AGENTS.md"
  ".cursor/rules/project-overview.mdc"
  ".cursor/rules/game-studio-workflow.mdc"
  ".opencode/commands/start.md"
  ".opencode/agents/producer.md"
)

missing=0
for path in "${required[@]}"; do
  if [[ ! -f "$path" ]]; then
    echo "Missing: $path"
    missing=1
  fi
done

if [[ "$missing" -ne 0 ]]; then
  echo "[validate-project] FAILED"
  exit 1
fi

echo "[validate-project] OK"

