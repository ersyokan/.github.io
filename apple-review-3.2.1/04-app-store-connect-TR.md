# App Store Connect — Yapılacak İşlemler

> Sıra önemli. 1–3 arası adımlar tamamlanmadan 4. adımı (cevabı gönderme) yapma.

## 1. Mevcut başvuruyu İPTAL ETME
- "Reject this binary" / "Remove from review" **tıklamayacaksın**.
- Guideline 2.1 *Information Needed*, bir ret değil **bilgi talebidir**. Başvuru inceleme
  kuyruğunda bekler; cevabı yazdığında aynı başvuru üzerinden devam eder.
- Başvuruyu iptal etmek kuyruğun en sonuna düşmek demektir.

## 2. Yeni build GEREKMEDİĞİ sürece yeni sürüm oluşturma
Yeni build **sadece** şu durumlarda zorunlu olur (`02-kaynak-kod-denetimi-TR.md` → "5 bulgu"):
- Yayın build'inde Google test reklam ID'si kalmışsa
- Erişilebilir ölü satın alma ekranı varsa
- Lisanssız gerçek marka/kulüp içeriği varsa
- Online lig modu erişilebilir durumda bırakılmışsa

Bunların hiçbiri yoksa: **cevap + video yeterlidir, build'e dokunma.**

## 3. Cevabı iki yere yaz

### 3a. App Review → Messages (resolution center)
`03-apple-reply-EN.md` → **PART 1**'in tamamını yapıştır.
- My Apps → Retro FM → App Review sekmesi → mesaj alanı.
- Uzun metin kabul edilir; kısaltmaya çalışma, Apple burada ayrıntı ister.
- Video bağlantısını **düz metin olarak** yaz (kısaltıcı servis kullanma — bazıları engellenir).

### 3b. App Review Information → Notes
`03-apple-reply-EN.md` → **PART 2**'deki kod bloğunu yapıştır.
- My Apps → Retro FM → 3.2.1 sürüm sayfası → aşağıda **App Review Information**.
- Bu alan karakter sınırlıdır; PART 2 kısa tutulmak için yazıldı, uzatma.
- Aynı sayfada doldur:
  - **Sign-in required**: giriş yoksa işareti **KALDIR**. (Denetim §6 boşsa.)
  - **Contact Information**: ad, soyad, telefon, e-posta — eksiksiz ve ulaşılabilir olmalı.
  - **Notes**: PART 2.
  - **Attachment**: videoyu doğrudan buraya da ekleyebilirsin (boyut sınırına dikkat).
    Bağlantı + ek birlikte en güvenli yoldur.
- **Save** demeyi unutma.

## 4. Diğer sayfaları da cevapla tutarlı hale getir
Apple cevabını mağaza sayfasıyla karşılaştırır. Çelişki yeni bir ret sebebidir.

- [ ] **Localizations**: cevapta yazdığın dil listesiyle **aynı** olmalı. Koddaki her dil burada
      tanımlı mı? Burada tanımlı olmayan bir dili cevapta iddia etme.
- [ ] **Age Rating**: cevapta yazdığın yaş derecesiyle aynı.
- [ ] **App Privacy**: AdMob reklam kimliği topluyorsa "Data Used to Track You" / "Identifiers"
      beyanı işaretli olmalı. Eksikse Apple bunu ayrıca sorar.
- [ ] **Privacy Policy URL**: yayında, 404 vermiyor.
- [ ] **Support URL**: yayında. (`ersyokan.github.io` destek sayfası şu an sadece bir README —
      gerçek bir destek sayfası yayınlaman gerekir.)
- [ ] **Screenshots**: gerçek oyun ekranları; mockup/konsept görsel yok; videodaki arayüzle uyumlu.
- [ ] **In-App Purchases**: bu sürüm için tanımlı **hiç** IAP ürünü olmamalı (cevapta "IAP yok"
      diyeceksen). Eski bir taslak ürün duruyorsa kaldır.
- [ ] **Game Center**: achievement ve leaderboard tanımları App Store Connect'te yapılmış ve
      bu sürüme bağlanmış olmalı — yoksa videoda boş liste görünür ve Apple bunu sorar.

## 5. Gönderdikten sonra
- Apple'ın cevabı genelde **24–48 saat** içinde gelir.
- İnceleme durumu `Waiting for Review` → `In Review` olarak ilerler.
- Ek soru gelirse yine Messages üzerinden yanıtla; başvuruyu iptal etmeye gerek yok.
- Video bağlantısını en az **90 gün** canlı tut.
