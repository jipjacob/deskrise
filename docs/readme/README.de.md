<p align="center"><a href="../../README.md">English</a> · <a href="README.zh-Hans.md">简体中文</a> · <a href="README.zh-Hant.md">繁體中文</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <b>Deutsch</b> · <a href="README.fr.md">Français</a> · <a href="README.es.md">Español</a> · <a href="README.pt-BR.md">Português (Brasil)</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.ru.md">Русский</a> · <a href="README.tr.md">Türkçe</a></p>

<p align="center"><img src="../images/icon.png" alt="" width="128"></p>

<h1 align="center">DeskRise</h1>

<p align="center">
  Dein Sitz-Steh-Schreibtisch, automatisch hochgefahren.<br>
  <a href="https://github.com/jipjacob/deskrise/releases/latest"><b>DeskRise laden</b></a> · macOS 14 oder neuer
</p>

<p align="center"><img src="../images/menu.png" alt="Das DeskRise-Menü" width="420"></p>

DeskRise ist eine kleine Menüleisten-App für den Mac, die über Bluetooth mit deinem Sitz-Steh-Schreibtisch zusammenarbeitet.

- Fährt deinen Schreibtisch nach einer Stunde Sitzen hoch (die Dauer legst du fest)
- Warnt dich vorher, und du kannst aufschieben
- Pausiert, während du nicht an deinem Mac bist
- **Jetzt absenken** und **Jetzt hochfahren** direkt in der Menüleiste
- Sagt dir Bescheid, wenn eine neue Version erscheint
- Kostenlos und Open Source, ohne Konto, ohne Tracking
- In 14 Sprachen: Englisch, Chinesisch (vereinfacht und traditionell), Japanisch, Koreanisch, Deutsch, Französisch, Spanisch, Portugiesisch (Brasilien), Italienisch, Niederländisch, Polnisch, Russisch und Türkisch

## Unterstützte Schreibtische

| Schreibtisch | Status |
|---|---|
| IKEA IDÅSEN (Linak) | Getestet |
| Andere Linak-Schreibtische mit Bluetooth (die App *Desk Control*) | Sollte funktionieren, aber die angezeigte Höhe kann abweichen |
| TiMOTION-Schreibtische mit dem Bluetooth-Dongle TWD1 (die App *Smart Move+*) | Getestet |

Du brauchst einen Mac mit Bluetooth und macOS 14 Sonoma oder neuer.

