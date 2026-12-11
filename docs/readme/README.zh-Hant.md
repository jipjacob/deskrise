<p align="center"><a href="../../README.md">English</a> · <a href="README.zh-Hans.md">简体中文</a> · <b>繁體中文</b> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.es.md">Español</a> · <a href="README.pt-BR.md">Português (Brasil)</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.ru.md">Русский</a> · <a href="README.tr.md">Türkçe</a></p>

<p align="center"><img src="../images/icon.png" alt="" width="128"></p>

<h1 align="center">DeskRise</h1>

<p align="center">
  你的升降桌，自動為你升起。<br>
  <a href="https://github.com/jipjacob/deskrise/releases/latest"><b>下載 DeskRise</b></a> · 需要 macOS 14 或以上版本
</p>

<p align="center"><img src="../images/menu.png" alt="DeskRise 選單" width="420"></p>

DeskRise 是一款小巧的 Mac 選單列 App，透過藍牙控制你的升降桌。

- 坐滿一小時後自動升起升降桌（時間長度可自行設定）
- 升起前先提醒你，還可以稍後提醒
- 你離開 Mac 時自動暫停
- 在選單列中即可選擇**立即坐下**和**立即站起**
- 有新版本時通知你
- 免費開源，不需要帳號，不做任何追蹤
- 支援 14 種語言：英文、中文（簡體和繁體）、日文、韓文、德文、法文、西班牙文、葡萄牙文（巴西）、義大利文、荷蘭文、波蘭文、俄文和土耳其文

## 支援的升降桌

| 升降桌 | 狀態 |
|---|---|
| IKEA IDÅSEN（Linak） | 已測試 |
| 其他支援藍牙的 Linak 升降桌（使用 *Desk Control* App） | 應該可用，但顯示的高度可能有偏差 |
| 配有 TWD1 藍牙接收器的 TiMOTION 升降桌（使用 *Smart Move+* App） | 已測試 |

你需要一台具備藍牙的 Mac，系統為 macOS 14 Sonoma 或以上版本。

