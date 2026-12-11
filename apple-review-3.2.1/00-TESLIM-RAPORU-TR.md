# TESLİM RAPORU — Retro FM 3.2.1 / Apple Guideline 2.1

**Tarih:** 11 Aralık 2026 · **Genel hazırlık: ~%55**

## Dosyalar
| Dosya | İçerik |
|---|---|
| `01-ekran-kaydi-talimatlari-TR.md` | Fiziksel iPhone kayıt talimatları — **kullanıma hazır** |
| `02-kaynak-kod-denetimi-TR.md` | Denetim durumu (erişim yok) + yürütme planı + risk listesi |
| `audit.sh` | Salt okunur kaynak kod denetim scripti — **test edildi, çalışıyor** |
| `03-apple-reply-EN.md` | Apple'a İngilizce cevap (Messages + Notes) — **52 alan doğrulama bekliyor** |
| `04-app-store-connect-TR.md` | App Store Connect adımları ve tutarlılık kontrol listesi |

> Hiçbir dosya commit edilmedi, hiçbir GitHub değişikliği yapılmadı.

## Tamamlanan işlemler
1. Ekran kaydı talimatları eksiksiz hazırlandı (hazırlık, dil ayarı, 15 bölümlük dakika dakika
   akış, kayıt sonrası sıkıştırma, bağlantı doğrulama).
2. Kaynak kod denetim scripti yazıldı ve sahte bir iOS projesinde test edildi — Google test
   reklam ID'si kalıntısını ve gerçek kulüp adı riskini doğru yakaladı.
3. Apple'ın 7 maddesinin tamamı için İngilizce cevap iskeleti yazıldı; doğrulanması gereken her
   alan `«...»`, koşullu her cümle 🔶 ile işaretlendi.
4. App Store Connect iş akışı ve mağaza sayfası tutarlılık listesi hazırlandı.
5. Başvuruyu riske atabilecek 5 kritik bulgu önceden tanımlandı.

## Eksik işlemler
1. **Kaynak kod denetimi — YAPILAMADI.** Erişilebilir tek depo `ersyokan/.github.io` ve içinde
   sadece bir README var. iOS kaynak koduna hiçbir yoldan erişilemedi (GitHub + bağlı bilgisayar
   kontrol edildi).
2. **Ekran kaydı — YAPILAMADI.** Fiziksel iPhone erişimi yok. Kurallar gereği sahte video
   üretilmedi.
3. **App Store Connect işlemleri — YAPILAMADI.** Hesap erişimi yok.
4. Cevaptaki 52 doğrulama alanı boş — denetim çıktısı olmadan doldurulamaz.

## Apple'ın 7 talebinin durumu
| # | Talep | Durum | Eksik |
|---|---|---|---|
| 1 | Physical device screen recording | 🟡 %60 | Videonun kendisi (senin cihazında) |
| 2 | App purpose and target audience | 🟢 %90 | Yaş derecesi teyidi |
| 3 | Main features + login credentials | 🟡 %65 | Menü yolları, giriş var mı (kod) |
| 4 | External services, SDKs, platforms | 🔴 %25 | Tam SDK listesi, sürümler, backend (kod) |
| 5 | Regional differences + multilingual | 🔴 %20 | **Dil listesi — zorunlu, koddan** |
| 6 | IP rights + third-party authorization | 🔴 %15 | Varlık kaynakları ve lisanslar (kod) |
| 7 | In-app purchases + monetization | 🟡 %50 | IAP yokluğunun kod teyidi |

## Yeni build gerekli mi?
**Şu an bilinmiyor** — denetim yapılamadığı için karar verilemez. Yeni build **sadece** şu dördünden
biri çıkarsa zorunlu: yayın build'inde Google test reklam ID'si; erişilebilir ölü satın alma
ekranı; lisanssız gerçek marka/kulüp içeriği; açık bırakılmış online lig modu.
Hiçbiri yoksa **cevap + video yeterli, build'e dokunma.**

## Senin fiziksel iPhone'da yapman gerekenler
1. İncelemeye gönderilen 3.2.1 build'ini TestFlight'tan kur, sürümü ekranda teyit et.
2. iOS'u güncelle; cihaz modeli + iOS sürümünü not al.
3. Cihaz dilini ve oyun dilini **English** yap.
4. Rahatsız Etme'yi aç, yönlendirmeyi kilitle, Wi-Fi açık, pil %60+.
5. Mevcut kariyeri sil (temiz başlangıç), Game Center'a giriş yap.
6. **Kayıt yapmadan bir prova turu at** — özellikle maç süresini ölç.
7. Mikrofon KAPALI şekilde ekran kaydını başlat, 15 bölümlük akışı uygula (~7:30).
8. Ödüllü reklamı **yalnızca bir kez** izle.
9. Videoyu kontrol et, 100 MB altına sıkıştır, erişilebilir bağlantı oluştur.
10. Bağlantıyı **gizli pencerede** ve **mobil veriyle** test et.
11. Atladığın bölümleri bana bildir — cevapta dürüstçe belirtelim.

## Beni ilerletecek tek şey
İkisinden **birini** ver:
- **(A)** iOS deposunun tam adı (`ersyokan/XXX`) → denetimi ben çalıştırırım, veya
- **(B)** `bash audit.sh /path/to/RetroFM-ios > sonuc.txt` çıktısını yapıştır

Sonrasında 52 alanın tamamını doldurup, 🔶 cümleleri doğrular/silerim ve **gönderilmeye hazır**
İngilizce metni teslim ederim. Tahmini sonuç: hazırlık %95+, kalan tek iş video.
