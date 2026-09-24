# 更新日志

本项目遵循 [语义化版本](https://semver.org/lang/zh-CN/)，所有面向用户的改动都会记录在这里。

## [1.1.0] — 2026-09-25

### 新增

- 发布首个可直接安装的 **Apple Silicon（ARM64）Build**：`TokenCostCalc-1.1.0-arm64.dmg`。
- 将 `dollarsign.ring.dashed` SF Symbol（Apple 系统图标）打包为真实多分辨率 `.icns` App 图标。
- 在应用底部加入“开机自动启动”开关，使用 macOS 13+ 的 `SMAppService.mainApp` 登录项机制。
- 加入适合首次使用者的中文安装、更新与故障排查说明。
- 加入菜单栏真实界面截图和 Build 校验和。

### 修复与优化

- 在应用包的 `Info.plist` 中设置 `CFBundleIconFile`，修复 Finder 与“应用程序”中显示默认空白图标的问题。
- 保持 `LSUIElement = true`：应用常驻菜单栏，不在 Dock 中显示图标。
- 完成简体中文与英文输入提示词的本地化调用。

## [1.0.0] — 2026-09-16

- 初始开源版本：macOS 原生 SwiftUI（Apple 的声明式用户界面框架）菜单栏 Token/积分成本换算器。
- 支持 USD/CNY 输入、固定参考汇率换算、套餐保存和系统语言自动选择。
