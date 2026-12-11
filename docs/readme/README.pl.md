<p align="center"><a href="../../README.md">English</a> · <a href="README.zh-Hans.md">简体中文</a> · <a href="README.zh-Hant.md">繁體中文</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.es.md">Español</a> · <a href="README.pt-BR.md">Português (Brasil)</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <b>Polski</b> · <a href="README.ru.md">Русский</a> · <a href="README.tr.md">Türkçe</a></p>

<p align="center"><img src="../images/icon.png" alt="" width="128"></p>

<h1 align="center">DeskRise</h1>

<p align="center">
  Twoje biurko z regulacją wysokości, podnoszone za Ciebie.<br>
  <a href="https://github.com/jipjacob/deskrise/releases/latest"><b>Pobierz DeskRise</b></a> · macOS 14 lub nowszy
</p>

<p align="center"><img src="../images/menu.png" alt="Menu DeskRise" width="420"></p>

DeskRise to mała aplikacja na pasku menu Maca, która współpracuje z Twoim biurkiem z regulacją wysokości przez Bluetooth.

- Podnosi biurko po godzinie siedzenia (czas ustawiasz sam)
- Najpierw ostrzega, a Ty możesz odłożyć podniesienie
- Wstrzymuje się, gdy nie ma Cię przy Macu
- **Usiądź teraz** i **Wstań teraz** z paska menu
- Informuje, gdy pojawi się nowa wersja
- Darmowa i open source, bez kont i śledzenia
- W 14 językach: angielskim, chińskim (uproszczonym i tradycyjnym), japońskim, koreańskim, niemieckim, francuskim, hiszpańskim, portugalskim (brazylijskim), włoskim, niderlandzkim, polskim, rosyjskim i tureckim

## Obsługiwane biurka

| Biurko | Status |
|---|---|
| IKEA IDÅSEN (Linak) | Przetestowane |
| Inne biurka Linak z Bluetooth (aplikacja *Desk Control*) | Powinno działać, ale wyświetlana wysokość może być niedokładna |
| Biurka TiMOTION z kluczem Bluetooth TWD1 (aplikacja *Smart Move+*) | Przetestowane |

Potrzebujesz Maca z Bluetooth i systemem macOS 14 Sonoma lub nowszym.

