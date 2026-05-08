#!/usr/bin/env bash
set -euo pipefail

detect_engine() {
  if [[ -n "${GAME_ENGINE:-}" ]]; then
    echo "${GAME_ENGINE,,}"
    return
  fi

  if find . -maxdepth 3 -type f -name "project.godot" | grep -q .; then
    echo "godot"
    return
  fi

  if find . -maxdepth 4 -type f -name "*.sln" | grep -q . || find . -maxdepth 4 -type f -name "ProjectSettings.asset" | grep -q .; then
    echo "unity"
    return
  fi

  if find . -maxdepth 4 -type f -name "*.uproject" | grep -q .; then
    echo "unreal"
    return
  fi

  echo "generic"
}

ENGINE="$(detect_engine)"
echo "[run-tests] Engine detected: ${ENGINE}"

run_generic() {
  echo "[run-tests][generic] No engine-specific tests configured."
  echo "[run-tests][generic] Skipping safely."
}

run_godot() {
  if command -v godot >/dev/null 2>&1; then
    echo "[run-tests][godot] Running headless script check."
    godot --headless --check-only --quit || {
      echo "[run-tests][godot] check-only failed."
      exit 1
    }
    return
  fi

  if command -v godot4 >/dev/null 2>&1; then
    echo "[run-tests][godot] Running headless script check (godot4)."
    godot4 --headless --check-only --quit || {
      echo "[run-tests][godot] check-only failed."
      exit 1
    }
    return
  fi

  echo "[run-tests][godot] Binary not found (godot/godot4). Skipping safely."
}

run_unity() {
  if command -v unity-editor >/dev/null 2>&1; then
    echo "[run-tests][unity] Unity editor detected. Add project-specific test command in this block."
    echo "[run-tests][unity] Skipping safely for now."
    return
  fi

  if command -v /Applications/Unity/Hub/Editor >/dev/null 2>&1; then
    echo "[run-tests][unity] Unity Hub path pattern detected. Configure exact editor binary per version."
    echo "[run-tests][unity] Skipping safely for now."
    return
  fi

  echo "[run-tests][unity] Unity binary not found. Skipping safely."
}

run_unreal() {
  if command -v RunUAT.sh >/dev/null 2>&1; then
    echo "[run-tests][unreal] RunUAT available. Add project-specific automation test command in this block."
    echo "[run-tests][unreal] Skipping safely for now."
    return
  fi

  echo "[run-tests][unreal] Unreal automation binary not found. Skipping safely."
}

case "${ENGINE}" in
  godot) run_godot ;;
  unity) run_unity ;;
  unreal) run_unreal ;;
  *) run_generic ;;
esac

echo "[run-tests] Completed"
