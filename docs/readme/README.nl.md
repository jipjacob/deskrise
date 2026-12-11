<p align="center"><a href="../../README.md">English</a> · <a href="README.zh-Hans.md">简体中文</a> · <a href="README.zh-Hant.md">繁體中文</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.es.md">Español</a> · <a href="README.pt-BR.md">Português (Brasil)</a> · <a href="README.it.md">Italiano</a> · <b>Nederlands</b> · <a href="README.pl.md">Polski</a> · <a href="README.ru.md">Русский</a> · <a href="README.tr.md">Türkçe</a></p>

<p align="center"><img src="../images/icon.png" alt="" width="128"></p>

<h1 align="center">DeskRise</h1>

<p align="center">
  Je zit-stabureau, voor je omhoog gezet.<br>
  <a href="https://github.com/jipjacob/deskrise/releases/latest"><b>DeskRise downloaden</b></a> · macOS 14 of nieuwer
</p>

<p align="center"><img src="../images/menu.png" alt="Het DeskRise-menu" width="420"></p>

DeskRise is een kleine menubalk-app voor de Mac die via Bluetooth met je zit-stabureau werkt.

- Zet je bureau omhoog na een uur zitten (de duur kies je zelf)
- Waarschuwt je eerst, en je kunt uitstellen
- Pauzeert zolang je niet achter je Mac zit
- **Nu omlaag** en **Nu omhoog** vanuit de menubalk
- Laat het weten als er een nieuwe versie is
- Gratis en open source, geen accounts, geen tracking
- In 14 talen: Engels, Chinees (vereenvoudigd en traditioneel), Japans, Koreaans, Duits, Frans, Spaans, Portugees (Brazilië), Italiaans, Nederlands, Pools, Russisch en Turks

## Ondersteunde bureaus

| Bureau | Status |
|---|---|
| IKEA IDÅSEN (Linak) | Getest |
| Andere Linak-bureaus met Bluetooth (de app *Desk Control*) | Zou moeten werken, maar de getoonde hoogte kan afwijken |
| TiMOTION-bureaus met de TWD1 Bluetooth-dongle (de app *Smart Move+*) | Getest |

Je hebt een Mac met Bluetooth en macOS 14 Sonoma of nieuwer nodig.

