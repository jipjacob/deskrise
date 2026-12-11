<p align="center"><a href="../../README.md">English</a> · <a href="README.zh-Hans.md">简体中文</a> · <a href="README.zh-Hant.md">繁體中文</a> · <a href="README.ja.md">日本語</a> · <b>한국어</b> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.es.md">Español</a> · <a href="README.pt-BR.md">Português (Brasil)</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.ru.md">Русский</a> · <a href="README.tr.md">Türkçe</a></p>

<p align="center"><img src="../images/icon.png" alt="" width="128"></p>

<h1 align="center">DeskRise</h1>

<p align="center">
  높이 조절 책상을 알아서 올려 줍니다.<br>
  <a href="https://github.com/jipjacob/deskrise/releases/latest"><b>DeskRise 다운로드</b></a> · macOS 14 이상
</p>

<p align="center"><img src="../images/menu.png" alt="DeskRise 메뉴" width="420"></p>

DeskRise는 Bluetooth로 높이 조절 책상과 연동되는 Mac용 작은 메뉴 막대 앱입니다.

- 한 시간 동안 앉아 있으면 책상을 올립니다(시간은 직접 정할 수 있습니다)
- 먼저 경고해 주며, 다시 알림도 설정할 수 있습니다
- Mac에서 자리를 비운 동안에는 일시 정지합니다
- 메뉴 막대에서 **지금 앉기**와 **지금 서기**를 사용할 수 있습니다
- 새 버전이 나오면 알려 줍니다
- 무료 오픈 소스이며, 계정도 추적도 없습니다
- 14개 언어 지원: 영어, 중국어(간체 및 번체), 일본어, 한국어, 독일어, 프랑스어, 스페인어, 포르투갈어(브라질), 이탈리아어, 네덜란드어, 폴란드어, 러시아어, 튀르키예어

## 지원하는 책상

| 책상 | 상태 |
|---|---|
| IKEA IDÅSEN(Linak) | 테스트 완료 |
| Bluetooth를 지원하는 그 밖의 Linak 책상(*Desk Control* 앱) | 작동할 것으로 보이지만 표시되는 높이가 다를 수 있습니다 |
| TWD1 Bluetooth 동글이 있는 TiMOTION 책상(*Smart Move+* 앱) | 테스트 완료 |

Bluetooth가 있는 Mac과 macOS 14 Sonoma 이상이 필요합니다.

