# Apple App Review — Reply Draft (English)
**App:** Retro FM: Football Manager · **Version:** 3.2.1 · **Issue:** Guideline 2.1 — Information Needed (New App Submission)

---

## ⚠️ BEFORE SENDING — READ THIS

Every `«...»` field below is **not yet verified**. I could not access the iOS 3.2.1 source code
(only `ersyokan/.github.io` — a support-site placeholder — is reachable from this session), so per
your own rule *"Doğrulanmamış lisans, test sonucu veya teknik bilgi beyan etme"* I have left these
blank rather than guessing.

Fill each `«...»` from the output of `audit.sh` (see `02-kaynak-kod-denetimi-TR.md`).
**Do not send this message while any `«...»` remains.** A false statement to App Review is far
worse than a slow reply — it can escalate to a developer-account issue.

Sentences marked 🔶 are **conditional**: keep them only if the audit confirms them, otherwise
delete the sentence or replace it with the honest alternative given in the comment.

---

## PART 1 — Full reply for "App Review" → Messages

> Paste from `Dear App Review Team,` to the signature.

---

Dear App Review Team,

Thank you for reviewing Retro FM: Football Manager (version 3.2.1) and for the opportunity to
provide additional information. Please find below our responses to each of the seven points raised.

### 1. Physical device screen recording

A continuous, unedited screen recording of the submitted 3.2.1 build is available here:

**«VIDEO_URL»**

Recording details:
- Device: «iPhone model, e.g. iPhone 14 Pro» running iOS «e.g. 18.2»
- Build recorded: version 3.2.1, build «BUILD_NUMBER» — the same binary submitted for review
- Duration: approximately «7:30»
- Captured with the native iOS screen recorder on a physical device. No simulator, no emulator, no
  mockups, no AI-generated footage, no promotional editing, no voice-over and no added music. The
  recording is a single take, played at real time and not accelerated.
- The device language and the in-game language are both set to English for the entire recording.

The recording demonstrates, in order: app launch from the iPhone home screen; the main menu; full
new-career creation (country, league and club selection); the career dashboard and in-game inbox;
squad management and individual player profiles; tactics and a formation change; training and
coaching staff; the transfer market including a player search and a completed transfer; club
management, finances and facilities; a full match played through our match engine with in-match
management decisions and the final result; the league table, fixtures and post-match screens; the
rewarded-advertisement flow and the in-game reward granted; Game Center achievements and
leaderboards; and finally saving the career, force-quitting the app and relaunching it to
demonstrate that the save system restores progress correctly.

The link is publicly accessible and requires no account or password. Please let us know if you need
the recording in a different format or hosted elsewhere.

### 2. App purpose and target audience

Retro FM: Football Manager is a single-player football (soccer) management simulation game. The
player takes the role of a club manager and is responsible for team selection, tactics, formations,
training, transfers and club finances across a full season, with the aim of progressing their
career over multiple seasons.

The app is designed for football fans and management/simulation game enthusiasts. It deliberately
uses a retro visual presentation as a stylistic reference to classic text-and-table management
games. There is no violence, no gambling, no real-money wagering, no social networking and no
mature content. Gameplay consists entirely of menu navigation, numeric statistics and simulated
match results.

Our target age rating is «AGE_RATING, e.g. 4+ — must match the rating selected in App Store Connect».
Gameplay is offline-capable; a network connection is used only to serve advertisements and to
synchronise Game Center achievements and leaderboards.

### 3. Instructions for accessing the main features, and login credentials

**No account creation and no login are required.** 🔶
<!-- KEEP only if audit §6 is empty. If ANY sign-in exists, replace this whole section with the
     real credentials and the account-deletion path — Apple requires a working demo account and an
     in-app account-deletion flow. -->

The app does not require a user account, email address, password or third-party sign-in. All
features are available immediately on first launch, and no demo credentials are therefore needed.
No features are locked, gated or hidden behind a paywall, a promo code or a server-side flag. 🔶
<!-- KEEP only if audit §3 and §13 are both clean. -->

