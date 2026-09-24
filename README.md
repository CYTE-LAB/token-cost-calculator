# Token Cost Calc

**把你实际购买的 Token／积分成本，换算成单次任务的 USD（United States Dollar，美元）与 CNY（Chinese Yuan，人民币）成本。**

这是一个开源、原生 macOS 菜单栏小工具。它不读取、也不代表任何服务的官方定价；所有计算都严格基于你输入的购买金额、获得数量和本次消耗。

[![macOS 13+](https://img.shields.io/badge/macOS-13.0%2B-FF4F00?logo=apple&logoColor=white)](https://github.com/CYTE-LAB/token-cost-calculator/releases/latest)
[![Swift](https://img.shields.io/badge/Swift-5.9%2B-FF4F00?logo=swift&logoColor=white)](https://www.swift.org/)
[![License](https://img.shields.io/badge/License-MIT-3DA639)](LICENSE)

> **下载 Build：**前往 [GitHub Releases](https://github.com/CYTE-LAB/token-cost-calculator/releases/latest)，下载 `TokenCostCalc-1.1.0-arm64.dmg`。

![Token Cost Calc 简体中文菜单栏界面](assets/screenshots/token-cost-calc-menu-bar-zh-Hans.png)

## v1.1.0：首个可下载 Build

| 内容 | 说明 |
| --- | --- |
| 可安装版本 | Apple Silicon（ARM64）DMG 安装包与 `.app.zip` 便携包均在 [Release Assets](https://github.com/CYTE-LAB/token-cost-calculator/releases/latest) 提供。 |
| 原生图标 | 使用 `dollarsign.ring.dashed` SF Symbol（Apple 系统图标）生成并嵌入多分辨率 `.icns`，修复默认空白 App 图标。 |
| 开机启动 | 底部开关使用 macOS 13+ 的 [`SMAppService.mainApp`](https://developer.apple.com/documentation/servicemanagement/smappservice/mainapp) 登录项机制。 |
| 本地数据 | 套餐数据仅保存在本机；不需账号、联网或云端同步。 |
| 语言 | 内置简体中文与英文，macOS 会根据系统首选语言自动选择。 |

完整改动请查看 [更新日志](CHANGELOG.md)；首次安装请查看 [中文图文安装指南](docs/INSTALL_zh-Hans.md)。

## 给小白用户：三步安装

1. 在 [最新 Release 页面](https://github.com/CYTE-LAB/token-cost-calculator/releases/latest) 的 **Assets** 中下载 `TokenCostCalc-1.1.0-arm64.dmg`。
2. 双击 `.dmg`，将 **Token Cost Calc.app** 拖进“应用程序（Applications）”文件夹。
3. 打开 App 后，在屏幕顶部菜单栏点击**虚线圆环美元**图标。这个 App 不会显示在 Dock 中，这是预期行为。

如果首次打开时系统提示无法验证开发者，请在“应用程序”中按住 **Control** 点击 App，选择“打开”，再确认一次。当前安装包适用于 **M1、M2、M3、M4 等 Apple Silicon Mac**，需要 macOS 13 Ventura 或更新版本。更完整的更新方法、开机启动和故障处理请看 [安装指南](docs/INSTALL_zh-Hans.md)。

## 使用方法

在菜单栏点击图标后，按以下顺序填写即可：

1. 输入实际的**购买金额**，并选择 USD 或 CNY。
2. 输入这笔钱获得的 **Token／积分总量**，点击“保存套餐”。
3. 输入当前任务消耗的 **Token／积分数量**。
4. 面板会显示本次任务的 USD、CNY 成本、单 Token 成本、已用比例与剩余数量。

默认参考汇率是 **1 USD = 7.25 CNY**。它不是实时汇率，也不构成金融建议；若需不同汇率，请按目标币种直接输入实际购买金额。

## 功能特点

| 功能 | 说明 |
| --- | --- |
| 菜单栏常驻 | 使用 macOS 原生 SwiftUI（Apple 的声明式用户界面框架）`MenuBarExtra`，不占 Dock。 |
| 实时换算 | 输入购买金额、收到数量和任务消耗，实时计算 USD/CNY 成本。 |
| 套餐保存 | 保存一次套餐，之后每次启动自动载入；随时可清除。 |
| 开机自动启动 | 用系统登录项开关控制，无需额外守护进程。 |
| 原生体验 | 系统字体、语义颜色、macOS 控件和国际橙 `#FF4F00` 单一强调色。 |

## Build、校验与源码构建

Release 页面提供最终 Build 及 `SHA256SUMS.txt`。下载后可在终端运行以下命令验证文件完整性：

```bash
shasum -a 256 TokenCostCalc-1.1.0-arm64.dmg
```

从源码构建需要 macOS 13+ 与 Xcode Command Line Tools：

```bash
git clone https://github.com/CYTE-LAB/token-cost-calculator.git
cd token-cost-calculator
zsh Scripts/generate-app-icon.sh
zsh Scripts/build-macos-app.sh
```

生成结果为 `build/Token Cost Calc.app` 与 `build/TokenCostCalc-1.1.0-arm64.dmg`。构建脚本会嵌入 App 图标、写入应用元数据、验证属性列表并检查代码签名结构。

## 反馈与许可

有问题或建议请在 [GitHub Issues](https://github.com/CYTE-LAB/token-cost-calculator/issues) 提交，并附上 macOS 版本、芯片型号和复现步骤。

本项目使用 [MIT License](LICENSE)，由 [CYTE LAB](https://github.com/CYTE-LAB) 开源。
