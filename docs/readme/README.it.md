<p align="center"><a href="../../README.md">English</a> · <a href="README.zh-Hans.md">简体中文</a> · <a href="README.zh-Hant.md">繁體中文</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.es.md">Español</a> · <a href="README.pt-BR.md">Português (Brasil)</a> · <b>Italiano</b> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.ru.md">Русский</a> · <a href="README.tr.md">Türkçe</a></p>

<p align="center"><img src="../images/icon.png" alt="" width="128"></p>

<h1 align="center">DeskRise</h1>

<p align="center">
  La tua scrivania sit-stand, alzata al posto tuo.<br>
  <a href="https://github.com/jipjacob/deskrise/releases/latest"><b>Scarica DeskRise</b></a> · macOS 14 o successivo
</p>

<p align="center"><img src="../images/menu.png" alt="Il menu di DeskRise" width="420"></p>

DeskRise è una piccola app per la barra dei menu del Mac che funziona con la tua scrivania sit-stand via Bluetooth.

- Alza la scrivania dopo un'ora passata seduto (la durata la scegli tu)
- Ti avvisa prima e puoi posticipare
- Si mette in pausa quando ti allontani dal Mac
- **Siediti ora** e **Alzati ora** dalla barra dei menu
- Ti avvisa quando esce una nuova versione
- Gratuita e open source, senza account né tracciamento
- In 14 lingue: inglese, cinese (semplificato e tradizionale), giapponese, coreano, tedesco, francese, spagnolo, portoghese (Brasile), italiano, olandese, polacco, russo e turco

## Scrivanie supportate

