#!/usr/bin/env bash
# Retro FM iOS 3.2.1 — Apple Guideline 2.1 kaynak kod denetimi
# KULLANIM:  bash audit.sh /path/to/RetroFM-ios-repo > denetim-sonucu.txt 2>&1
# Salt okunur: hiçbir dosyayı değiştirmez.

R="${1:-.}"
[ -d "$R" ] || { echo "HATA: dizin yok: $R"; exit 1; }
cd "$R" || exit 1
echo "=================================================="
echo "RETRO FM 3.2.1 KAYNAK KOD DENETIMI"
echo "Dizin : $(pwd)"
echo "Tarih : $(date -u) UTC"
echo "Commit: $(git rev-parse HEAD 2>/dev/null || echo 'git yok')"
echo "Tag   : $(git describe --tags 2>/dev/null || echo '-')"
echo "=================================================="

sec(){ echo; echo "### $1"; echo "----------------------------------------"; }
has(){ grep -rIl --binary-files=without-match -iE "$1" . \
        --include='*.swift' --include='*.m' --include='*.mm' --include='*.h' \
        --include='*.plist' --include='*.json' --include='*.pbxproj' \
        --include='*.entitlements' --include='Podfile*' --include='*.resolved' \
        2>/dev/null | grep -v '/Pods/' | head -25; }

sec "1. SURUM DOGRULAMA (3.2.1 olmali)"
grep -rhoE 'MARKETING_VERSION = [^;]+' --include='*.pbxproj' . 2>/dev/null | sort -u
grep -rhoE 'CURRENT_PROJECT_VERSION = [^;]+' --include='*.pbxproj' . 2>/dev/null | sort -u
echo "-- Info.plist surum anahtarlari --"
find . -name 'Info.plist' -not -path '*/Pods/*' 2>/dev/null | while read -r p; do
  echo "[$p]"
  plutil -p "$p" 2>/dev/null | grep -iE 'CFBundleShortVersionString|CFBundleVersion|CFBundleIdentifier' \
    || grep -A1 -iE 'CFBundleShortVersionString|CFBundleVersion|CFBundleIdentifier' "$p"
done

sec "2. DIL / LOKALIZASYON (Apple maddesi 5 — TAM LISTE buradan cikacak)"
echo "-- .lproj klasorleri --"
find . -name '*.lproj' -not -path '*/Pods/*' 2>/dev/null | sed 's#.*/##' | sort -u
echo "-- String Catalog (.xcstrings) dosyalari --"
find . -name '*.xcstrings' -not -path '*/Pods/*' 2>/dev/null
for f in $(find . -name '*.xcstrings' -not -path '*/Pods/*' 2>/dev/null); do
  echo "[$f] diller:"; python3 -c "
import json,sys
d=json.load(open('$f'))
langs=set()
for v in d.get('strings',{}).values():
    langs.update(v.get('localizations',{}).keys())
print('  ', ', '.join(sorted(langs)) or '(yok)')
print('   kaynak dil:', d.get('sourceLanguage'))
print('   anahtar sayisi:', len(d.get('strings',{})))
" 2>/dev/null
done
echo "-- CFBundleLocalizations / kaynak dil --"
grep -rA20 'CFBundleLocalizations' --include='*.plist' . 2>/dev/null | head -40
grep -rhoE 'knownRegions = \([^)]*\)' --include='*.pbxproj' . 2>/dev/null | tr ',' '\n' | head -40
echo "-- Kodda tanimli dil listesi (manuel dil secici) --"
grep -rInE '"(tr|en|de|fr|es|it|pt|ru|ar|ja|ko|zh|nl|pl|sv|id|hi)(-[A-Za-z]+)?"' \
  --include='*.swift' . 2>/dev/null | grep -viE 'pods/|test' | head -30