Staat jouw bureau er niet bij? Veel bureaus gebruiken dezelfde paar Bluetooth-controllers, dus het zit er misschien dicht bij. Zie [Help je bureau toe te voegen](#help-je-bureau-toe-te-voegen).

## Installeren

1. Download `DeskRise-x.y.z.zip` van de [laatste release](https://github.com/jipjacob/deskrise/releases/latest).
2. Pak het uit en sleep **DeskRise** naar je map **Apps**.
3. Open DeskRise. macOS meldt dat de app niet op schadelijke software kan worden gecontroleerd. Klik op **Gereed**.
4. Open **Systeeminstellingen → Privacy en beveiliging**, scrol omlaag en klik op **Open toch** naast het bericht over DeskRise. Bevestig met je wachtwoord of Touch ID.
   *In macOS 14 Sonoma: klik met de rechtermuisknop op DeskRise in Apps, kies **Open** en klik nogmaals op **Open**.*
5. Geef DeskRise toestemming om **Bluetooth** te gebruiken en **meldingen** te sturen.
6. Zoek het DeskRise-icoon in de menubalk rechtsboven op je scherm. DeskRise heeft geen Dock-icoon of hoofdvenster; alles zit in dat menu.

Stap 3 en 4 zijn maar één keer nodig. macOS vraagt erom omdat DeskRise gratis is en niet is ondertekend met een betaald Apple-ontwikkelaarscertificaat. Apple legt dit uit in [Een Mac-app van een onbekende ontwikkelaar openen](https://support.apple.com/guide/mac-help/open-a-mac-app-from-an-unknown-developer-mh40616/mac). Alle code staat hier, als je wilt nagaan wat de app doet.

### Updaten

Als er een nieuwe versie is, laat DeskRise dat één keer weten en toont het die bovenaan het menu. Kies de versie om de downloadpagina te openen. Download de nieuwe versie en sleep hem naar Apps, zodat hij de oude vervangt. Je instellingen blijven bewaard. macOS vraagt opnieuw om toestemming voor Bluetooth; sta dat toe.

## Je bureau verbinden

De eerste keer dat je DeskRise opent, gaat het instellingenvenster open en begint het te zoeken naar bureaus in de buurt.

1. Sluit de app van het bureau op je telefoon (*Desk Control* of *Smart Move+*). Een bureau accepteert maar één verbinding tegelijk.
2. **IDÅSEN:** houd de Bluetooth-knop op het bedieningspaneel ingedrukt tot het lampje blauw knippert. Dit hoef je maar één keer te doen.
3. Kies je bureau in de lijst (bijvoorbeeld “Desk 1234”) en klik op **Dit bureau gebruiken**.
4. Stel je **stahoogte** in: zet het bureau op de hoogte waarop je graag staat en klik ernaast op **Huidige hoogte gebruiken**. Doe hetzelfde voor je **zithoogte**, waar **Nu omlaag** naartoe gaat.
5. Zet **Starten bij inloggen** aan, zodat DeskRise elke keer draait als je inlogt.

<p align="center"><img src="../images/settings.png" alt="DeskRise-instellingen" width="480"></p>

## Hoe het werkt

- De timer loopt zolang het bureau dichter bij je zithoogte staat dan bij je stahoogte. Na 60 minuten krijg je een melding en 30 seconden later gaat het bureau omhoog naar je stahoogte. Je kunt beide tijden aanpassen in de instellingen.
- De menubalk toont hoe lang het nog duurt voordat het bureau omhoog gaat. Vanuit het menu kun je **Snooze** gebruiken (10 minuten), de **Timer opnieuw starten**, het bureau meteen omhoog zetten met **Nu omhoog**, het naar je zithoogte brengen met **Nu omlaag**, of **Automatisch omhoog** uitzetten.
- Als je het bureau weer omlaag zet, begint de timer opnieuw.
- Terwijl je weg bent, staat de timer stil en loopt hij door als je terug bent. Je telt als weg als het scherm is vergrendeld, de Mac slaapt, je 10 minuten niet aan het toetsenbord of de muis hebt gezeten, of het bureau 10 minuten buiten bereik is geweest.
- Op een nieuwe dag begint de timer opnieuw.
- Het bedieningspaneel wint altijd. Als je op een knop van het bureau drukt terwijl DeskRise het beweegt, of de aanrijbeveiliging van het bureau het stopt, houdt DeskRise meteen op met duwen.

DeskRise heeft geen accounts, analyses of tracking. Het enige wat de app online doet, is één keer per dag aan GitHub vragen of er een nieuwe versie is; er wordt niets over jou verstuurd. Je kunt dat in de instellingen uitzetten met **Automatisch op updates controleren**.

## Veelgestelde vragen

**macOS vraagt na een update opnieuw om toestemming voor Bluetooth.**
Dat is normaal. Zonder betaald ontwikkelaarscertificaat ziet macOS elke nieuwe versie als een andere app. Sta het opnieuw toe.

**Mijn bureau heeft ’s nachts geen stroom (een tijdschakelaar). Moet ik het opnieuw koppelen?**
Nee. Het bureau onthoudt zijn koppelingen als de stroom wegvalt. DeskRise wacht en verbindt zelf weer zodra het bureau weer stroom heeft. Lukt het dan nog niet, druk dan één keer op de Bluetooth-knop van het bureau.

**Kan het bureau bewegen als er niemand is?**
Nee. DeskRise zet het bureau alleen omhoog als je achter je Mac zit en waarschuwt je altijd eerst. Als het scherm is vergrendeld, de Mac slaapt of je hem 10 minuten niet hebt gebruikt, wacht de timer.

**De menubalk toont een stekkericoon.**
DeskRise is niet met het bureau verbonden. Staat het bureau aan en binnen bereik, en is de app op je telefoon gesloten? Het instellingenvenster toont meer details.

**Hoe verwijder ik DeskRise?**
Stop de app via het menu, verwijder hem uit **Systeeminstellingen → Algemeen → Inlogonderdelen** als je hem daar had toegevoegd, en verwijder hem uit Apps. Wil je ook de instellingen wissen, voer dan `defaults delete io.github.jipjacob.deskrise` uit in Terminal.

## Help je bureau toe te voegen

DeskRise is zo gebouwd dat er andere bureaumerken kunnen worden toegevoegd. De meeste zit-stabureaus met een app gebruiken een Bluetooth-controller van een van een paar fabrikanten (Linak, TiMOTION, Jiecang en andere), en elk heeft een klein *stuurprogramma* nodig dat de commando’s kent.

**Je hoeft niet te kunnen programmeren om te helpen.** [Maak een issue aan](https://github.com/jipjacob/deskrise/issues/new?template=new-desk.md) en vertel ons:

1. Het merk en model van het bureau, en het merk van de controller (vaak op een label op de kast onder het blad).
2. De app op je telefoon waarmee je het bedient.
3. De naam van het bureau in Bluetooth, zoals de bureaulijst van DeskRise of de Bluetooth-instellingen van je telefoon die tonen.
4. Als het kan: een schermafbeelding van de services van het bureau in de gratis app *nRF Connect* (iPhone of Android), en wat de waarden doen terwijl het bureau beweegt.

**Als je wel programmeert,** zie hieronder [Nog een bureaumerk toevoegen](#nog-een-bureaumerk-toevoegen). Je hebt het bureau zelf nodig om het te testen. Pull requests zijn welkom.

## Zelf bouwen

Je hebt Xcode 16 of nieuwer nodig.

```sh
git clone https://github.com/jipjacob/deskrise.git
cd deskrise
open DeskRise.xcodeproj
```

De logica (timer, bureauprotocollen, het bureau bewegen, instellingen) zit in het Swift-package `DeskRiseKit` en heeft tests:

```sh
swift test --package-path DeskRiseKit
```

`scripts/release.sh 1.0.0` bouwt een universele, ad hoc ondertekende `dist/DeskRise-1.0.0.zip`. Het Xcode-project wordt gegenereerd uit `project.yml` met [XcodeGen](https://github.com/yonaskolb/XcodeGen) (`brew install xcodegen`); voer `xcodegen generate` uit nadat je bestanden aan de app hebt toegevoegd.

### Nog een bureaumerk toevoegen

Elk merk is een `DeskDriver` in `DeskRiseKit/Sources/DeskRiseKit/DeskDriver.swift`. Die bepaalt welke Bluetooth-characteristics worden gebruikt, hoe de hoogte wordt gelezen en welk commando het bureau naar een hoogte beweegt. Zo voeg je er een toe:

1. Voeg een case toe aan `DeskKind` met het hoogtebereik en de Bluetooth-service die het bureau adverteert.
2. Schrijf het protocol (parsen en commando’s) met tests, zoals `Linak.swift` en `Timotion.swift`.
3. Voeg een driver toe en geef die terug vanuit `DeskKind.driver`.
4. Voeg de services van het merk toe aan de ontdekkingslijst in `DeskRise/BluetoothDeskLink.swift` en `DeskScanner.swift`, die nu Linak en TiMOTION kennen.

De beweeglus en de timer werken met elke driver. Maak eerst [een issue aan](https://github.com/jipjacob/deskrise/issues/new?template=new-desk.md), zodat anderen weten dat je ermee bezig bent. Pull requests zijn welkom.

## Dankwoord

De bureauprotocollen zijn door anderen uitgezocht. Bedankt:

- [idasen](https://github.com/newAM/idasen) en [linak-controller](https://github.com/rhyst/linak-controller) voor het Linak-protocol
- [esphome-timotion-desk-controller](https://github.com/duchu-net/esphome-timotion-desk-controller) voor het TiMOTION TWD1-protocol

IKEA, IDÅSEN, Linak en TiMOTION zijn handelsmerken van hun eigenaren. DeskRise is niet verbonden met een van hen.

## Licentie

[MIT](../../LICENSE)
