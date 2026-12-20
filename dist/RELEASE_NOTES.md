# FoldBar v0.2.3

## 简体中文

版本 **0.2.3（build 5）**，支持 macOS 14 及更新版本，包含 Apple Silicon 与 Intel 架构。

### 更新

- 修复 macOS 27 后台扫描暂时读不到图标时，已收纳图标可能成批回到菜单栏的问题。
- 对仍在运行的同一应用，读取失败时保留已收纳的图标。连续三次完整扫描都没有图标后才清除缓存。应用退出或重启后不沿用旧进程的截图。
- 点击和拖动仍需核验真实图标的位置。无需重新设置收纳清单。

### 安装

下载同一版本的 `FoldBar-0.2.3-macOS.zip`、`SHA256SUMS.txt` 和 `release-manifest.json`。核对 ZIP 校验和，解压并退出旧版，再将 `FoldBar.app` 拖入“应用程序”。包内附有中英文 `INSTALL.txt`。

安装包使用 **Apple Development 开发签名**，未公证。本机 Gatekeeper 评估未通过，首次打开可能被拦截。确认来源与校验和后，如有需要请按系统提示单独确认打开。 [Apple 官方操作说明](https://support.apple.com/zh-cn/102445)

屏幕录制与辅助功能需要分别授权。首次授予屏幕录制权限后，可能需要重启 FoldBar。菜单栏截图只保存在内存中。macOS 27 按应用收纳，同一应用的多个菜单栏图标会一起移入或移出。

159 项测试和双架构构建已通过。安装包已通过解压和签名校验，尚未完成实机交互验收。

## English

Version **0.2.3 (build 5)** targets macOS 14 or later and contains Apple Silicon and Intel builds.

### Changes

- Fixed a macOS 27 issue that could return multiple collected icons to the menu bar during a temporary background scan failure.
- FoldBar keeps cached images for the same running app during read failures. Three consecutive complete scans without icons clear the cache. Exiting or restarting the app discards its old images.
- Clicks and drags still require live validation. Existing collection settings are preserved.

### Installation

Download `FoldBar-0.2.3-macOS.zip`, `SHA256SUMS.txt`, and `release-manifest.json` from this release. Verify the ZIP checksum, extract it, quit the old version, and move `FoldBar.app` to Applications. The archive includes a bilingual `INSTALL.txt`.

The package uses **Apple Development signing** and has not been notarized. It did not pass the local Gatekeeper assessment, so macOS may block the first launch. Verify the source and checksum before following the system's per-app confirmation steps. [Apple's instructions](https://support.apple.com/en-us/102445)

Grant Screen Recording and Accessibility separately. Restart FoldBar if needed after the first Screen Recording grant. Menu bar screenshots stay in memory. On macOS 27, all menu extras from one application are collected and restored together.

All 159 tests and the universal build passed. Archive and signature checks passed. Live interaction testing of this package is pending.

## Archive

`FoldBar-0.2.3-macOS.zip` · **2,080,094 bytes**

```text
c7f96d2ed820a13241f93140bf3a7b28d6e68cffc02ff60a2cd1b08a11f0f332
```