Dein Schreibtisch steht nicht in der Liste? Viele Schreibtische nutzen dieselben wenigen Bluetooth-Steuerungen, vielleicht passt er also trotzdem. Siehe [Hilf mit, deinen Schreibtisch hinzuzufügen](#hilf-mit-deinen-schreibtisch-hinzuzufügen).

## Installation

1. Lade `DeskRise-x.y.z.zip` vom [neuesten Release](https://github.com/jipjacob/deskrise/releases/latest) herunter.
2. Entpacke die Datei und ziehe **DeskRise** in deinen Ordner **Programme**.
3. Öffne DeskRise. macOS meldet, dass es die App nicht auf Schadsoftware überprüfen kann. Klicke auf **Fertig**.
4. Öffne **Systemeinstellungen → Datenschutz & Sicherheit**, scrolle nach unten und klicke bei der DeskRise-Meldung auf **Dennoch öffnen**. Bestätige mit deinem Passwort oder per Touch ID.
   *Unter macOS 14 Sonoma: Klicke bei gedrückter Control-Taste auf DeskRise im Ordner „Programme“, wähle **Öffnen** und dann noch einmal **Öffnen**.*
5. Erlaube DeskRise, **Bluetooth** zu verwenden und **Mitteilungen** zu senden.
6. Suche das DeskRise-Symbol in der Menüleiste oben rechts auf deinem Bildschirm. DeskRise hat kein Dock-Symbol und kein Hauptfenster; alles findest du in diesem Menü.

Schritt 3 und 4 sind nur einmal nötig. macOS fragt nach, weil DeskRise kostenlos ist und nicht mit einem kostenpflichtigen Apple-Entwicklerzertifikat signiert ist. Apple erklärt das unter [Mac-App von einem nicht verifizierten Entwickler öffnen](https://support.apple.com/guide/mac-help/open-a-mac-app-from-an-unknown-developer-mh40616/mac). Der gesamte Code liegt hier, falls du prüfen möchtest, was die App tut.

### Aktualisieren

Wenn eine neue Version erscheint, sagt DeskRise dir einmal Bescheid und zeigt sie oben in seinem Menü an. Wähle den Eintrag, um die Download-Seite zu öffnen. Lade die neue Version herunter und ziehe sie nach „Programme“, um die alte zu ersetzen. Deine Einstellungen bleiben erhalten. macOS fragt erneut nach der Bluetooth-Berechtigung; erlaube sie.

## Schreibtisch verbinden

Wenn du DeskRise zum ersten Mal öffnest, erscheint das Einstellungsfenster und beginnt, in der Nähe nach Schreibtischen zu suchen.

1. Schließe die App deines Schreibtischs auf deinem Smartphone (*Desk Control* oder *Smart Move+*). Ein Schreibtisch nimmt nur eine Verbindung gleichzeitig an.
2. **IDÅSEN:** Halte die Bluetooth-Taste am Bedienfeld gedrückt, bis die Leuchte blau blinkt. Das ist nur einmal nötig.
3. Wähle deinen Schreibtisch aus der Liste (zum Beispiel „Desk 1234“) und klicke auf **Diesen Schreibtisch verwenden**.
4. Lege deine **Stehhöhe** fest: Stelle den Schreibtisch auf die Höhe, in der du gern stehst, und klicke daneben auf **Aktuelle Höhe verwenden**. Mach dasselbe für deine **Sitzhöhe**, auf die **Jetzt absenken** fährt.
5. Schalte **Bei Anmeldung starten** ein, damit DeskRise bei jeder Anmeldung läuft.

<p align="center"><img src="../images/settings.png" alt="DeskRise-Einstellungen" width="480"></p>

## So funktioniert's

- Der Timer läuft, solange der Schreibtisch näher an deiner Sitzhöhe als an deiner Stehhöhe ist. Nach 60 Minuten bekommst du eine Mitteilung, und 30 Sekunden später fährt der Schreibtisch auf deine Stehhöhe. Beide Zeiten kannst du in den Einstellungen ändern.
- Die Menüleiste zeigt, wie lange es noch dauert, bis der Schreibtisch hochfährt. Im Menü kannst du **10 min aufschieben**, **Timer neu starten**, den Schreibtisch mit **Jetzt hochfahren** sofort hochfahren, ihn mit **Jetzt absenken** auf deine Sitzhöhe fahren oder **Automatisch hochfahren** ausschalten.
- Wenn du den Schreibtisch wieder absenkst, beginnt der Timer von vorn.
- Solange du abwesend bist, steht der Timer still und läuft weiter, wenn du zurück bist. Als abwesend giltst du, wenn der Bildschirm gesperrt ist, der Mac im Ruhezustand ist, du 10 Minuten lang weder Tastatur noch Maus berührt hast oder der Schreibtisch 10 Minuten lang nicht erreichbar war.
- An einem neuen Tag beginnt der Timer von vorn.
- Das Bedienfeld hat immer Vorrang. Wenn du am Schreibtisch eine Taste drückst, während DeskRise ihn bewegt, oder wenn die Kollisionserkennung des Schreibtischs ihn stoppt, hört DeskRise sofort auf zu drücken.

DeskRise hat keine Konten, keine Analysen und kein Tracking. Das Einzige, was die App online macht, ist, einmal am Tag bei GitHub nachzufragen, ob eine neue Version erschienen ist; über dich wird nichts gesendet. In den Einstellungen kannst du das mit **Automatisch nach Updates suchen** ausschalten.

## FAQ

**macOS fragt nach einem Update erneut nach der Bluetooth-Berechtigung.**
Das ist normal. Ohne kostenpflichtiges Entwicklerzertifikat hält macOS jede neue Version für eine andere App. Erlaube es einfach erneut.

**Mein Schreibtisch hat nachts keinen Strom (Zeitschaltuhr). Muss ich ihn neu koppeln?**
Nein. Der Schreibtisch behält seine Kopplungen, wenn er ohne Strom ist. DeskRise wartet und verbindet sich von selbst wieder, sobald der Schreibtisch wieder Strom hat. Falls es trotzdem nicht klappt, drücke einmal die Bluetooth-Taste am Schreibtisch.

**Kann der Schreibtisch hochfahren, wenn niemand da ist?**
Nein. DeskRise fährt den Schreibtisch nur hoch, solange du an deinem Mac bist, und warnt dich immer vorher. Wenn der Bildschirm gesperrt ist, der Mac im Ruhezustand ist oder du ihn 10 Minuten lang nicht benutzt hast, wartet der Timer.

**In der Menüleiste erscheint ein Stecker-Symbol.**
DeskRise ist nicht mit dem Schreibtisch verbunden. Hat der Schreibtisch Strom, ist er in Reichweite und ist die Smartphone-App geschlossen? Im Einstellungsfenster findest du mehr Details.

**Wie deinstalliere ich DeskRise?**
Beende die App über ihr Menü, entferne sie unter **Systemeinstellungen → Allgemein → Anmeldeobjekte**, falls du sie dort hinzugefügt hast, und lösche sie aus dem Ordner „Programme“. Um auch ihre Einstellungen zu entfernen, führe `defaults delete io.github.jipjacob.deskrise` im Terminal aus.

## Hilf mit, deinen Schreibtisch hinzuzufügen

DeskRise ist so gebaut, dass weitere Schreibtischmarken hinzukommen können. Die meisten Sitz-Steh-Schreibtische mit App nutzen eine Bluetooth-Steuerung von einem von wenigen Herstellern (Linak, TiMOTION, Jiecang und andere), und jede braucht einen kleinen *Treiber*, der ihre Befehle kennt.

**Du musst nicht programmieren können, um zu helfen.** [Eröffne ein Issue](https://github.com/jipjacob/deskrise/issues/new?template=new-desk.md) und teile uns Folgendes mit:

1. Marke und Modell des Schreibtischs sowie die Marke der Steuerung (steht oft auf einem Aufkleber an der Box unter der Tischplatte).
2. Die Smartphone-App, mit der du ihn steuerst.
3. Den Bluetooth-Namen des Schreibtischs, so wie ihn die Schreibtischliste in DeskRise oder die Bluetooth-Einstellungen deines Smartphones anzeigen.
4. Wenn möglich: einen Screenshot der Dienste des Schreibtischs in der kostenlosen App *nRF Connect* (iPhone oder Android) und was ihre Werte tun, während der Schreibtisch fährt.

**Wenn du programmierst,** lies unten [Eine weitere Schreibtischmarke hinzufügen](#eine-weitere-schreibtischmarke-hinzufügen). Zum Testen brauchst du den Schreibtisch selbst. Pull Requests sind willkommen.

## Selbst bauen

Du brauchst Xcode 16 oder neuer.

```sh
git clone https://github.com/jipjacob/deskrise.git
cd deskrise
open DeskRise.xcodeproj
```

Die Logik (Timer, Schreibtisch-Protokolle, Bewegen des Schreibtischs, Einstellungen) steckt im Swift-Paket `DeskRiseKit` und hat Tests:

```sh
swift test --package-path DeskRiseKit
```

`scripts/release.sh 1.0.0` baut ein universelles, ad hoc signiertes `dist/DeskRise-1.0.0.zip`. Das Xcode-Projekt wird mit [XcodeGen](https://github.com/yonaskolb/XcodeGen) aus `project.yml` erzeugt (`brew install xcodegen`); führe `xcodegen generate` aus, nachdem du der App Dateien hinzugefügt hast.

### Eine weitere Schreibtischmarke hinzufügen

Jede Marke ist ein `DeskDriver` in `DeskRiseKit/Sources/DeskRiseKit/DeskDriver.swift`. Er legt fest, welche Bluetooth-Characteristics verwendet werden, wie die Höhe gelesen wird und welcher Befehl den Schreibtisch auf eine Höhe fährt. So fügst du eine hinzu:

1. Füge `DeskKind` einen Case mit Höhenbereich und dem Bluetooth-Service hinzu, den die Marke ankündigt.
2. Schreibe das Protokoll (Parsing und Befehle) mit Tests, wie `Linak.swift` und `Timotion.swift`.
3. Füge einen Driver hinzu und gib ihn in `DeskKind.driver` zurück.
4. Füge die Services der Marke zur Suchliste in `DeskRise/BluetoothDeskLink.swift` und `DeskScanner.swift` hinzu, die derzeit Linak und TiMOTION kennen.

Die Bewegungsschleife und der Timer funktionieren mit jedem Driver. Bevor du anfängst, [eröffne ein Issue](https://github.com/jipjacob/deskrise/issues/new?template=new-desk.md), damit andere wissen, dass du daran arbeitest. Pull Requests sind willkommen.

## Danksagung

Die Schreibtisch-Protokolle haben andere herausgefunden. Vielen Dank:

- [idasen](https://github.com/newAM/idasen) und [linak-controller](https://github.com/rhyst/linak-controller) für das Linak-Protokoll
- [esphome-timotion-desk-controller](https://github.com/duchu-net/esphome-timotion-desk-controller) für das TiMOTION-TWD1-Protokoll

IKEA, IDÅSEN, Linak und TiMOTION sind Marken ihrer jeweiligen Inhaber. DeskRise steht in keiner Verbindung zu ihnen.

## Lizenz

[MIT](../../LICENSE)
