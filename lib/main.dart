import 'dart:async' show Completer, unawaited;
import 'dart:isolate' show ReceivePort;
import 'dart:ui' show IsolateNameServer, PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart' show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:image_picker_android/image_picker_android.dart';
import 'package:image_picker_platform_interface/image_picker_platform_interface.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:appflowy_editor/appflowy_editor.dart';
import 'package:app_links/app_links.dart';
import 'package:timeago/timeago.dart' as timeago;

import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'firebase_options.dart';
import 'screens/story_detail_screen.dart';
import 'screens/discussion_detail_screen.dart';
import 'screens/chat/chat_detail_screen.dart';
import 'screens/chat/channels/channel_chat_screen.dart';
import 'screens/notification_screen.dart';
import 'screens/public_profile_screen.dart';
import 'screens/profile_check_wrapper.dart';
import 'services/notification_service.dart';
import 'services/smart_retention_notification_service.dart';
import 'services/app_config_service.dart';
import 'services/ad_helper.dart';
import 'services/music_service.dart';
import 'services/home_widget_service.dart';
import 'screens/reading_screen.dart';

import 'database/app_database.dart';
import 'services/preload_service.dart';
import 'services/sync_service.dart';
import 'services/hive_cache_service.dart';
import 'package:codex_app/models/chat_message_adapter.dart';
import 'package:codex_app/models/chat_summary_adapter.dart';

import 'theme/app_theme.dart';
import 'theme/mobile_folio_theme.dart';
import 'providers/theme_mode_provider.dart';
import 'providers/locale_provider.dart';
import 'utils/web_url_helper.dart';
import 'utils/fallback_localization_delegates.dart';

final audioPlayerProvider = Provider((ref) => MusicService.instance);
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

// Global flag to track if Firebase initialized successfully
bool _firebaseInitialized = false;

/// Smooth scroll behavior for desktop web enabling mouse drag and fluid trackpad/wheel gestures
class _WebSmoothScrollBehavior extends MaterialScrollBehavior {
  const _WebSmoothScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.trackpad,
        PointerDeviceKind.stylus,
      };
}

// Global flag: true once MobileAds SDK has finished initializing
final ValueNotifier<bool> adSdkReady = ValueNotifier(false);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb) {
    WebUrlHelper.initUrlStrategy();
  } else {
    // Google Play Fotoğraf ve Video İzinleri Politikası uyumu: Android Photo Picker zorunlu kullanımı
    final ImagePickerPlatform imagePickerImplementation =
        ImagePickerPlatform.instance;
    if (imagePickerImplementation is ImagePickerAndroid) {
      imagePickerImplementation.useAndroidPhotoPicker = true;
    }
  }

  // Android 15+ edge-to-edge support (no deprecated system bar color APIs)
  if (!kIsWeb) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  }

  // Register timeago locales
  timeago.setLocaleMessages('tr', timeago.TrMessages());
  timeago.setLocaleMessages('en', timeago.EnMessages());
  timeago.setLocaleMessages('de', timeago.DeMessages());
  timeago.setLocaleMessages('fr', timeago.FrMessages());
  timeago.setLocaleMessages('es', timeago.EsMessages());
  timeago.setLocaleMessages('ru', timeago.RuMessages());
  timeago.setLocaleMessages('zh', timeago.ZhMessages());
  timeago.setLocaleMessages('ar', timeago.ArMessages());

  // 5. Start the app immediately - don't wait for other services
  runApp(
    ProviderScope(
      child: const MyApp(),
    ),
  );
}