To reach each main feature from a clean install:

1. **Start a career** — Launch the app → `New Career` on the main menu → select a country → select a
   league → select a club → confirm. The career dashboard opens immediately.
2. **Inbox / notifications** — Career dashboard → `Inbox`.
3. **Squad and player profiles** — Career dashboard → `Squad` → tap any player row to open the full
   player profile.
4. **Tactics and formation** — Career dashboard → `Tactics` → choose a formation → apply.
5. **Training and staff** — Career dashboard → `Training`. Coaching staff is under «MENU_PATH». 🔶
6. **Transfer market** — Career dashboard → `Transfers` → `Search` → set filters → tap a player →
   make an offer. All transfer values are expressed in in-game currency only.
7. **Club management and finances** — Career dashboard → «MENU_PATH».
8. **Play a match** — Career dashboard → `Next Match` → `Play`. The match engine runs the fixture and
   allows substitutions and tactical changes during play.
9. **League table and fixtures** — Career dashboard → «MENU_PATH».
10. **Rewarded advertisement** — «EXACT_MENU_PATH_AND_BUTTON_LABEL». Watching the advertisement to
    completion grants the stated in-game reward. Advertisements are strictly optional and no
    progression path requires them.
11. **Game Center** — «MENU_PATH». Requires the device to be signed in to Game Center
    (Settings → Game Center).
12. **Save and resume** — Career dashboard → `Save`. On relaunch, `Continue` restores the saved
    career.

The screen recording in point 1 follows exactly this sequence, so each step can be verified visually.

### 4. External services, SDKs, tools and platforms

The following third-party and Apple frameworks are integrated in build 3.2.1:

| Component | Provider | Purpose | Data handling |
|---|---|---|---|
| Google Mobile Ads SDK (AdMob) «VERSION» | Google | Serves the optional rewarded advertisements | Device/advertising identifiers as required for ad delivery and measurement |
| GameKit (Game Center) | Apple | Achievements and leaderboards | Game Center player identity, handled by Apple |
| «ADD EVERY OTHER ENTRY FROM audit.sh §8 AND §14 — analytics, crash reporting, mediation networks, networking libraries. If a section is empty, say so explicitly rather than omitting it.» | | | |

«If audit §8/§14 show no further SDKs, replace the third row with this sentence: "No other
third-party SDKs are integrated. The app uses no analytics, crash-reporting, attribution or
advertising-mediation services."»

Development and infrastructure:
- Built with Xcode «VERSION», «Swift/Objective-C», targeting iOS «MIN_VERSION» and above.
- Source control: a private GitHub repository. GitHub is a development tool only; it is not
  contacted by the shipped app.
- Backend services: «NONE — or list every endpoint from audit.sh §7».
  🔶 If there is no backend: "The app operates entirely on-device. There is no Retro FM server, no
  user-data backend and no remote content delivery. All game data ships inside the app bundle and
  all progress is stored locally on the device."
- App Tracking Transparency: «state whether the app presents the ATT prompt, and whether the
  Google UMP consent form is used for EU/UK users — from audit.sh §4».
- Privacy: our data practices are declared in the App Privacy section of App Store Connect and in
  the bundled `PrivacyInfo.xcprivacy` privacy manifest. Our privacy policy is available at
  «PRIVACY_POLICY_URL» and support at «SUPPORT_URL».

### 5. Regional differences and multilingual support

**The app contains no region-locked content.** The complete game — every country, league, club,
competition and feature — is identical in every App Store territory. There is no geo-fencing, no
region-specific pricing, no regional feature flags and no content that is withheld in any market. 🔶
<!-- KEEP only if audit §12 confirms it. If locale-based branching exists, describe exactly what
     differs. -->

Retro FM is fully localised and is intended for an international audience. The build ships with
the following «N» localisations:

«LIST EVERY LANGUAGE FROM audit.sh §2 — the .lproj folders and/or the .xcstrings language codes.
 Give them as full English names with codes, e.g. "English (en), Turkish (tr), German (de)".
 This list must match the Localizations configured in App Store Connect exactly.»

The language follows the device's system language automatically; «if a manual in-app language
selector exists, state where it is — otherwise delete this clause».

The game simulates football competitions across «N» countries and «N» leagues, giving players in
every region domestic competitions they recognise. «Fill from the country/league data confirmed in
audit.sh §11 — do not estimate.»

### 6. Intellectual property rights and third-party content authorization

All content shipped in Retro FM 3.2.1 is either original, licensed for commercial use, or in the
public domain. Specifically:

- **Player and club names:** «Choose and complete ONE of the following, based on audit.sh §11:
  (a) "All player and club names in the game are fictional and were generated by us. The game does
  not use any real-world player names, club names, league names or competition names."
  (b) "Club and player names originate from «SOURCE», used under «LICENSE_NAME», which permits
  commercial redistribution. Documentation: «LICENSE_URL»."
  Do not claim (a) if audit.sh §11 found real club names in the data files.»
- **Club crests, badges and logos:** «Complete from audit.sh §11. If the game uses generic or
  procedurally generated crests, state that no real club badge, logo or trademark is reproduced.»
- **Graphics, icons and user interface art:** «Original work created by us / licensed from SOURCE
  under LICENSE — complete and cite.»
- **Fonts:** «List each font and its licence, e.g. "Font X, SIL Open Font License 1.1".»
- **Audio and music:** «List each audio asset and its licence, with the licence URL. If the build
  contains no audio files, state: "The app ships with no music tracks." — audit.sh §11 reports the
  audio file count.»
- **Third-party software licences:** The open-source and third-party components listed in point 4
  are used under their respective licences, which are reproduced in «in-app Settings → Licences /
  LICENSES file path».

We do not use, reproduce or imply any association with FIFA, UEFA, any national football
association, any professional league or any individual football club. We hold no licensing
agreements with those organisations and make no claim to their trademarks. 🔶
<!-- This sentence is SAFE ONLY IF audit.sh §11's brand scan is clean. If it found real league or
     club names, you must either remove that content from the build (new build required) or
     document a genuine licence. Do not send an unverified IP statement. -->

Our App Store screenshots and preview assets are captured from this same build and reflect actual
gameplay; they contain no mockups, no rendered concept art and no features that are not present in
the app. 🔶
<!-- Verify your App Store Connect media against the build before keeping this. -->

### 7. In-app purchases and monetization model

**Retro FM 3.2.1 contains no in-app purchases and no real-money transactions of any kind.** 🔶
<!-- SEND ONLY IF audit.sh §3 is completely empty: no StoreKit import, no linked StoreKit
     framework, no purchase SDK, no .storekit file, and no reachable purchase screen. -->

The business model is free-to-play supported entirely by optional advertising:

- The app is free to download with no trial, no subscription and no paid tier.
- There are no consumable or non-consumable in-app purchase products, no subscriptions and no
  StoreKit integration in this build. No in-app purchase products are configured for this version
  in App Store Connect.
- In-game currency (transfer budget, wages, club finances) is simulation data only. It cannot be
  purchased, cannot be converted to or from real money, and has no value outside the game.
- The only monetisation is **optional rewarded video advertising** via AdMob. The player chooses to
  watch an advertisement in exchange for an in-game reward. No gameplay, feature, league, club or
  progression step is gated behind watching an advertisement, and the career mode can be completed
  without ever viewing one.
- «State whether interstitial or banner advertising is also present, from audit.sh §4. If rewarded
  is the only format, say: "No interstitial, banner or forced advertising is shown."»
- We do not generate artificial advertising traffic and we do not manipulate advertisement
  impressions. Advertisements are requested only in response to a deliberate user action.