sec "3. IN-APP PURCHASE KONTROLU (Apple maddesi 7 — 'IAP yok' beyani buna dayanacak)"
echo ">>> ASAGIDAKI BLOKLAR BOS ISE gercek parayla satin alma YOKTUR."
echo "-- StoreKit / IAP API kullanimi --"
grep -rInE 'StoreKit|SKProduct|SKPayment|SKStoreReview|Product\.products|Transaction\.|AppStore\.sync|purchase\(|restorePurchases|SKPaymentQueue|InAppPurchase|IAPManager|RevenueCat|Purchases\.|Qonversion|Adapty|Glassfy' \
  --include='*.swift' --include='*.m' --include='*.h' . 2>/dev/null | grep -v '/Pods/' | head -30
echo "-- StoreKit framework linki (pbxproj) --"
grep -rInE 'StoreKit\.framework|StoreKit' --include='*.pbxproj' . 2>/dev/null | head -10
echo "-- StoreKit yapilandirma dosyasi --"
find . -name '*.storekit' 2>/dev/null
echo "-- ESKI/OLU satin alma butonlari ve ekranlari (TARAMA) --"
grep -rInE '(Buy|Purchase|Unlock|Upgrade|Premium|Pro |ProVersion|RemoveAds|Remove Ads|NoAds|Subscri|Restore|Coins? Pack|Gem Pack|Shop|Store)' \
  --include='*.swift' --include='*.xib' --include='*.storyboard' --include='*.strings' --include='*.xcstrings' . 2>/dev/null \
  | grep -v '/Pods/' | head -40
echo "-- Fiyat formatlama / para birimi izleri --"
grep -rInE 'NumberFormatter|currencyCode|\$[0-9]|USD|EUR|price' --include='*.swift' . 2>/dev/null | grep -v '/Pods/' | head -20

sec "4. ADMOB / REKLAM ENTEGRASYONU (Apple maddesi 4)"
grep -rInE 'GoogleMobileAds|GADMobileAds|GADRewarded|GADInterstitial|GADBanner|GADNative|GADRequest|AdMob' \
  --include='*.swift' --include='*.m' --include='*.h' . 2>/dev/null | grep -v '/Pods/' | head -25
echo "-- GADApplicationIdentifier + SKAdNetwork (Info.plist) --"
find . -name 'Info.plist' -not -path '*/Pods/*' 2>/dev/null | while read -r p; do
  echo "[$p]"; plutil -p "$p" 2>/dev/null | grep -iE 'GADApplicationIdentifier|SKAdNetworkIdentifier|NSUserTrackingUsageDescription' | head -20
done
echo "-- Reklam birimi ID'leri (TEST ID'si kalmis mi? ca-app-pub-3940256099942544 = Google TEST) --"
grep -rhoE 'ca-app-pub-[0-9]+[~/][0-9]+' . 2>/dev/null | sort -u
echo "-- ATT / izin istegi --"
grep -rInE 'ATTrackingManager|AppTrackingTransparency|requestTrackingAuthorization|UMP|ConsentInformation|ConsentForm|GDPR' \
  --include='*.swift' . 2>/dev/null | grep -v '/Pods/' | head -15
echo "-- Mediation / ek reklam agi --"
has 'AppLovin|IronSource|Unity ?Ads|Vungle|Chartboost|AdColony|Pangle|Mintegral|InMobi|Liftoff|Fyber|Meta ?Audience'

sec "5. GAME CENTER ENTEGRASYONU (Apple maddesi 3-4)"
grep -rInE 'GameKit|GKLocalPlayer|GKAchievement|GKLeaderboard|GKGameCenter|GKScore|authenticateHandler' \
  --include='*.swift' --include='*.m' --include='*.h' . 2>/dev/null | grep -v '/Pods/' | head -25
echo "-- Entitlements (Game Center yetkisi) --"
find . -name '*.entitlements' -not -path '*/Pods/*' 2>/dev/null | while read -r e; do echo "[$e]"; cat "$e"; done
echo "-- Tanimli achievement / leaderboard ID'leri --"
grep -rhoE '"[A-Za-z0-9_.]*(achiev|leaderboard|ach_|lb_)[A-Za-z0-9_.]*"' --include='*.swift' . 2>/dev/null | sort -u | head -30

