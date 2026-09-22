#!/bin/zsh
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
APP_NAME="Token Cost Calc"
PRODUCT_NAME="TokenCostCalc"
BUILD_DIR="$ROOT_DIR/build"
APP_BUNDLE="$BUILD_DIR/$APP_NAME.app"
DMG_PATH="$BUILD_DIR/TokenCostCalc-1.1.0-arm64.dmg"

cd "$ROOT_DIR"

swift build -c release
BIN_PATH="$(swift build -c release --show-bin-path)/$PRODUCT_NAME"

if [[ ! -x "$BIN_PATH" ]]; then
  echo "Release executable missing: $BIN_PATH" >&2
  exit 1
fi

if [[ ! -f "$ROOT_DIR/TokenCostCalc/Resources/AppIcon.icns" ]]; then
  echo "AppIcon.icns is missing. Run Scripts/generate-app-icon.sh first." >&2
  exit 1
fi

rm -rf "$APP_BUNDLE"
mkdir -p "$APP_BUNDLE/Contents/MacOS"
mkdir -p "$APP_BUNDLE/Contents/Resources"

cp "$BIN_PATH" "$APP_BUNDLE/Contents/MacOS/$PRODUCT_NAME"
cp "$ROOT_DIR/Packaging/Info.plist" "$APP_BUNDLE/Contents/Info.plist"
cp "$ROOT_DIR/TokenCostCalc/Resources/AppIcon.icns" "$APP_BUNDLE/Contents/Resources/AppIcon.icns"
ditto "$ROOT_DIR/TokenCostCalc/Resources/en.lproj" "$APP_BUNDLE/Contents/Resources/en.lproj"
ditto "$ROOT_DIR/TokenCostCalc/Resources/zh-Hans.lproj" "$APP_BUNDLE/Contents/Resources/zh-Hans.lproj"

codesign --force --deep --sign - "$APP_BUNDLE"
codesign --verify --deep --strict --verbose=2 "$APP_BUNDLE"
plutil -lint "$APP_BUNDLE/Contents/Info.plist"

rm -f "$DMG_PATH"
hdiutil create \
  -volname "$APP_NAME" \
  -srcfolder "$APP_BUNDLE" \
  -ov \
  -format UDZO \
  "$DMG_PATH"

printf '\nBuilt application: %s\nBuilt disk image:  %s\n' "$APP_BUNDLE" "$DMG_PATH"
