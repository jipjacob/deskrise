<p align="center"><a href="../../README.md">English</a> · <a href="README.zh-Hans.md">简体中文</a> · <a href="README.zh-Hant.md">繁體中文</a> · <b>日本語</b> · <a href="README.ko.md">한국어</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.es.md">Español</a> · <a href="README.pt-BR.md">Português (Brasil)</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.ru.md">Русский</a> · <a href="README.tr.md">Türkçe</a></p>

<p align="center"><img src="../images/icon.png" alt="" width="128"></p>

<h1 align="center">DeskRise</h1>

<p align="center">
  昇降デスクを、自動で上げてくれます。<br>
  <a href="https://github.com/jipjacob/deskrise/releases/latest"><b>DeskRiseをダウンロード</b></a> · macOS 14以降
</p>

<p align="center"><img src="../images/menu.png" alt="DeskRiseのメニュー" width="420"></p>

DeskRiseは、Bluetoothで昇降デスクと連携するMac用の小さなメニューバーアプリです。

- 1時間座り続けるとデスクを上げます（時間は変更できます）
- 先に警告するので、スヌーズもできます
- Macから離れている間は一時停止します
- メニューバーから**今すぐ座る**と**今すぐ立つ**が使えます
- 新しいバージョンが出たらお知らせします
- 無料のオープンソースで、アカウントも追跡もありません
- 14言語に対応：英語、中国語（簡体字・繁体字）、日本語、韓国語、ドイツ語、フランス語、スペイン語、ポルトガル語（ブラジル）、イタリア語、オランダ語、ポーランド語、ロシア語、トルコ語

## 対応デスク

| デスク | 状況 |
|---|---|
| IKEA IDÅSEN（Linak） | 動作確認済み |
| Bluetooth対応のその他のLinak製デスク（*Desk Control*アプリ） | 動作するはずですが、表示される高さがずれることがあります |
| TWD1 Bluetoothドングル付きのTiMOTION製デスク（*Smart Move+*アプリ） | 動作確認済み |

BluetoothとmacOS 14 Sonoma以降を搭載したMacが必要です。

