# Token Cost Calc

A lightweight macOS menu bar app for calculating token/credit costs in USD and CNY.

![macOS](https://img.shields.io/badge/macOS-13.0+-orange)
![Swift](https://img.shields.io/badge/Swift-5.9-orange)
![License](https://img.shields.io/badge/License-MIT-green)

## Features

- **Menu Bar Native** — Lives in your macOS menu bar, no Dock icon
- **Instant Calculation** — Enter purchase amount, tokens received, and tokens used to get real-time cost breakdown
- **USD & CNY** — Supports both currencies with automatic conversion (1 USD = 7.25 CNY)
- **Plan Saving** — Save your subscription plan once, auto-loads on every launch
- **Launch at Login** — Optional auto-start on system boot
- **Localized** — English and Simplified Chinese (auto-detects system language)
- **Lightweight** — Pure SwiftUI, ~100KB app size

## Screenshot

Click the `$` icon in your menu bar to open the calculator panel.

## Requirements

- macOS 13.0 (Ventura) or later
- Apple Silicon or Intel Mac

## Build from Source

```bash
git clone https://github.com/CYTE-LAB/token-cost-calculator.git
cd token-cost-calculator
swift build -c release
```

The built binary will be at `.build/release/TokenCostCalc`.

### Create .app Bundle

```bash
mkdir -p "build/Token Cost Calc.app/Contents/MacOS"
mkdir -p "build/Token Cost Calc.app/Contents/Resources/en.lproj"
mkdir -p "build/Token Cost Calc.app/Contents/Resources/zh-Hans.lproj"

cp .build/release/TokenCostCalc "build/Token Cost Calc.app/Contents/MacOS/TokenCostCalc"
cp TokenCostCalc/Resources/en.lproj/Localizable.strings "build/Token Cost Calc.app/Contents/Resources/en.lproj/"
cp TokenCostCalc/Resources/zh-Hans.lproj/Localizable.strings "build/Token Cost Calc.app/Contents/Resources/zh-Hans.lproj/"
```

Create `build/Token Cost Calc.app/Contents/Info.plist`:
```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleExecutable</key>
    <string>TokenCostCalc</string>
    <key>CFBundleIdentifier</key>
    <string>com.cytelab.TokenCostCalc</string>
    <key>CFBundleName</key>
    <string>Token Cost Calc</string>
    <key>CFBundleVersion</key>
    <string>1.0.0</string>
    <key>CFBundleShortVersionString</key>
    <string>1.0.0</string>
    <key>LSMinimumSystemVersion</key>
    <string>13.0</string>
    <key>LSUIElement</key>
    <true/>
    <key>CFBundleDevelopmentRegion</key>
    <string>en</string>
    <key>CFBundleLocalizations</key>
    <array>
        <string>en</string>
        <string>zh-Hans</string>
    </array>
</dict>
</plist>
```

## Usage

1. Click the `$` icon in the menu bar
2. Enter your purchase amount and select currency (USD/CNY)
3. Enter the total tokens you received
4. Click "Save Plan" to remember these values
5. Enter tokens used for the current task
6. See the calculated cost instantly

## License

MIT License. See [LICENSE](LICENSE) for details.

## Credits

Built by [CYTE LAB](https://github.com/CYTE-LAB).
