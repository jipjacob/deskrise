<p align="center"><a href="../../README.md">English</a> · <a href="README.zh-Hans.md">简体中文</a> · <a href="README.zh-Hant.md">繁體中文</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.de.md">Deutsch</a> · <a href="README.fr.md">Français</a> · <a href="README.es.md">Español</a> · <a href="README.pt-BR.md">Português (Brasil)</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.ru.md">Русский</a> · <b>Türkçe</b></p>

<p align="center"><img src="../images/icon.png" alt="" width="128"></p>

<h1 align="center">DeskRise</h1>

<p align="center">
  Otur-kalk masanız, sizin yerinize yükselir.<br>
  <a href="https://github.com/jipjacob/deskrise/releases/latest"><b>DeskRise’ı indir</b></a> · macOS 14 veya üstü
</p>

<p align="center"><img src="../images/menu.png" alt="DeskRise menüsü" width="420"></p>

DeskRise, Mac’inizde menü çubuğunda çalışan ve otur-kalk masanızla Bluetooth üzerinden iletişim kuran küçük bir uygulamadır.

- Bir saat oturduktan sonra masanızı yükseltir (süreyi siz seçersiniz)
- Önce sizi uyarır, isterseniz ertelersiniz
- Mac’inizin başında olmadığınız sürece duraklar
- Menü çubuğundan **Şimdi Alçalt** ve **Şimdi Yükselt**
- Yeni bir sürüm çıktığında size haber verir
- Ücretsiz ve açık kaynak, hesap yok, izleme yok
- 14 dilde: İngilizce, Çince (Basitleştirilmiş ve Geleneksel), Japonca, Korece, Almanca, Fransızca, İspanyolca, Portekizce (Brezilya), İtalyanca, Felemenkçe, Lehçe, Rusça ve Türkçe

## Desteklenen masalar

| Masa | Durum |
|---|---|
| IKEA IDÅSEN (Linak) | Test edildi |
| Bluetooth’lu diğer Linak masalar (*Desk Control* uygulaması) | Çalışması gerekir, ancak gösterilen yükseklik hatalı olabilir |
| TWD1 Bluetooth adaptörlü TiMOTION masalar (*Smart Move+* uygulaması) | Test edildi |

Bluetooth’lu bir Mac ve macOS 14 Sonoma veya üstü gerekir.