お使いのデスクが載っていない場合も、多くのデスクが同じ数種類のBluetoothコントローラを使っているため、動く可能性があります。[デスクの追加に協力する](#デスクの追加に協力する)をご覧ください。

## インストール

1. [最新リリース](https://github.com/jipjacob/deskrise/releases/latest)から`DeskRise-x.y.z.zip`をダウンロードします。
2. 解凍して、**DeskRise**を**アプリケーション**フォルダにドラッグします。
3. DeskRiseを開きます。macOSから、悪意のあるソフトウェアかどうか確認できないと表示されます。**完了**をクリックします。
4. **システム設定 → プライバシーとセキュリティ**を開き、下にスクロールして、DeskRiseのメッセージの横にある**このまま開く**をクリックします。パスワードまたはTouch IDで確定します。
   *macOS 14 Sonomaの場合：アプリケーションフォルダでDeskRiseを右クリックして**開く**を選び、もう一度**開く**をクリックします。*
5. DeskRiseに**Bluetooth**の使用と**通知**の送信を許可します。
6. 画面右上のメニューバーにDeskRiseのアイコンが表示されます。DeskRiseにはDockアイコンもメインウインドウもなく、操作はすべてそのメニューから行います。

手順3と4が必要なのは最初の1回だけです。macOSが確認を求めるのは、DeskRiseが無料で、Appleの有料デベロッパ証明書で署名されていないためです。詳しくはAppleの[開発元不明のMacアプリを開く](https://support.apple.com/guide/mac-help/open-a-mac-app-from-an-unknown-developer-mh40616/mac)をご覧ください。コードはすべてここで公開しているので、動作を自分で確かめることもできます。

### アップデート

新しいバージョンが出ると、DeskRiseが1回だけお知らせし、メニューの一番上に表示します。それを選ぶとダウンロードページが開きます。新しいバージョンをダウンロードして、アプリケーションフォルダの古いものと置き換えてください。設定は引き継がれます。macOSからBluetoothの許可をもう一度求められるので、許可してください。

## デスクを接続する

DeskRiseを初めて開くと設定ウインドウが開き、近くのデスクの検索が始まります。

1. スマートフォンのデスク用アプリ（*Desk Control*または*Smart Move+*）を閉じます。デスクは一度に1つの接続しか受け付けません。
2. **IDÅSEN：**操作パネルのBluetoothボタンを、ライトが青く点滅するまで押し続けます。これは1回だけで済みます。
3. 一覧からデスク（たとえば「Desk 1234」）を選び、**このデスクを使用**をクリックします。
4. **立つ高さ**を設定します。デスクを立って作業しやすい高さにして、その横の**現在の高さを使用**をクリックします。**座る高さ**も同じように設定します。**今すぐ座る**を選ぶと、この高さに下がります。
5. **ログイン時に開く**をオンにすると、ログインのたびにDeskRiseが起動します。

<p align="center"><img src="../images/settings.png" alt="DeskRiseの設定" width="480"></p>

## 仕組み

- タイマーは、デスクが立つ高さよりも座る高さに近い間、動き続けます。60分たつと通知が届き、その30秒後にデスクが立つ高さまで上がります。この2つの時間は設定で変更できます。
- メニューバーには、デスクが上がるまでの残り時間が表示されます。メニューからは、**10分スヌーズ**、**タイマーをやり直す**、**今すぐ立つ**でデスクをすぐに上げる、**今すぐ座る**で座る高さまで下げる、**自動で上げる**をオフにする、といった操作ができます。
- デスクをもう一度下げると、タイマーは最初からやり直しになります。
- 席を離れている間はタイマーが止まり、戻ると再開します。画面がロックされている、Macがスリープしている、キーボードやマウスを10分間触っていない、デスクが10分間圏外になっている、のいずれかの場合は離席中とみなされます。
- 日付が変わると、タイマーはリセットされます。
- 操作パネルが常に優先されます。DeskRiseがデスクを動かしている最中にデスクのボタンを押した場合や、デスクの衝突防止機能が働いた場合は、DeskRiseはすぐに動かすのをやめます。

DeskRiseには、アカウントも解析も追跡もありません。インターネットを使うのは、新しいバージョンが出ているかを1日に1回GitHubに問い合わせるときだけで、あなたに関する情報は一切送信されません。これは設定の**アップデートを自動的に確認**でオフにできます。

## FAQ

**アップデートのあと、macOSがBluetoothの許可をもう一度求めてきます。**
想定どおりの動作です。有料のデベロッパ証明書がないため、macOSは新しいバージョンを別のアプリとして扱います。もう一度許可してください。

**夜はデスクの電源が切れます（タイマースイッチ）。ペアリングし直す必要がありますか？**
いいえ。デスクは電源が切れてもペアリング情報を保持しています。DeskRiseは待機し、デスクに電源が入ると自動で再接続します。それでも接続しない場合は、デスクのBluetoothボタンを1回押してください。

**誰もいないときにデスクが動くことはありますか？**
いいえ。DeskRiseがデスクを上げるのは、あなたがMacの前にいるときだけで、必ず先に警告します。画面がロックされている、Macがスリープしている、または10分間使っていない場合、タイマーは待機します。

**メニューバーにプラグのアイコンが表示されます。**
DeskRiseがデスクに接続されていません。デスクの電源が入っていて、近くにあり、スマートフォンのアプリが閉じているかを確認してください。設定ウインドウに詳しい状況が表示されます。

**DeskRiseをアンインストールするには？**
メニューから終了し、追加している場合は**システム設定 → 一般 → ログイン項目**から削除して、アプリケーションフォルダから削除します。設定も削除するには、ターミナルで`defaults delete io.github.jipjacob.deskrise`を実行します。

## デスクの追加に協力する

DeskRiseは、ほかのブランドのデスクも追加できるように作られています。アプリで操作できる昇降デスクの多くは、数社のメーカー（Linak、TiMOTION、Jiecangなど）のBluetoothコントローラを使っていて、それぞれにコマンドを理解する小さな*ドライバ*が必要です。

**協力するのにコーディングは必要ありません。**[issueを作成して](https://github.com/jipjacob/deskrise/issues/new?template=new-desk.md)、次のことを教えてください。

1. デスクのブランドとモデル、およびコントローラのブランド（天板の下にある箱のラベルに書かれていることが多いです）。
2. 操作に使っているスマートフォンのアプリ。
3. Bluetoothでのデスクの名前。DeskRiseのデスク一覧か、スマートフォンのBluetooth設定に表示されているものです。
4. できれば、無料アプリ*nRF Connect*（iPhoneまたはAndroid）で表示したデスクのサービスのスクリーンショットと、デスクが動いている間の値の変化。

**コーディングができる方は、**下の[別のデスクブランドを追加する](#別のデスクブランドを追加する)をご覧ください。動作確認にはデスク本体が必要です。プルリクエストを歓迎します。

## 自分でビルドする

Xcode 16以降が必要です。

```sh
git clone https://github.com/jipjacob/deskrise.git
cd deskrise
open DeskRise.xcodeproj
```

ロジック（タイマー、デスクのプロトコル、デスクの移動、設定）は`DeskRiseKit` Swiftパッケージにあり、テストもあります。

```sh
swift test --package-path DeskRiseKit
```

`scripts/release.sh 1.0.0`で、ユニバーサルバイナリでアドホック署名された`dist/DeskRise-1.0.0.zip`をビルドします。Xcodeプロジェクトは[XcodeGen](https://github.com/yonaskolb/XcodeGen)（`brew install xcodegen`）で`project.yml`から生成されます。アプリにファイルを追加したら、`xcodegen generate`を実行してください。

### 別のデスクブランドを追加する

各ブランドは、`DeskRiseKit/Sources/DeskRiseKit/DeskDriver.swift`にある`DeskDriver`です。使用するBluetoothキャラクタリスティック、高さの読み取り方、デスクを指定の高さに動かすコマンドを定義します。追加するには次の手順を行います。

1. `DeskKind`に、そのブランドの高さの範囲とアドバタイズするBluetoothサービスを持つcaseを追加します。
2. `Linak.swift`や`Timotion.swift`のように、プロトコル（パースとコマンド）をテストとともに書きます。
3. ドライバを追加し、`DeskKind.driver`から返します。
4. `DeskRise/BluetoothDeskLink.swift`と`DeskScanner.swift`の検出リストに、そのブランドのサービスを追加します。現在はLinakとTiMOTIONのみが登録されています。

移動ループとタイマーは、どのドライバでも動作します。始める前に[issueを作成して](https://github.com/jipjacob/deskrise/issues/new?template=new-desk.md)、ほかの人に取り組み中であることを知らせてください。プルリクエストを歓迎します。

## クレジット

デスクのプロトコルは、ほかの方々が解き明かしてくれたものです。ありがとうございます。

- [idasen](https://github.com/newAM/idasen)と[linak-controller](https://github.com/rhyst/linak-controller)：Linakのプロトコル
- [esphome-timotion-desk-controller](https://github.com/duchu-net/esphome-timotion-desk-controller)：TiMOTION TWD1のプロトコル

IKEA、IDÅSEN、Linak、TiMOTIONは、それぞれの所有者の商標です。DeskRiseはこれらの企業とは一切関係ありません。

## ライセンス

[MIT](../../LICENSE)
