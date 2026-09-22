#!/bin/zsh
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
ICONSET="$ROOT_DIR/TokenCostCalc/Resources/AppIcon.iconset"
ICNS="$ROOT_DIR/TokenCostCalc/Resources/AppIcon.icns"

rm -rf "$ICONSET" "$ICNS"
swiftc "$ROOT_DIR/Scripts/GenerateAppIcon.swift" -o "$ROOT_DIR/.build/generate-app-icon"
"$ROOT_DIR/.build/generate-app-icon" "$ROOT_DIR/TokenCostCalc/Resources"
iconutil -c icns "$ICONSET" -o "$ICNS"
rm -rf "$ICONSET"

printf 'Generated app icon: %s\n' "$ICNS"