sec "6. HESAP OLUSTURMA / GIRIS / HESAP SILME (Apple maddesi 3)"
echo ">>> BOS ISE: hesap gerekmiyor, Apple'a 'login gerekmez' yazilabilir."
grep -rInE 'SignInWithApple|ASAuthorization|signIn|signUp|createAccount|register|logIn|loginView|password|email|OAuth|Auth0|FirebaseAuth|GIDSignIn|FBSDKLogin|deleteAccount|accountDeletion' \
  --include='*.swift' --include='*.m' . 2>/dev/null | grep -v '/Pods/' | head -30

sec "7. BACKEND / AG ISLEMLERI — veri nereye gidiyor"
grep -rhoE 'https?://[A-Za-z0-9._/-]+' --include='*.swift' --include='*.plist' --include='*.m' . 2>/dev/null \
  | grep -v '/Pods/' | grep -viE 'apple.com|w3.org|schema|example.com|localhost|github.com/CocoaPods' | sort -u | head -40
echo "-- URLSession / ag katmani --"
grep -rIl --binary-files=without-match -E 'URLSession|Alamofire|WebSocket|Socket\.IO|CloudKit|NSUbiquitous' --include='*.swift' . 2>/dev/null | grep -v '/Pods/' | head -20
echo "-- ATS istisnalari --"
grep -rA10 'NSAppTransportSecurity' --include='*.plist' . 2>/dev/null | head -20

sec "8. TUM UCUNCU TARAF SDK'LARI (Apple maddesi 4 — TAM LISTE)"
for f in Podfile Podfile.lock Package.swift Package.resolved Cartfile Cartfile.resolved; do
  for p in $(find . -name "$f" -not -path '*/Pods/*' 2>/dev/null); do
    echo "===== [$p] ====="; cat "$p"; echo;
  done
done
echo "-- .xcframework / gomulu binary --"
find . \( -name '*.xcframework' -o -name '*.framework' \) -not -path '*/Pods/*' -maxdepth 6 2>/dev/null | head -30
echo "-- SPM paket referanslari (pbxproj) --"
grep -rhoE 'repositoryURL = "[^"]+"' --include='*.pbxproj' . 2>/dev/null | sort -u

sec "9. GIZLILIK MANIFESTI (PrivacyInfo.xcprivacy) — Apple artik zorunlu tutuyor"
find . -name 'PrivacyInfo.xcprivacy' 2>/dev/null | while read -r p; do echo "[$p]"; plutil -p "$p" 2>/dev/null || cat "$p"; done
echo "-- Info.plist izin aciklamalari --"
find . -name 'Info.plist' -not -path '*/Pods/*' 2>/dev/null | while read -r p; do
  plutil -p "$p" 2>/dev/null | grep -iE 'UsageDescription'; done

sec "10. KULLANICI URETIMI ICERIK (UGC) — Apple maddesi 3"
echo ">>> Serbest metin girisi varsa Apple moderasyon/raporlama sorar."
grep -rInE 'UITextField|UITextView|TextField\(|TextEditor\(|customName|renameTeam|renamePlayer|customTeam|editName|profanit|badWords|filterText|moderat|reportUser|blockUser' \
  --include='*.swift' . 2>/dev/null | grep -v '/Pods/' | head -30

sec "11. FIKRI MULKIYET — oyuncu/kulup isimleri ve varliklarin kaynagi (Apple maddesi 6)"
echo "-- Lisans / kaynak / atif dosyalari --"
find . -maxdepth 4 \( -iname 'LICENSE*' -o -iname 'CREDITS*' -o -iname 'NOTICE*' -o -iname '*ATTRIBUTION*' -o -iname 'THIRD*PARTY*' -o -iname 'ACKNOWLEDG*' \) -not -path '*/Pods/*' 2>/dev/null
echo "-- Veri dosyalari (oyuncu/kulup veritabani) --"
find . \( -name '*.json' -o -name '*.csv' -o -name '*.sqlite' -o -name '*.db' -o -name '*.plist' -o -name '*.xml' \) \
  -not -path '*/Pods/*' -not -name 'Info.plist' -not -name 'Package.resolved' -size +20k 2>/dev/null | head -40
