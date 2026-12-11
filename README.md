# DirectChat Global

Kişiyi telefonuna kaydetmeden **WhatsApp**, **Messenger** ve **Instagram** mesaj linki üreten; müşteri kaydı ve hazır mesaj şablonları sunan, ücretsiz ve açık kaynaklı bir araç.
[Capacitor](https://capacitorjs.com/) ile paketlenmiş bir Android uygulamasıdır; arayüz tek dosyalık bir web uygulamasıdır (`www/index.html`).

> *A free, open-source tool that creates WhatsApp / Messenger / Instagram message links without saving the contact, with customer records and message templates. Android app built with Capacitor; the UI is a single-file web app. See the English notes at the bottom.*

## Özellikler

- Numarayı rehbere kaydetmeden sohbet linki üretme (`wa.me`, `m.me`, `ig.me`)
- Hazır mesaj şablonları, 9 dilde arayüz: TR, EN, DE, FR, ES, IT, ZH, KO, AR
- Müşteri kaydı ve CSV olarak dışa aktarma
- QR kod üretme, numara geçmişi, geri bildirim (e-posta ile)
- Veriler yalnızca cihazdaki `localStorage` içinde durur, sunucu yoktur
- Tüm özellikler ücretsizdir, giriş/üyelik/ödeme yoktur

## Proje yapısı

```
www/                 Web arayüzü (asıl kaynak: index.html, manifest.json, görseller)
android/             Capacitor Android projesi (Android Studio ile açılır)
capacitor.config.json
package.json
```

`android/app/src/main/assets/public/` klasörü `npx cap sync` ile `www/` içinden otomatik üretilir ve repoda tutulmaz. Değişiklikleri her zaman `www/` içinde yap.

## Derleme

Gereksinimler: Node.js (güncel LTS), Android Studio ve Android SDK. Sürüm gereksinimleri için [Capacitor Android dokümantasyonuna](https://capacitorjs.com/docs/android) bakın.

```bash
git clone https://github.com/<kullanici-adi>/<repo-adi>.git
cd <repo-adi>
npm install
npx cap sync android     # www/ içeriğini Android projesine kopyalar
npx cap open android     # Android Studio'yu açar, oradan Run / Build
```

Sadece arayüzü denemek için `www/index.html` dosyasını tarayıcıda açmak yeterlidir (Android'e özgü kısımlar çalışmaz).

## Katkı vermek isteyenler için fikirler

Bu proje bir süredir bakım almıyor, devralıp geliştirmek isteyen herkese açık. Yapılabilecekler:

- `www/index.html` çok büyük (CSS, JS ve 9 dilin çevirileri tek dosyada). CSS, JS ve çevirileri (`.json`) ayrı dosyalara bölmek katkıyı kolaylaştırır.
- QR kodu şu an dış servisle üretiliyor (`api.qrserver.com`), yani QR içindeki link o servise gidiyor. Yerel bir QR kütüphanesiyle değiştirmek gizlilik ve çevrimdışı kullanım için iyi olur.
- Satır içi `onclick=` kullanımı çok, `addEventListener`'a taşınabilir.
- `AndroidManifest.xml` içinde `allowBackup="true"`. Müşteri verisi tutulduğu için `false` yapmak düşünülebilir.
- Arayüzdeki "TEST AD" reklam alanı yalnızca bir yer tutucudur, gerçek reklam bağlı değildir; kaldırılabilir ya da gerçek bir reklam altyapısına bağlanabilir.
- Play Store'a koyacaksanız uygulama adı, ikonlar ve açıklamalar markalar (WhatsApp, Meta) açısından gözden geçirilmelidir.

## Uyarı

Bu proje **WhatsApp, Meta, Facebook veya Instagram ile bağlantılı değildir**, onlar tarafından onaylanmamış veya desteklenmemiştir. İsimler ve markalar ilgili sahiplerine aittir. Üretilen linkler bu servislerin herkese açık link biçimlerini kullanır.

## Lisans

[MIT](LICENSE) © 2026 Muhammet Pekcan

---

## English notes

**DirectChat Global** builds `wa.me` / `m.me` / `ig.me` links so you can message someone without adding them as a contact, and keeps simple customer records and message templates (UI in 9 languages). Data stays in the device's `localStorage`; there is no backend.

Build: `npm install` → `npx cap sync android` → `npx cap open android`. Edit sources in `www/` only; `android/app/src/main/assets/public/` is generated.

Not affiliated with WhatsApp, Meta, Facebook or Instagram. Licensed under the MIT License. Contributions and forks are welcome, see "Katkı vermek isteyenler için fikirler" above for ideas.
