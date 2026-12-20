<p align="center">
  <img src="docs/assets/foldbar-icon.png" alt="FoldBar app icon: a white downward chevron on a dark background" width="112" height="112">
</p>

<h1 align="center">FoldBar</h1>

<p align="center">A little more room in your Mac’s menu bar.</p>

<p align="center">
  <a href="README.md">简体中文</a> · <a href="README.en.md">English</a>
</p>

FoldBar is a native macOS utility for crowded menu bars, especially on Macs with a notch. Collect less-used icons in a floating panel, then click the FoldBar arrow in the menu bar to reach them.

**v0.2.2 · macOS 14+ · Apple Silicon / Intel · MIT**

[Download v0.2.2](https://github.com/Aenvo/FoldBar/releases/tag/v0.2.2) · [SHA-256 checksums](https://github.com/Aenvo/FoldBar/releases/download/v0.2.2/SHA256SUMS.txt) · [Build manifest](https://github.com/Aenvo/FoldBar/releases/download/v0.2.2/release-manifest.json) · [Version notes](https://github.com/Aenvo/FoldBar/releases/tag/v0.2.2)

> **Before you install**
>
> - The package uses an Apple Development signature, without Developer ID signing, Apple notarization, or stapling. It did not pass the local Gatekeeper assessment. macOS may block the first launch and require the manual confirmation in [First launch instructions](#if-macos-blocks-the-first-launch). Managed devices may prohibit this action.
> - The minimum system is macOS 14+, with Apple Silicon and Intel architectures included. Upgrade and panel interaction were checked on a single-display Mac running macOS 27.2. Full clean-Mac, macOS 14–26, Intel, and multi-display checks remain pending.
> - Normal use requires **Screen Recording** and **Accessibility** grants separately. Menu-bar screenshots stay in memory; see [Permissions and data](#permissions-and-data).

Please check that these installation steps and validation limits suit you before downloading. You can [build from source](#build-and-development) to use your own signing identity.

## Features

- **Collect icons, access them when needed**: a five-column panel preserves menu-bar order. Clicking a screenshot proxy locates the live item again and forwards your action.
- **Drag in to collect, drag out to keep visible**: with the panel open, hold ⌘ to drag in a menu-bar icon. Drag a panel icon to “Keep visible” to return it to the menu bar.
- **Keep the original appearance**: real menu-bar screenshots preserve aspect ratios; wide items such as text and battery indicators can span multiple cells.
- **Switch languages instantly**: follow the system, use Simplified Chinese, or use English across settings, menus, permission explanations, and legacy macOS recovery messages.
- **Choose your setup**: light, dark, and Liquid Glass appearances, optional dragging without ⌘, and launch at login.
- **Do less while idle**: on macOS 27, an empty collection stops background scanning. Failed screenshot attempts use progressively longer retry intervals.

## Quick start

1. Under **Assets** on the [release page](https://github.com/Aenvo/FoldBar/releases/tag/v0.2.2), download `FoldBar-0.2.2-macOS.zip` and `SHA256SUMS.txt`.

   Open Terminal, type `shasum -a 256` followed by a space, drag the downloaded ZIP from Finder into the Terminal window, and press Return. Open `SHA256SUMS.txt` and find the line for that ZIP. Continue once its first 64 characters match the first 64 characters of the Terminal output.
2. Double-click the ZIP in Finder to extract it, drag `FoldBar.app` to Applications, and double-click it there. If macOS blocks the app, see the [first launch instructions](#if-macos-blocks-the-first-launch). The archive includes a bilingual `INSTALL.txt` and license files.
3. Follow the app’s guidance to grant **Screen Recording** and **Accessibility** separately. You may need to restart FoldBar after first granting Screen Recording.
4. Click the FoldBar arrow in the menu bar to open the panel, then hold ⌘ and drag a visible menu-bar icon into the dashed area.
5. Click a panel icon to access its application. To keep an icon in the menu bar, drag it to “Keep visible.”

| Action | How |
| --- | --- |
| Open or close the panel | Click the FoldBar arrow; Escape or a click outside also closes it |
| Collect an icon | Open the panel, hold ⌘, and drag from the menu bar into the dashed area |
| Keep an icon visible | Drag its panel icon to “Keep visible” |
| Change appearance or dragging | Click the panel’s gear, or right-click the FoldBar arrow and open Settings |
| Change interface language | Settings › Language; the saved choice applies immediately without restarting |
| Launch at login | Right-click the FoldBar arrow and toggle “Launch at Login” |

“Drag menu bar icons directly” is off by default. Enable it to drag without ⌘ while the panel is open. On macOS 27, known icons become draggable as soon as the panel verifies them. Newly discovered icons become available as the background scan finds them.

### If macOS blocks the first launch

1. Confirm that the ZIP came from this repository's release page and check its checksum as described in [Quick start](#quick-start). Then try opening FoldBar once from Applications.
2. If macOS says it can't verify the developer or check FoldBar for malicious software, dismiss the alert. Open System Settings → Privacy & Security and scroll down to Security.
3. If macOS shows an “Open Anyway” button for FoldBar, click it, then choose “Open” in the confirmation dialog. This confirmation applies only to FoldBar.
4. Once FoldBar opens, grant Screen Recording and Accessibility separately as prompted. You may need to restart FoldBar after granting Screen Recording for the first time.

If you don't see “Open Anyway,” this version may be blocked on your Mac. A Mac managed by your employer or school may restrict this option. If you report a problem, include the exact alert and your macOS version. The first launch of this release package has yet to be tested on a clean Mac. [Apple's instructions](https://support.apple.com/en-us/102445)

### Upgrading an existing installation

If you already have FoldBar installed, quit it before replacing the copy in Applications with the extracted `FoldBar.app`. Then open the new version.

In the current source build on macOS 27, FoldBar keeps a running app’s collected icons during temporary read failures. Three consecutive complete scans with no icons remove its cached images. Quitting or restarting the app discards the old process’s images.

## Compatibility and limitations

macOS 13 and earlier are unsupported. The deployment target is macOS 14.0, and the most recent Release build contains `arm64` and `x86_64`. The current version has passed build and short runtime checks on macOS 27; updated hands-on acceptance on macOS 14–26 remains pending.

| System | Collection mechanism | Appearance |
| --- | --- | --- |
| macOS 14–25 | FoldBar separator and coordinate-validated ⌘-dragging | Light and dark; Liquid Glass falls back to light |
| macOS 26 | The same separator path | Light, dark, and Liquid Glass |
| macOS 27+ | FoldBar’s own application collection and a private visibility assertion | Light, dark, and Liquid Glass |

- **Application-level collection on macOS 27**: all menu extras belonging to one application are collected or restored together. Individual extras cannot be managed separately. The system `«` is independent; FoldBar does not click it or use it as its collection boundary.
- **The panel contains screenshot proxies**: macOS still owns the real menu-bar items. FoldBar does not embed another application’s native views.
- **Unverified targets stay visible**: if identity, screenshot, or private-service validation fails, FoldBar does not hide the newly collected application. A normal quit restores the real menu-bar items.
- **Private interfaces may change**: the macOS 27 path dynamically calls MenuBarClientCore’s `MBAssessmentModeAssertion`. System updates may break it, and it is unsuitable for Mac App Store distribution.
- **Long-term stability needs more verification**: small leak reports remain in the system screenshot API. Multiple displays, real clicks, and dragging also need continued hands-on testing.

## Permissions and data

| Item | Purpose |
| --- | --- |
| Screen Recording | Captures individual menu-bar windows or validated regions for the panel and drag previews; images stay in memory |
| Accessibility | Identifies menu-bar items, reads native help and live positions, and handles user-initiated clicks and dragging |
| Local preferences | Saves language, appearance, drag options, the application collection, and valid menu-bar position backups |

macOS manages the two permissions separately. Choosing “Later” in onboarding stops automatic startup reminders; you can still request access through “Permission Settings…” in FoldBar’s right-click menu. After the initial request, later permission actions point to System Settings. If screenshots remain unavailable, check the grants and restart FoldBar. Changing builds or signing identities may cause macOS to request access again.

FoldBar’s own interface follows your language choice. System permission dialogs use the system language; third-party icon names and native help remain in their original language.

## Build and development

You need **Xcode 26+** and [XcodeGen](https://github.com/yonaskolb/XcodeGen). The source references Liquid Glass APIs from the macOS 26 SDK. Use **Xcode 27 / macOS 27 SDK** to verify the macOS 27 path.

```bash
git clone https://github.com/Aenvo/FoldBar.git
cd FoldBar
```

`project.yml` is the source of truth for the project. Signing currently points to the maintainer’s development team. Outside contributors need to select their own available team in local configuration before generating the project.

```bash
xcodegen generate
open FoldBar.xcodeproj
```

In Xcode, select the `FoldBar` scheme and your Mac. For command-line tests and a Release build, use a dedicated temporary DerivedData directory:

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
  -destination 'platform=macOS' \
  -derivedDataPath "$foldbar_derived" \
  build
```

The Release app is at `$foldbar_derived/Build/Products/Release/FoldBar.app`. Quit the previous version before installing, and keep one installed copy for daily use. Do not use the Debug test host as your installed app. After verification, quit test hosts and unregister temporary apps from Launch Services before removing the temporary directory you created.

See [BUILD_REPORT.md](BUILD_REPORT.md) for existing build records and runtime observations. A successful build and passing unit tests do not replace hands-on menu-bar checks for clicks, dragging, and permissions.

## License and acknowledgments

FoldBar is available under the [MIT License](LICENSE). Portions are adapted from the MIT-licensed [MenubarHide](https://github.com/junior-rj/menubar-hide), with its copyright notice preserved.

Hidden Bar was a reference for the separator technique. Ice was studied only for product behavior and public issues; no GPL-3.0 Ice source was copied. See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) for sources and license boundaries.