void _handleNotificationData(
  Map<String, dynamic> data, {
  String? fallbackTitle,
  int retryAttempt = 0,
}) {
  if (data.isEmpty) return;
  final nav = navigatorKey.currentState;
  if (nav == null) {
    if (retryAttempt < 3) {
      Future.delayed(
        const Duration(milliseconds: 500),
        () => _handleNotificationData(
          data,
          fallbackTitle: fallbackTitle,
          retryAttempt: retryAttempt + 1,
        ),
      );
    }
    return;
  }

  final String type = (data['type'] ?? '').toString().trim();
  final String relatedId = (data['relatedId'] ?? '').toString().trim();
  final String title =
      (data['_title'] ?? data['title'] ?? fallbackTitle ?? 'Codex')
          .toString();

  if (type == 'chat') {
    final String chatId =
        (data['chatId'] ?? '').toString().trim().isNotEmpty
            ? data['chatId'].toString().trim()
            : relatedId;
    if (chatId.isNotEmpty) {
      nav.push(
        MaterialPageRoute(
          builder: (context) => ChatDetailScreen(
            chatId: chatId,
            otherUserId: (data['userId'] ?? data['senderId'] ?? '').toString(),
            otherUserName: title.isNotEmpty ? title : 'Kullanıcı',
            otherUserImg:
                (data['senderImg'] ?? data['userImage'] ?? '').toString(),
          ),
        ),
      );
      return;
    }
  }

  const storyTypes = {
    'story',
    'like',
    'comment',
    'inline_comment',
    'chapter',
    'new_chapter',
    'new_story',
    'story_like',
    'library_add',
    'gift',
    'gift_chapter',
    'co_author_invite',
    'like_comment',
  };

  final String storyId =
      (data['storyId'] ?? '').toString().trim().isNotEmpty
          ? data['storyId'].toString().trim()
          : (storyTypes.contains(type) ? relatedId : '');

  if (storyId.isNotEmpty) {
    nav.push(
      MaterialPageRoute(
        builder: (context) => StoryDetailScreen(
          storyId: storyId,
          storyTitle: (data['storyTitle'] ?? title).toString(),
          imageUrl: (data['storyImg'] ?? data['coverUrl'] ?? '').toString(),
        ),
      ),
    );
    return;
  }

  if (type == 'follow') {
    final String profileUserId =
        (data['senderId'] ?? data['userId'] ?? relatedId).toString().trim();
    if (profileUserId.isNotEmpty) {
      nav.push(
        MaterialPageRoute(
          builder: (context) => PublicProfileScreen(userId: profileUserId),
        ),
      );
      return;
    }
  }

  nav.push(
    MaterialPageRoute(
      builder: (context) => const NotificationScreen(),
    ),
  );
}

