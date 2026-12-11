<p align="center"><a href="../../README.md">English</a> · <b>简体中文</b> · <a href="README.zh-Hant.md">繁體中文</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.es.md">Español</a> · <a href="README.pt-BR.md">Português (Brasil)</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.ru.md">Русский</a> · <a href="README.tr.md">Türkçe</a></p>

<p align="center"><img src="../images/icon.png" alt="" width="128"></p>

<h1 align="center">DeskRise</h1>

<p align="center">
  你的升降桌，自动为你升起。<br>
  <a href="https://github.com/jipjacob/deskrise/releases/latest"><b>下载 DeskRise</b></a> · 需要 macOS 14 或更高版本
</p>

<p align="center"><img src="../images/menu.png" alt="DeskRise 菜单" width="420"></p>

DeskRise 是一款小巧的 Mac 菜单栏 App，通过蓝牙控制你的升降桌。

- 坐满一小时后自动升起升降桌（时长可自行设置）
- 升起前先提醒你，还可以稍后提醒
- 你离开 Mac 时自动暂停
- 在菜单栏中即可选择**立即坐下**和**立即站起**
- 有新版本时通知你
- 免费开源，无需账户，不做任何跟踪
- 支持 14 种语言：英语、中文（简体和繁体）、日语、韩语、德语、法语、西班牙语、葡萄牙语（巴西）、意大利语、荷兰语、波兰语、俄语和土耳其语

## 支持的升降桌

| 升降桌 | 状态 |
|---|---|
| IKEA IDÅSEN（Linak） | 已测试 |
| 其他支持蓝牙的 Linak 升降桌（使用 *Desk Control* App） | 应该可用，但显示的高度可能有偏差 |
| 配有 TWD1 蓝牙适配器的 TiMOTION 升降桌（使用 *Smart Move+* App） | 已测试 |

你需要一台带蓝牙的 Mac，系统为 macOS 14 Sonoma 或更高版本。