사용 중인 책상이 목록에 없나요? 많은 책상이 같은 몇 가지 Bluetooth 컨트롤러를 사용하므로 비슷할 수 있습니다. [내 책상 추가에 도움 주기](#내-책상-추가에-도움-주기)를 확인해 보세요.

## 설치

1. [최신 릴리스](https://github.com/jipjacob/deskrise/releases/latest)에서 `DeskRise-x.y.z.zip`을 다운로드합니다.
2. 압축을 풀고 **DeskRise**를 **응용 프로그램** 폴더로 드래그합니다.
3. DeskRise를 엽니다. macOS가 악성 소프트웨어인지 확인할 수 없다고 알려 줍니다. **완료**를 클릭합니다.
4. **시스템 설정 → 개인정보 보호 및 보안**을 열고 아래로 스크롤하여 DeskRise 메시지 옆의 **그래도 열기**를 클릭합니다. 암호 또는 Touch ID로 확인합니다.
   *macOS 14 Sonoma에서는 응용 프로그램 폴더에서 DeskRise를 마우스 오른쪽 버튼으로 클릭하고 **열기**를 선택한 다음, 한 번 더 **열기**를 클릭합니다.*
5. DeskRise가 **Bluetooth**를 사용하고 **알림**을 보내도록 허용합니다.
6. 화면 오른쪽 위 메뉴 막대에서 DeskRise 아이콘을 찾아보세요. DeskRise에는 Dock 아이콘이나 기본 윈도우가 없으며, 모든 기능을 이 메뉴에서 사용합니다.

3단계와 4단계는 처음 한 번만 필요합니다. DeskRise는 무료 앱이고 유료 Apple 개발자 인증서로 서명되지 않았기 때문에 macOS가 확인을 요청하는 것입니다. 자세한 내용은 Apple의 [확인되지 않은 개발자의 Mac 앱 열기](https://support.apple.com/guide/mac-help/open-a-mac-app-from-an-unknown-developer-mh40616/mac)에서 볼 수 있습니다. 모든 코드가 여기에 공개되어 있으니 어떻게 동작하는지 직접 확인할 수도 있습니다.

### 업데이트

새 버전이 나오면 DeskRise가 한 번 알려 주고 메뉴 맨 위에 표시합니다. 그것을 선택하면 다운로드 페이지가 열립니다. 새 버전을 다운로드하여 응용 프로그램 폴더로 드래그해 이전 버전을 교체하세요. 설정은 그대로 유지됩니다. macOS가 Bluetooth 권한을 다시 요청하면 허용하세요.

## 책상 연결하기

DeskRise를 처음 열면 설정 윈도우가 열리고 주변의 책상을 찾기 시작합니다.

1. 휴대폰에서 책상 앱(*Desk Control* 또는 *Smart Move+*)을 닫습니다. 책상은 한 번에 하나의 연결만 받을 수 있습니다.
2. **IDÅSEN:** 컨트롤 패널의 Bluetooth 버튼을 불빛이 파랗게 깜박일 때까지 길게 누릅니다. 이 과정은 한 번만 하면 됩니다.
3. 목록에서 책상(예: "Desk 1234")을 선택하고 **이 책상 사용**을 클릭합니다.
4. **서는 높이**를 설정합니다. 서서 일하기 좋은 높이로 책상을 맞춘 다음, 그 옆의 **현재 높이 사용**을 클릭합니다. **앉는 높이**도 같은 방법으로 설정하세요. **지금 앉기**를 선택하면 이 높이로 내려갑니다.
5. **로그인 시 열기**를 켜면 로그인할 때마다 DeskRise가 실행됩니다.

<p align="center"><img src="../images/settings.png" alt="DeskRise 설정" width="480"></p>

## 작동 방식

- 타이머는 책상이 서는 높이보다 앉는 높이에 더 가까운 동안 작동합니다. 60분이 지나면 알림이 오고, 30초 뒤에 책상이 서는 높이까지 올라갑니다. 두 시간 모두 설정에서 바꿀 수 있습니다.
- 메뉴 막대에는 책상이 올라가기까지 남은 시간이 표시됩니다. 메뉴에서 **10분 다시 알림**, **타이머 다시 시작**을 선택하거나, **지금 서기**로 책상을 바로 올리고, **지금 앉기**로 앉는 높이까지 내리고, **자동으로 올리기**를 끌 수 있습니다.
- 책상을 다시 내리면 타이머가 처음부터 다시 시작됩니다.
- 자리를 비운 동안에는 타이머가 멈췄다가 돌아오면 이어집니다. 화면이 잠겨 있거나, Mac이 잠자기 상태이거나, 키보드나 마우스를 10분 동안 만지지 않았거나, 책상이 10분 동안 연결 범위를 벗어났다면 자리를 비운 것으로 간주합니다.
- 새로운 날이 시작되면 타이머도 새로 시작됩니다.
- 컨트롤 패널이 항상 우선합니다. DeskRise가 책상을 움직이는 동안 책상의 버튼을 누르거나 책상의 충돌 방지 기능이 작동하면 DeskRise는 즉시 밀기를 멈춥니다.

DeskRise에는 계정, 분석, 추적이 없습니다. 온라인에서 하는 일은 새 버전이 나왔는지 하루에 한 번 GitHub에 물어보는 것뿐이며, 사용자에 관한 정보는 전송되지 않습니다. 설정에서 **업데이트 자동 확인**으로 이 기능을 끌 수 있습니다.

## 자주 묻는 질문

**업데이트 후 macOS가 Bluetooth 권한을 다시 요청합니다.**
정상입니다. 유료 개발자 인증서가 없으면 macOS는 새 버전을 다른 앱으로 인식합니다. 다시 허용해 주세요.

**밤에는 책상 전원이 꺼집니다(타이머 스위치). 다시 페어링해야 하나요?**
아니요. 책상은 전원이 꺼져도 페어링 정보를 유지합니다. DeskRise는 기다렸다가 책상에 전원이 다시 들어오면 알아서 다시 연결합니다. 그래도 연결되지 않으면 책상의 Bluetooth 버튼을 한 번 누르세요.

**아무도 없을 때 책상이 움직일 수 있나요?**
아니요. DeskRise는 사용자가 Mac 앞에 있을 때만 책상을 올리며, 항상 먼저 경고합니다. 화면이 잠겨 있거나, Mac이 잠자기 상태이거나, 10분 동안 사용하지 않으면 타이머는 대기합니다.

**메뉴 막대에 플러그 아이콘이 표시됩니다.**
DeskRise가 책상에 연결되어 있지 않다는 뜻입니다. 책상 전원이 켜져 있고 가까이 있는지, 휴대폰 앱이 닫혀 있는지 확인하세요. 설정 윈도우에서 더 자세한 내용을 볼 수 있습니다.

**DeskRise를 삭제하려면 어떻게 하나요?**
메뉴에서 종료하고, 로그인 항목에 추가했다면 **시스템 설정 → 일반 → 로그인 항목**에서 제거한 다음, 응용 프로그램 폴더에서 삭제합니다. 설정까지 지우려면 터미널에서 `defaults delete io.github.jipjacob.deskrise`를 실행하세요.

## 내 책상 추가에 도움 주기

DeskRise는 다른 브랜드의 책상도 추가할 수 있도록 만들어졌습니다. 앱으로 제어하는 대부분의 높이 조절 책상은 소수 제조사(Linak, TiMOTION, Jiecang 등)의 Bluetooth 컨트롤러를 사용하며, 각각 해당 명령을 아는 작은 *드라이버*가 필요합니다.

**도와주는 데 코딩은 필요하지 않습니다.** [이슈를 열어](https://github.com/jipjacob/deskrise/issues/new?template=new-desk.md) 다음을 알려 주세요.

1. 책상의 브랜드와 모델, 그리고 컨트롤러의 브랜드(상판 아래 상자의 라벨에 적혀 있는 경우가 많습니다).
2. 책상을 제어하는 데 사용하는 휴대폰 앱.
3. DeskRise의 책상 목록이나 휴대폰의 Bluetooth 설정에 표시되는, Bluetooth에서의 책상 이름.
4. 가능하다면, 무료 앱 *nRF Connect*(iPhone 또는 Android)에서 본 책상의 서비스 스크린샷과, 책상이 움직이는 동안 값이 어떻게 바뀌는지.

**코딩을 할 수 있다면** 아래의 [다른 책상 브랜드 추가하기](#다른-책상-브랜드-추가하기)를 참고하세요. 테스트하려면 책상 실물이 필요합니다. 풀 리퀘스트를 환영합니다.

## 직접 빌드하기

Xcode 16 이상이 필요합니다.

```sh
git clone https://github.com/jipjacob/deskrise.git
cd deskrise
open DeskRise.xcodeproj
```

로직(타이머, 책상 프로토콜, 책상 이동, 설정)은 `DeskRiseKit` Swift 패키지에 있으며 테스트가 포함되어 있습니다.

```sh
swift test --package-path DeskRiseKit
```

`scripts/release.sh 1.0.0`은 유니버설 바이너리로 애드혹 서명된 `dist/DeskRise-1.0.0.zip`을 빌드합니다. Xcode 프로젝트는 [XcodeGen](https://github.com/yonaskolb/XcodeGen)(`brew install xcodegen`)으로 `project.yml`에서 생성됩니다. 앱에 파일을 추가한 후에는 `xcodegen generate`를 실행하세요.

### 다른 책상 브랜드 추가하기

각 브랜드는 `DeskRiseKit/Sources/DeskRiseKit/DeskDriver.swift`에 있는 `DeskDriver`입니다. 어떤 Bluetooth 특성을 사용할지, 높이를 어떻게 읽을지, 책상을 특정 높이로 움직이는 명령이 무엇인지 정의합니다. 추가하려면 다음과 같이 합니다.

1. `DeskKind`에 해당 브랜드의 높이 범위와 광고하는 Bluetooth 서비스를 담은 case를 추가합니다.
2. `Linak.swift`와 `Timotion.swift`처럼 프로토콜(파싱과 명령)을 테스트와 함께 작성합니다.
3. 드라이버를 추가하고 `DeskKind.driver`에서 반환합니다.
4. `DeskRise/BluetoothDeskLink.swift`와 `DeskScanner.swift`의 검색 목록에 해당 브랜드의 서비스를 추가합니다. 현재는 Linak과 TiMOTION만 등록되어 있습니다.

이동 루프와 타이머는 어떤 드라이버와도 함께 작동합니다. 시작하기 전에 [이슈를 열어](https://github.com/jipjacob/deskrise/issues/new?template=new-desk.md) 다른 사람들이 작업 중임을 알 수 있게 해 주세요. 풀 리퀘스트를 환영합니다.

## 크레딧

책상 프로토콜은 다른 분들이 밝혀 주었습니다. 감사드립니다.

- [idasen](https://github.com/newAM/idasen) 및 [linak-controller](https://github.com/rhyst/linak-controller): Linak 프로토콜
- [esphome-timotion-desk-controller](https://github.com/duchu-net/esphome-timotion-desk-controller): TiMOTION TWD1 프로토콜

IKEA, IDÅSEN, Linak, TiMOTION은 각 소유자의 상표입니다. DeskRise는 이들 어느 곳과도 관련이 없습니다.

## 라이선스

[MIT](../../LICENSE)
