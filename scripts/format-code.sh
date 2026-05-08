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
echo "[format-code] Engine detected: ${ENGINE}"

format_generic() {
  echo "[format-code][generic] No engine-specific formatter configured."
  echo "[format-code][generic] Skipping safely."
}

format_godot() {
  if command -v gdformat >/dev/null 2>&1; then
    echo "[format-code][godot] Running gdformat on workspace."
    gdformat .
    return
  fi

  echo "[format-code][godot] gdformat not found. Skipping safely."
}

format_unity() {
  if command -v dotnet >/dev/null 2>&1; then
    echo "[format-code][unity] dotnet detected. Add project-specific format command in this block."
    echo "[format-code][unity] Skipping safely for now."
    return
  fi

  echo "[format-code][unity] dotnet not found. Skipping safely."
}

format_unreal() {
  if command -v clang-format >/dev/null 2>&1; then
    echo "[format-code][unreal] clang-format detected. Add target file selection in this block."
    echo "[format-code][unreal] Skipping safely for now."
    return
  fi

  echo "[format-code][unreal] clang-format not found. Skipping safely."
}

case "${ENGINE}" in
  godot) format_godot ;;
  unity) format_unity ;;
  unreal) format_unreal ;;
  *) format_generic ;;
esac

echo "[format-code] Completed"