你的升降桌不在列表中？许多升降桌使用同样的几种蓝牙控制器，所以很可能也能支持。请参阅[帮助添加你的升降桌](#帮助添加你的升降桌)。

## 安装

1. 从[最新版本](https://github.com/jipjacob/deskrise/releases/latest)下载 `DeskRise-x.y.z.zip`。
2. 解压后，把 **DeskRise** 拖到“**应用程序**”文件夹。
3. 打开 DeskRise。macOS 会提示无法检查该 App 是否包含恶意软件。点按“**完成**”。
4. 打开“**系统设置 → 隐私与安全性**”，向下滚动，点按 DeskRise 提示旁边的“**仍要打开**”。使用密码或触控 ID 确认。
   *在 macOS 14 Sonoma 上：在“应用程序”中右键点按 DeskRise，选取“**打开**”，然后再次点按“**打开**”。*
5. 允许 DeskRise 使用**蓝牙**并发送**通知**。
6. 在屏幕右上角的菜单栏中找到 DeskRise 图标。DeskRise 没有程序坞图标，也没有主窗口，所有功能都在这个菜单里。

第 3 步和第 4 步只需要做一次。macOS 会询问，是因为 DeskRise 是免费的，没有使用付费的 Apple 开发者证书签名。Apple 在[打开来自未知开发者的 Mac App](https://support.apple.com/guide/mac-help/open-a-mac-app-from-an-unknown-developer-mh40616/mac) 中对此有说明。所有代码都在这里，你可以自行查看它做了什么。

### 更新

有新版本时，DeskRise 会通知你一次，并在菜单顶部显示。选取它即可打开下载页面。下载新版本，拖到“应用程序”中替换旧版本。你的设置会保留。macOS 会再次询问蓝牙权限，请选择允许。

## 连接你的升降桌

第一次打开 DeskRise 时，会弹出设置窗口，并开始搜索附近的升降桌。

1. 关闭手机上的升降桌 App（*Desk Control* 或 *Smart Move+*）。升降桌同一时间只能有一个连接。
2. **IDÅSEN：**按住控制面板上的蓝牙按钮，直到指示灯闪烁蓝光。只需要做这一次。
3. 在列表中选择你的升降桌（例如“Desk 1234”），然后点按“**使用此升降桌**”。
4. 设置你的**站姿高度**：把升降桌调到你喜欢的站立高度，然后点按旁边的“**使用当前高度**”。对**坐姿高度**也这样做，“**立即坐下**”会降到这个高度。
5. 打开“**登录时启动**”，这样每次登录后 DeskRise 都会运行。

<p align="center"><img src="../images/settings.png" alt="DeskRise 设置" width="480"></p>

## 工作原理

- 当升降桌的高度离坐姿高度比离站姿高度更近时，计时器就会运行。60 分钟后你会收到一条通知，再过 30 秒，升降桌会升到你的站姿高度。这两个时间都可以在设置中更改。
- 菜单栏会显示距离升起还有多久。在菜单中，你可以选择“**稍后提醒 10 分钟**”、“**重新开始计时**”，用“**立即站起**”马上升起升降桌，用“**立即坐下**”把它降到坐姿高度，或者关闭“**自动升高**”。
- 你再次降下升降桌后，计时器会重新开始。
- 你离开时计时器会暂停，回来后继续。屏幕锁定、Mac 进入睡眠、键盘和鼠标 10 分钟没有动过，或者升降桌超出连接范围 10 分钟，都算作离开。
- 新的一天，计时器会重新开始。
- 控制面板的优先级始终最高。如果 DeskRise 移动升降桌时你按了桌上的按钮，或者升降桌的防撞功能让它停下，DeskRise 会立刻停止。

DeskRise 没有账户、数据分析或跟踪。它唯一的联网行为，是每天向 GitHub 询问一次是否有新版本，不会发送任何关于你的信息。你可以在设置中通过“**自动检查更新**”关闭它。

## 常见问题

**更新后，macOS 又询问蓝牙权限。**
这是正常的。没有付费的开发者证书，macOS 会把每个新版本视为不同的 App。再次允许即可。

**我的升降桌晚上会断电（定时开关）。需要重新配对吗？**
不需要。升降桌断电后会保留配对信息。等升降桌重新通电，DeskRise 会自动重新连接。如果仍然连不上，请按一下升降桌上的蓝牙按钮。

**没人在的时候，升降桌会自己动吗？**
不会。DeskRise 只会在你在 Mac 前时升起升降桌，并且总会先提醒你。屏幕锁定、Mac 睡眠或你 10 分钟没有使用时，计时器会等待。

**菜单栏里显示插头图标。**
说明 DeskRise 没有连接到升降桌。升降桌是否已通电并在连接范围内，手机 App 是否已关闭？设置窗口里有更详细的信息。

**如何卸载 DeskRise？**
从它的菜单中退出，如果你添加过登录项，请在“**系统设置 → 通用 → 登录项**”中移除，然后从“应用程序”中删除它。如果还要删除它的设置，请在“终端”中运行 `defaults delete io.github.jipjacob.deskrise`。

## 帮助添加你的升降桌

DeskRise 的设计便于添加其他品牌的升降桌。大多数带 App 的升降桌，使用的都是少数几家厂商（Linak、TiMOTION、Jiecang 等）的蓝牙控制器，每种控制器都需要一个了解其指令的小小的*驱动*。

**你不需要会写代码也能帮忙。**[提交一个 issue](https://github.com/jipjacob/deskrise/issues/new?template=new-desk.md)，告诉我们：

1. 升降桌的品牌和型号，以及控制器的品牌（通常在桌面下方控制盒的标签上）。
2. 你用来控制它的手机 App。
3. 升降桌在蓝牙中显示的名称，也就是 DeskRise 的升降桌列表或手机蓝牙设置里显示的名称。
4. 如果可以的话：用免费 App *nRF Connect*（iPhone 或 Android）截取升降桌的服务截图，并告诉我们升降桌移动时它们的值如何变化。

**如果你会写代码，**请看下面的[添加其他升降桌品牌](#添加其他升降桌品牌)。你需要有升降桌本身来测试。欢迎提交 pull request。

## 自行构建

你需要 Xcode 16 或更高版本。

```sh
git clone https://github.com/jipjacob/deskrise.git
cd deskrise
open DeskRise.xcodeproj
```

逻辑部分（计时器、升降桌协议、移动升降桌、设置）位于 Swift 包 `DeskRiseKit` 中，并带有测试：

```sh
swift test --package-path DeskRiseKit
```

`scripts/release.sh 1.0.0` 会构建通用架构、使用 ad hoc 签名的 `dist/DeskRise-1.0.0.zip`。Xcode 项目由 `project.yml` 通过 [XcodeGen](https://github.com/yonaskolb/XcodeGen) 生成（`brew install xcodegen`）；向 App 添加文件后，请运行 `xcodegen generate`。

### 添加其他升降桌品牌

每个品牌对应 `DeskRiseKit/Sources/DeskRiseKit/DeskDriver.swift` 中的一个 `DeskDriver`。它说明要使用哪些蓝牙特征、如何读取高度，以及用哪条指令把升降桌移动到指定高度。添加步骤如下：

1. 在 `DeskKind` 中添加一个 case，写明它的高度范围和它广播的蓝牙服务。
2. 编写协议（解析和指令）并附上测试，可参考 `Linak.swift` 和 `Timotion.swift`。
3. 添加一个 driver，并在 `DeskKind.driver` 中返回它。
4. 把该品牌的服务添加到 `DeskRise/BluetoothDeskLink.swift` 和 `DeskScanner.swift` 的发现列表中，目前它们只认识 Linak 和 TiMOTION。

移动循环和计时器适用于任何 driver。开始之前，请先[提交一个 issue](https://github.com/jipjacob/deskrise/issues/new?template=new-desk.md)，让其他人知道你正在做这件事。欢迎提交 pull request。

## 致谢

升降桌协议是其他人摸索出来的。谢谢你们：

- [idasen](https://github.com/newAM/idasen) 和 [linak-controller](https://github.com/rhyst/linak-controller)，提供了 Linak 协议
- [esphome-timotion-desk-controller](https://github.com/duchu-net/esphome-timotion-desk-controller)，提供了 TiMOTION TWD1 协议

IKEA、IDÅSEN、Linak 和 TiMOTION 是其各自所有者的商标。DeskRise 与它们均无关联。

## 许可证

[MIT](../../LICENSE)
