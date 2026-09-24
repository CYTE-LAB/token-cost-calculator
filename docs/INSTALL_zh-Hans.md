# Token Cost Calc 安装与使用指南

这是一款本地运行的 macOS 菜单栏小工具，用于把任意 Token 或积分消耗按你的实际购入成本换算为美元和人民币。它**不读取官方套餐价格**；你只需要输入“花了多少钱、买到多少 Token、这次用了多少”。

## 适用范围

| 项目 | 要求 |
| --- | --- |
| 系统 | macOS 13 Ventura 或更新版本 |
| 芯片 | Apple Silicon：M1、M2、M3、M4 或更新芯片 |
| 网络 | 安装完成后不需要联网；计算和套餐数据都保存在本机 |
| 账号 | 不需要注册或登录 |

> 当前 Release 提供的是 Apple Silicon（ARM64）Build。Intel Mac 暂无预编译安装包，可从源码构建。

## 给第一次安装 Mac App 的用户

### 1. 下载

打开 [最新 Release 下载页](https://github.com/CYTE-LAB/token-cost-calculator/releases/latest)，在 **Assets** 区域下载：

`TokenCostCalc-1.1.0-arm64.dmg`

下载完成后，在“下载”文件夹双击这个 `.dmg` 文件。

### 2. 安装

1. 弹出的窗口中会显示 **Token Cost Calc.app**。
2. 把它拖入“应用程序（Applications）”文件夹。
3. 等待复制完成后，退出安装窗口，并在 Finder 左侧点“推出”磁盘映像。
4. 在“应用程序”文件夹中打开 **Token Cost Calc**。

### 3. 如果 macOS 阻止打开

本项目当前没有 Apple Developer ID（苹果开发者身份）公证，因此 macOS 可能提示“无法验证开发者”。这是系统的默认安全检查。

1. 先关闭提示框。
2. 在“应用程序”中按住 **Control** 键点按 **Token Cost Calc**，选择“打开”。
3. 在下一次提示中再次选择“打开”。

这只需要做一次。建议只从本项目的 [GitHub Release](https://github.com/CYTE-LAB/token-cost-calculator/releases/latest) 下载。

## 第一次使用

![Token Cost Calc 菜单栏界面](../assets/screenshots/token-cost-calc-menu-bar-zh-Hans.png)

1. 启动后，屏幕顶部菜单栏会出现一个**虚线圆环美元**图标；本应用设计为不显示在 Dock 中。
2. 点击该图标，打开计算面板。
3. 在“购买金额”填写实际支付的金额，并选择 USD 或 CNY。
4. 在“获得 Token 数”填写这次购买获得的总 Token 或积分数量。
5. 点击“保存套餐”。以后启动时会自动读取这些值。
6. 在“本次消耗 Token”填写当前任务用掉的 Token 或积分数量。
7. 面板会显示本次任务的 USD 和 CNY 成本，以及已用比例和剩余数量。

应用内的默认换算率是 **1 USD = 7.25 CNY**。它只是方便计算的固定参考值，不是实时汇率，也不构成金融建议。

## 开机自动启动

在面板底部打开“开机自动启动”开关即可。系统可能在右上角提示已添加登录项；如需查看或撤销，可以前往：

**系统设置 → 通用 → 登录项与扩展**

如果此开关没有生效，请确认 App 已放入“应用程序”文件夹后再尝试。

## 更新到新版本

1. 在 [Releases](https://github.com/CYTE-LAB/token-cost-calculator/releases/latest) 下载最新 `.dmg`。
2. 从应用菜单中点“退出”，确保旧版本已关闭。
3. 打开新 `.dmg`，把新的 **Token Cost Calc.app** 拖入“应用程序”文件夹。
4. Finder 询问是否替换时选择“替换”，然后重新打开应用。

套餐数据通过 macOS 本地偏好设置保存，正常覆盖更新时会保留。

## 常见问题

| 现象 | 处理方式 |
| --- | --- |
| 启动后 Dock 中没有图标 | 正常。本应用是菜单栏工具，请在屏幕顶部寻找虚线圆环美元图标。 |
| 看不到菜单栏图标 | 退出 App 后从“应用程序”重新打开；如使用了菜单栏隐藏工具，也请先检查其隐藏项目。 |
| 点击开机启动没有反应 | 将 App 放入“应用程序”文件夹，再重新开启开关；随后在“登录项与扩展”中检查。 |
| 安装包无法在 Intel Mac 打开 | 当前下载包是 Apple Silicon（ARM64）版本，请从源码构建 Intel 版本。 |
| 想清除旧套餐 | 打开面板后点击“清除套餐”。 |

如需反馈问题，请在 [GitHub Issues](https://github.com/CYTE-LAB/token-cost-calculator/issues) 提交，并附上 macOS 版本、芯片型号和复现步骤。