你的升降桌不在列表中？許多升降桌使用相同的幾種藍牙控制器，所以很可能也能支援。請參閱[協助新增你的升降桌](#協助新增你的升降桌)。

## 安裝

1. 從[最新版本](https://github.com/jipjacob/deskrise/releases/latest)下載 `DeskRise-x.y.z.zip`。
2. 解壓縮後，把 **DeskRise** 拖到「**應用程式**」檔案夾。
3. 打開 DeskRise。macOS 會提示無法檢查此 App 是否含有惡意軟體。按一下「**完成**」。
4. 打開「**系統設定 → 隱私權與安全性**」，向下捲動，按一下 DeskRise 提示旁邊的「**強制打開**」。使用密碼或 Touch ID 確認。
   *在 macOS 14 Sonoma 上：在「應用程式」中按住 Control 鍵按一下 DeskRise，選擇「**打開**」，然後再按一次「**打開**」。*
5. 允許 DeskRise 使用**藍牙**並傳送**通知**。
6. 在螢幕右上角的選單列中找到 DeskRise 圖像。DeskRise 沒有 Dock 圖像，也沒有主視窗，所有功能都在這個選單裡。

第 3 步和第 4 步只需要做一次。macOS 會詢問，是因為 DeskRise 是免費的，沒有使用付費的 Apple 開發者憑證簽署。Apple 在[打開來自未識別開發者的 Mac App](https://support.apple.com/guide/mac-help/open-a-mac-app-from-an-unknown-developer-mh40616/mac) 中對此有說明。所有程式碼都在這裡，你可以自行查看它做了什麼。

### 更新

有新版本時，DeskRise 會通知你一次，並顯示在選單頂部。選取它即可打開下載頁面。下載新版本，拖到「應用程式」中取代舊版本。你的設定會保留。macOS 會再次詢問藍牙權限，請選擇允許。

## 連接你的升降桌

第一次打開 DeskRise 時，會彈出設定視窗，並開始搜尋附近的升降桌。

1. 關閉手機上的升降桌 App（*Desk Control* 或 *Smart Move+*）。升降桌同一時間只能有一個連線。
2. **IDÅSEN：**按住控制面板上的藍牙按鈕，直到指示燈閃爍藍光。只需要做這一次。
3. 在列表中選擇你的升降桌（例如「Desk 1234」），然後按一下「**使用此升降桌**」。
4. 設定你的**站姿高度**：把升降桌調到你喜歡的站立高度，然後按一下旁邊的「**使用目前高度**」。對**坐姿高度**也這樣做，「**立即坐下**」會降到這個高度。
5. 打開「**登入時啟動**」，這樣每次登入後 DeskRise 都會執行。

<p align="center"><img src="../images/settings.png" alt="DeskRise 設定" width="480"></p>

## 運作方式

- 當升降桌的高度離坐姿高度比離站姿高度更近時，計時器就會執行。60 分鐘後你會收到一則通知，再過 30 秒，升降桌會升到你的站姿高度。這兩個時間都可以在設定中更改。
- 選單列會顯示距離升起還有多久。在選單中，你可以選擇「**稍後提醒 10 分鐘**」、「**重新開始計時**」，用「**立即站起**」馬上升起升降桌，用「**立即坐下**」把它降到坐姿高度，或是關閉「**自動升高**」。
- 你再次降下升降桌後，計時器會重新開始。
- 你離開時計時器會暫停，回來後繼續。螢幕鎖定、Mac 進入睡眠、鍵盤和滑鼠 10 分鐘沒有動過，或是升降桌超出連線範圍 10 分鐘，都算作離開。
- 新的一天，計時器會重新開始。
- 控制面板的優先順序永遠最高。如果 DeskRise 移動升降桌時你按了桌上的按鈕，或是升降桌的防撞功能讓它停下，DeskRise 會立刻停止。

DeskRise 沒有帳號、數據分析或追蹤。它唯一的連網行為，是每天向 GitHub 詢問一次是否有新版本，不會傳送任何關於你的資訊。你可以在設定中透過「**自動檢查更新項目**」關閉它。

## 常見問題

**更新後，macOS 又詢問藍牙權限。**
這是正常的。沒有付費的開發者憑證，macOS 會把每個新版本視為不同的 App。再次允許即可。

**我的升降桌晚上會斷電（定時開關）。需要重新配對嗎？**
不需要。升降桌斷電後會保留配對資訊。等升降桌重新通電，DeskRise 會自動重新連線。如果仍然連不上，請按一下升降桌上的藍牙按鈕。

**沒人在的時候，升降桌會自己動嗎？**
不會。DeskRise 只會在你在 Mac 前時升起升降桌，而且一定會先提醒你。螢幕鎖定、Mac 睡眠或你 10 分鐘沒有使用時，計時器會等待。

**選單列裡顯示插頭圖像。**
表示 DeskRise 沒有連接到升降桌。升降桌是否已通電並在連線範圍內，手機 App 是否已關閉？設定視窗裡有更詳細的資訊。

**如何解除安裝 DeskRise？**
從它的選單中結束，如果你加入過登入項目，請在「**系統設定 → 一般 → 登入項目**」中移除，然後從「應用程式」中刪除它。如果還要刪除它的設定，請在「終端機」中執行 `defaults delete io.github.jipjacob.deskrise`。

## 協助新增你的升降桌

DeskRise 的設計便於新增其他品牌的升降桌。大多數附有 App 的升降桌，使用的都是少數幾家廠商（Linak、TiMOTION、Jiecang 等）的藍牙控制器，每種控制器都需要一個了解其指令的小小的*驅動程式*。

**你不需要會寫程式也能幫忙。**[提出一個 issue](https://github.com/jipjacob/deskrise/issues/new?template=new-desk.md)，告訴我們：

1. 升降桌的品牌和型號，以及控制器的品牌（通常在桌面下方控制盒的標籤上）。
2. 你用來控制它的手機 App。
3. 升降桌在藍牙中顯示的名稱，也就是 DeskRise 的升降桌列表或手機藍牙設定裡顯示的名稱。
4. 如果可以的話：用免費 App *nRF Connect*（iPhone 或 Android）擷取升降桌的服務畫面，並告訴我們升降桌移動時它們的值如何變化。

**如果你會寫程式，**請看下面的[新增其他升降桌品牌](#新增其他升降桌品牌)。你需要有升降桌本身來測試。歡迎提交 pull request。

## 自行建置

你需要 Xcode 16 或以上版本。

```sh
git clone https://github.com/jipjacob/deskrise.git
cd deskrise
open DeskRise.xcodeproj
```

邏輯部分（計時器、升降桌協定、移動升降桌、設定）位於 Swift 套件 `DeskRiseKit` 中，並附有測試：

```sh
swift test --package-path DeskRiseKit
```

`scripts/release.sh 1.0.0` 會建置通用架構、使用 ad hoc 簽署的 `dist/DeskRise-1.0.0.zip`。Xcode 專案由 `project.yml` 透過 [XcodeGen](https://github.com/yonaskolb/XcodeGen) 產生（`brew install xcodegen`）；向 App 新增檔案後，請執行 `xcodegen generate`。

### 新增其他升降桌品牌

每個品牌對應 `DeskRiseKit/Sources/DeskRiseKit/DeskDriver.swift` 中的一個 `DeskDriver`。它說明要使用哪些藍牙特徵、如何讀取高度，以及用哪條指令把升降桌移動到指定高度。新增步驟如下：

1. 在 `DeskKind` 中新增一個 case，寫明它的高度範圍和它廣播的藍牙服務。
2. 撰寫協定（解析和指令）並附上測試，可參考 `Linak.swift` 和 `Timotion.swift`。
3. 新增一個 driver，並在 `DeskKind.driver` 中回傳它。
4. 把該品牌的服務新增到 `DeskRise/BluetoothDeskLink.swift` 和 `DeskScanner.swift` 的探索列表中，目前它們只認得 Linak 和 TiMOTION。

移動迴圈和計時器適用於任何 driver。開始之前，請先[提出一個 issue](https://github.com/jipjacob/deskrise/issues/new?template=new-desk.md)，讓其他人知道你正在做這件事。歡迎提交 pull request。

## 致謝

升降桌協定是其他人摸索出來的。謝謝你們：

- [idasen](https://github.com/newAM/idasen) 和 [linak-controller](https://github.com/rhyst/linak-controller)，提供了 Linak 協定
- [esphome-timotion-desk-controller](https://github.com/duchu-net/esphome-timotion-desk-controller)，提供了 TiMOTION TWD1 協定

IKEA、IDÅSEN、Linak 和 TiMOTION 是其各自所有者的商標。DeskRise 與它們均無關聯。

## 授權

[MIT](../../LICENSE)
