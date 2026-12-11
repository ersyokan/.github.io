# Kaynak Kod ve Build Denetimi — Durum ve Yürütme Planı

## DURUM: YAPILAMADI — erişim yok

Bu session'ın GitHub erişimi tek depoya bağlı: **`ersyokan/.github.io`**.
İçeriği sadece 33 baytlık bir `README.md` ("Retro FM — Destek"). iOS kaynak kodu burada yok.

Kontrol ettiklerim:
- `ersyokan/.github.io` çalışma kopyası → yalnızca `README.md` (tek commit: `eb9384d Initial commit`)
- `list_repos` → erişilebilir tek depo yine `ersyokan/.github.io`
- GitHub arama (`user:ersyokan`) → görünür tek depo yine aynı depo
- `list_computer_folders` → bağlı bilgisayar/klasör yok, yerel Xcode projesine de erişim yok

Bu yüzden Apple'ın 4., 5., 6. ve 7. maddelerinde teknik beyan üretmedim.
Kuralın netti: *"Doğrulanmamış lisans, test sonucu veya teknik bilgi beyan etme."*

## Erişimi açmanın 3 yolu (en hızlısı en üstte)

**1. Kaynak kodu bu session'a ekle (en pratik)**
iOS deposunun tam adını ver (`ersyokan/RetroFM-iOS` gibi). Depoyu bu session'a ekleyip
denetimi baştan sona ben çalıştırırım. Depo private olabilir, sorun değil — GitHub bağlantın
varsa erişilir. (Private depolar aramada görünmediği için adı tahmin edemiyorum.)

**2. Mac'ini bağla**
Mac'te Claude masaüstü uygulaması → Ayarlar → Claude Code → Remote Control → Xcode projesinin
klasörünü paylaş. Sonra bana haber ver, klasöre erişim isteyip denetimi orada yaparım.

**3. Kendin çalıştır (erişim vermek istemiyorsan)**
```bash
cd /path/to/RetroFM-ios
bash /yol/apple-review-3.2.1/audit.sh . > denetim-sonucu.txt 2>&1
```
Sonra `denetim-sonucu.txt` dosyasını bana yapıştır; `03-apple-reply-EN.md` içindeki tüm
`«...»` alanlarını doldurup Apple'a gönderilecek nihai metni çıkarırım.

> `audit.sh` **salt okunurdur** — hiçbir dosyayı değiştirmez, commit atmaz, ağa çıkmaz.
> Gereksiz GitHub değişikliği yapma kuralını ihlal etmez.

## Script neyi denetliyor → Apple'ın hangi maddesini besliyor

| § | Denetim | Besleyeceği Apple maddesi |
|---|---|---|
| 1 | Sürüm doğrulama — `MARKETING_VERSION` gerçekten 3.2.1 mi, build no kaç | 1 (doğru build kaydı) |
| 2 | **Tüm diller** — `.lproj`, `.xcstrings`, `knownRegions` | **5 (çok dilli destek)** |
| 3 | **IAP taraması** — StoreKit, satın alma SDK'ları, ölü satın alma butonları | **7 (IAP yok beyanı)** |
| 4 | AdMob — SDK, reklam birimi ID'leri, test ID kalıntısı, ATT/UMP | 4, 7 |
| 5 | Game Center — GameKit, entitlements, achievement/leaderboard ID'leri | 3, 4 |
| 6 | Hesap/giriş/hesap silme akışı | **3 (giriş bilgileri)** |
| 7 | Backend ve ağ çağrıları — veri nereye gidiyor | 4 |
| 8 | Tüm üçüncü taraf SDK'ları — Podfile, SPM, Carthage, framework'ler | **4 (tam SDK listesi)** |
| 9 | `PrivacyInfo.xcprivacy` gizlilik manifesti | 4 |
| 10 | Kullanıcı üretimi içerik + moderasyon | 3 |
| 11 | **Fikri mülkiyet** — varlıklar, lisans dosyaları, gerçek marka/lig/kulüp adı taraması | **6 (IP hakları)** |
| 12 | Bölgesel içerik farkları, locale dallanması | 5 |
| 13 | Online lig modu bu build'de kapalı mı | kuralların |
| 14 | Analitik/crash SDK'ları | 4 |
| 15 | Zayıf noktalar — TODO, placeholder, "Coming Soon", web görünümleri | genel ret riski |

## Denetimde çıkarsa inceleme başvurusunu riske atan 5 bulgu

Script'i çalıştırdığında şunlara özellikle bak:

1. **§3 boş değilse** → "IAP yok" diyemezsin. Erişilebilir bir satın alma ekranı varsa Apple bunu
   bulur; önceden inkâr etmiş olmak çok daha ağır bir sorun yaratır. Dürüstçe bildir veya ekranı
   kaldırıp yeni build çıkar.
2. **§4'te `ca-app-pub-3940256099942544` görürsen** → bu Google'ın **test reklam birimi**.
   Yayın build'inde kalması reklamların çalışmaması demektir; inceleme ekibi reklamı göremez
   ve Guideline 2.1 tekrar gelir. Gerçek reklam birimi ID'siyle değiştirip **yeni build** gerekir.
3. **§11'de gerçek kulüp/lig adları çıkarsa** (Real Madrid, Premier League, UEFA, FIFA...) →
   lisanssız kullanım Guideline 5.2 (fikri mülkiyet) reddi sebebidir ve 2.1'den daha ciddidir.
   Ya geçerli lisans belgesi, ya içeriği kurgusal adlarla değiştirip yeni build.
4. **§6 boş değilse** → Apple çalışan bir demo hesabı **ve** uygulama içi hesap silme akışı ister
   (bu zorunlu). İkisi de yoksa ret gelir.
5. **§13'te online lig modu aktif görünüyorsa** → yayınlanmamış özellik inceleme build'inde
   erişilebilir durumda olmamalı. Feature flag'in kapalı olduğunu doğrula.

## Eksiği olmayan bir cevap için koddan çıkarılması gereken kesin veriler

- [ ] Build numarası (`CURRENT_PROJECT_VERSION`)
- [ ] Desteklenen dillerin **tam listesi** (kaç dil + kodları)
- [ ] Minimum iOS sürümü ve Xcode sürümü
- [ ] AdMob SDK sürümü
- [ ] Reklam formatları: sadece rewarded mı, interstitial/banner var mı
- [ ] ATT prompt'u var mı, UMP (EU rıza formu) var mı
- [ ] Tüm SDK listesi (analitik/crash dahil — yoksa "yok" demek de bir cevaptır)
- [ ] Backend endpoint listesi (yoksa "tamamen cihaz üzerinde" denebilir)
- [ ] Oyuncu/kulüp verisinin kaynağı ve lisansı
- [ ] Font, ses, görsel lisansları
- [ ] Ülke sayısı ve lig sayısı (tahmin değil, veriden)
- [ ] Gizlilik politikası ve destek URL'leri (yayında ve erişilebilir)
