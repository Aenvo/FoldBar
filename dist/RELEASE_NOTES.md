# FoldBar v0.2.2

## 简体中文

版本 **0.2.2（build 4）**，支持 macOS 14 及更新版本，包含 Apple Silicon 与 Intel 架构。

### 更新

- macOS 27 打开面板后会优先复核已识别的菜单栏图标。复核通过即可拖入，后台继续发现新图标。
- 彩色图标保留原来的颜色和浅色细节，去底时保留真实的透明镂空和抗锯齿边缘。
- 面板打开时 FoldBar 箭头朝上，关闭后恢复朝下。

### 安装

下载同一版本的 `FoldBar-0.2.2-macOS.zip`、`SHA256SUMS.txt` 和 `release-manifest.json`。核对 ZIP 校验和，解压并退出旧版，再将 `FoldBar.app` 拖入“应用程序”。包内附有中英文 `INSTALL.txt`。

安装包使用 **Apple Development 开发签名**，未公证。本机 Gatekeeper 评估未通过，首次打开可能被拦截。确认来源与校验和后，如有需要请按系统提示单独确认打开。 [Apple 官方操作说明](https://support.apple.com/zh-cn/102445)

屏幕录制与辅助功能需要分别授权。首次授予屏幕录制权限后，可能需要重启 FoldBar。菜单栏截图只保存在内存中。macOS 27 按应用收纳，同一应用的多个菜单栏图标会一起移入或移出。

156 项测试和双架构构建已通过。最终包在 macOS 27.2 单屏 Mac 上完成升级和面板交互验证。干净 Mac、macOS 14–26、Intel 和多显示器的完整验收仍待完成。

## English

Version **0.2.2 (build 4)** targets macOS 14 or later and contains Apple Silicon and Intel builds.

### Changes

- On macOS 27, known menu bar icons can be dragged as soon as FoldBar verifies them. Discovery continues in the background.
- Color icons retain their original colors and light detail. Background removal preserves transparent cutouts and antialiased edges.
- The FoldBar arrow points up while the panel is open and down after it closes.

### Installation

Download `FoldBar-0.2.2-macOS.zip`, `SHA256SUMS.txt`, and `release-manifest.json` from this release. Verify the ZIP checksum, extract it, quit the old version, and move `FoldBar.app` to Applications. The archive includes a bilingual `INSTALL.txt`.

The package uses **Apple Development signing** and has not been notarized. It did not pass the local Gatekeeper assessment, so macOS may block the first launch. Verify the source and checksum before following the system's per-app confirmation steps. [Apple's instructions](https://support.apple.com/en-us/102445)

Grant Screen Recording and Accessibility separately. Restart FoldBar if needed after the first Screen Recording grant. Menu bar screenshots stay in memory. On macOS 27, all menu extras from one application are collected and restored together.

All 156 tests and the universal build passed. The final package passed a local upgrade and panel interaction check on a single-display Mac running macOS 27.2. Full clean-Mac, macOS 14–26, Intel, and multi-display checks remain pending.

## Archive

`FoldBar-0.2.2-macOS.zip` · **2,067,108 bytes**

```text
edb3a1484b5f202d6c9d1700145dc6af8d3a60673e45dfee743e28a7b351ddab
```