«If audit.sh §3 finds leftover purchase UI, DO NOT send the paragraph above. Instead report
honestly: "Our audit identified a non-functional legacy purchase screen at «LOCATION» which is not
reachable in normal gameplay / which we have removed in build «N»." A hidden purchase screen that
Apple finds after you denied its existence is a far more serious issue than disclosing it.»

---

We have not modified the submitted build in preparing this response, and no new build is required
for the information above. 🔶
<!-- Delete this sentence if the audit forces a code change. -->

Please let us know if you need any further detail, additional recordings or clarification on any of
the points above. We are happy to provide whatever is required to complete the review.

Kind regards,
«YOUR NAME»
«ROLE», «DEVELOPER / TEAM NAME»
«CONTACT EMAIL»

---

## PART 2 — Short version for "App Review Information" → Notes

> The Notes field is for the reviewer opening the build, so it must be short and operational.
> Keep this under roughly 3000 characters.

```
REVIEW NOTES — Retro FM: Football Manager 3.2.1

GAMEPLAY DEMONSTRATION VIDEO
«VIDEO_URL»
Continuous unedited screen recording (~7:30) of this exact build on a physical
iPhone «MODEL» running iOS «VERSION». English throughout. No simulator, no
editing, no voice-over.

LOGIN
No account or login is required. No demo credentials are needed. All features
are available immediately on first launch. Nothing is gated or hidden.

WHAT THIS APP IS
Offline single-player football management simulation. The user manages a club:
squad, tactics, training, transfers, finances, and plays simulated matches
across a season. Menu- and statistics-based gameplay. No violence, no gambling,
no real-money wagering, no social features, no user-generated public content.

HOW TO REACH THE MAIN FEATURES
1. Main menu > New Career > select country > league > club > confirm
2. Career dashboard: Inbox, Squad (tap a player for the full profile),
   Tactics (change and apply a formation), Training, Transfers (search,
   then make an offer), Club/Finances
3. Next Match > Play — the match engine runs the fixture; substitutions and
   tactical changes are available during the match
4. League table and fixtures: «MENU_PATH»
5. Rewarded advertisement (optional): «MENU_PATH» > «BUTTON_LABEL»
6. Game Center achievements and leaderboards: «MENU_PATH»
   (device must be signed in: Settings > Game Center)
7. Save, force-quit, relaunch, Continue — restores the saved career

MONETIZATION
No in-app purchases. No subscriptions. No StoreKit integration in this build.
Free-to-play with optional AdMob rewarded video only. In-game currency is
simulation data, cannot be bought, and has no real-world value. No feature is
locked behind an advertisement.

SDKs AND SERVICES
Google Mobile Ads (AdMob) — optional rewarded advertising
Apple GameKit — Game Center achievements and leaderboards
«EVERY OTHER SDK FROM audit.sh §8 AND §14»
Backend: «none — all data on-device / or list endpoints»

LANGUAGES AND REGIONS
«FULL LANGUAGE LIST FROM audit.sh §2»
No region-locked content; the game is identical in all territories.

INTELLECTUAL PROPERTY
«One verified sentence on player/club names and crests from audit.sh §11.»
No affiliation with FIFA, UEFA, any league or any club is claimed or implied.

CONTACT
«EMAIL» · Support: «SUPPORT_URL» · Privacy: «PRIVACY_POLICY_URL»
```

---

## PART 3 — Pre-send checklist

- [ ] Zero `«...»` placeholders remain in the text you are sending
- [ ] Every 🔶 sentence either verified by `audit.sh` output, or deleted
- [ ] `audit.sh` output saved as evidence, in case Apple asks a follow-up
- [ ] Language list identical to App Store Connect → Localizations
- [ ] Age rating in the reply identical to App Store Connect
- [ ] Video link opens in a logged-out private browser window **and** on mobile data
- [ ] Recording is of build 3.2.1 («BUILD_NUMBER»), not an older or local build
- [ ] Privacy policy and support URLs live and reachable
- [ ] No Turkish text anywhere in the reply or the video
- [ ] No claim of a test, licence or technical fact you have not personally verified
