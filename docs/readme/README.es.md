<p align="center"><a href="../../README.md">English</a> · <a href="README.zh-Hans.md">简体中文</a> · <a href="README.zh-Hant.md">繁體中文</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <b>Español</b> · <a href="README.pt-BR.md">Português (Brasil)</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.ru.md">Русский</a> · <a href="README.tr.md">Türkçe</a></p>

<p align="center"><img src="../images/icon.png" alt="" width="128"></p>

<h1 align="center">DeskRise</h1>

<p align="center">
  Tu escritorio regulable en altura, subido por ti.<br>
  <a href="https://github.com/jipjacob/deskrise/releases/latest"><b>Descargar DeskRise</b></a> · macOS 14 o posterior
</p>

<p align="center"><img src="../images/menu.png" alt="El menú de DeskRise" width="420"></p>

DeskRise es una pequeña app de barra de menús para el Mac que funciona con tu escritorio regulable en altura por Bluetooth.

- Sube tu escritorio tras una hora sentado (tú eliges cuánto tiempo)
- Te avisa antes y puedes posponerlo
- Se pausa mientras estás lejos de tu Mac
- **Bajar ahora** y **Subir ahora** desde la barra de menús
- Te avisa cuando hay una versión nueva
- Gratis y de código abierto, sin cuentas ni seguimiento
- En 14 idiomas: inglés, chino (simplificado y tradicional), japonés, coreano, alemán, francés, español, portugués (Brasil), italiano, neerlandés, polaco, ruso y turco

## Escritorios compatibles

| Escritorio | Estado |
|---|---|
| IKEA IDÅSEN (Linak) | Probado |
| Otros escritorios Linak con Bluetooth (la app *Desk Control*) | Debería funcionar, pero la altura que se muestra puede no ser exacta |
| Escritorios TiMOTION con el adaptador Bluetooth TWD1 (la app *Smart Move+*) | Probado |

Necesitas un Mac con Bluetooth y macOS 14 Sonoma o posterior.

