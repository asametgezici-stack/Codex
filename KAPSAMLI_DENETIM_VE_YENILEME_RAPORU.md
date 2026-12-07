# CODEX UYGULAMASI — KAPSAMLI TEKNİK DENETİM, HATA ANALİZİ VE YENİDEN TASARIM RAPORU

**Paket / Bundle ID:** `com.codex.story.official`  
**Firebase Projesi:** `codex-dd290` (`project_number: 643595869247`)  
**Uygulama Sürümü (`pubspec.yaml`):** `3.2.8+58`  
**Desteklenen Dil Sayısı:** 60 (`lib/l10n/app_*.arb` — 60 `.arb` dosyası)  
**Kod Tabanı Kapsamı:** `lib/` altındaki 412 uygulama/servis/ekran Dart dosyası (+ `gen_l10n`), `android/`, `ios/`, `web/`, `developer_site/`, `functions/`, Firebase kuralları ve indeksleri  
**Denetim Modu:** Salt Okunur (Projedeki hiçbir kod, ayar dosyası veya Firebase yapılandırması değiştirilmemiştir)  
**Uygulama Kuralı:** **Tek Faz Kuralı** — Bölüm 8'deki fazlardan aynı anda yalnızca **BİR FAZ** uygulanacaktır.

---

## YÖNETİCİ ÖZETİ VE ÖNCELİK MATRİSİ

Codex kod tabanı zengin bir özellik setine sahip olsa da; birbirinden kopuk birden fazla geliştirme iterasyonunun birikmesi sonucunda **ciddi kimlik doğrulama/reklam konfigürasyon kopuklukları**, **üretimde sessizce patlayan Firestore güvenlik kuralı uyumsuzlukları**, **yüksek Firebase okuma/yazma çarpanları**, **kritik veri kaybı/çökme bugları**, **ağır `BackdropFilter`/sonsuz animasyon kaynaklı FPS düşüşleri** ve **5 farklı tasarım dilinin çarpıştığı özellik şişkinliği (super-app bloat)** içermektedir.

