<p align="center"><b>English</b> · <a href="docs/readme/README.zh-Hans.md">简体中文</a> · <a href="docs/readme/README.zh-Hant.md">繁體中文</a> · <a href="docs/readme/README.ja.md">日本語</a> · <a href="docs/readme/README.ko.md">한국어</a> · <a href="docs/readme/README.de.md">Deutsch</a> · <a href="docs/readme/README.fr.md">Français</a> · <a href="docs/readme/README.es.md">Español</a> · <a href="docs/readme/README.pt-BR.md">Português (Brasil)</a> · <a href="docs/readme/README.it.md">Italiano</a> · <a href="docs/readme/README.nl.md">Nederlands</a> · <a href="docs/readme/README.pl.md">Polski</a> · <a href="docs/readme/README.ru.md">Русский</a> · <a href="docs/readme/README.tr.md">Türkçe</a></p>

<p align="center"><img src="docs/images/icon.png" alt="" width="128"></p>

<h1 align="center">DeskRise</h1>

<p align="center">
  Your sit-stand desk, raised for you.<br>
  <a href="https://github.com/jipjacob/deskrise/releases/latest"><b>Download DeskRise</b></a> · macOS 14 or later
</p>

<p align="center"><img src="docs/images/menu.png" alt="The DeskRise menu" width="420"></p>

DeskRise is a small menu bar app for the Mac that works with your sit-stand desk over Bluetooth.

- Raises your desk after an hour of sitting (you choose how long)
- Warns you first, and you can snooze
- Pauses while you're away from your Mac
- **Sit Down Now** and **Stand Up Now** from the menu bar
- Tells you when a new version is out
- Free and open source, no accounts, no tracking
- In 14 languages: English, Chinese (Simplified and Traditional), Japanese, Korean, German, French, Spanish, Portuguese (Brazil), Italian, Dutch, Polish, Russian and Turkish

## Supported desks

| Desk | Status |
|---|---|
| IKEA IDÅSEN (Linak) | Tested |
| Other Linak desks with Bluetooth (the *Desk Control* app) | Should work, but the height shown may be off |
| TiMOTION desks with the TWD1 Bluetooth dongle (the *Smart Move+* app) | Tested |

You need a Mac with Bluetooth and macOS 14 Sonoma or later.

