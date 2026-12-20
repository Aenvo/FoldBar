<p align="center">
  <img src="docs/assets/foldbar-icon.png" alt="FoldBar 应用图标" width="96" height="96">
</p>

<h1 align="center">FoldBar</h1>

<p align="center">
  <strong>给拥挤的 Mac 菜单栏留一点空间。</strong><br>
  把不常用的图标收进浮动面板，随时点开或拖回菜单栏。
</p>

<p align="center">
  <a href="https://github.com/Aenvo/FoldBar/releases/latest"><strong>下载最新版</strong></a> ·
  <a href="#演示视频">观看演示</a> ·
  <a href="#快速开始">快速开始</a>
</p>

<p align="center">
  <sub>v0.2.2 · macOS 14+ · Apple Silicon / Intel · <a href="LICENSE">MIT</a></sub><br>
  <strong>简体中文</strong> · <a href="README.en.md">English</a> ·
  <a href="#从源码构建">源码构建</a> ·
  <a href="https://github.com/Aenvo/FoldBar/releases/tag/v0.2.2">版本说明</a>
</p>

<a name="演示视频"></a>
<h2 align="center">演示视频</h2>

<p align="center">
  <a href="docs/assets/foldbar-demo.mp4">
    <img src="docs/assets/foldbar-demo-poster.jpg" alt="FoldBar 实机录屏封面，显示展开的菜单栏面板" width="520">
  </a>
</p>

<p align="center">
  <a href="docs/assets/foldbar-demo.mp4"><strong>打开 52 秒演示</strong></a> ·
  <a href="docs/assets/foldbar-demo.mp4?raw=1">下载 MP4</a><br>
  <sub>早期版本实录，展示收纳、移出和外观切换。</sub>
</p>

## 核心亮点

- **拖入收纳，拖出常驻。** 把不常用的图标拖进面板。想把它留在菜单栏时，将面板里的图标拖到「在菜单栏中保持可见」。
- **点击即可访问。** 面板按菜单栏顺序显示图标。点击时会定位并打开真实的菜单栏项。
- **保留图标原貌。** 面板使用真实图标截图，保留色彩和比例。文字、电量等较宽的图标可占多格。
- **按习惯设置。** 支持中英文、浅色与暗色外观。macOS 26 及更新版本可用 Liquid Glass，也可设置免 ⌘ 拖动和登录时启动。

## 快速开始

