# Token Cost Calc

A lightweight, native **macOS menu bar** calculator for converting token or credit usage into **United States Dollar (USD)** and **Chinese Yuan (CNY)** costs. It is designed for any credit-based product; it does not depend on, claim, or encode an official pricing model for a specific service.

![macOS 13+](https://img.shields.io/badge/macOS-13.0%2B-FF4F00?logo=apple&logoColor=white)
![Swift](https://img.shields.io/badge/Swift-5.9%2B-FF4F00?logo=swift&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-3DA639)

## Features

- **Native menu bar app:** Runs in the macOS menu bar and uses no Dock icon.
- **Original SF Symbol icon:** Packages `dollarsign.ring.dashed` as a real multi-resolution `.icns` app icon rather than using the default macOS icon.
- **Instant calculation:** Enter purchase amount, received tokens, and task usage to calculate USD and CNY task cost.
- **Plan persistence:** Saves a plan locally and restores it on the next launch.
- **Launch at login:** Uses Apple’s [`SMAppService.mainApp`](https://developer.apple.com/documentation/servicemanagement/smappservice/mainapp) mechanism on macOS 13 or later.
- **Localisation:** English and Simplified Chinese resources are included; macOS selects the matching system language.
- **Single-color native interface:** System typography, semantic macOS colors, and International Orange (`#FF4F00`) as the sole accent color.

> The built-in conversion rate is **1 USD = 7.25 CNY**. It is a convenient default, not live exchange-rate data or financial advice.

## Requirements

- macOS 13.0 (Ventura) or later.
- Xcode Command Line Tools with Swift 5.9 or later for source builds.
- The included prebuilt installer is **Apple Silicon (arm64)**. Build from source on an Intel Mac to create an Intel-compatible package.

## Build from Source

```bash
git clone https://github.com/CYTE-LAB/token-cost-calculator.git
cd token-cost-calculator
zsh Scripts/generate-app-icon.sh
zsh Scripts/build-macos-app.sh
```

The reproducible build script creates both deliverables:

| Artifact | Location |
| --- | --- |
| Application bundle | `build/Token Cost Calc.app` |
| Apple Silicon disk image | `build/TokenCostCalc-1.1.0-arm64.dmg` |

The packaging step embeds `AppIcon.icns`, sets `CFBundleIconFile`, validates the property list, and verifies the ad-hoc code signature before creating the disk image.

## Usage

1. Open **Token Cost Calc.app**; its dashed dollar-ring icon appears in the menu bar.
2. Enter the amount paid and select USD or CNY.
3. Enter the total token/credit amount received.
4. Select **Save Plan** to retain those values across future launches.
5. Enter the token/credit amount used for the current task.
6. Review the calculated USD and CNY cost.
7. Optionally enable **Launch at Login**. If macOS asks for approval, confirm it in System Settings.

## Verification

To verify a local build, run:

```bash
codesign --verify --deep --strict --verbose=2 "build/Token Cost Calc.app"
plutil -p "build/Token Cost Calc.app/Contents/Info.plist"
hdiutil verify build/TokenCostCalc-1.1.0-arm64.dmg
```

The property-list output should contain both `CFBundleIconFile = AppIcon` and `LSUIElement = true`.

## License

[MIT License](LICENSE) © CYTE LAB.