echo "-- Gorsel/ses varliklari (sayim + boyut) --"
echo "   resim: $(find . \( -name '*.png' -o -name '*.jpg' -o -name '*.jpeg' -o -name '*.svg' -o -name '*.pdf' \) -not -path '*/Pods/*' 2>/dev/null | wc -l) dosya"
echo "   ses  : $(find . \( -name '*.mp3' -o -name '*.wav' -o -name '*.m4a' -o -name '*.aac' -o -name '*.caf' \) -not -path '*/Pods/*' 2>/dev/null | wc -l) dosya"
find . \( -name '*.mp3' -o -name '*.wav' -o -name '*.m4a' -o -name '*.aac' -o -name '*.caf' -o -name '*.ttf' -o -name '*.otf' \) -not -path '*/Pods/*' 2>/dev/null | head -30
echo "-- RISK TARAMASI: kodda/varlikta gercek marka ve lig adlari --"
grep -rIi --binary-files=without-match -oE '(Premier League|La Liga|Bundesliga|Serie A|Ligue 1|UEFA|FIFA|Champions League|Europa League|Real Madrid|Barcelona|Manchester United|Manchester City|Liverpool|Chelsea|Arsenal|Juventus|Bayern|Galatasaray|Fenerbah|Besiktas|Beşiktaş|Trabzonspor|Messi|Ronaldo|Mbappe|Haaland|Nike|Adidas|Puma)' \
  . --include='*.swift' --include='*.json' --include='*.csv' --include='*.strings' --include='*.xcstrings' --include='*.plist' 2>/dev/null \
  | grep -v '/Pods/' | sort | uniq -c | sort -rn | head -40
echo "-- Dosya ADLARINDA marka izi --"
find . \( -iname '*realmadrid*' -o -iname '*barcelona*' -o -iname '*manutd*' -o -iname '*premier*' -o -iname '*uefa*' -o -iname '*fifa*' -o -iname '*bundesliga*' -o -iname '*laliga*' -o -iname '*seriea*' \) -not -path '*/Pods/*' 2>/dev/null | head -25
echo "-- Asset catalog icerigi --"
find . -name '*.xcassets' -not -path '*/Pods/*' 2>/dev/null | while read -r a; do
  echo "[$a] -> $(ls "$a" 2>/dev/null | wc -l) oge"; ls "$a" 2>/dev/null | head -25; done

sec "12. BOLGESEL ICERIK FARKLARI (Apple maddesi 5)"
grep -rInE 'Locale\.current|regionCode|preferredLanguages|countryCode|NSLocale|availableIn|geoRestrict|storefront' \
  --include='*.swift' . 2>/dev/null | grep -v '/Pods/' | head -20

sec "13. ONLINE LIG MODU — bu build'de KAPALI olmali (senin kuralin)"
grep -rInE 'onlineLeague|online_league|multiplayer|matchmaking|GKMatch|realtime|lobby|featureFlag|isEnabled.*online|BETA' \
  --include='*.swift' --include='*.plist' . 2>/dev/null | grep -v '/Pods/' | head -25

sec "14. ANALITIK / CRASH / IZLEME SDK'LARI (Apple maddesi 4 + gizlilik)"
has 'Firebase|Crashlytics|Analytics|Sentry|Amplitude|Mixpanel|AppsFlyer|Adjust|Branch|OneSignal|Segment|Bugsnag|TelemetryDeck|PostHog'

sec "15. ZAYIF NOKTA TARAMASI (Apple bunlara takilir)"
echo "-- Placeholder / TODO / debug --"
grep -rInE 'TODO|FIXME|HACK|lorem ipsum|placeholder|Coming Soon|Not Implemented|dummy' --include='*.swift' . 2>/dev/null | grep -v '/Pods/' | head -25
echo "-- Harici link / web gorunumu --"
grep -rInE 'SFSafariViewController|WKWebView|UIApplication.shared.open' --include='*.swift' . 2>/dev/null | grep -v '/Pods/' | head -15
echo "-- Destek / gizlilik politikasi URL'leri --"
grep -rhoE 'https?://[^"]*(privacy|support|terms|policy|destek|gizlilik)[^"]*' . 2>/dev/null | grep -v '/Pods/' | sort -u | head -15

echo; echo "=================================================="
echo "DENETIM TAMAMLANDI"
echo "=================================================="