¿Tu escritorio no aparece en la lista? Muchos escritorios usan los mismos pocos controladores Bluetooth, así que puede que sea compatible. Consulta [Ayuda a añadir tu escritorio](#ayuda-a-añadir-tu-escritorio).

## Instalación

1. Descarga `DeskRise-x.y.z.zip` de la [última versión](https://github.com/jipjacob/deskrise/releases/latest).
2. Descomprímelo y arrastra **DeskRise** a tu carpeta **Aplicaciones**.
3. Abre DeskRise. macOS dice que no puede comprobar si la app contiene software malicioso. Haz clic en **Listo**.
4. Abre **Ajustes del Sistema → Privacidad y seguridad**, desplázate hacia abajo y haz clic en **Abrir igualmente** junto al mensaje de DeskRise. Confirma con tu contraseña o con Touch ID.
   *En macOS 14 Sonoma: haz clic con el botón derecho en DeskRise en Aplicaciones, elige **Abrir** y vuelve a elegir **Abrir**.*
5. Permite que DeskRise use **Bluetooth** y envíe **notificaciones**.
6. Busca el icono de DeskRise en la barra de menús, arriba a la derecha de la pantalla. DeskRise no tiene icono en el Dock ni ventana principal; todo está en ese menú.

Los pasos 3 y 4 solo hacen falta una vez. macOS lo pide porque DeskRise es gratis y no está firmado con un certificado de desarrollador de Apple de pago. Apple lo explica en [Abrir una app de un desarrollador no identificado en el Mac](https://support.apple.com/guide/mac-help/open-a-mac-app-from-an-unknown-developer-mh40616/mac). Todo el código está aquí por si quieres comprobar qué hace.

### Actualización

Cuando hay una versión nueva, DeskRise te avisa una vez y la muestra en la parte superior de su menú. Elígela para abrir la página de descarga. Descarga la versión nueva y arrástrala a Aplicaciones, sustituyendo la anterior. Tus ajustes se conservan. macOS vuelve a pedir permiso para usar Bluetooth; permítelo.

## Conectar tu escritorio

La primera vez que abres DeskRise, se abre su ventana de ajustes y empieza a buscar escritorios cercanos.

1. Cierra la app del escritorio en tu teléfono (*Desk Control* o *Smart Move+*). Un escritorio solo admite una conexión a la vez.
2. **IDÅSEN:** mantén pulsado el botón Bluetooth del panel de control hasta que su luz parpadee en azul. Solo tienes que hacerlo una vez.
3. Elige tu escritorio de la lista (por ejemplo, «Desk 1234») y haz clic en **Usar este escritorio**.
4. Define tu **altura de pie**: pon el escritorio a la altura a la que te gusta estar de pie y haz clic en **Usar altura actual** a su lado. Haz lo mismo con tu **altura sentado**, a la que lleva **Bajar ahora**.
5. Activa **Abrir al iniciar sesión** para que DeskRise esté en marcha cada vez que inicies sesión.

<p align="center"><img src="../images/settings.png" alt="Ajustes de DeskRise" width="480"></p>

## Cómo funciona

- El temporizador corre mientras el escritorio está más cerca de tu altura sentado que de tu altura de pie. A los 60 minutos recibes una notificación y 30 segundos después el escritorio sube a tu altura de pie. Puedes cambiar ambos tiempos en los ajustes.
- La barra de menús muestra cuánto falta para que suba el escritorio. Desde el menú puedes **Posponer 10 min**, **Reiniciar temporizador**, subir el escritorio ahora mismo con **Subir ahora**, bajarlo a tu altura sentado con **Bajar ahora** o desactivar **Subir automáticamente**.
- Cuando vuelves a bajar el escritorio, el temporizador empieza de nuevo.
- Mientras estás ausente, el temporizador se detiene y continúa cuando vuelves. Cuentas como ausente cuando la pantalla está bloqueada, el Mac está en reposo, llevas 10 minutos sin tocar el teclado ni el ratón, o el escritorio lleva 10 minutos fuera de alcance.
- Cada día nuevo el temporizador empieza de cero.
- El panel de control siempre manda. Si pulsas un botón del escritorio mientras DeskRise lo mueve, o si el sistema anticolisión del escritorio lo detiene, DeskRise deja de empujar enseguida.

DeskRise no tiene cuentas, analíticas ni seguimiento. Lo único que hace en línea es preguntar a GitHub una vez al día si hay una versión nueva; no se envía nada sobre ti. Puedes desactivarlo en los ajustes con **Buscar actualizaciones automáticamente**.

## Preguntas frecuentes

**macOS vuelve a pedir permiso para usar Bluetooth después de una actualización.**
Es lo esperado. Sin un certificado de desarrollador de pago, macOS considera cada versión nueva como una app distinta. Vuelve a permitirlo.

**Mi escritorio se queda sin corriente por la noche (un temporizador de enchufe). ¿Tengo que emparejarlo otra vez?**
No. El escritorio conserva sus emparejamientos cuando se queda sin corriente. DeskRise espera y se reconecta solo cuando el escritorio vuelve a tener corriente. Si aun así no se conecta, pulsa una vez el botón Bluetooth del escritorio.

**¿Puede moverse el escritorio cuando no hay nadie?**
No. DeskRise solo sube el escritorio mientras estás en tu Mac y siempre te avisa antes. Cuando la pantalla está bloqueada, el Mac está en reposo o llevas 10 minutos sin usarlo, el temporizador espera.

**La barra de menús muestra un icono de enchufe.**
DeskRise no está conectado al escritorio. ¿Tiene corriente el escritorio, está al alcance y la app del teléfono está cerrada? La ventana de ajustes da más detalles.

**¿Cómo desinstalo DeskRise?**
Sal de la app desde su menú, quítala de **Ajustes del Sistema → General → Ítems de inicio** si la añadiste, y elimínala de Aplicaciones. Para borrar también sus ajustes, ejecuta `defaults delete io.github.jipjacob.deskrise` en Terminal.

## Ayuda a añadir tu escritorio

DeskRise está pensado para poder añadir otras marcas de escritorios. La mayoría de los escritorios regulables con app usan un controlador Bluetooth de unos pocos fabricantes (Linak, TiMOTION, Jiecang y otros), y cada uno necesita un pequeño *controlador* (driver) que conozca sus comandos.

**No necesitas programar para ayudar.** [Abre una incidencia](https://github.com/jipjacob/deskrise/issues/new?template=new-desk.md) y cuéntanos:

1. La marca y el modelo del escritorio, y la marca del controlador (suele estar en una etiqueta de la caja bajo el tablero).
2. La app de teléfono que usas para controlarlo.
3. El nombre del escritorio en Bluetooth, tal como lo muestran la lista de escritorios de DeskRise o los ajustes de Bluetooth de tu teléfono.
4. Si puedes: una captura de pantalla de los servicios del escritorio en la app gratuita *nRF Connect* (iPhone o Android) y qué hacen sus valores mientras el escritorio se mueve.

**Si programas,** consulta más abajo [Añadir otra marca de escritorio](#añadir-otra-marca-de-escritorio). Necesitarás el escritorio para probarlo. Los pull requests son bienvenidos.

## Compílalo tú mismo

Necesitas Xcode 16 o posterior.

```sh
git clone https://github.com/jipjacob/deskrise.git
cd deskrise
open DeskRise.xcodeproj
```

La lógica (temporizador, protocolos de los escritorios, movimiento del escritorio, ajustes) está en el paquete Swift `DeskRiseKit` y tiene pruebas:

```sh
swift test --package-path DeskRiseKit
```

`scripts/release.sh 1.0.0` genera un `dist/DeskRise-1.0.0.zip` universal y con firma ad hoc. El proyecto de Xcode se genera a partir de `project.yml` con [XcodeGen](https://github.com/yonaskolb/XcodeGen) (`brew install xcodegen`); ejecuta `xcodegen generate` después de añadir archivos a la app.

### Añadir otra marca de escritorio

Cada marca es un `DeskDriver` en `DeskRiseKit/Sources/DeskRiseKit/DeskDriver.swift`. Indica qué características Bluetooth usar, cómo leer la altura y qué comando lleva el escritorio a una altura. Para añadir una:

1. Añade un caso a `DeskKind` con su rango de alturas y el servicio Bluetooth que anuncia.
2. Escribe el protocolo (análisis y comandos) con pruebas, como `Linak.swift` y `Timotion.swift`.
3. Añade un driver y devuélvelo desde `DeskKind.driver`.
4. Añade los servicios de la marca a la lista de descubrimiento en `DeskRise/BluetoothDeskLink.swift` y `DeskScanner.swift`, que ahora conocen Linak y TiMOTION.

El bucle de movimiento y el temporizador funcionan con cualquier driver. Antes de empezar, [abre una incidencia](https://github.com/jipjacob/deskrise/issues/new?template=new-desk.md) para que los demás sepan que estás en ello. Los pull requests son bienvenidos.

## Créditos

Los protocolos de los escritorios los descubrieron otras personas. Gracias:

- [idasen](https://github.com/newAM/idasen) y [linak-controller](https://github.com/rhyst/linak-controller) por el protocolo de Linak
- [esphome-timotion-desk-controller](https://github.com/duchu-net/esphome-timotion-desk-controller) por el protocolo TiMOTION TWD1

IKEA, IDÅSEN, Linak y TiMOTION son marcas de sus propietarios. DeskRise no está afiliado a ninguno de ellos.

## Licencia

[MIT](../../LICENSE)