Nie ma Twojego biurka na liście? Wiele biurek używa tych samych kilku kontrolerów Bluetooth, więc może być blisko obsługi. Zobacz [Pomóż dodać swoje biurko](#pomóż-dodać-swoje-biurko).

## Instalacja

1. Pobierz `DeskRise-x.y.z.zip` z [najnowszego wydania](https://github.com/jipjacob/deskrise/releases/latest).
2. Rozpakuj go i przeciągnij **DeskRise** do folderu **Aplikacje**.
3. Otwórz DeskRise. macOS poinformuje, że nie może sprawdzić aplikacji pod kątem złośliwego oprogramowania. Kliknij **Gotowe**.
4. Otwórz **Ustawienia systemowe → Prywatność i ochrona**, przewiń w dół i kliknij **Otwórz mimo to** obok komunikatu o DeskRise. Potwierdź hasłem lub za pomocą Touch ID.
   *W macOS 14 Sonoma: kliknij DeskRise w folderze Aplikacje prawym przyciskiem myszy, wybierz **Otwórz**, a potem jeszcze raz **Otwórz**.*
5. Zezwól DeskRise na korzystanie z **Bluetooth** i wysyłanie **powiadomień**.
6. Znajdź ikonę DeskRise na pasku menu w prawym górnym rogu ekranu. DeskRise nie ma ikony w Docku ani głównego okna; wszystko jest w tym menu.

Kroki 3 i 4 są potrzebne tylko raz. macOS pyta, bo DeskRise jest darmowy i nie jest podpisany płatnym certyfikatem dewelopera Apple. Apple wyjaśnia to w artykule [Otwieranie aplikacji na Macu od nieznanego dewelopera](https://support.apple.com/guide/mac-help/open-a-mac-app-from-an-unknown-developer-mh40616/mac). Cały kod jest tutaj, jeśli chcesz sprawdzić, co robi.

### Aktualizacja

Gdy pojawi się nowa wersja, DeskRise raz Cię o tym poinformuje i pokaże ją na górze swojego menu. Wybierz ją, aby otworzyć stronę pobierania. Pobierz nową wersję i przeciągnij ją do folderu Aplikacje, zastępując starą. Twoje ustawienia zostaną zachowane. macOS ponownie poprosi o zgodę na Bluetooth; zezwól na to.

## Połącz biurko

Gdy po raz pierwszy otworzysz DeskRise, pojawi się okno ustawień i zacznie szukać biurek w pobliżu.

1. Zamknij aplikację biurka na telefonie (*Desk Control* lub *Smart Move+*). Biurko przyjmuje naraz tylko jedno połączenie.
2. **IDÅSEN:** przytrzymaj przycisk Bluetooth na panelu sterowania, aż dioda zacznie migać na niebiesko. Wystarczy to zrobić raz.
3. Wybierz swoje biurko z listy (na przykład „Desk 1234”) i kliknij **Użyj tego biurka**.
4. Ustaw **wysokość na stojąco**: ustaw biurko tak, jak lubisz przy nim stać, i kliknij obok **Użyj bieżącej wysokości**. Zrób to samo dla **wysokości na siedząco**, na którą biurko ustawia **Usiądź teraz**.
5. Włącz **Otwieraj podczas logowania**, aby DeskRise działał po każdym zalogowaniu.

<p align="center"><img src="../images/settings.png" alt="Ustawienia DeskRise" width="480"></p>

## Jak to działa

- Timer odlicza czas, gdy biurko jest bliżej wysokości na siedząco niż na stojąco. Po 60 minutach dostajesz powiadomienie, a 30 sekund później biurko podnosi się na wysokość na stojąco. Oba czasy możesz zmienić w ustawieniach.
- Pasek menu pokazuje, ile czasu zostało do podniesienia biurka. Z menu możesz użyć **Odłóż o 10 min**, **Uruchom timer ponownie**, od razu podnieść biurko przyciskiem **Wstań teraz**, opuścić je na wysokość na siedząco przyciskiem **Usiądź teraz** albo wyłączyć **Podnoś automatycznie**.
- Gdy ponownie obniżysz biurko, timer zaczyna odliczać od nowa.
- Gdy nie ma Cię przy komputerze, timer stoi i rusza dalej po Twoim powrocie. Uznaje się, że Cię nie ma, gdy ekran jest zablokowany, Mac jest uśpiony, od 10 minut nie dotykasz klawiatury ani myszy albo biurko jest poza zasięgiem od 10 minut.
- Nowego dnia timer zaczyna od nowa.
- Panel sterowania zawsze ma pierwszeństwo. Jeśli naciśniesz przycisk na biurku, gdy DeskRise je przesuwa, albo zatrzyma je system antykolizyjny biurka, DeskRise od razu przestaje je pchać.

DeskRise nie ma kont, analityki ani śledzenia. Jedyne, co robi online, to raz dziennie pytanie GitHuba, czy jest nowa wersja; nic o Tobie nie jest wysyłane. Możesz to wyłączyć w ustawieniach opcją **Automatycznie sprawdzaj aktualizacje**.

## FAQ

**macOS po aktualizacji znowu prosi o zgodę na Bluetooth.**
To normalne. Bez płatnego certyfikatu dewelopera macOS traktuje każdą nową wersję jak inną aplikację. Zezwól na to ponownie.

**Moje biurko nocą nie ma zasilania (wyłącznik czasowy). Czy muszę parować je od nowa?**
Nie. Biurko zachowuje sparowane urządzenia po utracie zasilania. DeskRise czeka i sam łączy się ponownie, gdy biurko znów dostanie prąd. Jeśli nadal się nie połączy, naciśnij raz przycisk Bluetooth na biurku.

**Czy biurko może się ruszać, gdy nikogo nie ma?**
Nie. DeskRise podnosi biurko tylko wtedy, gdy jesteś przy Macu, i zawsze najpierw Cię ostrzega. Gdy ekran jest zablokowany, Mac jest uśpiony albo nie używasz go od 10 minut, timer czeka.

**Na pasku menu widać ikonę wtyczki.**
DeskRise nie jest połączony z biurkiem. Czy biurko jest zasilane i w zasięgu, a aplikacja na telefonie zamknięta? Więcej szczegółów pokazuje okno ustawień.

**Jak odinstalować DeskRise?**
Zakończ go z jego menu, usuń go z **Ustawienia systemowe → Ogólne → Logowanie**, jeśli go tam dodano, i usuń go z folderu Aplikacje. Aby usunąć także jego ustawienia, uruchom w Terminalu polecenie `defaults delete io.github.jipjacob.deskrise`.

## Pomóż dodać swoje biurko

DeskRise jest zbudowany tak, aby można było dodawać biurka innych marek. Większość biurek z regulacją wysokości i aplikacją używa kontrolera Bluetooth jednego z kilku producentów (Linak, TiMOTION, Jiecang i inni), a każdy z nich wymaga małego *sterownika*, który zna jego polecenia.

**Nie musisz programować, żeby pomóc.** [Otwórz zgłoszenie (issue)](https://github.com/jipjacob/deskrise/issues/new?template=new-desk.md) i napisz nam:

1. Markę i model biurka oraz markę kontrolera (często na naklejce na obudowie pod blatem).
2. Aplikację na telefonie, której używasz do sterowania nim.
3. Nazwę biurka w Bluetooth, taką jak pokazuje lista biurek w DeskRise lub ustawienia Bluetooth w telefonie.
4. Jeśli możesz: zrzut ekranu usług biurka w darmowej aplikacji *nRF Connect* (iPhone lub Android) i informację, co robią jej wartości, gdy biurko się porusza.

**Jeśli programujesz,** zajrzyj poniżej do sekcji [Dodawanie kolejnej marki biurek](#dodawanie-kolejnej-marki-biurek). Do przetestowania będziesz potrzebować samego biurka. Pull requesty są mile widziane.

## Zbuduj samodzielnie

Potrzebujesz Xcode 16 lub nowszego.

```sh
git clone https://github.com/jipjacob/deskrise.git
cd deskrise
open DeskRise.xcodeproj
```

Logika (timer, protokoły biurek, poruszanie biurkiem, ustawienia) znajduje się w pakiecie Swift `DeskRiseKit` i ma testy:

```sh
swift test --package-path DeskRiseKit
```

`scripts/release.sh 1.0.0` buduje uniwersalny plik `dist/DeskRise-1.0.0.zip` z podpisem ad hoc. Projekt Xcode jest generowany z `project.yml` za pomocą [XcodeGen](https://github.com/yonaskolb/XcodeGen) (`brew install xcodegen`); po dodaniu plików do aplikacji uruchom `xcodegen generate`.

### Dodawanie kolejnej marki biurek

Każda marka to `DeskDriver` w `DeskRiseKit/Sources/DeskRiseKit/DeskDriver.swift`. Określa on, których charakterystyk Bluetooth użyć, jak odczytać wysokość i które polecenie ustawia biurko na daną wysokość. Aby dodać nową:

1. Dodaj wartość do `DeskKind` z zakresem wysokości i usługą Bluetooth, którą biurko ogłasza.
2. Napisz protokół (parsowanie i polecenia) z testami, tak jak `Linak.swift` i `Timotion.swift`.
3. Dodaj sterownik i zwróć go z `DeskKind.driver`.
4. Dodaj usługi marki do listy wykrywania w `DeskRise/BluetoothDeskLink.swift` i `DeskScanner.swift`, które obecnie znają Linak i TiMOTION.

Pętla ruchu i timer działają z każdym sterownikiem. Zanim zaczniesz, [otwórz zgłoszenie (issue)](https://github.com/jipjacob/deskrise/issues/new?template=new-desk.md), żeby inni wiedzieli, że nad tym pracujesz. Pull requesty są mile widziane.

## Podziękowania

Protokoły biurek zostały odkryte przez innych. Dziękujemy:

- [idasen](https://github.com/newAM/idasen) i [linak-controller](https://github.com/rhyst/linak-controller) za protokół Linak
- [esphome-timotion-desk-controller](https://github.com/duchu-net/esphome-timotion-desk-controller) za protokół TiMOTION TWD1

IKEA, IDÅSEN, Linak i TiMOTION są znakami towarowymi ich właścicieli. DeskRise nie jest z żadnym z nich powiązany.

## Licencja

[MIT](../../LICENSE)