### En Acil Müdahale Gerektiren İlk 10 Bulgu
1. **[KRİTİK] Google Sign-In & Auth Zincirleme Arızası:** Canlı Web SDK (`firebase apps:sdkconfig web`) `authDomain: "codex-dd290.firebaseapp.com"` verirken hem `web/index.html:330` hem canlı yayındaki (`2026-11-01 13:44:44`) `https://codexstories.com/` hâlâ `codex-official.firebaseapp.com` sunuyor (ayrıca `https://codexstories.com/firebase-messaging-sw.js` eski `hikaye-uygulamasi-62d96` projesini taşıyor). Android'de 3 SHA-1 kayıtlı olsa da tek `SHA_256` yalnızca 3. sertifikaya (`f80ef3...`) ait; yerel debug (`6202d0...`) ve upload keystore (`f52e1c...`) `SHA_256` kayıtları eksik. Mobilde `AuthService._ensureFullUserProfile` öncesi `allocateJoinIndex` çalışıp dokümanı oluşturduğu için profil yazımının `update` kuralına düşmesi, `firestore.rules:80` kuralının eski `email`/`birthDate` içeren doküman güncellemelerini `permission-denied` ile reddetmesi ve tüm hataların `catch` (`auth_service.dart:379`) içinde yutulması.
2. **[KRİTİK] AdMob Reklamlarının Çıkmaması:** `app-ads.txt` yalnızca `developer_site/` içinde olup Firebase Hosting kökü `web/` altında bulunmuyor (`firebase.json` SPA rewrite tüm istekleri `index.html`'e yönlendiriyor) ve **canlı HTTP testiyle doğrulandığı üzere** hem `https://codex-dd290.web.app/app-ads.txt` hem `https://codexstories.com/app-ads.txt` `200 OK` ile `Content-Type: text/html; charset=utf-8` (`<!DOCTYPE html>...`) döndürüyor; ayrıca canlı iOS/macOS `GoogleService-Info.plist` çıktılarında `IS_ADS_ENABLED: false` ve yetim `ANDROID_CLIENT_ID` yer alıyor. Ek olarak `NativeAdWidget` (`native_ad_widget.dart:64-67`) Banner ID + kayıtsız `'listTile'` `NativeAdFactory` kullanıyor; `main.dart:484-486` SDK init başarısız olsa dahi `adSdkReady.value = true` işaretliyor; `Banner_Ad_Widget.dart` 5 dosyada küçük harfle import ediliyor ve Premium kullanıcılara bile reklam isteği atıyor.
3. **[KRİTİK] Ücretsiz Coin, Ücretsiz Premium ve Ücretli Bölüm Paywall Açıkları:** `functions/index.js:549-554, 665-670` yalnızca `ios`/`macos` fişlerini doğruluyor (`android`/özel string doğrulamasız geçiyor); `rewardAdCoin` (`L630-641`) App Check/SSV/günlük limit içermiyor; `firestore.rules:367` ücretli bölümlerin tam `content` alanını herkese okutuyor (`allow read: if true`); `interactive_story_reader_screen.dart:235` coin düşmeden `tips` koleksiyonuna bahşiş yazıyor.
4. **[KRİTİK] Bölüm İçeriği Ezilmesi & Anlık Çökmeler:** `reading_screen.dart:578-590` Firestore'dan çektiği bölüm metnini çöpe atıp `errorLoadingContent` yazıyor; `reading_screen.dart:121, 233-239` `late EditorState` başlatılmadan çıkılırsa `LateInitializationError` fırlatıyor; `premium_screen.dart:274, 319, 387` -> `L627` `throw UnimplementedError()` ile aktif Premium durumunda anında çöküyor; `author_story_card.dart:255-265` hızlı `+ Bölüm` dönüş sonucunu çöpe atarak yazarın yazdığı bölümü kaydedilmeden siliyor.
5. **[KRİTİK] Veri Bütünlüğü & Admin/Çekim Bozulmaları:** `wallet_screen.dart:342` çekim talebini `'paymentInfo'` alanına yazarken `admin_withdrawals_tab.dart:57` `'iban'` okuyor (`IBAN: null`); `admin_screen.dart:423` paket ekleme FAB'ını yanlış sekmede (`index == 4` Çekimler) gösteriyor; `podcast_studio_screen.dart:100-102` önizleme oynatma pozisyonunu `_recordingSeconds` üzerine yazarak kaydedilen ses süresini bozuyor; `edit_story_modal.dart:99, 230` `'storyFormat'` yerine `'readingFormat'` yazıyor.
6. **[KRİTİK] Üretimde Kural Yüzünden Tamamen Çalışmayan Servisler:** `ReadingActivityService` (`reading_days` kuralı yok), `VoiceNoteService` (`stories/.../voice_notes` kuralı yok), `StoryWorldService` family members (`members` kuralı yok), `WalletService` (`createWallet` ve `subscribeToWriter`), `PatronageService.becomePatron`, `ReactionService._updateReactionStats`, `PodcastService.voteNarration`, `MatchService._createMatchChat`, `ChannelService.broadcastAnnouncement` / `createRoom` / `joinRoom`.
7. **[KRİTİK] Firebase Kota Canavarları:** `PreloadService` (`AppDatabase`) ile `HomeProvider` (`HiveCacheService`) birbirini görmeyip açılışta aynı veriyi çifter çifter çekiyor; `FirestoreHelper.getSmartData` her cache isabetinde TTL kontrolü olmaksızın `Source.server` yenilemesi fırlatıyor; `SearchScreen` + `ExploreCategoriesGrid` açılışta **58 `.count()` sunucu sorgusu** atıyor; `new_message_search_screen.dart:112` tüm `users` koleksiyonunu gerçek zamanlı `.snapshots()` ile indiriyor; `ChapterListView:310` her bölüm satırı için ayrı `.snapshots()` açıyor; `GlobalAudioPlayer:308` her 5 saniyede bir Firestore'a yazıyor (saatte 720 write); `ReadingActivityService` her 60 saniyede bir transaction + 2 widget read tetikliyor.
8. **[YÜKSEK] Çift Firestore Veritabanı (`nam5` vs `eur3`) & İndeks Senkronizasyon Riski:** Canlı Firebase CLI denetimi iki ayrı Firestore veritabanı ortaya çıkardı: asıl kullanılan `(default)` veritabanı **`nam5` (`STANDARD`)** bölgesindeyken ayrı bir `default` veritabanı **`eur3` (`ENTERPRISE`)** bölgesinde açılmış (ikisinde de PITR ve Silme Koruması kapalı). Dolayısıyla yerel `firebase.json:27` (`"eur3"`) asıl `(default)` veritabanıyla uyumsuz; `us-central1` Cloud Functions ise aslında `(default)` (`nam5`) ile **aynı kıtada** çalışıyor. Ayrıca yerel `firestore.indexes.json` (41 indeks) ile canlı `(default)` (45 indeks) uyumsuz: canlıda ek 4 indeks (2'si `stories` `createdAt DESC` olmak üzere) sonradan eklenmiş olsa da `stats.views ASC` vs `DESC` dâhil diğer eksik indeksler hem yerelde hem canlıda yok ve yerel dosyayla doğrudan `firebase deploy --only firestore:indexes` çalıştırılması canlıdaki 4 ek indeksi silebilir.
9. **[YÜKSEK] FPS Katilleri & Bellek Sızıntıları:** `StoryDetailScreen:749` (`sigma: 95` tam ekran blur), `StoryWorldScreen:159` (`sigma: 25` hareketli blur), `DiscoverFeedItem` (kart başı 5 blur + 4 sonsuz animasyon + `allowImplicitScrolling`), `AuthorAvatar` (listedeki her avatarda 60fps dönen gradient), `TimelineTab` (satır başı blur + `IntrinsicHeight` + sonsuz animasyon) ve 25+ ekranda/sekmede `dispose()` edilmemiş `TextEditingController`/`StreamSubscription`/`Timer`.
10. **[YÜKSEK] Sahte Veriler & Özellik Şişkinliği:** `AnalyticsCard` (`hashCode` ile uydurulmuş izlenme/demografi/gelir), `ParagraphHeatmapView` (demo ısı haritası), `DiscoverFeedScreen` & `WebCodysScreen` (hata halinde sahte hikaye listesi), `FeedTab` & `WebDiscussionScreen` (hardcoded sahte trendler) ile birlikte okuma/yazma odaklı uygulamayı boğan Tinder-tarzı `MatchScreen`, yarı-çalışır `VoiceChatOverlay`, ölü `LiveReadingScreen` ve 30+ yetim dosya.

---

## 1. KRİTİK HATA ANALİZİ: FIREBASE GOOGLE GİRİŞİ (SIGN-IN) NEDEN ÇALIŞMIYOR? (VE APPLE SIGN-IN)

Bu bölümde Google Sign-In ve eşlik eden Apple Sign-In akışları; konfigürasyon dosyaları, sertifika parmak izleri, Firebase CLI durumu, platform OAuth istemcileri ve Dart/Firestore kod zinciri açısından uçtan uca incelenmiştir.

### 1.1 Paket Adı, Bundle ID ve Konfigürasyon Dosyaları Uyum Matrisi

| Dosya / Katman | Satır | Tespit Edilen Değer | Durum |
| :--- | :--- | :--- | :--- |
| `android/app/build.gradle.kts` | `17, 39` | `namespace = "com.codex.story.official"`, `applicationId = "com.codex.story.official"` | **Uyumlu** |
| `android/app/src/main/AndroidManifest.xml` | `3` | `package="com.codex.story.official"` | **Uyumlu** |
| `android/app/google-services.json` | `4, 10, 12` | `project_id: "codex-dd290"`, `mobilesdk_app_id: "1:643595869247:android:58c080b8645cd54663ec8a"`, `package_name: "com.codex.story.official"` | **Uyumlu** |
| `ios/Runner.xcodeproj/project.pbxproj` | `509, 693, 717` | `PRODUCT_BUNDLE_IDENTIFIER = com.codex.story.official;` (`RunnerTests`: `com.codex.story.official.RunnerTests`) | **Uyumlu** |
| `ios/Runner/GoogleService-Info.plist` | `18, 20, 34` | `BUNDLE_ID: com.codex.story.official`, `PROJECT_ID: codex-dd290`, `GOOGLE_APP_ID: 1:643595869247:ios:1fdd2a69260f02cb63ec8a` | **Uyumlu** |
| `lib/firebase_options.dart` (`ios` / `android`) | `40-46, 69-78` | `codex-dd290` App ID ve iOS `iosClientId` (`643595869247-q9gla709qdthhgsgr8p4p1tdsbq9g8jj...`) birebir eşleşiyor | **Uyumlu** |
| `ios/Runner/GoogleService-Info.plist` & `lib/firebase_options.dart` (`ANDROID_CLIENT_ID`) | Plist `9-10`, Dart `64, 75` | `643595869247-6if5gnrmqt84voh7e0dgkudpqulg9s6h.apps.googleusercontent.com` | **[YÜKSEK] Yetim ID** (`android/app/google-services.json` içindeki `oauth_client` listesinde yok) |
| `lib/firebase_options.dart` (`macos`) | `66` | `iosBundleId: 'com.example.hikayeUygulamasi'` | **[ORTA] Eski şablon kalıntısı** |
| `ios/Runner/Info.plist` (`CFBundleName`) | `15-16` | `<string>hikaye_uygulamasi</string>` | **[DÜŞÜK] Eski bundle adı kalıntısı** |
| `web/index.html` (`firebaseConfig`) vs `firebase_options.dart` | HTML `330`, Dart `35` | HTML: `authDomain: "codex-official.firebaseapp.com"`, Dart: `authDomain: 'codex-dd290.firebaseapp.com'` | **[KRİTİK] Yanlış Auth Domain (Web OAuth kırılır)** |
| `web/firebase-messaging-sw.js` | `4-11` | `projectId: 'hikaye-uygulamasi-62d96'`, `messagingSenderId: '271923214298'` | **[YÜKSEK] Eski projeye bağlı** |

### 1.2 `oauth_client`, Web Client ID, Keystore ve SHA-1/SHA-256 Parmak İzi Analizi

1. **Android Keystore ve `key.properties` Durumu:**
   - `android/app/build.gradle.kts:10-14, 29-36, 78`: `rootProject.file("key.properties")` yüklenip `release` signingConfig'e bağlanıyor (`android/key.properties:1-4`: `alias=upload`, `storeFile=upload-keystore.jks`).
   - Yerel `keytool` doğrulaması:
     - **Debug Keystore** (`%USERPROFILE%\.android\debug.keystore`, alias `androiddebugkey`):
       - `SHA1: 62:02:D0:1C:72:0F:1E:20:B9:D3:C8:BE:37:69:98:98:6E:56:F3:45`
       - `SHA256: 60:98:62:6D:B4:37:D2:91:E4:05:43:1E:0B:3A:E1:7F:EA:71:B0:81:2A:84:F2:E1:98:FD:95:BB:19:6A:0E:24`
     - **Release Upload Keystore** (`android/app/upload-keystore.jks`, alias `upload`):
       - `SHA1: F5:2E:1C:66:86:C3:B1:94:EB:EA:0A:CF:0C:25:40:10:BF:45:37:79`
       - `SHA256: 38:99:0D:30:0C:0F:2B:F4:1A:CC:A7:56:AF:97:D2:67:8A:1A:55:5B:DF:3E:10:69:14:13:E7:E5:03:7A:0E:5C`

2. **`android/app/google-services.json:15-65` `oauth_client` Kayıtları:**
   - `client_type: 1` (`L16-22`): `certificate_hash: "6202d01c720f1e20b9d3c8be376998986e56f345"` -> Yerel Windows Debug SHA-1 ile **eşleşiyor**.
   - `client_type: 1` (`L32-38`): `certificate_hash: "f52e1c6686c3b194ebea0acf0c254010bf453779"` -> `upload-keystore.jks` Release SHA-1 ile **eşleşiyor**.
   - `client_type: 1` (`L24-30`): `certificate_hash: "f80ef3f7aa20cc22ae28b08ede1fc0be473cbf18"` -> Üçüncü sertifika (muhtemelen önceki bir Play App Signing veya Mac geliştirme SHA-1'i).
   - `client_type: 3` (`L40-43`): Web Client ID `643595869247-h3qn5d9resitkcsta0ucj0kt2aku8pk3.apps.googleusercontent.com`. Gradle tarafından `build/app/generated/res/google-services/{debug,release}/values/values.xml:3` içine `default_web_client_id` olarak derleniyor ve `android/app/src/main/res/raw/keep.xml:3` (`tools:keep="@string/default_web_client_id"`) ile R8 küçültmesinden korunuyor.
   - `other_platform_oauth_client` (`L52-63`): İkinci bir Web Client ID (`643595869247-e8abfonn6o4ulfpt43l2ivj0org7t9kc.apps.googleusercontent.com`) ve iOS Client ID (`643595869247-q9gla709qdthhgsgr8p4p1tdsbq9g8jj...`) tanımlı.
   - **[KRİTİK] Parmak İzi / İmza Riskleri:**
     - Google Play Console'dan indirilen (Play App Signing ile yeniden imzalanan) canlı derlemede **App Signing Key SHA-1** `f80ef3f7...cbf18` dışında bir değerse — veya başka bir makinede (ör. macOS'ta) `debug` derlemesi alınıyorsa — Firebase'de ilgili SHA-1 eksik olacağından Google Sign-In doğrudan **`PlatformException(sign_in_failed, ApiException: 10: , ...)` (`DEVELOPER_ERROR`)** ile başarısız olur.
     - `android/app/build.gradle.kts:81` (`isMinifyEnabled = true`): `android/app/proguard-rules.pro:23-26` `com.google.android.gms.**` ve `com.google.firebase.**` kurallarını koruduğu için R8 kaynaklı sınıf silinmesi görünmüyor.
     - `android/settings.gradle.kts:29, 31` (`com.google.gms.google-services:4.3.15`, Kotlin `2.2.20`) ile `android/build.gradle.kts:10-11` (`google-services:4.4.4`, Kotlin `1.9.10`) sürüm çelişkisi mevcut.

3. **iOS Tarafı ve GitHub CI Secret Overwrite Riski:**
   - `ios/Runner/GoogleService-Info.plist:5-8` içindeki `CLIENT_ID` (`643595869247-q9gla709qdthhgsgr8p4p1tdsbq9g8jj...`) ve `REVERSED_CLIENT_ID` (`com.googleusercontent.apps.643595869247-q9gla709qdthhgsgr8p4p1tdsbq9g8jj`), `ios/Runner/Info.plist:82-91` `CFBundleURLSchemes` ile eşleşiyor.
   - Ancak `GoogleService-Info.plist` ve `Info.plist` içinde **`SERVER_CLIENT_ID` / `GIDServerClientID` tanımlı değil**; `lib/services/auth_service.dart:25-27` içindeki `GoogleSignIn(scopes: ['email'])` çağrısı da `serverClientId` parametresini açıkça geçirmiyor.
   - **[KRİTİK CI RİSKİ]** `.gitignore:51-52` `GoogleService-Info.plist` ve `firebase_options.dart` dosyalarını Git dışı bırakıyor; `.github/workflows/ios-release.yml:135-156` bunları GitHub Secrets (`FIREBASE_OPTIONS_DART_BASE64`, `GOOGLE_SERVICE_INFO_PLIST_BASE64`) üzerinden eziyor, buna karşın `ios/Runner/Info.plist:89` repo içinde sabit (`com.googleusercontent.apps.643595869247-q9gla709qdthhgsgr8p4p1tdsbq9g8jj`). Eğer GitHub Secret'lardaki `GoogleService-Info.plist` eski bir OAuth client içeriyorsa, TestFlight derlemelerinde URL callback ve token audience uyumsuz kalır.

### 1.3 Firebase CLI Kontrolü (Canlı Denetim Sonuçları)

`a.ahmetgzc@gmail.com` hesabı ile yeniden oturum açıldıktan sonra yapılan salt-okunur Firebase CLI (`15.1.0`) ve canlı uç nokta denetiminde şu bulgular doğrudan doğrulandı:
- **Oturum ve Projeler (`firebase login:list` / `firebase projects:list`):** `Logged in as a.ahmetgzc@gmail.com`; yetkili projeler arasında `Codex` (`codex-dd290 (current)`, Proje Numarası `643595869247`) ve `sohbet-v2` (`973396583924`) listelendi.
- **Kayıtlı Uygulamalar (`firebase apps:list --project codex-dd290`):** Toplam 7 satır listelendi (`1:643595869247:android:58c080b8645cd54663ec8a` `codex_app (android)` **3 kez tekrarlı** görünürken yanında `ios`: `1:643595869247:ios:1fdd2a69260f02cb63ec8a`, `macos`: `1:643595869247:ios:3a67bbc3bf1bd9e963ec8a`, `web`: `1:643595869247:web:28397ba0f472626863ec8a` ve `windows`: `1:643595869247:web:98657ee4db32568163ec8a` kayıtlı).
- **Android SHA Sertifikaları (`firebase apps:android:sha:list 1:643595869247:android:58c080b8645cd54663ec8a --project codex-dd290`):** Toplam 4 sertifika kaydı bulundu:
  1. `f52e1c6686c3b194ebea0acf0c254010bf453779` (`SHA_1` — Upload keystore)
  2. `f80ef3f7aa20cc22ae28b08ede1fc0be473cbf18` (`SHA_1` — 3. sertifika)
  3. `6202d01c720f1e20b9d3c8be376998986e56f345` (`SHA_1` — Yerel Windows debug keystore)
  4. `f905303f3cd8e1fe1282f4f28e3541a36ab9647612ae33d618800867555805d7` (`SHA_256` — Yalnızca 3. sertifika / Play Signing ile eşleşen **tek `SHA_256`** kaydı; yerel Windows debug (`60:98:62:...`) ve upload keystore (`38:99:0D:...`) için `SHA_256` kayıtlı değil). Ayrıca macOS ortamında Android debug/test derlemesi alınıyorsa Mac debug SHA-1/SHA-256 parmak izleri de eklenmelidir.
- **Canlı SDK Konfigürasyonları (`firebase apps:sdkconfig`):**
  - **Android & iOS:** Canlı indirilen JSON ve Plist dosyaları yerel `android/app/google-services.json` ve `ios/Runner/GoogleService-Info.plist` ile **birebir aynıdır**; yani sorun yerel dosyaların bayatlığından değil, Firebase sunucu tarafında iOS çıktısına hâlâ yetim `ANDROID_CLIENT_ID` (`643595869247-6if5gnrmqt84voh7e0dgkudpqulg9s6h.apps.googleusercontent.com`) ve `IS_ADS_ENABLED: false` basılmasından ve kod/kural katmanından kaynaklanmaktadır.
  - **macOS (`1:643595869247:ios:3a67bbc3bf1bd9e963ec8a`):** Canlı konfigürasyon hâlâ `BUNDLE_ID: com.example.hikayeUygulamasi`, yetim `ANDROID_CLIENT_ID` ve `IS_ADS_ENABLED: false` içermektedir.
  - **Web (`1:643595869247:web:28397ba0f472626863ec8a`):** Canlı Firebase SDK'sı `authDomain` olarak **`"codex-dd290.firebaseapp.com"`** vermektedir; ancak `https://codexstories.com/` (Hosting `live` kanalı dağıtım zamanı: `2026-11-01 13:44:44`) canlıda hâlâ `authDomain: "codex-official.firebaseapp.com"` (`web/index.html:330` ile aynı hatalı sürüm) ve `https://codexstories.com/firebase-messaging-sw.js` adresinden eski `projectId: 'hikaye-uygulamasi-62d96'` / `messagingSenderId: '271923214298'` dosyası sunmaktadır.
- **CLI Sınırı (Auth Sağlayıcıları):** `firebase-tools 15.1.0` içinde Authentication > Sign-in method (Google/Apple açık-kapalı durumu, destek e-postası, Apple Service ID/Key) veya canlı Cloud Storage kurallarını (`storage.rules`) okuyan bir CLI alt komutu bulunmadığından, Auth Console ekranından Google ve Apple sağlayıcı durumlarının son kez doğrulanması gereklidir.

### 1.4 Kod Tarafındaki Kök Nedenler (Google Sign-In & Apple Sign-In Akışı)

1. **[KRİTİK] Web Google Sign-In Domain Çakışması (`web/index.html:330`):**
   - `web/index.html:330` `firebase.initializeApp({...})` içinde `authDomain: "codex-official.firebaseapp.com"` yazılıyken `lib/firebase_options.dart:35` `authDomain: 'codex-dd290.firebaseapp.com'` kullanıyor. Auth popup/redirect akışı yanlış `firebaseapp.com` domainine gittiği için Web'de OAuth başarısız olur.
2. **[KRİTİK] Sessizce Yutulan Firestore Profil Hataları + `allocateJoinIndex` / `firestore.rules:80` Kısır Döngüsü (`lib/services/auth_service.dart:180-382`):**
   - `AuthService.signInWithGoogle` (`L106-161`) Firebase Auth girişini tamamladıktan sonra (`L147`), `_ensureFullUserProfile(user)` (`L153`) çağırır.
   - Yeni kullanıcıda (`isNewUser = true`), `L286` önce `allocateJoinIndex` Cloud Function'ını (`functions/index.js:42-66`) çağırır. **Ancak `allocateJoinIndex` (`functions/index.js:63`) `users/{uid}` dokümanını sunucuda `merge: true` ile yaratır.**
   - Hemen ardından Flutter tarafındaki `L328` (`await userRef.set(profileData, SetOptions(merge: true))`) artık var olan dokümana denk geldiği için Firestore'da `create` değil **`update` kuralına (`firestore.rules:74-96`) tabi olur.**
   - Daha da kritiği, `firestore.rules:80` **`!request.resource.data.keys().hasAny(['email', 'birthDate'])`** kuralını uygular. Eski/migre edilmemiş herhangi bir kullanıcının dokümanında `email` veya `birthDate` alanı hâlâ duruyorsa, `ProfileCheckWrapper._syncDeviceInfo` (`L157`), `_resetNotificationBadge` (`L196`), `_updateDailyStreak` (`L240`), `UserRepairService.repairCurrentUserProfile` (`L163`) ve `MatchService` (`L23, L32`) güncellemelerinin tamamı **`permission-denied`** ile reddedilir!
   - Üstelik `AuthService._ensureFullUserProfile` (`auth_service.dart:379-381`) **tüm hataları `try/catch` içinde `debugPrint` ile yutar** ve hiçbir zaman çağıran ekrana bildirmez.
3. **[YÜKSEK] `AuthService.createUserProfile` `private/account` Atlama Hatası (`auth_service.dart:468-478`):**
   - `profileData['role'] = 'user'` yazımı kuraldan dönerse `catch` bloğu (`L474-478`) `role`'ü silip `userRef.set` dener ancak **`users/{uid}/private/account` (`email`, `birthDate`) yazımını tamamen atlar!**
   - Üstelik `auth_screen.dart:172, 196-205` yalnızca `on FirebaseAuthException catch (e)` yakalar; `createUserProfile` Firestore hatası fırlatırsa yakalanmaz.
4. **[YÜKSEK] `authStateChanges()` Yarış Durumu ve Çift Wrapper (`auth_service.dart:147-153`, `main.dart:364`, `profile_check_wrapper.dart:51-62`):**
   - `signInWithCredential` (`L147`) çalıştığı anda `main.dart` içindeki `authStateChanges()` stream'i tetiklenir ve `ProfileCheckWrapper` güncellenip `_ensureFullUserProfile` (`L153`) tamamlanmadan `users/{uid}` okur. İlk girişte kullanıcı henüz profili yazılmadan `CompleteProfileScreen` ekranına düşebilir veya paralel profil tamiri çakışabilir.
   - `LoginDialog` (`login_dialog.dart:299-308`) -> `AuthScreen` -> `ProfileCheckWrapper` (`auth_screen.dart:212`) geçişi kök wrapper'ı temizlemek yerine `MainScreen` üstüne ikinci bir `ProfileCheckWrapper` push eder.
5. **[ORTA] `SettingsService._reauthenticate` Tutarsızlığı (`lib/services/settings_service.dart:83-96`):**
   - Hesap silme yeniden doğrulamasında `AuthService` yerine sıfırdan `GoogleSignIn(scopes: ['email']).signIn()` açar, önbellek temizlemez ve `googleAuth.idToken == null` kontrolü yapmaz.
6. **[YÜKSEK] Apple Sign-In Arızaları (`auth_service.dart:62-68`, `login_dialog.dart:32-39, 77`, `app_*.arb:3142`):**
   - `LoginDialog` ve `SocialAuthButtons` (`AppConfig.isAppleAuthEnabled == true` ise) **Android'de dahi Apple ile Giriş butonu gösterir**; oysa `AuthService.signInWithApple` (`L62-68`) Android için zorunlu `webAuthenticationOptions` parametresini geçirmediği için her zaman hata verir.
   - Hata yakalandığında `login_dialog.dart:77` `l10n.appleGirisHatasiE` basar; `app_tr.arb:3142` ve `app_en.arb:3142` içinde değer **`"Apple Giriş Hatası: e"` / `"Apple Login Error: e"`** olarak sabit harf `'e'` ile tanımlıdır — gerçek hata mesajı kullanıcıya ve QA'ya asla gösterilmez!
7. **[ORTA] Görünmez Giriş Başlığı (`lib/widgets/auth/auth_header.dart:29-32`):**
   - `color: Colors.black` sabitlendiği için `AuthScreen` karanlık temada (`#0D0D1A`) başlık siyah zeminde kaybolur.

### 1.5 Adım Adım Kesin Çözüm Planı (Bölüm 1)

1. **SHA-1 / SHA-256 ve Firebase Console Doğrulaması:**
   - Firebase Console (`codex-dd290` / `a.ahmetgzc@gmail.com`) üzerinden CLI'ın okuyamadığı **Authentication -> Sign-in method -> Google & Apple** sağlayıcılarının **Enabled**, Web destek e-postasının seçili ve Apple Service ID/Key'in güncel olduğunu doğrulayın.
   - CLI (`apps:android:sha:list`) çıktısında 3 SHA-1 kayıtlı olup yalnızca 3. sertifikaya (`f80ef3...`) ait tek `SHA_256` (`f90530...`) bulunduğu için; yerel Windows debug (`60:98:62:...`), upload keystore (`38:99:0D:...`) ve kullanılıyorsa macOS debug **SHA-1 / SHA-256** parmak izlerini Google Play Console (**App integrity -> App signing**) ile birlikte doğrulayıp `codex-dd290` Android uygulamasına ekleyin. Ayrıca `apps:list` çıktısında `codex_app (android)` (`1:643595869247:android:58c080b8645cd54663ec8a`) kaydının 3 satır görünmesini ve `codex_app (macos)` uygulamasındaki `BUNDLE_ID: com.example.hikayeUygulamasi` değerini Console'dan düzeltin.
   - **Not:** Canlı `firebase apps:sdkconfig` ile çekilen Android/iOS dosyaları şu an yerelle birebir aynıdır (sunucu hâlâ yetim `ANDROID_CLIENT_ID: 643595869247-6if5...` ve `IS_ADS_ENABLED: false` üretir); yeni SHA-256 eklemeleri ve Console temizliğinden sonra `google-services.json` ve `GoogleService-Info.plist` dosyalarını **yeniden** indirip değiştirin.
   - Mac/TestFlight CI'daki `GOOGLE_SERVICE_INFO_PLIST_BASE64` ve `FIREBASE_OPTIONS_DART_BASE64` GitHub Secret'larını güncel `codex-dd290` / `com.codex.story.official` dosyalarıyla güncelleyin.
2. **Web Yapılandırmalarını Düzeltme ve Yeniden Dağıtma:**
   - `web/index.html:330` -> `authDomain: "codex-dd290.firebaseapp.com"`.
   - `web/firebase-messaging-sw.js:4-11` -> `codex-dd290` web config değerleri (`firebase_options.dart:30-38`).
   - Ardından `https://codexstories.com/` ve `https://codex-dd290.web.app/` (`live` kanalı şu an `2026-11-01 13:44:44` sürümüyle hatalı `authDomain` ve eski `hikaye-uygulamasi-62d96` SW dosyasını servis ediyor) yeniden build/deploy edilmelidir.
3. **Dart Auth & iOS Client Sağlamlaştırma:**
   - `AuthService._googleSignIn` (`auth_service.dart:25`) tanımında platform/web client ID'yi netleştirin (`serverClientId` Web Client ID `643595869247-h3qn5d9resitkcsta0ucj0kt2aku8pk3.apps.googleusercontent.com` — özellikle iOS `GIDServerClientID` ile uyumlu hale getirin).
   - `AuthService._ensureFullUserProfile`: `allocateJoinIndex` çağrısını ya profil dokümanı istemci tarafından oluşturulduktan **sonraya** alın ya da tüm yeni kullanıcı profili oluşturma/tamir akışını sunucu taraflı bir Cloud Function içinde atomik yapın; hataları sessizce yutmayın.
   - `firestore.rules:80` kuralını ya istemci `update`lerinde otomatik silmeye göre güncelleyin ya da `ProfileCheckWrapper`/`UserRepairService` tüm güncellemelerde mevcut `email`/`birthDate` alanlarını `FieldValue.delete()` ile temizleyip `private/account` altına taşısın.
   - `SettingsService._reauthenticate` metodunu `AuthService` üzerinden yürütün; `LoginDialog` Android'de Apple butonunu gizlesin (veya `webAuthenticationOptions` eklesin) ve `appleGirisHatasiE` anahtarını gerçek hata parametresi alacak şekilde düzeltin (`{error}`).

---

## 2. KRİTİK HATA ANALİZİ: ADMOB REKLAMLARI NEDEN ÇIKMIYOR?

### 2.1 Platform Konfigürasyon ve İzin Denetimi

| Platform / Dosya | Satır | Tespit Edilen Yapılandırma | Durum |
| :--- | :--- | :--- | :--- |
| `android/app/src/main/AndroidManifest.xml` | `9, 74-76` | `INTERNET` izni var; `com.google.android.gms.ads.APPLICATION_ID` = `ca-app-pub-4348464336484193~1827025826` | **Tanımlı** |
| `build/.../bundle_manifest/release/.../AndroidManifest.xml` | `15, 111-112, 177` | `INTERNET`, `com.google.android.gms.permission.AD_ID`, `ACCESS_ADSERVICES_AD_ID`, `APPLICATION_ID`, `OPTIMIZE_AD_LOADING`, `OPTIMIZE_INITIALIZATION` | **AAR'dan birleşiyor** |
| `android/app/proguard-rules.pro` | `23-24` | `-keep class com.google.android.gms.** { *; }` + Google Mobile Ads consumer ProGuard kuralları | **Tanımlı** |
| `ios/Runner/Info.plist` | `62-63, 66-67` | `GADApplicationIdentifier` = `ca-app-pub-4348464336484193~6892572670`; `NSUserTrackingUsageDescription` (ATT metni) | **Tanımlı** |
| `ios/Runner/Info.plist` (`SKAdNetworkItems`) | `68-74` | Yalnızca **1 adet** (`cstr6suwn9.skadnetwork`) kayıt var | **[YÜKSEK] Eksik SKAdNetwork listesi (iOS fill/teklif düşer)** |
| `ios/Runner/PrivacyInfo.xcprivacy` | `5-10` | `NSPrivacyTracking = false`, `NSPrivacyCollectedDataTypes = []` (oysa `Google-Mobile-Ads-SDK 12.14.0` `DeviceID` tracking bildirir) | **[YÜKSEK] Apple Privacy Manifest tutarsızlığı** |
| `ios/Runner/GoogleService-Info.plist` | `23-24` | `<key>IS_ADS_ENABLED</key><false></false>` | Bilgi amaçlı (legacy Firebase Ads flag) |

### 2.2 Ad Unit ID Envanteri (`lib/services/ad_helper.dart:1-79`)

- **Android Üretim Banner (`munakasaFeedBannerId`, `readingScreenBannerId`, `storyDetailBannerId`, `bannerAdUnitId`):** `ca-app-pub-4348464336484193/8200862488`
- **Android Üretim Interstitial (`readingScreenInterstitialId`, `interstitialAdUnitId`):** `ca-app-pub-4348464336484193/6478563180`
- **iOS Üretim Banner:** `ca-app-pub-4348464336484193/9631637847`
- **iOS Üretim Interstitial:** `ca-app-pub-4348464336484193/9440066157`
- **Debug Test ID'leri (`kDebugMode == true`):** Google resmi test ID'leri (`.../6300978111`, `.../2934735716`, `.../1033173712`, `.../4411468910`).
- **Eksik Formatlar:**
  - **Native Ad Unit ID YOK!**
  - **Rewarded Ad Unit ID ve Flutter İstemci Kodu YOK!** (Arka planda `functions/index.js:630-641` içinde `rewardAdCoin` fonksiyonu var, ancak `lib/` içinde `RewardedAd` yükleyen/gösteren hiçbir kod bulunmuyor.)
- **`kDebugMode` Test Tuzağı (`ad_helper.dart:31, 34`):** Uygulama `flutter run --profile` veya `--release` modunda çalıştırıldığında `kDebugMode = false` olur; fakat kod içinde `MobileAds.instance.updateRequestConfiguration(RequestConfiguration(testDeviceIds: [...]))` çağrısı hiç yapılmadığından test cihazlarında canlı yayın birimleriyle istek atılır ve doğrulanmamış/yayınlanmamış derlemelerde AdMob Error Code 3 (`No fill`) verir.

### 2.3 Reklamların Görünmemesinin 4 Ana Kök Nedeni

#### Kök Neden #1 (KRİTİK): `app-ads.txt` Firebase Hosting Kökünde Yok + Kırık Bağlantı (Canlı Doğrulandı)
- `developer_site/app-ads.txt:1` dosyasında doğru satır mevcut: `google.com, pub-4348464336484193, DIRECT, f08c47fec0942fa0`.
- Ancak `firebase.json:45-58` canlı siteyi **`web/`** çıktısı olan `build/web` üzerinden dağıtır ve `"rewrites": [{ "source": "**", "destination": "/index.html" }]` kuralına sahiptir.
- `web/` klasöründe `app-ads.txt` **yoktur**! Üstelik `developer_site/index.html:434` bile hardcoded yerel Windows disk yoluna (`c:/flutter_projeler/hikaye_uygulamasi/hikaye_uygulamasi/developer_site/app-ads.txt`) link verir.
- **Canlı Hosting & HTTP GET Doğrulaması:** `firebase hosting:channel:list` üzerinden `codex-dd290` sitesinin `live` kanalının son olarak `2026-11-01 13:44:44` tarihinde dağıtıldığı (`App ID: --`) görüldü. Doğrudan yapılan HTTP GET isteklerinde hem `https://codex-dd290.web.app/app-ads.txt` hem `https://codexstories.com/app-ads.txt` adreslerinin **`Status=200`** ve **`Content-Type: text/html; charset=utf-8`** başlığıyla düz metin yerine HTML (`<!DOCTYPE html> <html lang="tr"...`) döndürdüğü doğrulandı.
- **Canlı iOS/macOS Plist Notu:** `firebase apps:sdkconfig` ile çekilen canlı iOS ve macOS `GoogleService-Info.plist` dosyalarında `IS_ADS_ENABLED: false` bayrağı yer almaktadır.
- Sonuç: AdMob botu mağazalarda kayıtlı geliştirici alan adının `/app-ads.txt` yoluna gittiğinde düz metin yerine HTML (`index.html`) alır; yayıncı doğrulaması başarısız olduğu için **üretim ortamında reklam gösterimi ciddi biçimde kısıtlanır / `No fill` (Code 3) döner**.

#### Kök Neden #2 (KRİTİK): `NativeAdWidget` Kayıtsız Factory + Yanlış Reklam Birimi (`lib/widgets/native_ad_widget.dart:64-81`)
- `NativeAdWidget._loadAd()`:
  ```dart
  _nativeAd = NativeAd(
    adUnitId: AdHelper.munakasaFeedBannerId, // <-- YANLIŞ: Banner ID'si verilmiş!
    factoryId: 'listTile',                   // <-- YANLIŞ: Native tarafında kayıtlı değil!
  ```
- `android/app/src/main/kotlin/com/codex/story/official/MainActivity.kt:23-31` sadece `LocalAiHandler` kaydeder; `GoogleMobileAdsPlugin.registerNativeAdFactory(flutterEngine, "listTile", ...)` **YOKTUR**.
- `ios/Runner/AppDelegate.swift:8-43` sadece `att` kanalı kaydeder; `FLTGoogleMobileAdsPlugin.registerNativeAdFactory(self, factoryId: "listTile", ...)` **YOKTUR**.
- Üstelik `onAdFailedToLoad` (`L76-79`) `_nativeAd` referansını sıfırlamaz ve widget şu an uygulamada hiçbir ekrana bağlı değildir.

#### Kök Neden #3 (KRİTİK): SDK Başlatma, UMP (GDPR) ve iOS ATT Yarış Durumları (`lib/main.dart:425-487`, `AppDelegate.swift:20-32`)
- **Başarısız Init'i Başarılı Sayma (`lib/main.dart:468-486`):** `_initializeAdsWithPrivacyConsent()` içinde `MobileAds.instance.initialize()` ilk deneme (`10sn`) ve retry (`10sn`) **ikisi birden zaman aşımına uğrasa veya hata fırlatsa bile**, `finally { adSdkReady.value = true; }` (`L484-486`) çalışarak tüm widget'lara "SDK hazır" sinyali gönderir! Hazır olmayan SDK ile atılan tüm `BannerAd.load()` istekleri başarısız olur.
- **UMP (GDPR) 6 Saniye Timeout Yarışı (`lib/main.dart:428-453`):** `ConsentInformation.instance.requestConsentInfoUpdate` + `loadAndShowConsentFormIfRequired` için 6 saniyelik katı timeout vardır (`L450`). EEA/UK kullanıcısı rıza formunu okurken veya ağ yavaşken 6. saniyede bekleme iptal edilir ve rıza alınmadan ATT (`L456`) ve `MobileAds.initialize()` (`L469`) çalıştırılır; rıza durumuna göre reklam sunumu reddedilebilir.
- **iOS ATT `.active` Kontrol Eksikliği (`ios/Runner/AppDelegate.swift:24-25`):** `ATTrackingManager.requestTrackingAuthorization` çağrılırken `UIApplication.shared.applicationState == .active` beklenmez. iOS 15+ sürümlerinde uygulama henüz tam ön plana geçmeden veya UMP diyalogu üzerindeyken yapılan çağrı sessizce yoksayılır ve izin `.notDetermined` kalır.

#### Kök Neden #4 (YÜKSEK): `Banner_Ad_Widget.dart` Yaşam Döngüsü, Büyük/Küçük Harf Hatası ve Yerleşim Sorunları
1. **Dosya Adı Büyük/Küçük Harf Uyumsuzluğu:** Diskteki dosya `lib/widgets/Banner_Ad_Widget.dart`, ancak 5 dosya (`reading_screen.dart:21`, `story_detail_screen.dart:29`, `home_view.dart:11`, `feed_tab.dart:9`, `comment_list_section.dart:9`) küçük harfle `banner_ad_widget.dart` import ediyor (`match_ad_card.dart:6` ise `Banner_Ad_Widget.dart`). Linux/macOS (case-sensitive) ortamlarda derleme kırılır.
2. **Premium ve `AppConfig.adsEnabled` Kontrolü Yükleme Sonrası Yapılıyor (`Banner_Ad_Widget.dart:39-44, 168-171`):** `didChangeDependencies` Premium kullanıcılarda da reklam yüklemeyi başlatır, `build()` içinde `SizedBox.shrink()` döndürüp reklamı hiç göstermez (gösterilmeyen istekler AdMob Match/Show Rate metriğini düşürerek doldurma oranını baltalar). Üstelik `AppConfig.adsEnabled` hiç kontrol edilmez (`ReadingScreen._loadInterstitialAd` `L1055` da Premium ve `adsEnabled` kontrolü yapmaz; `InteractiveStoryReaderScreen:95` yanlışlıkla `.isPremium` yerine `.isActive` kontrolü kullanmaz).
3. **`didUpdateWidget` Eksikliği & `DiscoverFeedScreen` Yarışı:** `Banner_Ad_Widget.dart` `preloadedAd` prop'u sonradan güncellendiğinde tepki vermez; başarısız olduğunda `L202-208` içinde `50px`/`60px` boş yükseklik tutmaya devam eder ve `onAdFailedToLoad` hatalarını yalnızca `debugPrint` ile yuttuğundan (`L79`) canlı cihazda Error Code 1/2/3 teşhis edilemez.
4. **Görünmeyen Yerleşimler & Ölçü Hataları:**
   - `ReadingScreen` (`reading_screen.dart:1438`) banner reklamı tüm bölüm metninin ve anketin **en altına** koyar; `reading_bottom_bar.dart:246-249` içindeki hazır `adWidget` slotu ise hiç kullanılmaz! Okur bölümün sonuna kaydırmadıkça hiç banner görmez.
   - `MatchAdCard` (`match_ad_card.dart:65-68`) dar telefonlarda kart genişliği `300dp` altına düşebilecek bir `CardSwiper` içinde sabit `AdSize.mediumRectangle` (`300x250`) ister -> `Not enough space to show ad` hatası riski.
   - `HomeView` (`home_view.dart:323, 447`) banner'ları `app_config/home_sections` içindeki `banner_ad_1` ve `banner_ad_2` anahtarlarına bağlıdır.
   - **Web AdSense Ölü Kodu:** `web/index.html:134` `adsbygoogle.js?client=ca-pub-4348464336484193` yükler ama `WebNativeAdWidget` (`web_native_ad_widget.dart`) yalnızca Firestore promo kartı çizer, Google AdSense slotu yerleştirmez.

### 2.4 Adım Adım Kesin Çözüm Planı (Bölüm 2)

1. **`app-ads.txt` Düzeltmesi:** `web/app-ads.txt` dosyasını oluşturup mağazada tanımlı geliştirici web sitesi köküne (`https://codexstories.com/app-ads.txt` vb.) HTTP 200 `text/plain` olarak yayınlayın; `firebase.json` rewrite kuralının `.txt` dosyalarını ezmediğinden emin olun ve `developer_site/index.html:434` yerel disk yolunu düzeltin.
2. **SDK / UMP / ATT Sıralamasını Onarma:** `main.dart:425-487` içinde UMP form kapanışını timeout ile yarıda kesmeyin; `AppDelegate.swift:24-25` içinde `applicationState == .active` doğrulamasından sonra ATT isteyin; yalnızca `MobileAds.instance.initialize()` gerçek başarı döndürdüğünde `adSdkReady.value = true` yapın.
3. **iOS `Info.plist` & `PrivacyInfo.xcprivacy`:** `SKAdNetworkItems` listesine Google'ın resmi önerilen SKAdNetwork kimliklerini ekleyin ve `PrivacyInfo.xcprivacy` bildirimlerini `Google-Mobile-Ads-SDK 12.14.0` ile hizalayın.
4. **`Banner_Ad_Widget.dart` & Yerleşimler:** Dosyayı `banner_ad_widget.dart` olarak tekilleştirin; yükleme öncesi `AppConfig.adsEnabled && !premium.isActive` kontrolü koyun; yükleme hatasını Analytics/Telemetry üzerinden kod+mesaj olarak kaydedin; başarısız durumda `SizedBox.shrink()` ile boşluğu kapatın; `ReadingScreen` banner'ını görünür bir üst/alt çubuğa (`ReadingBottomBar.adWidget` gibi) taşıyın; `MatchAdCard` içinde genişlik `< 300dp` ise `AdSize.banner`/adaptive boyut seçin; QA testlerinde `RequestConfiguration(testDeviceIds: [...])` kullanın.
5. **`NativeAdWidget` Kararı:** Ya kullanılmayan `native_ad_widget.dart` dosyasını kaldırın ya da AdMob panelinden ayrı bir Native Advanced Unit ID alıp `MainActivity.kt` ve `AppDelegate.swift` içine `'listTile'` `NativeAdFactory` sınıflarını kaydedin.

---

## 3. FIREBASE CLI DENETİMİ, GÜVENLİK, İNDEKSLER, CLOUD FUNCTIONS VE KOTA/MALİYET OPTİMİZASYONU

### 3.1 Kök Firebase Dosyaları, Canlı Veritabanları ve Bölge (Region) Mimarisi
- **`.firebaserc:1-5`:** Varsayılan proje `codex-dd290` (Proje Numarası: `643595869247`).
- **`firebase.json:1-59` vs Canlı Firestore (`firebase firestore:databases:list`):**
  - Yerel `firebase.json:27` içinde `firestore.location` değeri **`"eur3"`** tanımlıdır; ancak canlı Firebase CLI denetimi projede **iki ayrı Firestore veritabanı** açıldığını ortaya çıkarmıştır:
    1. `projects/codex-dd290/databases/(default)`: Oluşturulma `2026-07-13T12:47:35.063732Z`, Tip `FIRESTORE_NATIVE`, Sürüm **`STANDARD`**, Konum **`nam5`** (ABD çoklu bölge), `DELETE_PROTECTION_DISABLED`, `POINT_IN_TIME_RECOVERY_DISABLED`. Hem Flutter istemcisi (`FirebaseFirestore.instance`) hem Cloud Functions (`admin.firestore()`) varsayılan olarak **`(default)` (`nam5`)** veritabanını kullanır.
    2. `projects/codex-dd290/databases/default` *(parantezsiz ikinci veritabanı)*: Oluşturulma `2026-07-13T12:50:20.551435Z`, Tip `FIRESTORE_NATIVE`, Sürüm **`ENTERPRISE`**, Konum **`eur3`** (Avrupa), `DELETE_PROTECTION_DISABLED`, `POINT_IN_TIME_RECOVERY_DISABLED`.
  - **`functions/index.js:19`:** `setGlobalOptions({ region: "us-central1" });` (ABD).
  - **[KRİTİK MİMARİ DÜZELTME — Bölge Yanılgısı Önlemi]:** Yerel `firebase.json:27` (`eur3`) ile asıl canlı `(default)` veritabanı (`nam5`) **uyumsuzdur**. Buna karşın canlı `us-central1` Cloud Functions ile canlı `(default)` (`nam5`) Firestore **aynı kıtada (ABD)** çalışmaktadır! Bu nedenle Cloud Functions'ın körü körüne Avrupa'ya (`europe-west1`) taşınması `(default)` (`nam5`) ile kıtalararası gecikme ve egress maliyeti doğurur. Doğru aksiyon: `firebase.json:27` tanımını gerçek `(default)` konumuyla (`nam5`) senkronize etmek ve parantezsiz ikinci `databases/default` (`ENTERPRISE`, `eur3`) veritabanının boşa açılmış olup olmadığını / veri veya maliyet üretip üretmediğini Console'dan doğrulamaktır.
  - **Yedekleme ve Felaket Kurtarma Eksikliği:** `(default)` için `No backups found`, `No backup schedules for database (default) found`, PITR kapalı (`POINT_IN_TIME_RECOVERY_DISABLED`) ve silme koruması kapalı (`DELETE_PROTECTION_DISABLED`). (`firestore:operations:list` CLI'da `Error: An unexpected error has occurred.` hatası verdi.)
  - **Diğer Canlı Firebase Servisleri (`codex-dd290`):**
    - `hosting.site`: `"codex-dd290"`, `public: "build/web"`, `App ID: --`, `live` kanalı son dağıtım `2026-11-01 13:44:44`.
    - `remoteconfig:get`: Boş (`parameters` tanımlı değil, `version: undefined`).
    - `ext:list`, `database:instances:list`, `apphosting:backends:list`: Hiçbir eklenti, RTDB veya App Hosting backend'i kurulu değil.

### 3.2 `firestore.rules` (Satır 1–970) Güvenlik Açıkları, Ekstra Read Maliyeti ve Kırık Kurallar

#### A. Kritik Güvenlik & Sahtecilik (Forgery) Açıkları
1. **Açık Kullanıcı Profili Okuması (`L62-65` — KRİTİK):** `allow read: if isSignedIn();` giriş yapmış herkesin tüm `users` dokümanlarını okumasına izin vererek `codexCoins`, `fcmToken`, `unlockedChapters`, `stats.earnedCoins`, `blockedUsers`, `latitude`, `longitude`, `swipeLimit`, `role`, `isAdmin`, `subscriptionId` ve taşınmamış `email`/`birthDate` alanlarını ifşa eder.
2. **İstemci Tarafından XP/Seviye/Seri/Kelime Sahteciliği (`L78-95` — KRİTİK):** `users/{userId}` `allow update` yalnızca `stats.earnedCoins` (`L86-87`), `isVerified`, `isFounder`, `isPremium`, `premiumExpiryDate`, `subscriptionId`, `subscriptionPlatform`, `isAdmin`, `unlockedChapters` (`L85`) alanlarını korur. Sahip kendi dokümanında `stats.xp`, `stats.level`, `stats.levelName`, `stats.words`, `stats.works`, `stats.followers`, `stats.streak`, `stats.max_streak`, `stats.totalCoinsPurchased`, `stats.adCoinsEarned`, `readingStreak`, `streak`, `dailyReadingMinutes`, `isSubscribedAuthor`, `joinIndex`, `joinIndexPinned`, `isMatchActive` alanlarını sınırsız manipüle edebilir.
3. **Kullanıcılar Arası Sayaç Manipülasyonu (`L98-122` — YÜKSEK):** Giriş yapmış herhangi bir kullanıcı, bildirim veya `followers/{uid}` dokümanı oluşturmadan başka bir kullanıcının `unreadCount`/`unreadMessagesCount` (`L98-110`) ve `followerCount`/`stats.followers` (`L112-122`) sayaçlarını sınırsız ±1 değiştirebilir.
4. **Özel Koleksiyon ve Panoların Açık Okunması (`L147-162`, `L238-247` — YÜKSEK):** `boards`, `followers`, `following`, `collections` ve `voice_notes` için `allow read: if true;` verilmiş. `CollectionService` (`collection_service.dart:20,81`) koleksiyonları varsayılan `isPublic: false` oluştursa da `L239` gizli koleksiyonları herkese açar.
5. **`user_stats/{userId}` Açığı (`L261-264` — ORTA):** `allow write: if isOwner(userId) || isAdmin();` kullanıcının tüm istatistiklerini kendisinin yazmasına izin verir.
6. **Hikaye Yazar Taklidi & İstatistik Manipülasyonu (`L267-280` — KRİTİK):** `create` (`L269-272`) yalnızca `authorId != "codex_library_official"` kontrolü yapar; **`request.resource.data.authorId == request.auth.uid` kontrolü YOKTUR!** Herhangi bir kullanıcı başka bir yazarın UID'si ile veya `isFeatured: true`, `isOriginal: true`, şişirilmiş `stats` ile hikaye açabilir. `update` (`L277`) ise **giriş yapmış herkesin** `['stats', 'views', 'likes', 'popularityScore']` alanlarını keyfi değerlerle ezmesine izin verir.
7. **Ücretli Bölüm Paywall Bypass (`L366-367` — KRİTİK):** `stories/{storyId}/chapters/{chapterId}` `allow read: if true;` tanımına sahip ve tam bölüm `content` metni bu doküman içinde tutuluyor. Giriş yapmamış biri bile ödeme yapmadan ücretli/orijinal bölümlerin tüm metnini okuyabilir.
8. **Bölüm/Anket/Seslendirme/Tartışma/Teaser Sahteciliği (`L373`, `L409`, `L429-430`, `L468`, `L478`, `L485`, `L497` — YÜKSEK):**
   - `chapters/{id}` (`L373`): herkes `likes`, `views`, `comments`, `stats`, `pollVotes` değerlerini ezebilir.
   - `polls/{id}` (`L429-430`): **`hasOnly` yerine `hasAny(...)`** kullanıldığı için oy alanına dokunan saldırgan aynı anda `question`, `options`, `isClosed`, `expiresAt` alanlarını da değiştirebilir.
   - `narrations/{id}` (`L409`): `create` sırasında `isOfficial: true`, `status: 'approved'`, `votes: 999999` gönderilebilir.
   - `discussions`, `comments`, `replies`, `story_teasers`: `likes`, `reposts`, `commentCount`, `popularityScore`, `views`, `likesCount`, `viewsCount` sınırsız ezilebilir.
9. **Kimliği Doğrulanmamış Yazmalar (`L699-704`, `L776-778`, `L878-882`, `L886-894`, `L935-939`):** `webrtc_signaling/.../messages` (`from == auth.uid` yok), `system_logs` (`create: if isSignedIn()`), `live_sessions/chat` (`userId` yok), `storyverse_pins` (`authorId == auth.uid` yok), `tips` (coin düşülmeden sahte tip dokümanı açılabilir).

#### B. `isAdmin()` Kaynaklı Gizli Ekstra Okuma Maliyeti (`L28-37` — YÜKSEK)
- `isAdmin()` fonksiyonu custom claims bulamazsa `exists(/users/$(uid))` + `get(/users/$(uid))` çalıştırır (**her çağrıda +2 faturalı Firestore okuması**).
- Üstelik `isAdmin()` şu kuralların **EN BAŞINA** (OR operatöründen önce) yazılmış: `users/create` (`L66`), `notifications/create` (`L135`), `seen_popups` (`L208`), `characters`/`glossary`/`timeline`/`factions`/`character_relations`/`family_trees`/`map_pins` (`L299, 305, 311, 317, 323, 329, 335`), `chapters` (`L368, 371, 375`), `polls` (`L428, 429`), `analytics` (`L450`), `versions` (`L455`), `channels` (`L573`), `user_feedback` (`L796, 800`), `events` (`L814`), `storyverse_pins` (`L938`). Normal kullanıcıların her yazma/güncelleme işleminde önce gereksiz `users` okuma maliyeti oluşur.

#### C. Kurallarla Çakışıp Üretimde `PERMISSION_DENIED` Veren İşlemler (KRİTİK)
1. `users/{uid}` (`L75, L80`): `email`/`birthDate` yasaklandığı için `WalletService.createWallet` (`L22`) ve eski alan içeren doküman güncellemeleri reddedilir; `HomeProvider.adultStories` (`L957`) ise hâlâ `users/{uid}` üzerinde `birthDate` arar.
2. `users/{uid}` (`L86-87`): İstemci `stats.earnedCoins` yazımını yasaklar -> `WalletService.createWallet` (`L26`) ve `WalletService.subscribeToWriter` (`L104-107`) kırılır.
3. `users/{uid}` (`L116-120`): `followerCount is int` zorunlu kılar -> `AuthService` yeni kullanıcılarda `followerCount` başlatmadığı için `NotificationService.toggleFollow` reddedilir.
4. `users/{uid}/reading_days` (`reading_activity_service.dart:115`): **Kural hiç yok!** -> `ReadingActivityService._flushReadingTime` her 60 saniyede bir `PERMISSION_DENIED` yer.
5. `stories/{id}/chapters/{id}/voice_notes` (`voice_note_service.dart:115-265`): **Kural hiç yok!** -> `VoiceNoteService` %100 engellenir.
6. `stories/{id}/family_trees/{id}/members` (`story_world_service.dart:179-250`): **Kural yok** (`L327` rekürsif değil) -> aile ağacı üyeleri %100 engellenir.
7. `stories/{id}` (`L277`): `PatronageService.becomePatron` (`patronagePool`/`patronCount`) engellenir.
8. `chapters/{id}` (`L373`): `ReactionService._updateReactionStats` (`reactionStats`/`totalReactions`) engellenir.
9. `narrations/{id}` (`L412-416`): `PodcastService.voteNarration` normal kullanıcılar için engellenir.
10. `chats/{id}/messages` (`L543`): `MatchService._createMatchChat` (`senderId: 'system'`) engellenir.
11. `channels/{id}/messages` (`L639-645`): `ChannelService.broadcastAnnouncement` (`senderId: 'system_bot'`) ve gönderen olmayan adminlerin `togglePinMessage` (`isPinned`) işlemi engellenir.
12. `channels/{id}/rooms` (`L659-662, 688`): Normal üyelerin `joinRoom`/`leaveRoom` `membersCount` güncellemesi ve `createRoom`'un `role: 'owner'` yazımı engellenir.
13. `reports` (`L749`): Kural `userId` bekler, `DiscussionService.reportPost`/`User` `reporterId` gönderir -> engellenir.
14. `app_popups` (`L950`): Sadece `isAdmin()` -> `PopupAnnouncementService.recordImpression` (`L497`) ve `recordClick` (`L526`) engellenir.
15. `transactions` (`L771`): Kural `readerId`/`authorId` kontrol eder; `functions/index.js:buyCoins` (`L614`) `userId` yazar -> okur kendi coin alım geçmişini okuyamaz!

### 3.3 `firestore.indexes.json` (Satır 1–714) ve Canlı İndeks Karşılaştırması
- **Canlı CLI Fark Özeti (`firebase firestore:indexes --project codex-dd290`):**
  - **Yerel (`firestore.indexes.json`):** 41 bileşik indeks + 3 `fieldOverrides`
  - **Canlı (`(default)` DB):** 45 bileşik indeks + 3 `fieldOverrides`
  - Yerel dosyadaki 41 bileşik indeksin ve 3 `fieldOverrides` tanımının tamamı canlıda mevcuttur. Ek olarak canlıda yerel dosyada **bulunmayan 4 bileşik indeks** daha vardır:
    - `chats`: `(participants CONTAINS, lastMessageTime DESC)`
    - `events`: `(status ASC, startDate DESC)`
    - `stories`: `(isPublished ASC, createdAt DESC)`
    - `stories`: `(isPublished ASC, language ASC, createdAt DESC)`
  - **[KRİTİK DAĞITIM RİSKİ]:** Yerel `firestore.indexes.json` güncellenmeden `firebase deploy --only firestore:indexes` çalıştırılırsa canlıdaki bu **4 ek indeks silinir**. Öte yandan canlıda bu iki `stories` `createdAt DESC` indeksi zaten eklendiği için aşağıdaki #3 maddesindeki sorgular bugün canlıda çalışır; ancak geriye kalan tüm eksik/ters indeksler **hem yerelde hem canlıda hâlâ eksiktir**:

1. **Eksik (Yerel & Canlı):** `stories`: `(isPublished ASC, language ASC, stats.likes DESC)` — `home_provider.dart:343-348`.
2. **Sıralama Yönü Ters (Yerel & Canlı):** `firestore.indexes.json:421-436` `(isPublished, language, stats.views ASC)` tanımlı; `home_provider.dart:199, 582, 647` ve `preload_service.dart:263` `stats.views DESC` istiyor.
3. **[Canlıda Mevcut / Yerelde Eksik — Senkronize Edilmeli]:** `stories`: `(isPublished ASC, language ASC, createdAt DESC)` ve `(isPublished ASC, createdAt DESC)` — canlı `(default)` veritabanında Console'dan eklenmiş durumda (yerel `firestore.indexes.json` içine mutlaka alınmalıdır, aksi halde bir sonraki index deploy'u `home_provider.dart:593-604` ve `community_activity_service.dart:170-175` sorgularını yeniden kırar).
4. **Eksik (Yerel & Canlı):** `users/{uid}/collections`: `(isPublic ASC, createdAt DESC)` — `collection_service.dart:196-202`.
5. **Eksik (Yerel & Canlı):** `discussions`: `(category ASC, timestamp DESC)` — `discussion_service.dart:610-616`.
6. **Eksik (Yerel & Canlı):** `user_feedback`: `(userId ASC, userRead ASC, reply ASC)` — `feedback_service.dart:47-52`.
7. **Eksik (Yerel & Canlı):** `gift_transactions`: `(senderId ASC, createdAt DESC)` — `gift_service.dart:80-85`.
8. **Eksik (Yerel & Canlı):** `narrations`: `(status ASC, votes DESC)` — `podcast_service.dart:201-209` (`indexes.json:605` sadece `status, isOfficial` içerir).
9. **Kırık `collectionGroup` Sorgusu (Yerel & Canlı):** `podcast_service.dart:645-648` (`saveScriptTimestamps`) `collectionGroup('narrations').where(FieldPath.documentId, ...)` çağırır ama `indexes.json:605-617` `"queryScope": "COLLECTION"` kullanır ve `collectionGroup` ID filtresi tam yol ister.
10. **Eksik (Çift, Yerel & Canlı):** `purchases`: `(userId ASC, createdAt DESC)` ve `(userId ASC, storyId ASC, type ASC)` — `purchase_service.dart:72-78, 90-95`.
11. **Eksik (Yerel & Canlı):** `voice_notes`: `(paragraphIndex ASC, timestamp DESC)` — `voice_note_service.dart:168-176`.
12. **Alan Adı Uyumsuzluğu (Yerel & Canlı):** `transactions` (`L633-645`) `(authorId, timestamp)` indeksler; `functions/index.js:buyCoins` (`L613-620`) `(userId, createdAt)` yazar.

### 3.4 `storage.rules` (Satır 1–36) Güvenlik Açıkları
- `story_covers/{allPaths=**}` (`L5-8`), `story_audio/{allPaths=**}` (`L11-14`), `narrations/{allPaths=**}` (`L17-20`): Sahiplik, dosya tipi (`contentType`) ve boyut sınırı olmadan `allow write: if request.auth != null;` — giriş yapan herkes başkasının kapak/ses dosyasını silebilir veya üzerine yazabilir.
- **Genel Fallback Açığı (`L32-34`):** `match /{allPaths=**} { allow read, write: if request.auth != null; }` tüm bucket üzerinde sınırsız okuma/yazma/silme verir.
- **`match_profiles/{userId}` Çelişki & Silme Hatası (`L23-29`):** Yorum `// 5MB`, kural `2 * 1024 * 1024` (2MB); `request.resource.contentType` kontrolü `delete` sırasında `request.resource == null` olduğundan fotoğraf silmeyi kırar.

### 3.5 Cloud Functions (`functions/index.js`, `package.json`, `add_packages.js`, `call_setup.js`)
- **Canlı CLI Dağıtım & Log Denetimi (`firebase functions:list` / `functions:log`):**
  - `firebase functions:list --project codex-dd290` çıktısında yerel `functions/index.js` içindeki **20 fonksiyonun 20'sinin de (`20/20`)** canlıda dağıtılmış olduğu doğrulandı (`v2`, `us-central1`, `256` MB bellek, çalışma zamanı `nodejs24`).
  - `firebase functions:log --project codex-dd290 -n 50` komutu `Failed to retrieve log entries from Google Cloud.` hatası verdiğinden çalışma zamanı hata günlükleri Google Cloud Console / Cloud Logging ekranından kontrol edilmelidir.
- **[KRİTİK] Fiş Doğrulamasız Ücretsiz Coin & Premium (`functions/index.js:530-734`):** `buyCoins` (`L549-554`) ve `verifySubscription` (`L665-670`) sadece `platform === 'ios'` veya `'macos'` olduğunda Apple doğrulaması yapar; `android` veya sahte platform stringlerinde **hiçbir Google Play Developer API / fiş doğrulaması yapmadan** coin basar veya sınırsız Premium açar!
- **[KRİTİK] Sınırsız Reklam Ödül Coin Açığı (`rewardAdCoin` `L630-641`):** App Check, AdMob Server-Side Verification (SSV), bekleme süresi (cooldown) ve günlük tavan yok; döngüyle sınırsız coin basılabilir.
- **[YÜKSEK] `chapters` Sıralama Karmaşası & Transaction İçinde Tam Bölüm Okuma (`unlockChapter` `L775-854`, `purchaseStory` `L856-930`):** `unlockChapter` (`L787`) `chapterNumber` ile, `purchaseStory` (`L870`) `publishedDate` ile, `AdminService` `order` ile, `ChapterSummaryService` `index` ile sıralar! `chapterNumber` olmayan bölümler açılmaz (`L811-813`). İki fonksiyon da transaction içinde `chaptersQuery` çalıştırarak hikayedeki **tüm tam bölüm metinlerini** tekrar okur. Gelir paylaşımı da tutarsız (`unlockChapter`/`sendTip`: %100, `purchaseStory`/`giftChapter`: %70).
- **[ORTA] `allocateJoinIndex` Gereksiz Count (`L46`):** Mevcut kullanıcının `joinIndex` veya `counters` dokümanına bakmadan önce her seferinde `users.count().get()` çalıştırır.
- **[YÜKSEK] Bildirim Fanout Çarpanı (`sendPushNotification` `L1061-1130`):** Her bildirim dokümanında N adet fonksiyon + N adet `users/{userId}.get()` (`L1066`) çalıştırır; `L1093` `data.userId` alanını `storyId`/`chatId` olabilen `relatedId` ile ezer.
- **[ORTA] Yarım Kalan Temizlik (`cleanupUserContent` `L1137-1199`):** Sınırsız `.get()` yapar ve hikayeleri silerken (`L1181`) alt koleksiyonları (`chapters`, `comments`, `reactions`, `library` vb.) yetim bırakır.
- **Cold Start & Yardımcı Dosyalar:** `agora-access-token` (`L1320` / `package.json:17`) tüm soğuk başlangıçlara yüklenir; `call_setup.js:4` eski proje `'hikaye-uygulamasi-62d96'` kullanır ve kimliksiz POST atar; `add_packages.js` `order` alanını atlar (`functions/index.js:1409` ekler).

### 3.6 Yerel Veritabanı ve Modeller (`lib/database/*`, `lib/models/*`)
- **`lib/database/app_database.dart` (`L1-477`):**
  - `_openRemainingBoxesInBackground()` (`L77`) **500ms gecikmeyle** box açar; sadece `saveStories`/`saveTrendingIds` `null` kontrolü yapar. `saveChapter` (`L178`), `saveChapters` (`L186`), `getChapter` (`L201`), `saveUser` (`L240`), `saveUsers` (`L248`), `getUser` (`L267`), `saveDiscussions` (`L364`) ilk 500ms'de ve `SyncService` WorkManager isolate'unda (`L596`) yazma işlemlerini sessizce düşürür!
  - Önbellek bölünmesi (`L12-15`): `saveHomeCache` kaldırılmış, `AppDatabase` (`cached_stories`) ile `HiveCacheService` (`screen_cache`) iki ayrı paralel dünyaya bölünmüştür.
  - `close()` (`L455-464`) `_searchHistoryBox`, `_categoryCountsBox` ve `'offline_stories'` boxlarını kapatmaz; eski kayıt temizliği (`L419-452`) tekil `await delete` döngüsü kullanır.
- **`lib/database/models/*`:** `cached_chapter.dart` (`1h` TTL, hata yutma `L47`), `cached_story.dart` (`30m` TTL), `cached_user.dart` (`15m` TTL, eski `email` alanı), `sync_status.dart` (`30m`), `type_adapters.dart` (`typeId` 0–3).
- **`lib/models/*`:**
  - **`chat_message_adapter.dart:43-65` — VERİ KAYBI BUGU:** `chat_message.dart` 16 alan taşır (`teaserId`, `storyId`, `storyTitle`, `storyCover`, `storyAuthor`), ancak adapter (`typeId = 10`) yalnızca ilk **11 alanı (`0..10`)** yazar/okur; hikayeli/teaserlı mesajlar yerel önbellekten yüklenince bu alanlar silinir!
  - `story_teaser.dart:43`: Null kontrolü olmadan `doc.data() as Map<String, dynamic>`.

### 3.7 State Providers Denetimi (9/9 Provider Dosyası)
1. **`lib/providers/audio_player_provider.dart` (`L1-368`):** `[KRİTİK]` `_startProgressTimer` (`L306-357`) her **5 saniyede** bir Firestore'a yazar (`users/{uid}/library/{storyId}`, **aktif dinleyicide saatte 720 write!**). `ref.onDispose` (`L123-128`) `_progressSaveTimer`'ı ve `_player.playbackEventStream.listen` (`L167`) aboneliğini iptal etmez (bellek sızıntısı).
2. **`lib/providers/home_provider.dart` (`L1-1109`):** `[KRİTİK]` `PreloadService` `AppDatabase`'e yazarken `HomeProvider` yalnızca `HiveCacheService` okur -> ikisi birden aynı hikayeleri yeniden çeker! `HiveCacheService` bayatlayınca (>60dk) 12+ provider `FirestoreHelper.getSmartData` üzerinden her cache hit sonrası arka planda ekstra `Source.server` yenilemesi tetikler (`try/catch` yok, birleştirme yok, UI güncellenmiyor). `editorsChoice` (`L148`) `whereIn` parçalama yapmaz (>30'da patlar); `writersOfTheDay` (`L263-318`) önbelleksiz 3×50 user sorgusu atar; `smartRecommendations` (`L499-663`) 5 sorgu atar ve `freshResult` (`L593-604`) eksik indeks yüzünden hep hataya düşüp ikinci bir trending sorgusuna düşer (`b.value as int` `double`'da patlar `L539`); `adultStories` (`L957`) `users/{uid}` içinde taşınmış `birthDate` arayıp sessizce `null` döner.
3. **`lib/providers/locale_provider.dart` (`L1-139`):** Sadece `SharedPreferences`; `L113, 124, 133` hataları yutar.
4. **`lib/providers/premium_provider.dart` (`L1-132`):** `[YÜKSEK]` `users/{uid}.snapshots().listen` (`L73-104`) saklanıp iptal edilmez; `checkPremiumStatus()` (`L116`) her çağrıda yeni bir kalıcı dinleyici daha sızdırır ve `userStream`/`streamXpInfo` ile mükerrerleşir.
5. **`lib/providers/reading_provider.dart` (`L1-78`):** `tts` provider (`L55-62`) `ref.onDispose(() => tts.stop())` tanımlamaz.
6. **`lib/providers/store_provider.dart` (`L1-121`):** `buyProduct` (`L97-101`) `isPurchasing: true` yüklenme durumunu açmaz (`purchaseSubscription` `L112` açar).
7. **`lib/providers/story_provider.dart` (`L1-227`):** `_initStatus`/`toggleLibrary` (`L49-98`) `currentUserId.isEmpty` kontrolü yapmadan `users//library` yoluna gider; `downloadStory` (`L117-151`) önbelleksiz user okur ve `publishedDate` ile sıralar (`functions` `chapterNumber` ile çelişir); `incrementViewCount` (`L174-179`) her açılışta doğrudan write yapar.
8. **`lib/providers/theme_mode_provider.dart` (`L1-31`):** Karanlık tema sabitlenmiş; `L3` kullanılmayan `shared_preferences` importu.
9. **`lib/providers/user_provider.dart` (`L1-25`):** `userStream` (`L7-9`) mükerrer `users/{uid}.snapshots()`; `chatUnreadCount` (`L12-24`) sınırsız `.snapshots()` açıp her olayda `get(/chats/$(chatId))` güvenlik kuralı okuma maliyeti üretir.

### 3.8 Tüm `lib/services/` Servisleri Denetimi (57 / 57 Dosya — Eksiksiz Liste)

1. **`lib/services/ad_helper.dart` (`L1-79`):** AdMob birim ID'leri ve `runWhenSdkReady` (`L62-78`). Test/prod/native/rewarded eksikleri Bölüm 2'de detaylandırılmıştır.
2. **`lib/services/admin_service.dart` (`L1-1045`):** `[KRİTİK]` `comprehensiveSystemRepair` (`L18-135`) sınırsız `users`, `stories`, `discussions`, `reading_lists` okumalarına ek olarak her kullanıcı için 3×N alt sorgu (`followers`, `following`, `stories`) + sonra tekrar `repairAllMissingUserProfiles` (`L471`) ve `createJoinIndexes` (`L246`) çağırıp `users`'ı 3 kez, `stories`'i 2 kez komple tarar! `sendSystemNotification`/`ByLanguage`/`MultiLanguage` (`L574-724`) sınırsız `users.get()` + 400 kullanıcı × 2 işlem = **800 op'luk `WriteBatch` (Firestore 500 sınırında >250 kullanıcıda ÇÖKER)** + N adet `sendPushNotification` tetikler! `approveWithdrawal` (`L772-786`) `amountTL / 0.5` oranıyla (`WalletService` 1.0 ile çelişkili) bakiye kontrolü olmadan eksi bakiyeye izin verir. `cleanupInvalidFeaturedStories` (`L737-741`) ve `updateCodexLibraryStory` (`L1000-1018`) tekil döngü/bölüm ID silip yeniden yaratma ile tüm `unlockedChapters`/yer imi referanslarını kırar.
3. **`lib/services/app_config_service.dart` (`L1-70`):** `main.dart:391` listener ile güncellenir; `L33` deprecated `color.value`.
4. **`lib/services/audio_processing_service.dart` (`L1-808`):** `ffmpeg_kit_flutter_new` yerel ses işleme. `concatenateAudioFiles` (`L345`) sabit `concat_list.txt` adı kullanır (yarış riski); `getAudioDuration` (`L438`) FFprobe yerine tam decode çalıştırır; `dispose()` (`L27-30`) global tüm FFmpeg session'larını iptal eder.
5. **`lib/services/auth_service.dart` (`L1-504`):** `followerCount: 0` ve `codexCoins: 0` başlatmaz (`toggleFollow` kuralına takılır); `createUserProfile` `catch` (`L474-478`) `private/account` (`email`, `birthDate`) yazımını atlar; `_ensureFullUserProfile` (`L379`) hataları yutar.
6. **`lib/services/challenge_service.dart` (`L1-226`):** `getActiveChallenges` (`L77-108`) `.limit()` eksik; `incrementProgress` (`L41-74`) istemci tarafı puan/coin riskine açık.
7. **`lib/services/channel_service.dart` (`L1-990`):** `[KRİTİK]` 8 sınırsız `.snapshots()` (`streamValues`, `streamChannels` tüm kanallar, `streamJoinedChannels`, `streamUserChannelIds`, `streamRooms`, `streamCategories`, `streamMessages` tüm sohbet geçmişi, `streamRoomMembers`). Kurallara takılanlar: `createRoom` (`role: 'owner'`), `joinRoom`/`leaveRoom` (`membersCount`), `togglePinMessage`, `broadcastAnnouncement` (`'system_bot'`). `sendMessage` (`L475-503`) her mesajda 2 sıralı `.get()` atar; `kickMember`/`banMember`/`addMember` batch yerine parça parça yazar; `deleteChannel`/`Room`/`Category` alt koleksiyonları yetim bırakır; tepkilerde `FieldValue.arrayUnion`/`Remove` yerine ağır transaction kullanır.
8. **`lib/services/chapter_summary_service.dart` (`L1-230`):** `getRecapBeforeChapter` (`L175-229`) `orderBy('index')` (alan uyumsuzluğu!), `AppDatabase`/offline cache'e bakmadan Firestore'dan `currentChapterIndex` kadar tam bölüm çeker (sadece son 2'yi kullanmak için); `_memoryCache` (`L26`) sınırsız büyür.
9. **`lib/services/chapter_version_service.dart` (`L1-190`):** `snapshot()` (`L87-142`) her kayıtta okuyup 2 versiyon yazar + `_prune()` (`L165-177`) ile her seferinde `limit(50)` okuyup eski sürümleri siler.
10. **`lib/services/chat_service.dart` (`L1-275`):** `streamChats` (`L32-43`) ve `getUnreadCount` (`L233-242`) sınırsız `.snapshots()`; `markMessagesAsRead` (`L139-162`) limitsiz `.get()` + tek batch (>499'da patlar); `setTypingStatus` (`L168`) her yazım öncesinde `.get()` okur; `sendMessage` (`L80-131`) 3 ayrı write + `sendInAppNotification` yapar ve `L97`'de geçici timestamp ID ile `MessageCacheService`'e çift kayıt bırakır.
11. **`lib/services/collection_service.dart` (`L1-345`):** Sınırsız `streamCollections` (`L56-65`) ve `streamUserPublicCollections` (`L195-206`, eksik indeks), `asyncExpand` ile çift stream `streamFeaturedWithFallback` (`L250-270`), sınırsız `getCollectionsContainingStory` (`L146-154`), ve `isPublic: false` varsayılanına rağmen `firestore.rules:239` tarafından herkese açılmış koleksiyonlar.
12. **`lib/services/community_activity_service.dart` (`L1-221`):** Eksik indeksli `createdAt DESC` sorgusu (`L170-175`), `Stream.periodic(3 dk)` (`L210-214`, 3 dk başlangıç boşluğu + `forceRefresh: true`), taşınmış `email` alanını okumaya çalışma (`L48`).
13. **`lib/services/community_poll_service.dart` (`L1-287`):** Bölüm anketi dinleyicisi (`L123-144`); istemci side transaction (`L147-221`) `userVotes` map'ini noktalı güncellemek yerine komple yeniden yazar (`1MB` doc limiti & contention riski).
14. **`lib/services/currency_service.dart` (`L1-29`):** `api.exchangerate-api.com` HTTP çağrısında timeout yok, hata bayrağı yok (12s RAM cache).
15. **`lib/services/discussion_service.dart` (`L1-1013`):** `[KRİTİK]` Sınırsız `getComments`/`getReplies` `.snapshots()` (`L861, L909`); limitsiz `getFollowingPosts` (`L649`) & `getBlockedUsers` (`L983`); eksik `(category, timestamp DESC)` indeksi (`L610`); 9 farklı metotta `AppDatabase.getUser` yerine doğrudan `users/{uid}.get()`; `createPost` (`L170-175`) hashtag fonksiyonunu döngüde sıralı çağırır; `reportPost`/`User` yanlış `'reporterId'` yüzünden kurallara takılır; `.limit(40)` sonrası engelli kullanıcı filtresi sayfalama boyutunu bozar.
16. **`lib/services/edge_tts_service.dart` (`L1-505`):** `[YÜKSEK]` Kurucu metod (`L54-72`) saklanmayan 2 `AudioPlayer` dinleyicisi ekler (`onPositionChanged` her tikte `await getDuration()` çağırır!); `_synthesizeText` (`L181, 290`) `client.close()`'u `finally` dışında çağırır (hata halinde soket sızar); `dispose()` WebSocket'i kapatmaz; sabit `edge_tts_output.mp3` dosya adı yarışır; `debugPrint` stringlerinde literal `\\$` basılır (`L249...`); 200ms `while (isSpeaking)` polling döngüsü kullanır (`L435`).
17. **`lib/services/export_service.dart` (`L1-153`):** `[KRİTİK]` `exportAsPdf` (`L25-30`) limitsiz tüm bölümleri çeker ve **`isLocked`/`unlockedChapters` kontrolü yapmadan** ücretli bölümleri PDF olarak dışa aktarır! Hataları yutar (`L114, 128`).
18. **`lib/services/feedback_service.dart` (`L1-131`):** Global/sınırsız `.snapshots()` (`streamAllFeedback` `L73`, `getUnreadCount` `L123`, `streamUserFeedback` `L31`); eksik `(userId, userRead, reply)` indeksi (`L47`); `markUserRepliesAsRead` (`L61-70`) batch yerine tekil `await update` döngüsü kurar.
19. **`lib/services/firestore_helper.dart` (`L1-83`):** `[KRİTİK KOTA ÇARPANI]` `getSmartData`/`getSmartDoc` önbellekten dönse bile her çağrıda TTL kontrolsüz ve birleştirmesiz `_refreshInBackground` (`Source.server`) fırlatır + `catch (_)` (`L18, 21, 33...`) hataları yutar.
20. **`lib/services/gift_service.dart` (`L1-99`):** `streamGiftHistory` (`L76-86`) eksik `(senderId, createdAt DESC)` indeksi; `GiftResult.error(msg)` (`L95-98`) hata mesajını çöpe atıp genel hata döner.
21. **`lib/services/hive_cache_service.dart` (`L1-323`):** `startAutoCleanup` (`L287-322`) açılıştan 10sn sonra tüm box'ı main thread'de `jsonDecode` ile tarar; `get` vs `getList` süre dolumu tutarsız; `AppDatabase` ile kopuk.
22. **`lib/services/home_widget_service.dart` (`L1-124`):** Açılışta ve `ReadingActivityService` tarafından her 60sn'de önbelleksiz `users/{uid}.get()` + `library.limit(1).get()` atar.
23. **`lib/services/leaderboard_service.dart` (`L1-86`):** Çevrimiçi her açılışta `users.limit(25).get()` çeker (`CachedUser.isStale()` kullanmaz, döngüde tekil `saveUser` `L32`).
24. **`lib/services/local_ai_service.dart` (`L1-285`):** Method/EventChannel köprüsü (`L8-9`); tekil broadcast akışı ve iptal edilebilir polling timer.
25. **`lib/services/match_service.dart` (`L1-403`):** `[KRİTİK]` `getPotentialMatches` (`L236-251`) 50 kullanıcı yanında **50 paralel `boards` alt sorgusu** (N+1) ve sınırsız `swipes.get()` (`L100`) atar; `resetSwipes` (`L45`) tek batch'te >500'de patlar; `swipeUser` istemci coin düşer (`L296`); `_createMatchChat` `'senderId': 'system'` yazar (`firestore.rules:543`'e çarpıp patlar!).
26. **`lib/services/message_cache_service.dart` (`L1-74`):** Her ziyaret edilen sohbet için `chat_messages_$chatId` Hive kutusu açıp hiç kapatmaz; `ChatMessageAdapter` 5 alanı kaybettiği için veri düşürür.
27. **`lib/services/music_service.dart` (`L1-106`):** `player.playerStateStream` (`L77-82`) aboneliği saklanıp `dispose()`'da kapatılmaz.
28. **`lib/services/notification_service.dart` (`L1-593`):** `[KRİTİK]` `notifyFollowersOfNewStory` (`L439`) ve `notifySubscribersOfNewChapter` (`L490`) 500 takipçiye × 2 işlem = **1.000 op tek `WriteBatch`** yazmaya çalışıp **>250 takipçili yazarlarda ÇÖKER** + 500 Cloud Function tetikler! `markAllAsRead` (`L312`) / `deleteAllNotifications` (`L333`) >499'da çöker. `handleMentions` (`L547`) N+1 sorgu atar. `FirebaseMessaging.onMessage.listen` (`L103`) çift kayıt korumasına sahip değil. `toggleFollow` (`L362`) kurala takılır (`followerCount`).
29. **`lib/services/offline_service.dart` (`L1-114`):** `getAllDownloadedStories` (`L74`) null `downloadedAt` durumunda `NoSuchMethodError` fırlatabilir; kilitli bölüm indirilmişse açıldıktan sonra bile önbellekte `"LOCKED_CONTENT"` kalır (`L35`).
30. **`lib/services/patronage_service.dart` (`L1-151`):** `streamStoryPatrons` sınırsız `.snapshots()` ve boşken **sahte Unsplash demo destekçiler** (`L71-88`) döndürür; `becomePatron` (`L139`) istemci coin düşüp `stories/{id}` yazmaya çalışırken `firestore.rules:277` ile reddedilir (`profileImg`/`avatarUrl` arar `L130`).
31. **`lib/services/podcast_service.dart` (`L1-880`):** Sınırsız `streamNarrations`/`Pending`/`Bookmarks`; eksik `(status, votes DESC)` indeksi; kırık `collectionGroup('narrations')` (`L645-648`); kurala takılan `voteNarration` (`L261`); Web'de `file.delete()` çökmesi (`L145`) ve `downloadNarration` (`L485`) `HttpClient` sızıntısı.
32. **`lib/services/popup_announcement_service.dart` (`L1-646`):** Sınırsız `app_popups.snapshots()` (`L374`); kurala takılan `recordImpression`/`recordClick` (`L497, L526`); `autoTranslateAllLanguages` (`L288-371`) resmi olmayan `translate.googleapis.com` ucuna ~180 seri HTTP isteği atar (rate limit riski).
33. **`lib/services/preload_service.dart` (`L1-665`):** Faz 1+2 ile her soğuk açılışta TTL kontrolsüz onlarca okuma yapıp `AppDatabase`'e yazar (`HomeProvider` bunları okumaz!); kategori/yazar/bölüm yüklemeleri döngüde sıralı ilerler (`L179, L490`).
34. **`lib/services/purchase_service.dart` (`L1-105`):** `streamPurchaseHistory` (`L86-96`) ve `isStoryPurchased` (`L67-83`) eksik `purchases` indeksleri nedeniyle patlar.
35. **`lib/services/reaction_service.dart` (`L1-177`):** `[KRİTİK]` `streamChapterReactions` (`L115-140`) bölüm özet haritası yerine **tüm tekil reaction dokümanlarını** `.snapshots()` ile dinler! `_updateReactionStats` (`L161-176`) `firestore.rules:373` engeline takılır; `addReaction` (`L37`) kullanıcı emojiyi değiştirdiğinde eskisini azaltmadan yeni emojiyi +1 sayarak sayacı şişirir (`as int` güvensiz cast `L157`).
36. **`lib/services/reader_analytics_service.dart` (`L1-171`):** `streamChapterHeatmap` (`L133-170`); `dwellByParagraph.isEmpty` (`L113`) iken erken dönüşte `_accumulatedDwellTimes` temizlenmeyip sonraki bölüme sızar.
37. **`lib/services/reading_activity_service.dart` (`L1-134`):** `[KRİTİK]` Her 60sn'de `reading_days` transaction çalıştırır (kural yok -> **sürekli `PERMISSION_DENIED`**), hatadan önce `_sessionSeconds = 0` (`L73`) sıfırladığı için süreyi kaybeder, her 60sn'de `HomeWidgetService.updateWidgetData()` (`L124`, +2 read) çağırır ve 16 saniyeyi `.ceil()` ile 1 tam dakikaya yuvarlar (`L72`).
38. **`lib/services/reading_list_service.dart` (`L1-50`):** `getUserLists` (`L40-49`) limitsiz `.snapshots()`.
39. **`lib/services/recommendation_engine.dart` (`L1-270`):** Saf Dart puanlama motoru; `stats['chapters']` yerine genelde `0` olan `chapterCount` (`L99`) okur.
40. **`lib/services/settings_service.dart` (`L1-156`):** `deleteAccount` (`L124`) `'profilePic'` yerine `'photoUrl'` siler; istemciden `requestVerification`/`Subscription` (`L149-155`) bırakır; `_reauthenticate` `idToken == null` kontrolsüz.
41. **`lib/services/smart_notification_translations.dart` (`L1-882`):** 60 dil statik metin haritası; küçük harf `en` yedeği mevcut.
42. **`lib/services/smart_retention_notification_service.dart` (`L1-357`):** `_resolveUserLanguage` (`L224`) ve `_selectSmartNotification` (`L263`) art arda 2 kez `users/{uid}.get()` okur; akşam saat koşulu (`L149`) hatalı parantezli (`now.hour >= 19 && now.minute >= 30 || now.hour >= 20`); hataları yutar (`L232, 240, 268`).
43. **`lib/services/storage_service.dart` (`L1-27`):** `uploadMatchPhoto`: `storage.rules:23` ile uyumlu (2MB, `image/*`).
44. **`lib/services/story_service.dart` (`L1-317`):** `getTrendingStories` (`L61-107`) ve `getStoriesByCategory` (`L110-141`) çevrimiçiyken TTL'ye bakmadan Firestore'a gider ve döngüde tekil `saveStory` yapar; `getAuthorStories` (`L234`) limitsiz `.snapshots()`; `deleteStory` (`L249-316`) tek batch'te >497 bölümde patlar ve iç alt koleksiyonları yetim bırakır.
45. **`lib/services/story_world_service.dart` (`L1-298`):** 8 limitsiz `.snapshots()` akışı (`L7, 24, 41, 70, 109, 148, 200, 256`); `saveTimelineEvent`/`saveFamilyMember` (`L47, 214`) `.count()` yerine tüm koleksiyonu indirip `.size` alır; aile üyesi CRUD işlemleri kuralsızlıktan dolayı %100 patlar.
46. **`lib/services/streak_service.dart` (`L1-212`):** `getWritingDays` (`L79-105`) limitsiz `.get()`; `getStreakInfo` (`L152`) önbelleksiz `users/{uid}.get()`; `recordWritingDay`/`rescueStreak` istemci tarafı coin/streak manipülasyonuna açık.
47. **`lib/services/sync_service.dart` (`L1-615`):** WorkManager 30dk'da bir çalışır (`L47`) + abonelik sızıntılı `startNetworkListener` (`L535-548`) ağ değiştikçe senkronizasyon başlatır; `_syncNewChapters` (`L484`) 15 hikaye için ayrı sorgu atar; WorkManager isolate'unda (`L596`) `AppDatabase` 500ms yarışından dolayı sessizce veri kaybeder.
48. **`lib/services/tts_service.dart` (`L1-143`):** `resume()` (`L116-120`) duraklanan yer yerine metnin başından yeniden okur.
49. **`lib/services/user_repair_service.dart` (`L1-521`):** `repairAllUserProfiles` (`L177-316`) limitsiz tüm `users` + `stories` çeker ve değişmeyen tüm kullanıcı dokümanlarına bile yeniden write yapar; `repairCurrentUserProfile` (`L23-169`) `email` (`L91`) ve `private/account` (`L154`) yazar.
50. **`lib/services/user_service.dart` (`L1-75`):** `searchUsers` temiz (`limit(20)`); `getUserById` (`L38`) `AppDatabase` önbelleğini atlar; `getUsersByIds` (`L54`) >30 ID'de parçalamak yerine `.take(30)` ile sessizce kırpar.
51. **`lib/services/version_service.dart` (`L1-276`):** `AppConfig` kullanır; 7 adet deprecated `.withOpacity` (`L98, 140, 143, 163, 217, 236, 239`).
52. **`lib/services/video_processing_service.dart` (`L1-131`):** Yerel FFmpeg H264/süre dönüşümü.
53. **`lib/services/voice_chat_service.dart` (`L1-220`):** `joinRoom` (`L53-99`) 2 sınırsız `webrtc_signaling` `.snapshots()` dinleyicisi başlatıp **hiçbirini saklamaz ve `dispose()` (`L199-219`) içinde iptal etmez!** WebRTC track'leri tek tek durdurulmaz.
54. **`lib/services/voice_note_service.dart` (`L1-334`):** Tamamı `PERMISSION_DENIED` veren yol (`stories/.../voice_notes`), eksik indeks `(paragraphIndex, timestamp DESC)`, limitsiz `.snapshots()` (`L145-180`), her oynatmada `playerStateStream` sızıntısı (`L196-201`), Web'de `file.delete()` çökmesi (`L135`).
55. **`lib/services/wallet_service.dart` (`L1-133`):** `createWallet` (`L22, 26`) ve `subscribeToWriter` (`L104-107`) `firestore.rules:75, 80, 86-87` tarafından engellenir; abonelik satın alma mutlaka Cloud Function'a taşınmalıdır.
56. **`lib/services/wrapped_service.dart` (`L1-244`):** `_calculatePercentile` (`L105-128`) tüm kullanıcı koleksiyonu üzerinde 2 adet `.count().get()` çalıştırır; `library.get()` (`L29`) limitsizdir; `genreCounts`/`authorCounts`/`topAuthor` (`L38, 80`) hiç doldurulmayan ölü kodlardır.
57. **`lib/services/xp_service.dart` (`L1-222`):** İstemci taraflı XP yazımı + her küçük aksiyonda `xp_history` audit dokümanı + önbelleksiz `getCurrentXpInfo` (`L151`) + mükerrer `streamXpInfo` (`L176-189`).

### 3.9 Firebase Okuma ve Yazma Maliyetini %70+ Düşürme Planı (Somut Mimari Plan)

| Aşama | Somut Değişiklik | Tahmini Etki |
| :--- | :--- | :--- |
| **1. Çift Önbelleği Tekleştir & Arka Plan Refresh'i Kıs** | `PreloadService` ve `HomeProvider` aynı `HiveCacheService` / `AppDatabase` katmanını kullansın; `AppDatabase` 500ms gecikme yarışını kaldır. `FirestoreHelper.getSmartData`/`getSmartDoc` içine TTL (hikaye 30-60dk, profil 15dk, kategori 24s) ve in-flight request deduplication koyarak her cache hit sonrası kör `Source.server` sorgularını durdur. | **-%45 ila -%55 Okuma** |
| **2. Kalıcı Kullanıcı ve Config Dinleyicilerini Birleştir** | `PremiumProvider`, `UserProvider.userStream`, `XpService.streamXpInfo`, `MainScreen` (3 ayrı `StreamBuilder`) ve 20'ye yakın dağınık `users/{uid}.get()` çağrısını `AppDatabase` destekli **tek bir `currentUserProvider`** içinde topla. `app_config/*` + `categories` + `genres` + `coin_packages` için 6 sürekli `.snapshots()` yerine tek bir `app_config/bootstrap` dokümanını **6-12 saatlik Hive TTL** ile oku. | **-%15 ila -%20 Okuma** |
| **3. Sınırsız & Satır İçi Dinleyicileri Yok Et** | `new_message_search_screen.dart:112` (tüm `users` `.snapshots()`!) ve `web_chat_screen.dart:1355` -> debounce'lu `UserService.searchUsers` (`limit(20).get()`). `ReactionService.streamChapterReactions` -> bölüm başına tek `chapters/{id}` dokümanı `reactionStats` (**1.000+ okuma/bölüm -> 1 okuma**). `ChapterListView:310` (bölüm başına listener -> tek liste haritası). `SearchScreen`+`ExploreCategoriesGrid` (58 `.count()` -> 1 cached doc). `StoryWorldService` (8 stream -> 30dk TTL `.get()`). `ChannelService`/`ChatService`/`DiscussionService`/`FeedbackService` -> `.limit(20-30)` + `startAfterDocument`. | **-%10 ila -%15 Okuma** |
| **4. Ana Sayfayı Sunucu Tarafında Ön-Derle (Pre-Aggregated Feed)** | `home_provider.dart` içindeki 12+ ayrı sorguyu (~250-350 hikaye/açılış; `smartRecommendations` 5 sorgu) zamanlanmış Cloud Function (`app_config/home_feed_{lang}`) ile **açılış başına 1 doküman okumasına** indir. | **Ana sayfa okumalarında -%95** |
| **5. `isAdmin()` Kural Okumalarını Sıfırla** | Adminler için Firebase Auth Custom Claims (`admin: true`) zorunlu yapıp `firestore.rules:32-35` içindeki `exists()`/`get()` fallback'ini kaldır; tüm OR kurallarında `isOwner()` kontrolünü `isAdmin()` öncesine taşı. | **Yazma/kural başı -1 ila -2 Okuma** |
| **6. Yazma Çarpanlarını %85+ Azalt & Sunucu/Veritabanı Hizalaması** | `GlobalAudioPlayer` 5sn -> 45-60sn + duraklatma/kapanış (Hive ara kayıt, **-%90 yazma**). `ReadingActivityService` 60sn transaction -> 5dk/oturum bitişi (`reading_days` kuralıyla birlikte). `SyncService` 30dk -> 6-12saat ve ağ dalgalanma tetiklemesini kaldır. Toplu admin işlerini ve bildirimleri FCM Topic / `sendEachForMulticast` sunucu fonksiyonlarına taşı; `(default)` (`nam5`) veritabanı zaten `us-central1` Functions ile aynı kıtada olduğundan `firebase.json` konumunu `nam5` ile düzelt ve kullanılmıyorsa `eur3` (`ENTERPRISE`) `default` DB'yi inceleyip PITR/yedekleme aç. | **-%85 Yazma & Boş DB / Egress Önlemi** |

---

## 4. GENEL KOD DENETİMİ, HATALAR, BELLEK SIZINTILARI, DEPRECATED API VE ÖLÜ KODLAR

### 4.1 `flutter analyze --no-pub` Bulguları (1.237 Toplam Kayıt)
Çalıştırılan statik analiz çıktısında **0 error, 129 warning, 1.108 info** tespit edilmiştir:
- **Kritik Derleme/Tür Uyarıları (129 Warning içinde):**
  - `lib/widgets/discussion/feed_tab.dart:17` -> `subtype_of_sealed_class` (`_CachedSnapshot implements DocumentSnapshot`).
  - `lib/services/xp_service.dart:140` -> `invalid_return_type_for_catch_error`.
  - `lib/screens/reading_screen.dart:1825` -> `unnecessary_null_comparison`.
  - `lib/screens/story_detail_screen.dart:1110` -> `unreachable_switch_default`.
  - `lib/services/preload_service.dart:5` -> `unused_shown_name`.
  - Geri kalan uyarılar: `60 unused_local_variable` (büyük bölümü gereksiz/gölgelenmiş `final l10n`), `21 dead_null_aware_expression`, `11 unnecessary_cast`, `9 unused_element`, `9 unused_field`, `6 unused_import`, `4 invalid_null_aware_operator`, `3 unnecessary_non_null_assertion`, `1 duplicate_import`.
- **1.108 Info İstatistikleri:**
  - `875 deprecated_member_use` (ağırlıkla `.withOpacity()`, `Color.value`, `Radio.groupValue`, `activeColor`, `Share.share`).
  - `73 use_build_context_synchronously` (en yoğun: `story_detail_screen.dart` 9, `discussion_actions.dart` 6, `login_dialog.dart` 6, `narration_player_screen.dart` 4, `podcast_studio_screen.dart` 4, `channel_drawer.dart` 4, `web_library_screen.dart` 4, `channel_chat_screen.dart` 4, `channel_info_screen.dart` 4).
  - `68 curly_braces_in_flow_control_structures`, `1 file_names` (`Banner_Ad_Widget.dart`).

### 4.2 Önceliklendirilmiş Mantık, Veri Kaybı, Çökme ve Güvenlik Hataları

#### KRİTİK (P0) Hatalar
1. **Bölüm İçeriği Ezilmesi (`lib/screens/reading_screen.dart:578-590`):** `_initAppFlowyController` Firestore'dan `chapterDoc` çekiyor ancak okuduğu veriyi atıp koşulsuz `content = l10n.errorLoadingContent;` atıyor.
2. **`LateInitializationError` Çökmesi (`lib/screens/reading_screen.dart:121, 184, 233, 239, 569-628`):** `late EditorState _editorState` async dolmadan çıkılırsa (veya misafir görünümünde) `dispose()` patlıyor.
3. **`UnimplementedError` Çökmesi (`lib/screens/premium_screen.dart:274, 319, 387 -> 626-627`):** Yerel `l10n` gölgelenmediği için `get l10n => throw UnimplementedError();` stub'ı çalışıp ekranı anında çökertiyor.
4. **Yazarın Yeni Bölümünün Kaybolması (`lib/widgets/writer/author_story_card.dart:255-265` + `write_screen.dart:704`):** `WriteScreen` üzerinden `+ Bölüm` butonuna basılınca dönen bölüm verisi işlenmeden çöpe atılıyor.
5. **Ücretsiz Bahşiş Ekonomi Açığı (`lib/screens/interactive_story_reader_screen.dart:235`):** `_showTipDialog` coin düşmeden doğrudan `tips` koleksiyonuna yazıyor.
6. **Para Çekme Şema Kopukluğu (`lib/screens/wallet_screen.dart:342` vs `admin_withdrawals_tab.dart:57` & `admin_screen.dart:423`):** Wallet `'paymentInfo'` yazıyor, Admin `'iban'` okuyup `IBAN: null` basıyor; ayrıca Admin `+` Coin Paketi FAB'ı yanlış sekmede (`index == 4`) açılıyor.
7. **Seslendirme Süresinin Bozulması (`lib/screens/podcast_studio_screen.dart:100-102, 377`):** Önizleme oynatma pozisyonu `_recordingSeconds` değişkeninin üstüne yazıldığı için 3 dakikalık kayıt 5 saniyede kaydedilirse `duration: 5` olarak Firestore'a gidiyor.
8. **Satır İçi Yorum Şema Çelişkisi (`reading_screen.dart:974-975` vs `paragraph_with_comments.dart:350-358`):** Biri `'comment'`/`'selection'`, diğeri `'text'`/`'quote'` yazıyor -> paragraftan yazılan yorum alt çekmecede boş görünüyor.
9. **Hikaye Format Bozulması (`lib/widgets/dashboard/edit_story_modal.dart:99, 230-231` & `story_dashboard_screen.dart:1649-1655`):** `'storyFormat'`/`'isAudioStory'` yerine `'readingFormat'`/`'format'` okunup yazılıyor.
10. **Sonsuz Özyineleme Çökmeleri (`interactive_story_dashboard_screen.dart:688-876` & `character_relation_map.dart` `_OrthogonalLayout`):** İki ağaç çizim algoritmasında da döngü (`visited` seti) kontrolü yok -> döngüsel düğümde `StackOverflowError`.

#### YÜKSEK (P1) Hatalar
- **Case-Sensitive Derleme Kırılması (`lib/widgets/Banner_Ad_Widget.dart`):** 5 dosya küçük harfle import ediyor (`reading_screen.dart:21`, `story_detail_screen.dart:29`, `home_view.dart:11`, `feed_tab.dart:9`, `comment_list_section.dart:9`).
- **Dark Mode Seçiminin Çalışmaması (`lib/main.dart:535-538, 617-621`):** `themeModeProvider` izlenmesine rağmen `MaterialApp` içinde `theme: AppTheme.darkTheme()`, `themeMode: ThemeMode.dark` sabitlenmiş (`AppTheme.lightTheme()` hiç bağlanmıyor).
- **`Expanded(flex: 0)` Çökme Riskleri:** `factions_tab.dart:511, 1206` (`val == 0` iken) ve `analytics_card.dart:858-870` (`0 < pct < 1` iken).
- **Tür Zorlama (`TypeError`) & Sınır (`RangeError`) Çökmeleri:** `factions_tab.dart:176, 915` (`as double` `int`'te patlar), `web_story_detail_screen.dart:555, 947` (`as int`), `channel_member_drawer.dart:38` (`as Timestamp`), `story_dashboard_screen.dart:2281` (`doc.get('stats')`), `create_story_screen.dart:614` (`substring(0, 15)`), `voice_mapping_screen.dart:153` & `beta_reader_screen.dart:147` (`name[0]` boş isimde), `discover_feed_item.dart:290` (`_hexToColor` try/catch yok), `discover_feed_item.dart:819` (`widget.teaser.storyTitle!`), `story_editor_screen.dart:536` (`widget.storyId!`), `manage_subscription_dialog.dart:77` (fiyat liste dışında ise).
- **Web Profil/Arama Hataları:** `web_profile_screen.dart:945` `'profilePic'` yazarken `web_story_detail_screen.dart:859, 1032` okumuyor; `web_explore_screen.dart:108-162` arama sorgusunda hikayeleri filtrelemiyor; `web_codys_screen.dart:726`, `web_public_profile_screen.dart:484`, `web_settings_screen.dart:1238`, `web_navbar.dart:221`, `web_sidebar_widgets.dart:32` masaüstü web içinde mobil ekran push ediyor!
- **Harita & Taslak Hataları:** `world_map_tab.dart:581` zoom altında yanlış dış `RenderBox` koordinatı kullanıyor, `L808` düzenleme yerine `doc: null` gönderip **kopya pin** oluşturuyor; `story_dashboard_screen.dart:2199` + `story_editor_screen.dart:1661` taslak açılışında yanlış `isEditing = true` gönderiyor; `story_pricing_settings_screen.dart:542-553` `Future.delayed(600ms)` ile kör `Navigator.pop` yapıyor.
- **`NetworkImage` Çökme Riskleri:** `main_drawer.dart:305`, `follow_list_screen.dart:205`, `blocked_users_screen.dart:140`, `edit_profile_screen.dart:665`, `chat_detail_screen.dart:482`, `create_channel_screen.dart:189`, `story_detail_screen.dart:1127`, `reading_screen.dart:2356`, `factions_tab.dart:329`, `leaderboard_tile.dart:75`, `author_avatar.dart:165` ve Web ekranlarında boş/hatalı URL'de `errorBuilder` bulunmuyor; onlarca dosya `https://picsum.photos/...` yer tutucusunu canlı DB/UI varsayılanı olarak kullanıyor.

### 4.3 Bellek ve Kaynak Sızıntıları (`dispose()` Eksikleri)

| Dosya | Satır | Sızan Kaynak |
| :--- | :--- | :--- |
| `lib/screens/create_story_screen.dart` | `23-26, 56` | 4 `TextEditingController` + listener (`dispose()` hiç yok) |
| `lib/screens/interactive_node_editor_screen.dart` | `25-26` | 2 `TextEditingController` (`dispose()` hiç yok) |
| `lib/screens/chat/channels/create_channel_screen.dart` | `22-31` | 3 `TextEditingController` (`dispose()` hiç yok) |
| `lib/screens/search_screen.dart` & `web_explore_screen.dart` | `52` / `38, 218` | `_searchTimer` (iptal edilmiyor) |
| `lib/screens/reading_screen.dart` | `146` | `_scrollProgressNotifier` (`ValueNotifier` dispose edilmiyor) |
| `lib/screens/story_editor_screen.dart` | `405, 1689` | Eski `EditorState` & `_editorSubscription` taslak/remote sync'te dispose edilmiyor |
| `lib/screens/podcast_studio_screen.dart` | `98-117` | 2 adet `AudioPlayer` `StreamSubscription` |
| `lib/screens/audio_chapter_editor_screen.dart` | `576-585` | `_posSub`, `_durSub` (`StreamSubscription`) |
| `lib/widgets/reading/paragraph_reactions_overlay.dart` | `45-54` | `streamChapterReactions` `StreamSubscription` |
| `lib/services/voice_chat_service.dart` & `voice_note_service.dart` | `53-99` / `196` | 2 `webrtc_signaling` `.snapshots()` + her oynatmada `playerStateStream` |
| `lib/providers/audio_player_provider.dart` & `premium_provider.dart` | `167, 306` / `73` | `_progressSaveTimer`, `playbackEventStream`, `users/{uid}.snapshots()` |
| `lib/services/music_service.dart`, `edge_tts_service.dart`, `sync_service.dart` | `77` / `54, 181` / `535` | Player listeners, `HttpClient` / WebSocket, connectivity listener |
| `lib/screens/web/profile/web_profile_screen.dart` | `998-1009` | Düzenleme modalında **10 `TextEditingController`** |
| `lib/screens/web/web_chat_screen.dart` & `web_codys_screen.dart` | `1136` / `1068` | `build()` içinde her rebuild'de yeniden doğan `FocusNode` & `TextEditingController` |
| `lib/screens/web/dashboard/web_story_dashboard_screen.dart` | `1468-1469` | Helper içinde yaratılan `titleController` & `blurbController` |
| `story_world/*`, `admin/*`, `wallet_screen`, `settings_screen`, `book_club_screen`, `story_detail_screen`, `narration_player_screen`, `add_to_playlist_sheet`, `auth_screen`, `edit_match_profile_screen`, `discussion_actions`, `channel_drawer` | Çeşitli | Modal diyaloglar kapandığında dispose edilmeyen `TextEditingController`lar |

### 4.4 Deprecated API'ler ve `pubspec.yaml` Paket Şişkinliği

- **Deprecated API'ler:** `Color.withOpacity(...)` (`flutter analyze` genelinde `875` `deprecated_member_use` içinde en baskını; UI dosyalarında 232+), `Switch`/`Radio`/`Slider.activeColor` (17), `DropdownButtonFormField(value:)` / `Radio.groupValue` (5), `Share.share` / `Share.shareXFiles` (7), `Geolocator.desiredAccuracy` (1), `dart:html` (`lib/utils/web_url_helper_web.dart:2` — Wasm uyumsuz).
- **`pubspec.yaml` Tamamen Kullanılmayan Paketler (`lib/` içinde 0 import):**
  `sqflite: ^2.3.0`, `lottie: ^3.1.2`, `mesh_gradient: ^1.3.8`, `pro_image_editor: ^11.15.4`, `tutorial_coach_mark: ^1.3.3`, `google_generative_ai: ^0.4.0`, `firebase_analytics: ^11.3.3`, `audio_waveforms: ^2.0.2`, `cupertino_icons: ^1.0.8` (+ `flutter_native_splash: ^2.3.10` runtime'da duruyor). Üstelik `assets/animations/*.riv` dosyaları da kullanılmayan paket kalıntısıdır.
- **Çakışan / Mükerrer Paket Yığınları:**
  - Ses: `just_audio` + `audioplayers` (`edge_tts_service.dart` yalnızca tek yerde) + `flutter_tts` (sadece ölü dosyalarda) + `ffmpeg_kit_flutter_new` + `flutter_webrtc`.
  - Yerel Depolama: `hive` + `hive_flutter` + `shared_preferences` + `sqflite` (kullanılmıyor) = **4 ayrı depolama paketi**.

### 4.5 Doğrulanmış Tam Ölü / Yetim Kod ve Dosya Temizlik Matrisi

Hem import-grafı (`main.dart` erişilebilirlik analizi) hem referans taraması ile dışarıdan hiç çağrılmadığı veya V1 kalıntısı olduğu doğrulanan dosyalar:

| Kategori | Dosya / Bileşen Yolu | Durum & Sebep | Önerilen Aksiyon |
| :--- | :--- | :--- | :--- |
| **Ekranlar** | `lib/screens/chat_screen.dart` (2013 satır) | V1 sohbet kopyası (`chat_list_screen` devraldı) | **Sil** |
| **Ekranlar** | `lib/screens/live_reading_screen.dart` | 0 dış çağrı; sadece ikon değiştiren sahte yayın | **Sil** |
| **Ekranlar** | `lib/screens/audio_chapter_editor_screen.dart` + `lib/widgets/waveform_painter.dart` | 0 dış çağrı; `PodcastStudioScreen` bypass ediyor, sahte efektler | **Sil** |
| **Ekranlar** | `lib/screens/story_viewer_screen.dart` + `lib/widgets/story_page.dart` + `lib/widgets/chapter_content_view.dart` | 0 dış çağrı; eski okuyucu zinciri | **Sil** |
| **Ekranlar** | `lib/screens/beta_reader_screen.dart` & `lib/screens/voice_mapping_screen.dart` | 0 dış çağrı; yarım/uyumsuz özellikler | **Sil veya tamamlayıp bağla** |
| **Sekme/Tema/Util** | `lib/tabs/reading_lists_tab.dart`, `lib/theme/discord_theme.dart`, `lib/utils/quote_share_helper.dart`, `lib/utils/web_fade_route.dart` | 0 dış kullanım / eski kopya | **Sil** |
| **Home / Search** | `lib/widgets/home/featured_slider.dart`, `glass_category_rail.dart`, `lib/widgets/search/custom_search_bar.dart`, `trending_tags_section.dart` | Yetim veya birebir mükerrer | **Sil** |
| **Okuma / Hikaye** | `lib/widgets/reading/{reading_app_bar,reading_bottom_bar,co_reading_presence_widget,voice_note_recorder,floating_paragraph_reactions,premium_author_voice_note}.dart`, `lib/widgets/story/comments_section.dart`, `lib/widgets/story_card.dart`, `lib/widgets/spoiler_widget.dart`, `lib/widgets/comments/audio_comment_widget.dart`, `lib/widgets/comment_tile.dart` | Yetim V1 / sahte overlay (`story_card.dart` sınıf adı çakışıyor) | **Sil** (`premium_author_voice_note` bağlanmayacaksa sil) |
| **Dashboard/Podcast** | `lib/widgets/dashboard/{dashboard_story_details,chapter_list_item}.dart`, `lib/widgets/podcast/{audio_effects_panel,audio_segment_timeline,narration_list,studio_control_deck}.dart`, `VUMeter`/`DualVUMeter` | 0 dış çağrı | **Sil** |
| **Chat / Wallet / Profile / Discussion / Common** | `lib/widgets/chat/{add_room_member_dialog,chat_bubble,chat_list_item,message_input}.dart`, `lib/widgets/wallet/{earnings_detail_card,transaction_tile,withdrawal_modal}.dart` (ekran inlined; birleştirilecek), `lib/widgets/gift/gift_chapter_dialog.dart`, `lib/widgets/profile/{edit_profile_header,tabs/about_tab}.dart`, `lib/widgets/discussion/{comment_input_bar,comment_list_section}.dart`, `lib/widgets/common/shimmer_effect.dart` | V1 / kullanılmayan bileşenler | **Sil** (veya `wallet/*` yeniden aktifleştir) |
| **Web (10 Dosya)** | `lib/screens/web/home/widgets/{web_content_row,web_continue_reading,web_featured_slider,web_hero_slider,web_home_section,web_writers_rail}.dart`, `lib/screens/web/widgets/{web_hover_card,web_navbar,web_shimmer_skeleton}.dart`, `lib/screens/web/write/web_story_dashboard_screen.dart` | V1 Web kalıntıları (`// TODO` içeriyor ve mobil ekran push ediyor) | **Sil** |

---

## 5. PERFORMANS VE AKICILIK DENETİMİ (60 / 120 FPS HEDEFLİ)

### 5.1 GPU Overdraw Katilleri: `BackdropFilter` + Sonsuz `AnimationController`
1. **`StoryDetailScreen:749-752`:** Tüm ekranı kaplayan `BackdropFilter(sigmaX: 95.0, sigmaY: 95.0)` kaydırma sırasında her karede tam çözünürlüklü GPU offscreen örneklemesi yapar (+ altta ikinci `sigma: 20` bar). -> *Çözüm:* Önceden bulanıklaştırılmış veya dominant renkten türetilmiş düz radyal gradyan kullan.
2. **`StoryWorldScreen:46-52, 135-207`:** 6 sekmenin tamamının arkasında 20sn sonsuz animasyonlu arka plan + `BackdropFilter(sigmaX: 25)`.
3. **`DiscoverFeedItem`:** Her kartta 12sn `KenBurns` + 3 sonsuz `.repeat()` animasyon + **5 eşzamanlı `BackdropFilter`**; ayrıca `DiscoverFeedScreen:288` `allowImplicitScrolling: true` ile komşu sayfalardaki animasyonları ve 4'er Firestore sorgusunu canlı tutar.
4. **`HomeView`:** `animated_cody_button.dart` (`sigma: 25` üstünde sürekli dönen 4 gradyan blob), `spotlight_story_card.dart` (3sn sonsuz loop içinde `sigma: 15`), `cinematic_poster_card.dart` (yatay listelerdeki her kart için ayrı `AnimationController`), `cinematic_home_slider.dart` (`sigma: 18`), `continue_reading_card.dart` (`sigma: 14`), `floating_bottom_nav_bar.dart` (`sigma: 24` tam kayan içerik üstünde).
5. **Liste İçi Sonsuz Animasyon & Blur:** `lib/widgets/author_avatar.dart:46-49` (tartışma akışındaki her satırda 60fps dönen `SweepGradient`), `timeline_tab.dart:574-683` (satır başı blur + `IntrinsicHeight` + 2sn `_PulsingTimelineNode`), `factions_tab.dart` & `glossary_tab.dart` & `leaderboard_tile.dart` (satır başı `BackdropFilter`).

### 5.2 Rebuild Fırtınaları (Ana İş Parçacığı ve Widget Ağacı)
- **`MainScreen:171-311`:** Scroll olaylarında `setState` çağırıp tüm 5 sekmeyi ve `FloatingAppBar`'ı yeniden kurar (`ValueNotifier<bool>` ile izole edilmeli).
- **`HomeView:149+` & `_onScroll`:** Sadece "Yukarı Çık" butonu için tüm 23 bölümlük sayfayı yeniden çizer (`build()` içindeki `allWriters..shuffle()` da yazarların yerini zıplatır!).
- **`NarrationPlayerScreen:588-610`:** Her ses pozisyonu tick'inde `setState` + `_updateGradientColors()` çağırıp tüm oynatıcıyı ve `ImageFiltered(sigma: 50)` katmanını baştan çizer.
- **`PodcastStudioScreen:215-249`:** 50ms (`20Hz`) dalga formu timer'ı tüm stüdyo + `ScriptEditorPanel` ağacını yeniden kurar (`ValueNotifier<List<double>>` olmalı).
- **`CreateStoryScreen:56` & `StoryWorldScreen:44`:** Başlık/arama kontrolcülerine bağlı `setState` her tuş vuruşunda tüm formu/sayfayı baştan build eder.
- **`StoryChoicePollWidget:45-51`:** 1sn timer ile `StreamBuilder` her saniye rebuild olur.

### 5.3 Görseller, Liste Sanallaştırma, Soğuk Başlangıç ve 120Hz Uyumu
- **Görsel Optimizasyonu:** `assets/images/logo.png` tek başına **1.493,8 KB (~1.5 MB)** (`lib/main.dart:170-175` `didChangeDependencies` içinde her dependency değişiminde precache denenir). Onlarca ekranda `CachedNetworkImage` içinde `memCacheWidth` / `memCacheHeight` verilmediği için 1000-2000px ham görseller bellekte tam boy açılır (`CinematicPosterCard`, `LibraryScreen`, `WriteScreen`, `AuthorStoryCard`, `MiniPlayerWidget`). `StoryDetailScreen:89` her açılışta `PaletteGenerator` çalıştırır.
- **`shrinkWrap: true` Anti-Pattern'i:** `VoiceNotesList`, `edit_match_profile_screen:323`, `create_teaser_screen:797`, `discussion_detail_screen:586`, `achievements_tab:170,222`, `admin_stats_tab`, `discussion_search_delegate`, `channel_chat_screen:93`, `web_leaderboard_screen:675`, `web_library_screen`, `web_story_dashboard_screen` içindeki `shrinkWrap: true` listeler `SliverList` veya doğrudan `ListView.builder` olarak düzenlenmelidir.
- **120Hz Fizik Hatası (`smart_auto_scroll_controller.dart:36`):** Sabit `0.55 px/frame` hız 120Hz ekranda 60Hz'e göre tam 2× hızlı akar; `Duration elapsed` delta zamanıyla (`px/saniye * dt`) çarpılmalıdır.
- **Soğuk Başlangıç (Cold Start):** `PreloadService` + `HomeProvider` ikiz sorgularının birleştirilmesi, `AppDatabase` 500ms gecikmesinin kaldırılması, `HiveCacheService.startAutoCleanup` main-thread `jsonDecode` taramasının hafifleştirilmesi ve `WebMainScreen:858` üzerindeki 7 ağır sekmenin `IndexedStack` ile baştan mount edilmesi yerine tembel aktivasyona çevrilmesi başlangıcı dramatik biçimde hızlandıracaktır.

---

## 6. KULLANICI DENEYİMİ (UX) ENGELLERİ, SAHTE VERİLER VE SADELEŞTİRME

### 6.1 Üretim Kodunda Bulunan Sahte / Mock Veriler (Güvenilirlik Sorunu)
Kullanıcıya gerçekmiş gibi sunulan sahte veri kaynakları acilen kaldırılmalı, yerlerine gerçek boş/toplama durumları konmalıdır:
1. **`lib/widgets/dashboard/analytics_card.dart` (`L234, 529-641, 1047-1052, 1202-1224`):** `storyId.hashCode` kullanılarak sahte demografi, okuyucu kademeleri (`totalR = views * 2`), günün aktif saati (`'En Aktif: Akşam'`) ve sahte Coin geliri (`(totalViews * 0.12) * chapterPrice * 0.7`) hesaplanıyor (`isOriginal` da yanlış alanda aranıp ücretli yazara "Ücretsiz" gösteriliyor).
2. **`lib/widgets/dashboard/paragraph_heatmap_view.dart` (`L138, 264, 299-307`):** Veri yoksa `_generateDemoHeatmapData()` uydurma sayılar üretiyor; `0` olan paragraflara bile `124` görüntülenme ve `14.2 + index * 1.5` sn süre yazıyor.
3. **`lib/screens/discover_feed_screen.dart` (`L130-200`) & `lib/screens/web/codys/web_codys_screen.dart` (`L363`):** `_getDummyTeasers()` Firestore boş döndüğünde veya **hata verdiğinde** sahte Türkçe hikaye kartları gösterip hatayı gizliyor.
4. **`lib/widgets/reading/co_reading_presence_widget.dart` & `floating_paragraph_reactions.dart`:** `7 + chapterId.hashCode % 19` sahte okur sayısı, sahte Unsplash avatarları ve sabit örnek Türkçe yorumlar gösteriyor.
5. **`lib/widgets/discussion/feed_tab.dart` (`L454-460`) & `lib/screens/web/web_discussion_screen.dart` (`L990-997`):** Sabit `'KarakterGelişimi' (248)` gibi hardcoded "Trend Konular" listesi basıyor.
6. **`lib/widgets/home/reading_streak_detail_sheet.dart`:** Haftalık noktaları gerçek okuma günleri yerine `weekday - streak` heuristiğiyle yakıyor.
7. **`lib/services/patronage_service.dart` (`L71-88`):** Destekçi yoksa sahte Unsplash demo destekçiler dönüyor.
8. **`lib/widgets/story/story_information_section.dart` (`L629-649`):** Karakter tıklamasına sahte hazır cümleler (`_getCharacterWhisper`) veriyor.
9. **`lib/screens/web/web_chat_screen.dart` (`L855`):** Her kullanıcı için koşulsuz "Çevrimiçi" yazıyor.
10. **`lib/screens/character_quiz_screen.dart` (`L69`) & `lib/data/global_data.dart` (`L33-48`) & `picsum.photos`:** Statik test verileri ve tüm profillere `https://picsum.photos/150` basılması.

### 6.2 Karmaşık Akışlar, Boş/Hata Durumları ve L10n Hataları
- **Kör Doğrulama ve Yarım Kalan Akışlar:** `CreateStoryScreen` (`L197-227`) dil seçilmez veya telif işaretlenmezse Kaydet FAB'ını sessizce kilitler; `BetaReaderScreen` 6. seçimde sessiz kalır; `QuoteStudioScreen` `WriteScreen`'den değiştirilemeyen sabit bir alıntıyla açılır; `SwipeableStoryDetailsScreen` `"Dinle"` butonuyla açıp metin okuyucusuna yollar; `PodcastStudioScreen` ve `EditProfile` "Yakında eklenecek" ölü butonları içerir; `LibraryScreen` hata halinde `SizedBox.shrink()` ile bembeyaz/boş ekran bırakır.
- **L10n ve Çeviri Hataları:**
  - `app_en.arb:3142` / `app_tr.arb:3142`: `"appleGirisHatasiE": "Apple Giriş Hatası: e"` (hata değişkeni `{error}` yok).
  - `app_en.arb:3155`: `"yeniBolumOlusturVe": "Create and Mount New Partition"` (hikaye bölümü yerine disk bölümü!).
  - `manage_subscription_dialog.dart:48`: Başarı mesajı olarak `l10n.close` ("Kapat") gösteriliyor.
  - `audio_effects_panel.dart:346`: Ses efekti dialogu `l10n.addCoAuthor` ("Ortak Yazar Ekle") yazıyor.
  - 30'a yakın ekranda `#hüzün/#aksiyon`, `'YAZAR'`, `'DÜET'`, `'Elmas'`, `'Pzt/Çar/Cum'`, `'BÖLÜM'`, `'Okunan Kelime'`, `'CİNSİYET DAĞILIMI'` gibi çevrilmemiş Türkçe ifadeler var.

### 6.3 Özellik Şişkinliği ("Super-App" Karmaşası) ve Sadeleştirme Kararları

Codex bir **hikaye okuma, dinleme ve yazma platformudur**; ancak mevcut halde bir okuma uygulamasının içine Tinder, Discord ve ses mikseri gömülmüş durumdadır:

| Bileşen / Özellik | Mevcut Durum ve Sorun | Karar |
| :--- | :--- | :--- |
| **Tinder Tarzı Swipe Match (`MatchScreen`, `EditMatchProfileScreen`, `widgets/match/*`, Konum yarıçapı)** | Konum + cinsiyet + yaş + kart kaydırma; N+1 `boards` sorgu patlaması; `EditMatchProfile` açık krem temasıyla tüm koyu modu bozuyor; edebiyatla doğrudan ilgisiz. | **KALDIR (veya ayrı opsiyonel topluluk eşleşmesi yapılacaksa konum/flört parametrelerini sök)** |
| **WebRTC P2P Ses Odaları (`voice_chat_overlay`, `flutter_webrtc`) & `LiveReadingScreen`** | `LiveReadingScreen` tamamen ölü/sahte; `VoiceChatOverlay` hoparlör butonu boş (`() {}`) ve 2 stream sızdırıyor. | **KALDIR** (yalnızca metin tabanlı Kitap Kulübü / Okur Odaları bırak) |
| **Aşırı Şişmiş Ana Sayfa (`HomeView` 23 bölüm)** | Üst üste 23 raf + 2 banner + 2 kategori barı (`HomeGenreChipsBar` ve `GlassCategoryRail`) + dönen 25px `AnimatedCodyButton` kullanıcıyı bunaltır ve FPS düşürür. | **6-7 EDİTORYAL RAF İLE SADELEŞTİR** |
| **Ayarlar'a Gömülü Sosyal Modüller (`SettingsScreen:601-633`)** | Challenges, Streak, Book Club, Codex Wrapped ve Writing Marathon ayarlar menüsüne gizlenmiş -> kimse bulamıyor, Ayarlar şişiyor. | **KEŞFET / PROFİL ETKİNLİK MERKEZİNE TAŞI** |
| **Dağınık Ekonomi & Sosyal Listeler** | `CoinStoreScreen` + `PremiumScreen` ayrı; `SubscribersScreen` + `MySubscriptionsScreen` ayrı; `ReadingHistoryScreen` + `LibraryScreen` + `ReadingListsTab` ayrı. | **BİRLEŞTİR (`Mağaza & Premium`, `Abonelikler`, `Kütüphane`)** |
| **Paralel Okuyucu/Oynatıcı/Editör Kopyaları** | `StoryViewerScreen`/`StoryPage`/`ChapterContentView`, `AudioChapterEditorScreen`, `ChatScreen` (2013 satır), 10 eski Web dosyası. | **SİL (tek gerçek kaynak)** |

---

## 7. BÜTÜNCÜL UI/UX YENİDEN TASARIM VE MODERN TASARIM ÖNERİSİ

### 7.1 Birleşik Modern Tasarım Sistemi (`CodexTokens`) — Dark & Light Mode

Şu an kod tabanında 5 uyumsuz görsel dil çarpışıyor: *AppTheme* (`#1A1A2E` Lacivert+Turuncu), *ChannelTheme* (`#1A1A1A`+`#7C4DFF` Mor), *Wallet/WebProfile* (`#0A0A12`+`#6C5CE7`+`#00F593` Neon), *EditMatchProfile/CreateTeaser* (sadece açık krem/beyaz) ve *WebWriteScreen* (Light Mode'da bile `#14141E` üstüne beyaz yazı zorlaması). Ayrıca `main.dart:617-619` `AppTheme.lightTheme()`'i tamamen devre dışı bırakmış durumda.

#### Tasarım Tokenleri (`ThemeExtension<CodexTokens>`):
- **Koyu Tema ("Midnight Paper" — Göz Yormayan Edebiyat Koyu Modu):**
  - `bgCanvas`: `#0E1017` (saf siyah değil, OLED dostu derin mürekkep)
  - `surfaceCard`: `#161923` | `surfaceElevated`: `#1F2433`
  - `borderSubtle`: `#FFFFFF` (%8 opaklık, keskin `1px` çerçeve — `BackdropFilter` yok!)
  - `textPrimary`: `#F4F5F8` | `textSecondary`: `#A3AAB8` | `textMuted`: `#6B7280`
- **Açık Tema ("Warm Editorial" — Kağıt Hissi Veren Aydınlık Mod):**
  - `bgCanvas`: `#FAF8F5` (sıcak krem kağıt)
  - `surfaceCard`: `#FFFFFF` | `surfaceElevated`: `#F2EFE9`
  - `borderSubtle`: `#1E1915` (%8 opaklık)
  - `textPrimary`: `#171614` | `textSecondary`: `#57534E` | `textMuted`: `#8C857B`
- **Marka Vurguları (Her iki temada yüksek WCAG AA kontrastı):**
  - `accentPrimary`: `#FF7A1A` (Modern Sıcak Kehribar/Turuncu; basılı metinlerde koyu mod `#FF9142`, açık mod `#D95800`)
  - `accentSecondary`: `#6366F1` (Yalnızca Sesli/İnteraktif AI rozetleri için ikincil indigo)
  - `statusSuccess`: `#16A34A` / `#22C55E` | `statusWarning`: `#EAB308` | `statusDanger`: `#EF4444`
- **Tipografi Sistemi:**
  - Arayüz & Başlıklar: **`Outfit`** (`display`, `titleMedium 600`, `bodyMedium 400`, `labelSmall`) — *Münakaşa/Arama'daki `Poppins` ve tutarsız `Merriweather` başlıkları yalnızca kitap metnine bırakılsın*.
  - Okuma Kanvası: Kullanıcının seçimine göre `Literata` / `Merriweather` (Serif) veya `Inter` / `Outfit` (Sans-Serif), rahat `1.65–1.85` satır aralığı ve gerçek Kağıt / Sepya / Gece temaları.
- **Hareket, Cam & Yükleme Kuralları:**
  - Kaydırılan listelerde, kartlarda ve tam ekranlarda **`BackdropFilter` SIFIRLANIR** (yalnızca nadir modal/alt çubukta max `sigma: 10`, düşük segment cihazda düz opak yüzey).
  - Tüm listelerde `CircularProgressIndicator` yerine halihazırda yazılmış ama kullanılmayan `lib/widgets/skeleton/skeleton_loaders.dart` iskeletleri (`DiscoverFeedSkeleton`, `ChapterListSkeleton`, `SearchResultSkeleton`, `CommentListSkeleton`, `StoryDetailSkeleton`) devreye alınır.
  - Tüm kapak/avatar görselleri tek bir **`CodexCachedImage`** bileşeniyle zorunlu `memCacheWidth`/`memCacheHeight` ve baş harfli renkli hata/yer tutucu (`CodexAvatar`) ile çizilir (`picsum.photos` tamamen kalkar).

---

### 7.2 Ekran Ekran (Screen-by-Screen) Yeniden Tasarım Planı — Bölüm A: Çekirdek, Keşif, Okuma, Evren ve Yazarlık

*(Mevcut her mobil ekran için hiyerarşi, sadeleştirme ve modern deneyim reçetesi)*

1. **`main_screen.dart` + `floating_bottom_nav_bar.dart` + `main_drawer.dart` (Ana Kabuk):**
   - `PageView` yerine **`IndexedStack`** (sekme durumu korunur) + 4 odaklı sekme: **Ana Sayfa**, **Keşfet (Arama & Cody's)**, **Kütüphane**, **Sohbet & Kulüpler** (veya Sağ Üst + Tab olarak Profil).
   - Yalnızca kaydırma görünürlüğünü dinleyen `ValueNotifier<bool>` ile sıfır kabuk rebuild'i.
   - `172px` yüzen Match FAB'ı kalkar; `MiniPlayerWidget` bottom bar'ın hemen üstünde tek hizalı kapsül olarak bağlanır. `MainDrawer` sadeleştirilip sadece ikincil araçlara (Tema seçici, Dil 60, İndirilenler Depolama, Yardım, Çıkış) iner.
2. **`home_view.dart` & 18 Home Bileşeni (`lib/widgets/home/*`):**
   - **23 bölümlük yığılma yerine 6 odaklı modül:** (1) Üst yatay tür/format hapları (`HomeGenreChipsBar` stateless — Tümü, Roman, Sesli, İnteraktif, Fantastik, Gizem, Romantik), (2) Birleşik **Okumaya Devam Et + Günlük Seri** kartı, (3) **Editör Vitrin Slaytı** (`CinematicHomeSlider`, blur'suz gradyan scrim), (4) **Sesli & İnteraktif Çiftli Vitrin** (`InteractiveDuetSpotlight` doğru `storyFormat` filtresiyle), (5) **İlk 10 Sıralı Liste** (`NumberedRankingSection`), (6) **Sana Özel / Yeni Yazarlar** (`StaggeredDuoSection` + `CinematicPosterCard` stateless `AnimationController`'sız).
   - Statik, temiz bir **Cody's Kısa Keşif Giriş Kartı** (dönen 25px `AnimatedCodyButton` iptal). `featured_slider.dart` ve `glass_category_rail.dart` silinir.
3. **`discover_feed_screen.dart` & `discover_feed_item.dart` (Cody's Dikey Alıntı Akışı):**
   - Ken Burns hareketi, `allowImplicitScrolling`, 5 `BackdropFilter` ve 4 sonsuz yanıp sönen animasyon kaldırılır.
   - Ekranın %60'ı nefes alan tipografik alıntı kartına (koyu radyal degrade üstünde net kontrast), alt-sol köşe kompakt kitap künyesi + tek **"Okumaya Başla"** kapsülüne, sağ kenar ise blur'suz yarı şeffaf `36px` beğeni/kaydet/yorum ikon rayına ayrılır. Sahte `_getDummyTeasers()` kalkıp yerine "Akışı Yenile / Keşfet'e Git" boş/hata durumu gelir.
4. **`search_screen.dart`, `category_stories_screen.dart` & `widgets/search/*` (Keşif & Arama):**
   - Açılıştaki 58 `.count()` sorgusu tek bir önbellekli `app_config/category_counts` belgesine iner. `custom_search_bar.dart` & `trending_tags_section.dart` silinir.
   - Sade akış: Yapışkan arama çubuğu (son aramalar + Format filtresi: *Metin / Sesli / İnteraktif*) -> Editoryal Koleksiyon Karuseli -> Yerelleştirilmiş Ruh Halleri + 2 sütunlu modern Kategori Kartları. `CategoryStoriesScreen`'e sıralama hapları (*Trend / En Yüksek Puan / Yeni / Tamamlandı*) ve gerçek cursor pagination eklenir.
5. **`library_screen.dart` & `reading_history_screen.dart` & `reading_lists_tab.dart` (Birleşik Kütüphane):**
   - Hepsi tek **Kütüphane** ekranında 3 modern segmente birleşir: **Okuduklarım (Geçmiş + İlerleme)** | **Okuma Listelerim** | **Çevrimdışı İndirilenler (MB boyutu + toplu temizle)**. Tüm listeler ekran genişliğine göre uyarlanır; hata durumunda tekrar dene kartı sunar.
6. **`story_detail_screen.dart` & `swipeable_story_details_screen.dart` & `widgets/story/*` (Hikaye Detayı):**
   - `sigma: 95` tam ekran blur **tamamen kaldırılır**; yerine kapaktan türetilmiş statik koyu/açık atmosferik gradyan header gelir.
   - 7 inline builder tek bir `storyDetailProvider` üzerinde birleşir. Aksiyon kalabalığı sadeleşir: Üstte kapak + meta + 2 ana buton (**Oku / Devam Et** & **Kütüphane/Dinle**); ikincil destek aksiyonları (*Bahşiş Gönder*, *Destekçi Ol*, *PDF İndir*, *Listeye Ekle*, *Paylaş*) tek şık **"Yazarı Destekle / Diğer"** menüsüne toplanır. 3 temiz sekme: **Genel Bakış | Bölümler | Yorumlar**. `ChapterListView` bölüm başı stream yerine tek harita okur; `AlsoReadSection` doğru `categories`/`isPublished` sorgular. `SwipeableStoryDetailsScreen`'in çelişkili `"Dinle"` metni ve çift blur'u temizlenir (veya `StoryDetailScreen`'e "Sonraki Hikaye" butonu olarak yedirilir).
7. **`reading_screen.dart` & `widgets/reading/*` (Odaklanmış Okuma Kanvası):**
   - İlk açılışta metin ve içerik bug'ı (`578-590`) + `LateInitializationError` + şema çelişkisi (`comment`/`selection`) düzeltilir; tüm `floating_paragraph_reactions` ve `co_reading_presence_widget` sahte katmanları silinir.
   - **Dikkat Dağıtmayan Tuval:** Tek dokunuşla açılıp kapanan minimalist Üst Çubuk (Bölüm seçici + Yer İmi + Sesli Oku / TTS + Evren) ve Alt Çubuk (`Aa` Tipografi/Tema, Okuma İlerlemesi slider'ı, Paragraf Yorum sayısı, görünür reklam alanı `ReadingBottomBar.adWidget`). Bahşiş, Bölüm Özeti (Recap) ve Seçim Anketi bölüm başı/sonuna doğal kartlar olarak yerleşir. `AppearanceSettingsSheet` 60 dilin TTS seslerini açar.
8. **`narration_player_screen.dart` & `mini_player_widget.dart` (Sesli Kitap Oynatıcı):**
   - Sadece zaman çubuğu & karaoke aktif satırı dinleyen hafif `Consumer` yaprak bileşenleri sayesinde 60/120 FPS piksel akışı; üstte Kapak / Karaoke Metin / EQ tek pürüzsüz segment geçişiyle sunulur; kırık yorum gönderme (`onSubmit: () {}`) `CommentsBottomSheet` ile bağlanır.
9. **`story_world_screen.dart` & 8 `widgets/story_world/*` (Hikaye Evreni Atlası):**
   - Arkadaki dönen `sigma: 25` blur kalkar; sade editoryal üst başlık + 6 ikonlu net alt/üst sekme (Karakterler, Sözlük, Zaman Çizelgesi, Gruplar, Harita, Soy/İlişki Ağacı) gelir. `TimelineTab`'dan `sigma: 8` + `IntrinsicHeight` + titreyen animasyonlar kalkar; `WorldMapTab` gerçek yerel pin koordinatı ve güncelleme penceresi sunar; `CharacterRelationMap` ve `FactionsTab` çökme risklerinden arındırılır.
10. **İnteraktif Kurgu Ekranları (`interactive_story_reader_screen`, `dashboard`, `node_editor`):**
    - Okuyucuda **Geri Adım / Yol Geçmişi** kırıntısı ve atomik `PurchaseService` bahşiş entegrasyonu. Yazardaki dallanma haritasında döngü güvenli ("Döngü -> Düğüm X") görsel rozetler ve her ekranda tek tuşla canlı önizleme.
11. **`write_screen.dart` & `create_story_screen.dart` & `story_dashboard_screen.dart` & `story_editor_screen.dart` & Yan Yazar Ekranları:**
    - `WriteScreen`: Üstte **"Son Taslağa Devam Et"** hızlı kartı, altında hikayeler (`AuthorStoryCard` `+ Bölüm` doğrudan güvenli kaydetmeye bağlı), gereksiz mükerrer araç butonları temizlenmiş.
    - `CreateStoryScreen`: İki adımlı temiz sihirbaz (*1. Kimlik ve Tür -> 2. Yayın, Yaş/Dil ve Telif*), satır içi hata ipuçlarıyla kilitli buton karmaşasına son.
    - `StoryDashboardScreen`: 6 sekme içinde 4 kez hikaye stream etmeyen tek veri omurgası; gerçek (sıfır sahte `hashCode`) grafikler ve net *"Henüz yeterli okuma verisi birikmedi"* kartları (`AnalyticsCard` & `ParagraphHeatmapView`); 6-sekmeli içiçe Evren yerine doğrudan `StoryWorldScreen` geçişi.
    - `StoryEditorScreen`: Gerçek çalışan **Zen Modu** (üst/alt araçlar tek tuşla gizlenir), klavye üstünde blur'suz akıcı formatlama çubuğu, tekilleştirilmiş anket penceresi ve güvenli taslak/uzaktan eşitleme.
    - `PodcastStudioScreen`: Kayıt süresi & önizleme pozisyonu ayrılmış, canlı kelime/paragraf sayacı düzeltilmiş (`ScriptEditorPanel`), aydınlık mod kontrastı tam, ölü "Ayarlar yakında" butonu kaldırılmış stüdyo; ölü `AudioChapterEditorScreen` silinir. `StoryPricingSettingsScreen`, `WritingMarathonScreen`, `WritingStreakScreen` onay diyalogları ve hatasız yüklenme durumlarıyla tek tasarım diline geçirilir.

---
### 7.3 Ekran Ekran Yeniden Tasarım Planı — Bölüm B: Sosyal, Profil, Ekonomi, Topluluk, Sohbet, Ayarlar ve Admin

12. **`auth_screen.dart`, `verify_email_screen.dart`, `complete_profile_screen.dart`, `profile_check_wrapper.dart`:**
    - Tam ekran minimalist editoryal giriş: `AuthHeader` koyu/açık renk uyumlu (`colorScheme.onSurface`), marka logosu optimize boyutlu (`logo.png` 1.5MB -> WebP/küçültülmüş asset). Sosyal giriş (`Google` / platforma özgü `Apple`) belirgin, temiz E-posta/Şifre sekmesi. `CompleteProfileScreen`'de varsayılan `picsum.photos` yerine `CodexAvatar` baş harf avatarı; doğrulama ve profil tamamlama tek pürüzsüz akışa bağlanır (çift `ProfileCheckWrapper` push'u kaldırılır).
13. **`profile_screen.dart`, `public_profile_screen.dart`, `edit_profile_screen.dart`, `follow_list_screen.dart`, `blocked_users_screen.dart`:**
    - `ProfileScreen` & `PublicProfileScreen`: `BackdropFilter` ve canlı istemci sayacı (`_performStatsSync`) kaldırılır; okuma rozetleri (`AchievementsTab` zenginlik/coin sırası yerine gerçek okuma/XP başarısına çevrilir!), hikayeler ve okuma listeleri temiz 2-3 sekmeli kart yapısına oturur. Ölü `about_tab.dart` kaldırılır (veya sosyal bağlantılar güvenli tıklanabilir hale getirilir). `FollowListScreen` satır içi N+1 `FutureBuilder` yerine toplu `whereIn` yükleme + `CodexAvatar` kullanır. `EditProfileScreen`'den genel `users` dokümanına `birthDate` yazımı kaldırılır (`private/account` kullanılır) ve deprecate `desiredAccuracy` güncellenir.
14. **`settings_screen.dart`, `notification_screen.dart`, `help_support_screen.dart`, `legal_disclosure_screen.dart`:**
    - `SettingsScreen`'deki 5 `BackdropFilter` temizlenir; renkler `AppTheme.darkTheme()`/`lightTheme()` (`CodexTokens`) üzerinden okunur (Light/Dark geçişi `main.dart:617`'den gerçekten aktive edilir!). Buraya gizlenmiş olan Challenge / Streak / Book Club / Wrapped modülleri Keşfet & Profil Etkinlik alanına taşınır. `NotificationScreen`'de çift tab controller çakışması giderilir; okuma hatasında net boş/tekrar dene durumu sağlanır. `LegalDisclosureScreen` mavi `#0A0E21` temasından `CodexTokens`'a çekilir.
15. **`wallet_screen.dart`, `coin_store_screen.dart`, `premium_screen.dart`, `subscribers_screen.dart`, `my_subscriptions_screen.dart`:**
    - **Birleştirme:** `CoinStoreScreen` + `PremiumScreen` -> tek **Mağaza ve Codex Premium** ekranı (`UnimplementedError` çökmesi derhal çözülür, fallback sabit fiyatlar kaldırılır, tek satın alma akışı). `SubscribersScreen` + `MySubscriptionsScreen` -> tek **Aboneliklerim** ekranında 2 sekme (*Abonelerim | Abone Olduklarım*).
    - `WalletScreen`: Neon yeşil/indigo ayrık palet yerine `CodexTokens` sıcak editoryal finans tasarımı; modüler `lib/widgets/wallet/` bileşenleriyle sadeleştirilmiş bakiye/kazanç/çekim kartları; çekim talebi alan adı `'iban'`/`'paymentInfo'` olarak backend & admin ile birebir hizalanır.
16. **`leaderboard_screen.dart`, `reading_challenges_screen.dart`, `codex_wrapped_screen.dart`, `book_club_screen.dart`, `character_chat_screen.dart`, `character_quiz_screen.dart`:**
    - `LeaderboardScreen`: `BackdropFilter`'sız keskin podyum (İlk 3) + temiz kayan liste. `BookClubScreen`: Manuel `storyId` metin kutusu yerine görsel hikaye seçici. `CharacterChatScreen` & `CharacterQuizScreen`: Ağır yerel GGUF/quiz akışları çekirdek okuma ekranlarından ayrılmış opsiyonel "AI Deneyimleri" alanı altında düzenli, sabit koyu renk yerine tema uyumlu tutulur (veya sadeleştirilir).
17. **`discussion_screen.dart`, `discussion_detail_screen.dart`, `create_teaser_screen.dart`, `teaser_detail_screen.dart`, `saved_teasers_screen.dart`, `playlist_detail_screen.dart`, `photo_detail_screen.dart`:**
    - `DiscussionScreen` (Münakaşa): `AuthorAvatar`'ın listedeki tüm avatarları 60fps döndüren animasyonu kapatılır; sahte `Trending Topics` (`#KarakterGelisimi`) kaldırılıp gerçek Firestore etiket sayımına bağlanır; `banner_ad_widget.dart` büyük/küçük harf hatası düzeltilir; her karta ayrı `FutureBuilder` atmak yerine gönderideki/önbellekteki özet yazar verisi kullanılır. `CreateTeaserScreen` light-only beyaz/krem zorlaması kaldırılıp `CodexTokens` alıntı kartı stüdyosuna dönüştürülür. `PlaylistDetailScreen` ve `PhotoDetailScreen` N+1 `FutureBuilder`/sızıntılardan temizlenir.
18. **`chat_list_screen.dart`, `chat_detail_screen.dart`, `new_message_search_screen.dart`, `channels_tab.dart`, `channel_chat_screen.dart`, `channel_info_screen.dart`, `create_channel_screen.dart`:**
    - Ölü `chat_screen.dart` (2013 satır) + 4 eski V1 sohbet widget'ı silinir. `ChatListScreen`'de çift tab controller düzeltilir ve Match sekmesi kaldırılır (Sade 2 sekme: **Mesajlar | Kitap Kulüpleri & Kanallar**).
    - `NewMessageSearchScreen`: Tüm `users` `.snapshots()` akışı kaldırılıp debounced `UserService.searchUsers` (`limit(20)`) konur. `ChatDetailScreen`: 6 `BackdropFilter` temizlenir, `ChannelTheme` + `gradient_chat_bubble` birleşik `CodexTokens` sohbet balonlarına dönüşür, mesaj gönderirken her seferinde profile `.get()` atma durdurulur. `ChannelChatScreen`'deki işlevsiz `VoiceChatOverlay` (P2P WebRTC) kaldırılır, `ChatMessageAdapter` 16 alanı tam kaydedecek şekilde onarılır.
19. **`admin_screen.dart` & 17 `lib/widgets/admin/*` Sekmesi:**
    - `admin_screen.dart:423` FAB indeksi düzeltilir (`4 -> 7`), `AdminWithdrawalsTab` hem `'paymentInfo'` hem `'iban'` okuyacak şekilde düzeltilir, tüm diyalog controller'ları dispose edilir ve `AdminStatsTab` tam koleksiyon taraması yerine sayfa/özet istatistiklerine geçer.

---

### 7.4 Ekran Ekran Yeniden Tasarım Planı — Bölüm C: Web Platformu (`lib/screens/web/**/*`)

Web uygulamasındaki her ekranın tespit edilen hataları ve bütüncül yeniden tasarım planı:

1. **`web_main_screen.dart` + Kalıcı `WebAppShell`:**
   - Mevcut durumda `WebNotificationScreen`, `WebLeaderboardScreen`, `WebDiscussionDetailScreen`, `WebPublicProfileScreen`, `WebSettingsScreen`, `WebStoryDetailScreen` kendi içinde ~150 satırlık Üst Bar + `NavigationRail` kopyalıyor ve `WebMainScreen` (`L858`) tüm 7 sekmeyi `IndexedStack` içinde sürekli canlı tutuyor.
   - **Tasarım:** Tek bir kalıcı `WebAppShell` (üst arama + bildirim + kullanıcı menüsü + dar/geniş duyarlı yan menü) ile tüm Web rotaları sarılır; sekmeler yalnızca ziyaret edildiğinde yüklenir ve **hiçbir Web ekranı mobil Scaffold (`DiscoverFeedScreen`, `PublicProfileScreen`, `NotificationScreen`, `LeaderboardScreen`, `Settings` alt ekranları) push etmez**. Tüm Ölü V1 Web widget'ları (10 dosya) ve `dart:html` -> `package:web` dönüşümü yapılır.
2. **`web_home_screen.dart` & Web Home Widget'ları (`web_hero_billboard`, `web_collections_banner`, `web_continue_reading_section`, `web_ranking_grid`, `web_scrollable_rail`, `web_sidebar_widgets`, `web_story_card`, `web_footer`, `web_quick_search_dialog`):**
   - `web_home_screen` ve `web_collections_banner` içindeki sabit Türkçe kategori/CTA metinleri (`"Orijinal"`, `"Gizem"`, `"tagGlobal"`) evrensel anahtar + l10n etiketlerine dönüştürülür.
   - `_PulsePill` vb. koyu renk zorlamaları `CodexTokens` ile Light/Dark uyumlu hale getirilir; `WebCodysCard` mobil `DiscoverFeedScreen` yerine `WebCodysScreen` açar. `web_native_ad_widget.dart` üzerindeki per-kart `app_config` listener tekilleştirilir.
3. **`web_explore_screen.dart` (`explore_grid`, `explore_sidebar`) & `web_leaderboard_screen.dart`:**
   - `web_explore_screen.dart:108-162` arama sorgusu hikaye filtreleme hatası hemen düzeltilir; `_searchTimer` için `dispose()` eklenir; profil tıklamaları `WebPublicProfileScreen`'e bağlanır; `explore_sidebar.dart` deprecated `Radio.groupValue`/`activeColor` yenilenir; masaüstü 3-4 sütunlu ferah kitap rafı + sol yapışkan filtre paneli düzeni korunur.
4. **`web_story_detail_screen.dart` & `web_reading_screen.dart`:**
   - `web_story_detail_screen`: `profileImageUrl`/`photoURL` yanında **`profilePic`** okunur; AppBar arama kutusuna `hintText` + arama ikonu konur; SEO metadata güncellemesi `addPostFrameCallback` fırtınasından çıkarılıp ID değişimine bağlanır; güvensiz `as int` castleri `.toInt()` yapılır.
   - `web_reading_screen`: `_loadInitialData` içindeki eksik `mounted` kontrolleri (`L213, 227, 239`) tamamlanır; sabit Türkçe okuma teması/buton etiketleri (`"BÖLÜM"`, `"Kağıt"`, `"Sepya"`, `"Gece"`) `AppLocalizations` kapsamına alınır; üst ilerleme çubuğu ekran genişliği yerine okuma sütunu genişliğine göre hesaplanır; 720–780px ideal okuma satır uzunluğu + klavye kısayolları (`←`/`→` bölüm geçişi) eklenir.
5. **`web_library_screen.dart` & `web_notification_screen.dart`:**
   - `web_library_screen`: Satır içi N+1 `FutureBuilder<DocumentSnapshot>(stories/{id})` çağrıları toplu sorgu/önbelleğe geçirilir; modal controller sızıntıları ve `Share.share` deprecation giderilir.
6. **`web_discussion_screen.dart`, `web_discussion_detail_screen.dart`, `web_codys_screen.dart`, `web_create_codys_screen.dart`:**
   - Sahte trend konuları (`'KarakterGelişimi'`) ve `commentController`/`FocusNode` sızıntıları giderilir; `web_codys_screen:726` `+` butonu mobil `CreateTeaserScreen` yerine `WebCreateCodysScreen`'i açar; `_getDummyTeasers` kaldırılır. `web_discussion_detail_screen:558` stream içi state mutasyonu kaldırılır.
7. **`web_chat_screen.dart`:**
   - Her rebuild'de sızan `FocusNode()` (`L1136`), tüm kullanıcılara basılan sahte "Çevrimiçi" etiketi (`L855`), mesaj gitmeden input temizleme (`L215`) ve rastgele `limit(30)` kullanıcı stream'i (`L1355`) düzeltilir; çift panelli masaüstü sohbet düzeni temizlenir.
8. **`web_profile_screen.dart`, `web_public_profile_screen.dart`, `web_settings_screen.dart`, `web_admin_screen.dart`:**
   - `web_profile_screen`: 10 controller sızıntısı ve eksik `try/catch` düzeltilir. `web_public_profile_screen`: Sosyal linklere gerçek URL başlatma bağlanır, tüm navigasyon Web muadillerine yönlendirilir. `web_settings_screen`: İçindeki 11 mobil ekran push'u Web diyalog/sayfalarına dönüştürülür, şifre onayındaki donma/controller sızıntısı kapatılır. `web_admin_screen`: 6 controller sızıntısı, `_isFixingData` `try/finally` ve boş `onPickLogo: () {}` giderilir.
9. **`web_create_story_modal.dart`, `web_write_screen.dart`, `web_story_dashboard_screen.dart`, `web_story_editor_screen.dart`:**
   - `web_write_screen`: Light Mode'da `#14141E` üzerine beyaz metin çıkaran renk hataları `CodexTokens`'a alınır; sabit Türkçe rozetler (`"TASLAK"`, `"YAYINDA"`) l10n'a taşınır; hikaye silme işlemi alt koleksiyonları da temizleyen Cloud Function'a bağlanır.
   - `web_story_dashboard_screen`: `build()` içi `titleController`/`blurbController` sızıntısı ve ölü `write/web_story_dashboard_screen.dart` barrel dosyası temizlenir. `web_story_editor_screen`: Masaüstü genişlikte `MobileToolbar` yerine temiz masaüstü üst biçimlendirme araç çubuğu uyarlanır.

---

## 8. UYGULAMA YOL HARİTASI (TEK FAZ KURALI — FAZ FAZ PLAN)

> **KESİN UYGULAMA KURALI:** Kullanıcı aksini söylemedikçe aynı anda yalnızca **BİR FAZ** uygulanır. Her faz sonunda derleme/analiz (`flutter analyze`) ve ilgili doğrulamalar yapılarak kullanıcı onayına sunulur, ardından bir sonraki faza geçilir.

### FAZ 1 — Kritik Çökmeler, Veri Kaybı Bugları ve Güvenlik/Ekonomi Yamaları (Acil Onarım)
- **Hedefler:** Uygulamadaki anlık çökmeleri, veri/bölüm kaybını ve açık ekonomi/paywall açıklarını kapatmak.
- **Kapsam:**
  - `lib/screens/reading_screen.dart` (L121, 233, 578-590 içerik yükleme + `EditorState?` null güvenliği + `_scrollProgressNotifier.dispose`), `paragraph_with_comments.dart` (`comment`/`selection` şema birleştirme).
  - `lib/screens/premium_screen.dart` (`l10n` `UnimplementedError` çökmesi).
  - `lib/widgets/writer/author_story_card.dart` & `write_screen.dart` (`+ Bölüm` dönüş kaybı), `edit_story_modal.dart` (`storyFormat` düzeltmesi), `podcast_studio_screen.dart` (`_recordingSeconds` ayrı tutulması + subscription dispose).
  - `lib/screens/interactive_story_reader_screen.dart` (`tips` coin kesintisi) & `interactive_story_dashboard_screen.dart` & `character_relation_map.dart` (döngü / `visited` koruması), `factions_tab.dart` & `analytics_card.dart` (`flex > 0` & `num.toDouble()`).
  - `lib/screens/wallet_screen.dart` & `admin_withdrawals_tab.dart` (`paymentInfo`/`iban` hizalaması) & `admin_screen.dart` (FAB tab index `7`).
  - `lib/widgets/Banner_Ad_Widget.dart` -> `banner_ad_widget.dart` yeniden adlandırma ve 5 importun düzeltilmesi (macOS/Linux derleme garantisi).
- **Kabul Kriteri:** `flutter analyze` uyarılarında hedeflenen hatalar kalkar; okuma, yazma, seslendirme, cüzdan çekim ve premium ekranlarında veri kaybı/çökme yaşanmaz.

### FAZ 2 — Google Sign-In, Apple Sign-In ve Post-Auth Zincirinin Onarımı
- **Hedefler:** Tüm platformlarda (Android Debug/Release/Play Store, iOS/TestFlight, Web) Google ve Apple girişinin hatasız çalışması.
- **Kapsam:**
  - `web/index.html:330` (`authDomain: "codex-dd290.firebaseapp.com"`) ve `web/firebase-messaging-sw.js` (`codex-dd290` config) düzeltilip canlı Web Hosting'in (`codexstories.com` / `codex-dd290.web.app`, şu an `2026-11-01 13:44:44` yayınıyla kırık dosyaları sunuyor) yeniden dağıtılması.
  - Android Play App Signing / Upload Keystore / Windows & Mac Debug **SHA-1 & eksik `SHA_256`** tamamlaması, Firebase Console Auth Google/Apple Sign-in method ve macOS `com.example.hikayeUygulamasi` / 3× Android app satırı doğrulaması + ardından `google-services.json` / `GoogleService-Info.plist` / CI Secret senkronizasyonu + `android/settings.gradle.kts` & `build.gradle.kts` plugin sürüm hizalaması.
  - `lib/services/auth_service.dart`, `auth_screen.dart`, `login_dialog.dart`, `social_auth_buttons.dart`, `profile_check_wrapper.dart`, `settings_service.dart`, `auth_header.dart`: `_ensureFullUserProfile` hata yönetimi ve `allocateJoinIndex` sıra düzeltmesi; `firestore.rules:80` eski `email`/`birthDate` çakışmasının çözülmesi; Apple Sign-In'in Android'de gizlenmesi (veya `webAuthenticationOptions`) + `appleGirisHatasiE` l10n hata mesajı düzeltmesi; `AuthHeader` renk düzeltmesi.
- **Kabul Kriteri:** Android, iOS ve Web'de Google/Apple ile yeni ve mevcut hesaplarla sıfır `permission-denied` / `ApiException` ile profil açılışı ve oturum yenilemesi.

### FAZ 3 — AdMob Reklam Altyapısı, `app-ads.txt`, UMP/ATT ve Banner/Interstitial Onarımı
- **Hedefler:** Android ve iOS cihazlarda banner, interstitial ve uyumlu reklamların politika uyumlu ve yüksek dolulukla görünmesi.
- **Kapsam:**
  - `web/app-ads.txt` oluşturulup canlı Hosting'e dağıtılması (şu an `codex-dd290.web.app/app-ads.txt` ve `codexstories.com/app-ads.txt` `text/html` dönüyor), `firebase.json` hosting doğrulaması, `developer_site/index.html:434` düzeltmesi, canlı iOS/macOS plist `IS_ADS_ENABLED` kontrolü.
  - `lib/main.dart:425-487` (UMP timeout yarışı & gerçek init başarısına bağlı `adSdkReady`) ve `ios/Runner/AppDelegate.swift` (`applicationState == .active` ATT kontrolü), `ios/Runner/Info.plist` (`SKAdNetworkItems`), `ios/Runner/PrivacyInfo.xcprivacy`.
  - `lib/widgets/banner_ad_widget.dart` (`AppConfig.adsEnabled` & `!premium.isActive` yükleme öncesi guard, `didUpdateWidget`, hata telemetrisi, boş yükseklik çökertme), `lib/widgets/native_ad_widget.dart` (kaldırılması veya ayrı Native Unit ID + Android/iOS `NativeAdFactory` kaydı), `ReadingScreen` görünür banner + Premium interstitial koruması, `MatchAdCard` adaptif ölçü.
- **Kabul Kriteri:** Test cihazı ID'leri ve üretim derlemesinde gerçek banner/interstitial gösterimi; Premium kullanıcılara sıfır gizli reklam isteği.

### FAZ 4 — Firebase Güvenlik Kuralları, İndeksler, Storage, Çift DB & Cloud Functions Sertleştirme
- **Hedefler:** Tüm `PERMISSION_DENIED` servis hatalarını, sahtecilik/IAP/ücretli bölüm açıklarını, indeks uyumsuzluğu/eksiklerini ve çift Firestore DB (`nam5` vs `eur3`) / yedeksiz üretim riskini kapatmak; maliyeti %70+ düşürecek altyapıyı hazırlamak.
- **Kapsam:**
  - `firestore.rules`: Açık `users` / `collections` / ücretli `chapters` okuma açıklarının kapatılması; eksik kuralların (`reading_days`, `stories/.../voice_notes`, `family_trees/.../members`) eklenmesi; client-stat forgery / cross-user counter açıklarının kapatılması; `isAdmin()` Custom Claims'e geçirilip OR sırasının düzeltilmesi.
  - `firestore.indexes.json`: Önce canlıda bulunan ancak yerelde eksik 4 bileşik indeksin (`chats`, `events`, 2× `stories` `createdAt DESC`) yerel dosyaya aktarılması (deploy sırasında silinmemesi için), ardından hem yerelde hem canlıda eksik/ters kalan tüm indekslerin (`stats.views DESC`, `stats.likes DESC`, `collections`, `discussions`, `user_feedback`, `gift_transactions`, `narrations`, `purchases`, `voice_notes`, `transactions` ve `collectionGroup` `narrations`) düzeltilmesi.
  - `storage.rules`: Sahiplik, boyut/MIME doğrulaması, silme (`request.resource != null`) ve catch-all açığının kapatılması.
  - `firebase.json` & `functions/index.js` & Veritabanı Güvenliği: `firebase.json:27` konumunun asıl canlı `(default)` (`nam5`, `STANDARD`) veritabanıyla hizalanması (`us-central1` Functions zaten `nam5` ile aynı kıtada olduğu için Avrupa'ya taşınmamalı), parantezsiz ikinci `databases/default` (`eur3`, `ENTERPRISE`) veritabanının kullanım/maliyet açısından denetlenip gerekmiyorsa temizlenmesi, `(default)` üzerinde PITR / Silme Koruması / Yedekleme planının açılması; Google Play fiş doğrulaması + AdMob SSV/limitler, `chapters` sıralama tekilleştirmesi (`order`), toplu bildirim ve temizlik fonksiyonları, `home_feed_{lang}` & `category_counts` zamanlanmış ön-derleyicisi.
- **Kabul Kriteri:** Tüm indeksler yerel/canlı senkron ve aktif; `(default)` DB korumalı ve yedekli; IAP ve paywall açıkları kapalı; kırık 15 servis kural çakışmasından arınmış.

### FAZ 5 — Önbellek Birleştirme, Dinleyici Temizliği ve Kota/Performans Mühendisliği (%70+ Read Azaltma & 120 FPS)
- **Hedefler:** Soğuk başlangıcı hızlandırmak, Firestore okuma/yazma sayısını %70–85 kısmak, bellek sızıntılarını ve GPU blur/animasyon jank'ini sıfırlamak.
- **Kapsam:**
  - `AppDatabase` + `HiveCacheService` + `PreloadService` + `FirestoreHelper` (TTL + in-flight deduplication + 500ms yarışının kaldırılması), `ChatMessageAdapter` 16 alan düzeltmesi.
  - Tekil `currentUserProvider` & statik `app_config/bootstrap` cache (dağınık `.snapshots()` ve 58 `.count()` sorgusunun kaldırılması); `NewMessageSearchScreen`, `ReactionService`, `ChapterListView`, `StoryWorldService`, `FollowListScreen`, `GlobalAudioPlayer` (60sn sync), `ReadingActivityService` (5dk flush) ve `SyncService` (6-12s aralık) optimizasyonu.
  - Tüm `dispose()` / `StreamSubscription` / `Timer` / `FocusNode` sızıntılarının kapatılması; listedeki ve tam ekrandaki ağır `BackdropFilter` ve `AuthorAvatar` / `TimelineTab` / `CinematicPosterCard` / `AnimatedCodyButton` animasyon katillerinin kaldırılması; `SmartAutoScrollController` 120Hz delta-time düzeltmesi; `CodexCachedImage` (`memCacheWidth`) geçişi.
- **Kabul Kriteri:** Firestore okuma/yazma profilinde %70+ düşüş; DevTools'da sıfır sızıntı ve akıcı 60/120 FPS kaydırma.

### FAZ 6 — Ölü Kod Temizliği, Özellik Sadeleştirmesi, Sahte Veri Tasfiyesi ve L10n Onarımı
- **Hedefler:** Kod tabanını ~35–40 ölü/mükerrer dosya ve sahte/şişkin modüllerden arındırmak.
- **Kapsam:**
  - Bölüm 4.5'teki doğrulanmış ölü dosyaların (mobil V1 okuyucu/stüdyo/sohbet + 10 ölü Web dosyası + yetim widget'lar) ve kullanılmayan `pubspec.yaml` paketlerinin temizlenmesi; `Banner_Ad_Widget` + `flutter analyze` 1.237 uyarısının sıfırlanması (`.withValues(alpha:)`, `SharePlus`, vb.).
  - Tüm sahte veri jeneratörlerinin (`AnalyticsCard` `hashCode`, `ParagraphHeatmapView`, `_getDummyTeasers`, sahte trend etiketleri, sahte varlık/fısıltı widget'ları, `picsum.photos` varsayılanları) kaldırılıp gerçek boş/hata durumlarıyla değiştirilmesi.
  - Özellik sadeleştirmesi: Tinder-benzeri Match & kırık WebRTC Voice Overlay tasfiyesi, `CoinStore + Premium` / `Subscribers + MySubscriptions` / `Library + ReadingHistory` birleştirilmesi, sabit Türkçe ve bozuk L10n (`appleGirisHatasiE`, `addCoAuthor`, `newPartition`) anahtarlarının temizlenmesi.
- **Kabul Kriteri:** `flutter analyze` temiz (0 error, ~0 warning); sadece gerçek veri ve çekirdek editoryal değer odaklı ürün kapsamı.

### FAZ 7 — Birleşik Dark/Light Tasarım Sistemi (`CodexTokens`) ve Mobil UI/UX Yeniden Tasarımı
- **Hedefler:** Tüm mobil ekranları modern, tutarlı Dark ("Midnight Paper") ve Light ("Warm Editorial") temalarıyla yenilemek.
- **Kapsam:**
  - `lib/theme/app_theme.dart` (`CodexTokens`), `main.dart:617-619` gerçek Light/Dark/System tema seçimi, `CodexCachedImage`/`CodexAvatar`, mevcut `skeleton_loaders.dart` iskeletlerinin tüm ekranlara bağlanması.
  - Bölüm 7.2 ve 7.3'teki tüm mobil ekranların (*MainShell, 6-raflı HomeView, Cody's Feed, Keşif/Arama, Birleşik Kütüphane, StoryDetail, Odak Okuma Tuvali, Narration Player, StoryWorld, İnteraktif, Write/Create/Dashboard/Editor/Podcast, Profil, Ayarlar, Mağaza/Cüzdan, Sohbet/Kulüpler, Admin*) adım adım uygulanması.
- **Kabul Kriteri:** Açık ve koyu temalarda %100 okunabilirlik, tek görsel kimlik ve tutarlı hiyerarşi.

### FAZ 8 — Web Platformu Mimari Bütünlüğü (`WebAppShell`) ve Masaüstü UI/UX Yenilemesi
- **Hedefler:** Web'deki mobil ekran sızıntılarını, Light-mode okunmazlığını ve kopyalanmış kabuk kodlarını tamamen çözmek.
- **Kapsam:**
  - Kalıcı `WebAppShell` + tembel sekme aktivasyonu, tüm mobil `Navigator.push` sızıntılarının Web rotalarına çevrilmesi, `package:web` geçişi.
  - Bölüm 7.4'teki tüm Web ekranlarının (`WebHome`, `WebExplore` arama düzeltmesi dahil, `WebStoryDetail` `profilePic` & SEO dahil, `WebReading` klavye/sütun düzeni, `WebLibrary`, `WebDiscussion`, `WebCodys`, `WebChat`, `WebProfile/Settings/Admin`, `WebWrite/Dashboard/Editor`) yeni `CodexTokens` ile yenilenmesi ve Web `build/web` doğrulaması.
- **Kabul Kriteri:** Masaüstü ve mobil web kırılım noktalarında Light/Dark kusursuz çalışan, mobil ekrana düşmeyen bağımsız Web deneyimi.