void _handleNotificationClick(RemoteMessage message) {
  _handleNotificationData(
    Map<String, dynamic>.from(message.data),
    fallbackTitle: message.notification?.title,
  );
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});
  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> with WidgetsBindingObserver {
  bool _configLoaded = false;
  bool _isInitialized = false;
  bool _adsInitStarted = false;
  bool _precachedImages = false;
  bool? _lastOverlayIsDark;
  User? _currentUser;
  late AppLinks _appLinks;
  ReceivePort? _foregroundPort;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    NotificationService.onNotificationTap = (data) {
      _handleNotificationData(data);
    };
    _registerForegroundIsolate();
    _initializeApp();
    _initDeepLinks();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed &&
        _firebaseInitialized &&
        FirebaseAuth.instance.currentUser != null) {
      NotificationService.saveTokenToDatabase();
      NotificationService.resetBadgeCount();
    }
  }

  void _registerForegroundIsolate() {
    if (kIsWeb) return;
    try {
      IsolateNameServer.removePortNameMapping(SyncService.foregroundIsolatePortName);
      _foregroundPort = ReceivePort();
      IsolateNameServer.registerPortWithName(
        _foregroundPort!.sendPort,
        SyncService.foregroundIsolatePortName,
      );
    } catch (_) {}
  }

  @override
  void dispose() {
    if (!kIsWeb) {
      try {
        IsolateNameServer.removePortNameMapping(SyncService.foregroundIsolatePortName);
      } catch (_) {}
      _foregroundPort?.close();
      _foregroundPort = null;
    }
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangePlatformBrightness() {
    super.didChangePlatformBrightness();
    // Rebuild so ThemeMode.system picks up the new OS brightness instantly.
    if (mounted) setState(() {});
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_precachedImages) {
      _precachedImages = true;
      // Precache critical images once during startup instead of on every dependency change
      precacheImage(const AssetImage('assets/images/logo1.png'), context);
      precacheImage(const AssetImage('assets/images/duet_badge.jpg'), context);
    }
  }

  Future<void> _initDeepLinks() async {
    _appLinks = AppLinks();

    // Check initial link
    final initialUri = await _appLinks.getInitialLink();
    if (initialUri != null) {
      _handleDeepLink(initialUri);
    }

    // Listen to link changes
    _appLinks.uriLinkStream.listen((uri) {
      _handleDeepLink(uri);
    });
  }

  void _handleDeepLink(Uri uri) {
    final path = uri.path.toLowerCase().trim();
    final segments = uri.pathSegments;
    final qp = uri.queryParameters;

    if (uri.scheme == 'codexapp' && uri.host == 'channel') {
      if (segments.isNotEmpty) {
        _navigateToChannel(segments.last);
      }
      return;
    }
    if (uri.scheme == 'codexapp' && uri.host == 'read') {
      if (segments.length >= 2) {
        _navigateToReading(segments[0], segments[1]);
      }
      return;
    }

    if (path.startsWith('/story')) {
      final storyId = qp['id'] ?? (segments.length > 1 ? segments[1] : null);
      if (storyId != null && storyId.isNotEmpty) {
        _navigateToStory(storyId);
      }
    } else if (path.startsWith('/read')) {
      final storyId = qp['storyId'] ?? (segments.length > 1 ? segments[1] : null);
      final chapterId =
          qp['chapterId'] ?? (segments.length > 2 ? segments[2] : null);
      if (storyId != null &&
          storyId.isNotEmpty &&
          chapterId != null &&
          chapterId.isNotEmpty) {
        _navigateToReading(storyId, chapterId);
      }
    } else if (path.startsWith('/user') ||
        (path.startsWith('/profile') &&
            (segments.length > 1 || qp.containsKey('id')))) {
      final userParam = qp['id'] ?? (segments.length > 1 ? segments[1] : null);
      if (userParam != null && userParam.isNotEmpty) {
        _navigateToPublicUser(userParam);
      }
    } else if (path.startsWith('/discussion') || path.startsWith('/post')) {
      final postId = qp['id'] ?? (segments.length > 1 ? segments[1] : null);
      if (postId != null && postId.isNotEmpty) {
        navigatorKey.currentState?.push(
          MaterialPageRoute(builder: (_) => DiscussionDetailScreen(postId: postId)),
        );
      }
    }
  }

  Future<void> _navigateToStory(String storyId) async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection('stories')
          .doc(storyId)
          .get();
      final data = doc.data() ?? {};
      navigatorKey.currentState?.push(
        MaterialPageRoute(
          builder: (_) => StoryDetailScreen(
            storyId: storyId,
            storyTitle: (data['title'] ?? '').toString(),
            imageUrl: (data['coverUrl'] ?? data['img'] ?? '').toString(),
          ),
        ),
      );
    } catch (e) {
      debugPrint("Story deep link error: $e");
    }
  }

  Future<void> _navigateToPublicUser(String idOrUsername) async {
    String resolvedId = idOrUsername;
    try {
      final direct = await FirebaseFirestore.instance
          .collection('users')
          .doc(idOrUsername)
          .get();
      if (!direct.exists) {
        final clean = idOrUsername.replaceFirst(RegExp(r'^@+'), '');
        final candidates = <String>{
          idOrUsername,
          clean,
          '@$clean',
          clean.toLowerCase(),
          '@${clean.toLowerCase()}',
        }.toList();
        final snap = await FirebaseFirestore.instance
            .collection('users')
            .where('username', whereIn: candidates.take(10).toList())
            .limit(1)
            .get();
        if (snap.docs.isNotEmpty) {
          resolvedId = snap.docs.first.id;
        }
      }
    } catch (e) {
      debugPrint("User deep link resolve error: $e");
    }
    navigatorKey.currentState?.push(
      MaterialPageRoute(
        builder: (_) => PublicProfileScreen(userId: resolvedId),
      ),
    );
  }

  Future<void> _navigateToChannel(String channelId) async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection('channels')
          .doc(channelId)
          .get();
      if (doc.exists) {
        final data = doc.data()!;
        navigatorKey.currentState?.push(MaterialPageRoute(
          builder: (_) => ChannelChatScreen(
            channelId: channelId,
            channelName: data['name'] ?? 'Channel',
            channelImage: data['imageUrl'] ?? '',
            ownerId: data['ownerId'] ?? '',
          ),
        ));
      }
    } catch (e) {
      debugPrint("Deep link error: $e");
    }
  }

  Future<void> _navigateToReading(String storyId, String chapterId) async {
    try {
      final storyDoc = await FirebaseFirestore.instance
          .collection('stories')
          .doc(storyId)
          .get();
      final chapterDoc = await FirebaseFirestore.instance
          .collection('stories')
          .doc(storyId)
          .collection('chapters')
          .doc(chapterId)
          .get();

      if (storyDoc.exists && chapterDoc.exists) {
        final storyData = storyDoc.data() ?? {};
        final chapterData = chapterDoc.data() ?? {};

        navigatorKey.currentState?.push(MaterialPageRoute(
          builder: (_) => ReadingScreen(
            storyId: storyId,
            chapterId: chapterId,
            chapterTitle: chapterData['title'] ?? '',
            storyTitle: storyData['title'] ?? '',
            chapterIndex: (chapterData['index'] as num?)?.toInt() ?? 0,
            imageUrl: storyData['coverUrl'] ?? '',
            authorId: storyData['authorId'] ?? '',
            authorName: storyData['authorName'] ?? '',
          ),
        ));
      }
    } catch (e) {
      debugPrint("Reading deep link error: $e");
    }
  }

  Future<void> _initializeApp() async {
    try {
      // 1. Initialize Hive FIRST (Critical for AppDatabase and HiveCacheService)
      await Hive.initFlutter().timeout(
        const Duration(seconds: 5),
        onTimeout: () => debugPrint("⚠️ Hive.initFlutter() timed out"),
      );

      // Register Hive Adapters (Using higher IDs to avoid collision with AppDatabase 0-3)
      if (!Hive.isAdapterRegistered(10)) {
        Hive.registerAdapter(ChatMessageAdapter());
      }
      if (!Hive.isAdapterRegistered(11)) {
        Hive.registerAdapter(ChatSummaryAdapter());
      }

      // 2. Parallel Initialization: Firebase & Database & Hive
      if (!_firebaseInitialized) {
        await Future.wait([
          // Firebase with retry logic
          () async {
            if (Firebase.apps.isNotEmpty) {
              _firebaseInitialized = true;
              return;
            }
            for (int i = 0; i < 3; i++) {
              try {
                await Firebase.initializeApp(
                    options: DefaultFirebaseOptions.currentPlatform);
                _firebaseInitialized = true;
                break;
              } on FirebaseException catch (e) {
                if (e.code == 'duplicate-app') {
                  _firebaseInitialized = true;
                  break;
                }
                debugPrint("Firebase init attempt ${i + 1} failed: $e");
                if (i < 2) {
                  await Future.delayed(Duration(milliseconds: 300 * (i + 1)));
                }
              } catch (e) {
                if (e.toString().contains('duplicate-app')) {
                  _firebaseInitialized = true;
                  break;
                }
                debugPrint("Firebase init attempt ${i + 1} failed: $e");
                if (i < 2) {
                  await Future.delayed(Duration(milliseconds: 300 * (i + 1)));
                }
              }
            }
          }(),
          // Database — isolated error handling
          () async {
            try {
              await AppDatabase.initialize();
            } catch (e) {
              debugPrint("❌ AppDatabase error: $e");
            }
          }(),
          // Screen cache service — isolated error handling
          () async {
            try {
              await HiveCacheService.initialize();
            } catch (e) {
              debugPrint("❌ HiveCacheService error: $e");
            }
          }(),
        ]).timeout(
          const Duration(seconds: 10),
          onTimeout: () {
            debugPrint("⚠️ Initialization Future.wait timed out");
            return [];
          },
        );
      }

      // Sync home screen widget without blocking splash exit
      unawaited(HomeWidgetService.instance.updateWidgetData().catchError((_) {}));

      // Check auth state - only if Firebase is available
      if (!_firebaseInitialized) {
        debugPrint("Firebase başlatılamadı - Auth atlanıyor");
        return;
      }

      // 2. Load critical data in background (NON-BLOCKING)
      PreloadService.loadCriticalData().whenComplete(() {
        _initBackgroundServices();
      });

      // Load config in background
      _loadConfig();

      try {
        _currentUser = FirebaseAuth.instance.currentUser;

        // Listen for future auth changes (Reactive)
        FirebaseAuth.instance.authStateChanges().listen((user) {
          if (user != null) {
            NotificationService.saveTokenToDatabase();
          }
          if (mounted) {
            setState(() => _currentUser = user);
          }
        });
      } catch (e) {
        debugPrint("Auth durumu kontrol hatası: $e");
      }
    } catch (e) {
      debugPrint("❌ CRITICAL: _initializeApp failed: $e");
    } finally {
      // GUARANTEE: Always set _isInitialized to true so we escape the splash screen
      if (mounted) {
        setState(() => _isInitialized = true);
      }
      if (!kIsWeb && !_adsInitStarted) {
        _adsInitStarted = true;
        Future.delayed(
          const Duration(milliseconds: 600),
          _initializeAdsWithPrivacyConsent,
        );
      }
    }
  }

  void _loadConfig() {
    try {
      FirebaseFirestore.instance
          .collection('app_config')
          .doc('general')
          .snapshots()
          .listen((doc) {
        if (doc.exists && doc.data() != null) {
          AppConfig.updateConfigFromMap(doc.data()!);
        }
        if (mounted) {
          setState(() {
            _configLoaded = true;
          });
        }
      }, onError: (e) {
        debugPrint("Config dinleme hatası: $e");
        if (mounted && !_configLoaded) {
          setState(() => _configLoaded = true);
        }
      });
    } catch (e) {
      debugPrint("Config yükleme hatası: $e");
      if (mounted) {
        setState(() => _configLoaded = true);
      }
    }
  }

  /// Legacy callback kept for the many call sites that still expect a simple
  /// VoidCallback. Cycles light↔dark; users wanting `system` use the settings
  /// dialog which calls [themeModeProvider]'s notifier directly.
  void toggleTheme() {
    ref.read(themeModeProvider.notifier).toggleLightDark();
  }

  Future<void> _initializeAdsWithPrivacyConsent() async {
    // 1. Google UMP (EEA/UK GDPR rıza formu kontrolü)
    // Yalnızca UMP bilgi güncellemesine zaman aşımı uygula; kullanıcı açık rıza
    // formunu okurken ATT veya MobileAds başlatılmasını tetikleme.
    try {
      final params = ConsentRequestParameters();
      final infoCompleter = Completer<bool>();
      ConsentInformation.instance.requestConsentInfoUpdate(
        params,
        () {
          if (!infoCompleter.isCompleted) infoCompleter.complete(true);
        },
        (error) {
          debugPrint(
            "⚠️ UMP consent update failed (${error.errorCode}): ${error.message}",
          );
          if (!infoCompleter.isCompleted) infoCompleter.complete(false);
        },
      );

      final infoUpdated = await infoCompleter.future
          .timeout(const Duration(seconds: 8), onTimeout: () => false);

      if (infoUpdated) {
        final formCompleter = Completer<void>();
        await ConsentForm.loadAndShowConsentFormIfRequired((formError) {
          if (formError != null) {
            debugPrint(
              "⚠️ UMP ConsentForm error (${formError.errorCode}): ${formError.message}",
            );
          }
          if (!formCompleter.isCompleted) formCompleter.complete();
        }).catchError((Object e) {
          debugPrint("⚠️ UMP ConsentForm exception: $e");
          if (!formCompleter.isCompleted) formCompleter.complete();
        });
        await formCompleter.future;
      }
    } catch (e) {
      debugPrint("⚠️ Consent flow error: $e");
    }

    // 2. iOS App Tracking Transparency (ATT - Apple Guideline 5.1.2)
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
      try {
        const attChannel = MethodChannel('com.codex.story.official/att');
        await attChannel
            .invokeMethod<int>('requestTrackingAuthorization')
            .timeout(const Duration(seconds: 60), onTimeout: () => null);
      } catch (e) {
        debugPrint("⚠️ iOS ATT request error: $e");
      }
    }

    // 3. Test cihaz yapılandırması ve Reklam SDK başlatma (yalnızca başarıda ready)
    await AdHelper.configureRequestConfiguration();
    var initialized = false;
    try {
      await MobileAds.instance
          .initialize()
          .timeout(const Duration(seconds: 10));
      initialized = true;
      debugPrint("✅ MobileAds SDK initialized.");
    } catch (e) {
      debugPrint("⚠️ MobileAds initialization error (retrying): $e");
      await Future<void>.delayed(const Duration(seconds: 4));
      try {
        await MobileAds.instance
            .initialize()
            .timeout(const Duration(seconds: 10));
        initialized = true;
        debugPrint("✅ MobileAds SDK initialized on retry.");
      } catch (e2) {
        debugPrint("❌ MobileAds retry initialization failed: $e2");
        AdHelper.recordAdFailure(
          placement: 'sdk_init',
          adUnitId: 'sdk_initialize',
          code: -1,
          message: e2.toString(),
        );
      }
    }
    if (initialized) {
      adSdkReady.value = true;
    }
  }

  void _initBackgroundServices() {
    // 1. Extended data - PHASE 2
    PreloadService.loadExtendedDataInBackground().catchError((e) {
      debugPrint("❌ Extended data loading error: $e");
    });

    // 2. Notification service & Retention tracking
    NotificationService.initialize().catchError((e) {
      debugPrint("Bildirim servisi hatası: $e");
    });
    if (!kIsWeb) {
      SmartRetentionNotificationService.recordAppOpen();
    }

    // 3. Background sync
    Future.delayed(const Duration(seconds: 10), () async {
      try {
        await SyncService.initializeBackgroundSync();
        SyncService.startNetworkListener();
      } catch (e) {
        debugPrint("⚠️ SyncService init error: $e");
      }
    });

    // 5. Handle initial notification
    try {
      FirebaseMessaging.instance.getInitialMessage().then((message) {
        if (message != null) {
          Future.delayed(const Duration(milliseconds: 500),
              () => _handleNotificationClick(message));
        }
      }).catchError((e) {
        debugPrint("Initial message hatası: $e");
      });

      FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationClick);
    } catch (e) {
      debugPrint("FCM listener hatası: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final platformBrightness =
        WidgetsBinding.instance.platformDispatcher.platformBrightness;
    final bool isDark = isDarkResolved(themeMode, platformBrightness);

    if (!kIsWeb && _lastOverlayIsDark != isDark) {
      _lastOverlayIsDark = isDark;
      SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
        systemNavigationBarIconBrightness:
            isDark ? Brightness.light : Brightness.dark,
      ));
    }

    final ThemeData resolvedLightTheme = kIsWeb
        ? AppTheme.lightTheme(AppConfig.primaryColor)
        : MobileFolioTheme.lightTheme();
    final ThemeData resolvedDarkTheme = kIsWeb
        ? AppTheme.darkTheme(AppConfig.primaryColor)
        : MobileFolioTheme.darkTheme();
    final Color splashBgColor = kIsWeb
        ? (isDark ? CodexTokens.dark.bgCanvas : CodexTokens.light.bgCanvas)
        : (isDark ? FolioTokens.dark.bgCanvas : FolioTokens.light.bgCanvas);

    if (!_isInitialized) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: resolvedLightTheme,
        darkTheme: resolvedDarkTheme,
        themeMode: themeMode,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          AppFlowyEditorLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          FallbackMaterialLocalizationsDelegate(),
          GlobalWidgetsLocalizations.delegate,
          FallbackWidgetsLocalizationsDelegate(),
          GlobalCupertinoLocalizations.delegate,
          FallbackCupertinoLocalizationsDelegate(),
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        localeResolutionCallback: (deviceLocale, supportedLocales) {
          if (deviceLocale != null) {
            for (var locale in supportedLocales) {
              if (locale.languageCode.toLowerCase() == deviceLocale.languageCode.toLowerCase()) {
                return locale;
              }
            }
          }
          return const Locale('en', '');
        },
        home: Scaffold(
          backgroundColor: splashBgColor,
          body: Center(
            child: Image.asset(
              'assets/images/logo1.png',
              width: 240,
              height: 240,
            ),
          ),
        ),
      );
    }

    final selectedLocale = ref.watch(localeProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appName,
      navigatorKey: navigatorKey,
      locale: selectedLocale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        AppFlowyEditorLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        FallbackMaterialLocalizationsDelegate(),
        GlobalWidgetsLocalizations.delegate,
        FallbackWidgetsLocalizationsDelegate(),
        GlobalCupertinoLocalizations.delegate,
        FallbackCupertinoLocalizationsDelegate(),
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      localeListResolutionCallback: (locales, supportedLocales) {
        if (locales != null && locales.isNotEmpty) {
          for (final userLocale in locales) {
            for (final supported in supportedLocales) {
              if (supported.languageCode.toLowerCase() == userLocale.languageCode.toLowerCase()) {
                return supported;
              }
            }
          }
        }
        return const Locale('en', '');
      },
      localeResolutionCallback: (deviceLocale, supportedLocales) {
        if (deviceLocale != null) {
          for (var locale in supportedLocales) {
            if (locale.languageCode.toLowerCase() == deviceLocale.languageCode.toLowerCase()) {
              return locale;
            }
          }
        }
        return const Locale('en', '');
      },
      theme: resolvedLightTheme,
      darkTheme: resolvedDarkTheme,
      themeMode: themeMode,
      scrollBehavior: kIsWeb ? const _WebSmoothScrollBehavior() : null,
      home: ProfileCheckWrapper(_currentUser?.uid, isDark, toggleTheme),
    );
  }
}