> [!IMPORTANT]
> 安装包使用 Apple Development 开发签名，尚未公证。本机 Gatekeeper 评估未通过，下载后首次打开可能需要[单独确认](#首次打开被系统阻止时)。受管理的 Mac 可能限制这项操作。

1. **下载并校验。** 从 [v0.2.2 发布页](https://github.com/Aenvo/FoldBar/releases/tag/v0.2.2) 下载 `FoldBar-0.2.2-macOS.zip` 和 [SHA256SUMS.txt](https://github.com/Aenvo/FoldBar/releases/download/v0.2.2/SHA256SUMS.txt)。在终端输入 `shasum -a 256` 加一个空格，将 ZIP 拖进终端后按回车，核对校验值。
2. **放入「应用程序」。** 解压并将 `FoldBar.app` 拖入「应用程序」，从那里打开。升级时先退出旧版，再替换。
3. **完成授权。** 分别授予**屏幕录制**与**辅助功能**权限。首次授予屏幕录制权限后，可能需要重新启动 FoldBar。
4. **收起第一个图标。** 点击菜单栏的 FoldBar 箭头，按住 ⌘ 将可见的图标拖入面板。

打开期间，箭头朝上。再点一次、按 Esc 或点击面板外可关闭。

### 首次打开被系统阻止时

先核对安装包来源与校验和，再从「应用程序」尝试打开一次。如果 macOS 拦截，关闭提示并前往「系统设置 → 隐私与安全性」，在「安全性」中检查是否有「仍要打开」。按系统提示确认即可。如果系统未提供这项选项，可以[从源码构建](#从源码构建)。 [Apple 官方说明](https://support.apple.com/zh-cn/102445)

## 使用指南

| 操作 | 方法 |
| --- | --- |
| 访问收纳的图标 | 点击面板中的图标。 |
| 让图标常驻菜单栏 | 将面板图标拖到「在菜单栏中保持可见」。 |
| 直接拖动 | 在设置中打开「直接拖动菜单栏图标」，面板打开时便可免按 ⌘ 拖入。 |
| 更改外观与语言 | 打开面板齿轮，或右键点击 FoldBar 箭头进入「设置」。 |
| 登录时启动 | 右键点击 FoldBar 箭头，切换「登录时启动」。 |

macOS 27 上，已经识别的图标复核后即可拖入。FoldBar 会随后台扫描陆续发现新图标。首次权限引导选「稍后」可停止启动提醒，需要时仍能从箭头的右键菜单进入权限设置。

## 兼容性与权限

| 系统 | 收纳方式 | 外观 |
| --- | --- | --- |
| macOS 14–25 | 使用 FoldBar 分隔符，可按菜单栏项收纳。 | 浅色、暗色 |
| macOS 26 | 使用相同的分隔符方案。 | 浅色、暗色、Liquid Glass |
| macOS 27+ | 使用 FoldBar 独立的收纳列表，按应用收纳和移出。 | 浅色、暗色、Liquid Glass |

当前源码在 macOS 27 上会保留仍在运行的应用上次收纳的图标，避免后台读取失败时图标突然回到菜单栏。连续三次完整扫描都找不到该应用的图标后，面板才会移除缓存。应用退出或重启后，旧进程的缓存不再沿用。

在 macOS 27 上，同一应用的多个菜单栏图标会一起移入或移出。系统的 `«` 独立运行。FoldBar 在这个版本使用私有可见性接口，兼容性可能随 macOS 更新变化。

屏幕录制用于获取单个菜单栏图标或已验证区域的截图。图片保存在内存中。辅助功能用于识别菜单栏项目、读取原生提示，并处理用户发起的点击或拖动。退出 FoldBar 会解除它对菜单栏的收纳限制。

v0.2.2 包含 Apple Silicon 与 Intel 架构，已在 macOS 27.2 单屏 Mac 上验证升级和面板交互。干净 Mac、macOS 14–26、Intel 实机和多显示器的完整验收仍待完成。 [构建报告](BUILD_REPORT.md) · [发布构建清单](https://github.com/Aenvo/FoldBar/releases/download/v0.2.2/release-manifest.json)

## 从源码构建

需要 Xcode 26+ 和 [XcodeGen](https://github.com/yonaskolb/XcodeGen)。验证 macOS 27 路径请使用 Xcode 27。工程配置以 `project.yml` 为准。外部贡献者可在本地选用自己的签名团队。

在仓库根目录生成工程，然后用 Xcode 打开。

```bash
xcodegen generate
open FoldBar.xcodeproj
```

在 Xcode 中选择 FoldBar scheme 和当前 Mac。使用命令行测试和构建时，可以共用同一个临时 DerivedData 目录。

```bash
foldbar_derived="$(mktemp -d /private/tmp/foldbar-derived.XXXXXX)"

xcodebuild \
  -project FoldBar.xcodeproj \
  -scheme FoldBar \
  -destination 'platform=macOS' \
  -derivedDataPath "$foldbar_derived" \
  test

xcodebuild \
  -project FoldBar.xcodeproj \
  -scheme FoldBar \
  -configuration Release \
  -derivedDataPath "$foldbar_derived" \
  build
```

Release 应用位于 `$foldbar_derived/Build/Products/Release/FoldBar.app`。日常运行使用「应用程序」中的一份 FoldBar。验证结束后，退出测试宿主、取消注册临时应用包，再移除本次创建的临时目录。

## 许可证与致谢

FoldBar 使用 [MIT 许可证](LICENSE)。部分实现改编自 MIT 许可的 [MenubarHide](https://github.com/junior-rj/menubar-hide)。完整来源与第三方许可证见 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)。
