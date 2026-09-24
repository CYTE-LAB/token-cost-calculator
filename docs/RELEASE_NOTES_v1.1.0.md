# Token Cost Calc v1.1.0

首个可下载的 macOS Build 已发布。

## 下载

在本页 **Assets** 下载：

- `TokenCostCalc-1.1.0-arm64.dmg`：推荐安装包，适用于 M1、M2、M3、M4 等 Apple Silicon Mac。
- `TokenCostCalc-1.1.0-arm64.app.zip`：同一 Build 的压缩应用程序包，供无法使用 DMG 时使用。
- `SHA256SUMS.txt`：用于校验下载文件完整性。

## 本次更新

- 修复 Finder 和“应用程序”中显示空白图标的问题；App 使用 `dollarsign.ring.dashed` 生成的原生 `.icns` 图标。
- 增加“开机自动启动”开关，基于 macOS 系统登录项机制实现。
- 保留菜单栏常驻、无 Dock 图标、套餐本地保存、简体中文/英文自动匹配等功能。
- 增加新手安装、使用、更新与排错指南。

## 安装

1. 下载并打开 `.dmg`。
2. 将 **Token Cost Calc.app** 拖入“应用程序”文件夹。
3. 首次打开若被系统阻止：按住 **Control** 点击 App，选择“打开”，再确认一次。
4. 在顶部菜单栏点击虚线圆环美元图标开始使用。

完整图文说明见：[中文安装与使用指南](https://github.com/CYTE-LAB/token-cost-calculator/blob/main/docs/INSTALL_zh-Hans.md)。

## 兼容性与说明

- 需要 macOS 13 Ventura 或更新版本。
- 当前仅提供 Apple Silicon（ARM64）预编译 Build；Intel Mac 可从源码构建。
- 该工具按你输入的实际购买金额换算，不绑定任何官方 Token 或积分定价。
- 默认使用 `1 USD = 7.25 CNY` 作为固定参考汇率，并非实时汇率。