Masanız listede yok mu? Birçok masa aynı birkaç Bluetooth denetleyicisini kullanır, bu yüzden desteğe yakın olabilir. [Masanızın eklenmesine yardım edin](#masanızın-eklenmesine-yardım-edin) bölümüne bakın.

## Kurulum

1. `DeskRise-x.y.z.zip` dosyasını [son sürümden](https://github.com/jipjacob/deskrise/releases/latest) indirin.
2. Arşivi açın ve **DeskRise**’ı **Uygulamalar** klasörüne sürükleyin.
3. DeskRise’ı açın. macOS, uygulamayı kötü amaçlı yazılım açısından denetleyemediğini söyler. **Bitti**’ye tıklayın.
4. **Sistem Ayarları → Gizlilik ve Güvenlik**’i açın, aşağı kaydırın ve DeskRise iletisinin yanındaki **Yine de Aç**’a tıklayın. Parolanızla veya Touch ID ile onaylayın.
   *macOS 14 Sonoma’da: Uygulamalar’da DeskRise’a sağ tıklayın, **Aç**’ı seçin, sonra yeniden **Aç**’a tıklayın.*
5. DeskRise’ın **Bluetooth**’u kullanmasına ve **bildirim** göndermesine izin verin.
6. Ekranın sağ üst köşesindeki menü çubuğunda DeskRise simgesini bulun. DeskRise’ın Dock simgesi veya ana penceresi yoktur; her şey bu menüdedir.

Üçüncü ve dördüncü adım yalnızca bir kez gerekir. macOS bunu sorar çünkü DeskRise ücretsizdir ve ücretli bir Apple geliştirici sertifikasıyla imzalanmamıştır. Apple bunu [Tanımlanmamış bir geliştiricinin Mac uygulamasını açma](https://support.apple.com/guide/mac-help/open-a-mac-app-from-an-unknown-developer-mh40616/mac) sayfasında açıklar. Ne yaptığını denetlemek isterseniz kodun tamamı burada.

### Güncelleme

Yeni bir sürüm çıktığında DeskRise size bir kez haber verir ve sürümü menüsünün en üstünde gösterir. İndirme sayfasını açmak için onu seçin. Yeni sürümü indirin ve eskisinin üzerine yazarak Uygulamalar’a sürükleyin. Ayarlarınız korunur. macOS Bluetooth izni için yeniden sorar; izin verin.

## Masanızı bağlama

DeskRise’ı ilk açtığınızda ayarlar penceresi açılır ve yakındaki masalar aranmaya başlar.

1. Masanın telefonunuzdaki uygulamasını (*Desk Control* veya *Smart Move+*) kapatın. Bir masa aynı anda yalnızca bir bağlantı kabul eder.
2. **IDÅSEN:** kumanda panelindeki Bluetooth düğmesini ışığı mavi yanıp sönene kadar basılı tutun. Bunu yalnızca bir kez yapmanız gerekir.
3. Listeden masanızı seçin (örneğin “Desk 1234”) ve **Bu Masayı Kullan**’a tıklayın.
4. **Ayakta durma yüksekliğinizi** ayarlayın: masayı ayakta çalışmayı sevdiğiniz yüksekliğe getirin ve yanındaki **Mevcut Yüksekliği Kullan**’a tıklayın. Aynısını, **Şimdi Alçalt**’ın gideceği **oturma yüksekliğiniz** için de yapın.
5. DeskRise’ın her oturum açışınızda çalışması için **Oturum açıldığında başlat**’ı açın.

<p align="center"><img src="../images/settings.png" alt="DeskRise ayarları" width="480"></p>

## Nasıl çalışır

- Masa, ayakta durma yüksekliğinden çok oturma yüksekliğine yakın olduğu sürece zamanlayıcı çalışır. 60 dakika sonra bildirim alırsınız, 30 saniye sonra da masa ayakta durma yüksekliğine yükselir. Her iki süreyi de ayarlardan değiştirebilirsiniz.
- Menü çubuğu, masanın yükselmesine ne kadar kaldığını gösterir. Menüden **Ertele** (10 dakika), **Zamanlayıcıyı Yeniden Başlat** seçebilir, masayı **Şimdi Yükselt** ile hemen yükseltebilir, **Şimdi Alçalt** ile oturma yüksekliğine indirebilir veya **Otomatik Yükselt**’i kapatabilirsiniz.
- Masayı yeniden alçalttığınızda zamanlayıcı baştan başlar.
- Siz yokken zamanlayıcı durur ve döndüğünüzde kaldığı yerden devam eder. Ekran kilitliyse, Mac uykudaysa, 10 dakikadır klavyeye veya fareye dokunmadıysanız ya da masa 10 dakikadır erişim dışındaysa uzakta sayılırsınız.
- Yeni bir günde zamanlayıcı sıfırdan başlar.
- Kumanda paneli her zaman önceliklidir. DeskRise masayı hareket ettirirken masadaki bir düğmeye basarsanız veya masanın çarpışma önleme özelliği onu durdurursa DeskRise hemen itmeyi bırakır.

DeskRise’ın hesabı, analitiği veya izlemesi yoktur. İnternette yaptığı tek şey, günde bir kez GitHub’a yeni sürüm çıkıp çıkmadığını sormaktır; hakkınızda hiçbir şey gönderilmez. Bunu ayarlarda **Güncellemeleri otomatik denetle** ile kapatabilirsiniz.

## SSS

**macOS, bir güncellemeden sonra yeniden Bluetooth izni istiyor.**
Bu beklenen bir durum. Ücretli bir geliştirici sertifikası olmadığında macOS her yeni sürümü farklı bir uygulama olarak görür. Yeniden izin verin.

**Masamın geceleri gücü kesiliyor (zaman ayarlı priz). Yeniden eşleştirmem gerekir mi?**
Hayır. Masa, gücü kesildiğinde eşleştirmelerini korur. DeskRise bekler ve masaya yeniden güç gelince kendiliğinden yeniden bağlanır. Yine de bağlanmazsa masadaki Bluetooth düğmesine bir kez basın.

**Kimse yokken masa hareket edebilir mi?**
Hayır. DeskRise masayı yalnızca siz Mac’inizin başındayken yükseltir ve her zaman önce uyarır. Ekran kilitliyken, Mac uykudayken veya 10 dakikadır kullanmadığınızda zamanlayıcı bekler.

**Menü çubuğunda bir fiş simgesi görünüyor.**
DeskRise masaya bağlı değil. Masanın gücü açık ve erişim alanında mı, telefondaki uygulama kapalı mı? Ayarlar penceresi daha fazla ayrıntı gösterir.

**DeskRise’ı nasıl kaldırırım?**
Menüsünden çıkın, eklediyseniz **Sistem Ayarları → Genel → Oturum Açma Öğeleri**’nden kaldırın ve Uygulamalar’dan silin. Ayarlarını da kaldırmak için Terminal’de `defaults delete io.github.jipjacob.deskrise` komutunu çalıştırın.

## Masanızın eklenmesine yardım edin

DeskRise, başka masa markaları da eklenebilecek şekilde tasarlandı. Uygulaması olan çoğu otur-kalk masa, birkaç üreticiden (Linak, TiMOTION, Jiecang ve diğerleri) birinin Bluetooth denetleyicisini kullanır ve her biri için komutlarını bilen küçük bir *sürücü* gerekir.

**Yardım etmek için kod yazmanız gerekmez.** [Bir issue açın](https://github.com/jipjacob/deskrise/issues/new?template=new-desk.md) ve bize şunları söyleyin:

1. Masanın markası ve modeli ile denetleyicinin markası (genellikle masa tablasının altındaki kutunun üzerindeki etikette yazar).
2. Masayı kontrol etmek için kullandığınız telefon uygulaması.
3. Masanın Bluetooth’taki adı; DeskRise’ın masa listesinde veya telefonunuzun Bluetooth ayarlarında göründüğü şekliyle.
4. Mümkünse: masanın hizmetlerinin ücretsiz *nRF Connect* uygulamasındaki (iPhone veya Android) ekran görüntüsü ve masa hareket ederken değerlerinin ne yaptığı.

**Kod yazıyorsanız** aşağıdaki [Başka bir masa markası ekleme](#başka-bir-masa-markası-ekleme) bölümüne bakın. Test etmek için masanın kendisine ihtiyacınız olacak. Pull request’ler memnuniyetle karşılanır.

## Kendiniz derleyin

Xcode 16 veya üstü gerekir.

```sh
git clone https://github.com/jipjacob/deskrise.git
cd deskrise
open DeskRise.xcodeproj
```

Mantık (zamanlayıcı, masa protokolleri, masayı hareket ettirme, ayarlar) `DeskRiseKit` Swift paketinde bulunur ve testleri vardır:

```sh
swift test --package-path DeskRiseKit
```

`scripts/release.sh 1.0.0`, evrensel ve ad hoc imzalı bir `dist/DeskRise-1.0.0.zip` derler. Xcode projesi, [XcodeGen](https://github.com/yonaskolb/XcodeGen) ile `project.yml` dosyasından üretilir (`brew install xcodegen`); uygulamaya dosya ekledikten sonra `xcodegen generate` komutunu çalıştırın.

### Başka bir masa markası ekleme

Her marka, `DeskRiseKit/Sources/DeskRiseKit/DeskDriver.swift` içindeki bir `DeskDriver`’dır. Hangi Bluetooth özelliklerinin kullanılacağını, yüksekliğin nasıl okunacağını ve masayı bir yüksekliğe götüren komutun hangisi olduğunu belirtir. Bir marka eklemek için:

1. `DeskKind`’a, yükseklik aralığı ve duyurduğu Bluetooth hizmetiyle bir case ekleyin.
2. `Linak.swift` ve `Timotion.swift` gibi, protokolü (ayrıştırma ve komutlar) testleriyle birlikte yazın.
3. Bir sürücü ekleyin ve `DeskKind.driver` içinden döndürün.
4. Markanın hizmetlerini, şu anda Linak ve TiMOTION’ı bilen `DeskRise/BluetoothDeskLink.swift` ve `DeskScanner.swift` içindeki keşif listesine ekleyin.

Hareket döngüsü ve zamanlayıcı her sürücüyle çalışır. Başlamadan önce, başkalarının üzerinde çalıştığınızı bilmesi için [bir issue açın](https://github.com/jipjacob/deskrise/issues/new?template=new-desk.md). Pull request’ler memnuniyetle karşılanır.

## Teşekkürler

Masa protokollerini başkaları çözdü. Teşekkürler:

- Linak protokolü için [idasen](https://github.com/newAM/idasen) ve [linak-controller](https://github.com/rhyst/linak-controller)
- TiMOTION TWD1 protokolü için [esphome-timotion-desk-controller](https://github.com/duchu-net/esphome-timotion-desk-controller)

IKEA, IDÅSEN, Linak ve TiMOTION sahiplerinin ticari markalarıdır. DeskRise bunların hiçbiriyle bağlantılı değildir.

## Lisans

[MIT](../../LICENSE)