Is your desk not listed? Many desks use the same few Bluetooth controllers, so it may be close. See [Help add your desk](#help-add-your-desk).

## Install

1. Download `DeskRise-x.y.z.zip` from the [latest release](https://github.com/jipjacob/deskrise/releases/latest).
2. Unzip it and drag **DeskRise** to your **Applications** folder.
3. Open DeskRise. macOS says it can't check the app for malicious software. Click **Done**.
4. Open **System Settings → Privacy & Security**, scroll down and click **Open Anyway** next to the DeskRise message. Confirm with your password or Touch ID.
   *On macOS 14 Sonoma: right-click DeskRise in Applications, choose **Open**, then **Open** again.*
5. Allow DeskRise to use **Bluetooth** and to send **notifications**.
6. Look for the DeskRise icon in the menu bar at the top right of your screen. DeskRise has no Dock icon or main window; everything is in that menu.

Steps 3 and 4 are needed only once. macOS asks because DeskRise is free and isn't signed with a paid Apple developer certificate. Apple explains this in [Open a Mac app from an unknown developer](https://support.apple.com/guide/mac-help/open-a-mac-app-from-an-unknown-developer-mh40616/mac). All the code is here if you want to check what it does.

### Updating

When a new version is out, DeskRise tells you once and shows it at the top of its menu. Choose it to open the download page. Download the new version and drag it to Applications, replacing the old one. Your settings are kept. macOS asks for Bluetooth permission again; allow it.

## Connect your desk

The first time you open DeskRise, its settings window opens and starts looking for desks nearby.

1. Close the desk's app on your phone (*Desk Control* or *Smart Move+*). A desk takes only one connection at a time.
2. **IDÅSEN:** press and hold the Bluetooth button on the control panel until its light blinks blue. You only need to do this once.
3. Pick your desk from the list (for example "Desk 1234") and click **Use This Desk**.
4. Set your **standing height**: put the desk where you like to stand and click **Use Current Height** next to it. Do the same for your **sitting height**, which **Sit Down Now** goes to.
5. Turn on **Start at login** to have DeskRise running every time you log in.

<p align="center"><img src="docs/images/settings.png" alt="DeskRise settings" width="480"></p>

## How it works

- The timer runs while the desk is closer to your sitting height than to your standing height. After 60 minutes you get a notification, and 30 seconds later the desk goes up to your standing height. You can change both times in the settings.
- The menu bar shows how long until the desk goes up. From the menu you can **Snooze** (10 minutes), **Restart Timer**, raise the desk now with **Stand Up Now**, take it down to your sitting height with **Sit Down Now**, or turn **Automatically Raise** off.
- When you lower the desk again, the timer starts over.
- While you're away the timer stands still and carries on when you're back. You count as away when the screen is locked, the Mac is asleep, you haven't touched the keyboard or mouse for 10 minutes, or the desk has been out of reach for 10 minutes.
- On a new day the timer starts fresh.
- The control panel always wins. If you press a button on the desk while DeskRise moves it, or the desk's anti-collision stops it, DeskRise stops pushing straight away.

DeskRise has no accounts, analytics or tracking. The only thing it does online is ask GitHub once a day whether a new version is out; nothing about you is sent. You can turn that off in the settings with **Check for updates automatically**.

## FAQ

**macOS asks for Bluetooth permission again after an update.**
That's expected. Without a paid developer certificate, macOS sees each new version as a different app. Allow it again.

**My desk has no power at night (a timer switch). Do I have to pair it again?**
No. The desk keeps its pairings when it loses power. DeskRise waits and reconnects by itself once the desk has power again. If it still doesn't connect, press the Bluetooth button on the desk once.

**Can the desk move while nobody's there?**
No. DeskRise only raises the desk while you're at your Mac, and always warns you first. When the screen is locked, the Mac is asleep or you haven't used it for 10 minutes, the timer waits.

**The menu bar shows a plug icon.**
DeskRise isn't connected to the desk. Is the desk powered and within reach, and is the phone app closed? The settings window shows more detail.

**How do I uninstall DeskRise?**
Quit it from its menu, remove it from **System Settings → General → Login Items** if you added it, and delete it from Applications. To remove its settings too, run `defaults delete io.github.jipjacob.deskrise` in Terminal.

## Help add your desk

DeskRise is built so other desk brands can be added. Most sit-stand desks with an app use a Bluetooth controller from one of a few makers (Linak, TiMOTION, Jiecang and others), and each needs a small *driver* that knows its commands.

**You don't need to code to help.** [Open an issue](https://github.com/jipjacob/deskrise/issues/new?template=new-desk.md) and tell us:

1. The desk's brand and model, and the controller's brand (often on a label on the box under the desktop).
2. The phone app you use to control it.
3. The desk's name in Bluetooth, as DeskRise's desk list or your phone's Bluetooth settings show it.
4. If you can: a screenshot of the desk's services in the free app *nRF Connect* (iPhone or Android), and what its values do while the desk moves.

**If you do code,** see [Adding another desk brand](#adding-another-desk-brand) below. You'll need the desk itself to test it. Pull requests are welcome.

## Build it yourself

You need Xcode 16 or later.

```sh
git clone https://github.com/jipjacob/deskrise.git
cd deskrise
open DeskRise.xcodeproj
```

The logic (timer, desk protocols, moving the desk, settings) lives in the `DeskRiseKit` Swift package and has tests:

```sh
swift test --package-path DeskRiseKit
```

`scripts/release.sh 1.0.0` builds a universal, ad hoc signed `dist/DeskRise-1.0.0.zip`. The Xcode project is generated from `project.yml` with [XcodeGen](https://github.com/yonaskolb/XcodeGen) (`brew install xcodegen`); run `xcodegen generate` after adding files to the app.

### Adding another desk brand

Each brand is a `DeskDriver` in `DeskRiseKit/Sources/DeskRiseKit/DeskDriver.swift`. It says which Bluetooth characteristics to use, how to read the height and which command moves the desk to a height. To add one:

1. Add a case to `DeskKind` with its height range and the Bluetooth service it advertises.
2. Write the protocol (parsing and commands) with tests, like `Linak.swift` and `Timotion.swift`.
3. Add a driver and return it from `DeskKind.driver`.
4. Add the brand's services to the discovery list in `DeskRise/BluetoothDeskLink.swift` and `DeskScanner.swift`, which currently know Linak and TiMOTION.

The move loop and the timer work with any driver. Before you start, [open an issue](https://github.com/jipjacob/deskrise/issues/new?template=new-desk.md) so others know you're on it. Pull requests are welcome.

## Credits

The desk protocols were figured out by others. Thank you:

- [idasen](https://github.com/newAM/idasen) and [linak-controller](https://github.com/rhyst/linak-controller) for the Linak protocol
- [esphome-timotion-desk-controller](https://github.com/duchu-net/esphome-timotion-desk-controller) for the TiMOTION TWD1 protocol

IKEA, IDÅSEN, Linak and TiMOTION are trademarks of their owners. DeskRise isn't affiliated with any of them.

## License

[MIT](LICENSE)