| Scrivania | Stato |
|---|---|
| IKEA IDÅSEN (Linak) | Testata |
| Altre scrivanie Linak con Bluetooth (l'app *Desk Control*) | Dovrebbe funzionare, ma l'altezza mostrata potrebbe non essere precisa |
| Scrivanie TiMOTION con il dongle Bluetooth TWD1 (l'app *Smart Move+*) | Testata |

Ti serve un Mac con Bluetooth e macOS 14 Sonoma o successivo.

La tua scrivania non è in elenco? Molte scrivanie usano gli stessi pochi controller Bluetooth, quindi potrebbe essere vicina al supporto. Vedi [Aiutaci ad aggiungere la tua scrivania](#aiutaci-ad-aggiungere-la-tua-scrivania).

## Installazione

1. Scarica `DeskRise-x.y.z.zip` dall'[ultima release](https://github.com/jipjacob/deskrise/releases/latest).
2. Decomprimilo e trascina **DeskRise** nella cartella **Applicazioni**.
3. Apri DeskRise. macOS dice che non può verificare l'assenza di software dannoso nell'app. Fai clic su **Fine**.
4. Apri **Impostazioni di Sistema → Privacy e sicurezza**, scorri verso il basso e fai clic su **Apri comunque** accanto al messaggio su DeskRise. Conferma con la password o con Touch ID.
   *Su macOS 14 Sonoma: fai clic con il tasto destro su DeskRise in Applicazioni, scegli **Apri**, poi di nuovo **Apri**.*
5. Consenti a DeskRise di usare il **Bluetooth** e di inviare **notifiche**.
6. Cerca l'icona di DeskRise nella barra dei menu, in alto a destra sullo schermo. DeskRise non ha un'icona nel Dock né una finestra principale: tutto si trova in quel menu.

I passaggi 3 e 4 servono solo una volta. macOS lo chiede perché DeskRise è gratuita e non è firmata con un certificato a pagamento per sviluppatori Apple. Apple lo spiega in [Aprire un'app su Mac di uno sviluppatore non identificato](https://support.apple.com/guide/mac-help/open-a-mac-app-from-an-unknown-developer-mh40616/mac). Qui trovi tutto il codice, se vuoi controllare cosa fa.

### Aggiornamento

Quando esce una nuova versione, DeskRise te lo dice una volta e la mostra in cima al suo menu. Sceglila per aprire la pagina di download. Scarica la nuova versione e trascinala in Applicazioni, sostituendo quella vecchia. Le tue impostazioni vengono mantenute. macOS chiede di nuovo il permesso per il Bluetooth: consentilo.

## Collega la tua scrivania

La prima volta che apri DeskRise, si apre la finestra delle impostazioni e inizia la ricerca delle scrivanie nelle vicinanze.

1. Chiudi l'app della scrivania sul telefono (*Desk Control* o *Smart Move+*). Una scrivania accetta una sola connessione alla volta.
2. **IDÅSEN:** tieni premuto il pulsante Bluetooth sul pannello di controllo finché la spia non lampeggia in blu. Lo devi fare una volta sola.
3. Scegli la tua scrivania dall'elenco (per esempio "Desk 1234") e fai clic su **Usa questa scrivania**.
4. Imposta la tua **altezza in piedi**: porta la scrivania all'altezza a cui ti piace stare in piedi e fai clic su **Usa altezza attuale** accanto. Fai lo stesso per l'**altezza da seduto**, a cui porta la scrivania **Siediti ora**.
5. Attiva **Apri al login** per avere DeskRise attiva a ogni accesso.

<p align="center"><img src="../images/settings.png" alt="Impostazioni di DeskRise" width="480"></p>

## Come funziona

- Il timer corre finché la scrivania è più vicina all'altezza da seduto che a quella in piedi. Dopo 60 minuti ricevi una notifica e 30 secondi dopo la scrivania sale all'altezza in piedi. Puoi cambiare entrambi i tempi nelle impostazioni.
- La barra dei menu mostra quanto manca prima che la scrivania si alzi. Dal menu puoi usare **Posticipa di 10 min**, **Riavvia timer**, alzare subito la scrivania con **Alzati ora**, portarla all'altezza da seduto con **Siediti ora** oppure disattivare **Alza automaticamente**.
- Quando riabbassi la scrivania, il timer riparte da capo.
- Mentre sei assente il timer resta fermo e riprende quando torni. Risulti assente quando lo schermo è bloccato, il Mac è in stop, non tocchi tastiera o mouse da 10 minuti oppure la scrivania è fuori portata da 10 minuti.
- Con un nuovo giorno il timer riparte da zero.
- Il pannello di controllo ha sempre la precedenza. Se premi un pulsante sulla scrivania mentre DeskRise la muove, o se l'anticollisione della scrivania la ferma, DeskRise smette subito di spingere.

DeskRise non ha account, analisi né tracciamento. L'unica cosa che fa online è chiedere a GitHub una volta al giorno se è uscita una nuova versione; non viene inviato nulla su di te. Puoi disattivarlo nelle impostazioni con **Controlla automaticamente gli aggiornamenti**.

## Domande frequenti

**macOS chiede di nuovo il permesso per il Bluetooth dopo un aggiornamento.**
È normale. Senza un certificato a pagamento per sviluppatori, macOS vede ogni nuova versione come un'app diversa. Consentilo di nuovo.

**La mia scrivania di notte non ha corrente (timer a presa). Devo associarla di nuovo?**
No. La scrivania mantiene le associazioni anche quando perde corrente. DeskRise aspetta e si riconnette da solo quando la scrivania torna alimentata. Se ancora non si connette, premi una volta il pulsante Bluetooth sulla scrivania.

**La scrivania può muoversi quando non c'è nessuno?**
No. DeskRise alza la scrivania solo quando sei al Mac e ti avvisa sempre prima. Quando lo schermo è bloccato, il Mac è in stop o non lo usi da 10 minuti, il timer aspetta.

**Nella barra dei menu c'è un'icona a forma di spina.**
DeskRise non è connessa alla scrivania. La scrivania è accesa e a portata, e l'app sul telefono è chiusa? La finestra delle impostazioni mostra più dettagli.

**Come si disinstalla DeskRise?**
Esci dal suo menu, rimuovila da **Impostazioni di Sistema → Generali → Elementi login** se l'avevi aggiunta, ed eliminala da Applicazioni. Per rimuovere anche le sue impostazioni, esegui `defaults delete io.github.jipjacob.deskrise` in Terminale.

## Aiutaci ad aggiungere la tua scrivania

DeskRise è costruita in modo che si possano aggiungere altri marchi di scrivanie. La maggior parte delle scrivanie sit-stand con un'app usa un controller Bluetooth di pochi produttori (Linak, TiMOTION, Jiecang e altri) e ognuno ha bisogno di un piccolo *driver* che conosca i suoi comandi.

**Non serve saper programmare per aiutare.** [Apri una issue](https://github.com/jipjacob/deskrise/issues/new?template=new-desk.md) e comunicaci:

1. Marca e modello della scrivania e marca del controller (spesso su un'etichetta sulla scatola sotto il piano).
2. L'app per il telefono che usi per controllarla.
3. Il nome della scrivania in Bluetooth, come lo mostrano l'elenco scrivanie di DeskRise o le impostazioni Bluetooth del telefono.
4. Se puoi: una schermata dei servizi della scrivania nell'app gratuita *nRF Connect* (iPhone o Android) e cosa fanno i suoi valori mentre la scrivania si muove.

**Se programmi,** vedi [Aggiungere un altro marchio di scrivanie](#aggiungere-un-altro-marchio-di-scrivanie) qui sotto. Ti servirà la scrivania stessa per provarlo. Le pull request sono benvenute.

## Compilala tu stesso

Ti serve Xcode 16 o successivo.

```sh
git clone https://github.com/jipjacob/deskrise.git
cd deskrise
open DeskRise.xcodeproj
```

La logica (timer, protocolli delle scrivanie, movimento della scrivania, impostazioni) si trova nel pacchetto Swift `DeskRiseKit` ed è coperta da test:

```sh
swift test --package-path DeskRiseKit
```

`scripts/release.sh 1.0.0` crea un `dist/DeskRise-1.0.0.zip` universale, con firma ad hoc. Il progetto Xcode è generato da `project.yml` con [XcodeGen](https://github.com/yonaskolb/XcodeGen) (`brew install xcodegen`); esegui `xcodegen generate` dopo aver aggiunto file all'app.

### Aggiungere un altro marchio di scrivanie

Ogni marchio è un `DeskDriver` in `DeskRiseKit/Sources/DeskRiseKit/DeskDriver.swift`. Indica quali caratteristiche Bluetooth usare, come leggere l'altezza e quale comando porta la scrivania a una certa altezza. Per aggiungerne uno:

1. Aggiungi un case a `DeskKind` con il suo intervallo di altezze e il servizio Bluetooth che annuncia.
2. Scrivi il protocollo (parsing e comandi) con i test, come `Linak.swift` e `Timotion.swift`.
3. Aggiungi un driver e restituiscilo da `DeskKind.driver`.
4. Aggiungi i servizi del marchio all'elenco di rilevamento in `DeskRise/BluetoothDeskLink.swift` e `DeskScanner.swift`, che oggi conoscono Linak e TiMOTION.

Il ciclo di movimento e il timer funzionano con qualsiasi driver. Prima di iniziare, [apri una issue](https://github.com/jipjacob/deskrise/issues/new?template=new-desk.md) così gli altri sanno che ci stai lavorando. Le pull request sono benvenute.

## Crediti

I protocolli delle scrivanie sono stati decifrati da altri. Grazie:

- [idasen](https://github.com/newAM/idasen) e [linak-controller](https://github.com/rhyst/linak-controller) per il protocollo Linak
- [esphome-timotion-desk-controller](https://github.com/duchu-net/esphome-timotion-desk-controller) per il protocollo TiMOTION TWD1

IKEA, IDÅSEN, Linak e TiMOTION sono marchi dei rispettivi proprietari. DeskRise non è affiliata a nessuno di essi.

## Licenza

[MIT](../../LICENSE)
