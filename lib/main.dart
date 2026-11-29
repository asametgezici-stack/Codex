import 'dart:async' show Completer;
import 'dart:ui' show PointerDeviceKind;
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
import 'screens/chat/chat_detail_screen.dart';
import 'screens/chat/channels/channel_chat_screen.dart';
import 'screens/profile_check_wrapper.dart';
import 'services/notification_service.dart';
import 'services/smart_retention_notification_service.dart';
import 'services/app_config_service.dart';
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
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
      systemNavigationBarIconBrightness: Brightness.dark,
    ));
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

void _handleNotificationClick(RemoteMessage message) {
  if (message.data['type'] == 'chat') {
    navigatorKey.currentState?.push(MaterialPageRoute(
        builder: (context) => ChatDetailScreen(
              chatId: message.data['chatId'],
              otherUserId: message.data['userId'] ?? "",
              otherUserName: message.notification?.title ?? "Kullanıcı",
              otherUserImg: message.data['senderImg'] ??
                  "https://picsum.photos/150",
            )));
  } else if (message.data['type'] == 'story') {
    navigatorKey.currentState?.push(MaterialPageRoute(
        builder: (context) => StoryDetailScreen(
              storyId: message.data['storyId'],
              storyTitle: message.notification?.title ?? "Hikaye",
              imageUrl:
                  message.data['storyImg'] ?? "https://picsum.photos/150",
            )));
  }
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});
  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> with WidgetsBindingObserver {
  // Resolved brightness flag retained for backward compatibility with the many
  // widgets that still expect a `bool isDarkMode` parameter. Source of truth is
  // [themeModeProvider]; this is recomputed on every build.
  bool _isDarkMode = false;
  bool _configLoaded = false;
  bool _isInitialized = false;
  bool _adsInitStarted = false;
  User? _currentUser;
  late AppLinks _appLinks;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeApp();
    _initDeepLinks();
  }

  @override
  void dispose() {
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
    // Precache critical images during splash
    precacheImage(const AssetImage('assets/images/logo1.png'), context);
    precacheImage(const AssetImage('assets/images/duet_badge.jpg'), context);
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
    if (uri.scheme == 'codexapp' && uri.host == 'channel') {
      if (uri.pathSegments.isNotEmpty) {
        final channelId = uri.pathSegments.last;
        _navigateToChannel(channelId);
      }
    } else if (uri.scheme == 'codexapp' && uri.host == 'read') {
      final segments = uri.pathSegments;
      if (segments.length >= 2) {
        _navigateToReading(segments[0], segments[1]);
      }
    }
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
          // Home widget data sync
          () async {
            try {
              await HomeWidgetService.instance.updateWidgetData();
            } catch (_) {}
          }(),
        ]).timeout(
          const Duration(seconds: 10),
          onTimeout: () {
            debugPrint("⚠️ Initialization Future.wait timed out");
            return [];
          },
        );
      }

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
    try {
      // 1. Google UMP (EEA/UK GDPR rıza formu kontrolü)
      final params = ConsentRequestParameters();
      final completer = Completer<void>();
      ConsentInformation.instance.requestConsentInfoUpdate(
        params,
        () async {
          try {
            await ConsentForm.loadAndShowConsentFormIfRequired((formError) {
              if (formError != null) {
                debugPrint("⚠️ UMP ConsentForm error: ${formError.message}");
              }
            });
          } catch (e) {
            debugPrint("⚠️ UMP ConsentForm exception: $e");
          } finally {
            if (!completer.isCompleted) completer.complete();
          }
        },
        (error) {
          debugPrint("⚠️ UMP consent update failed: ${error.message}");
          if (!completer.isCompleted) completer.complete();
        },
      );
      await completer.future.timeout(const Duration(seconds: 6), onTimeout: () {});
    } catch (e) {
      debugPrint("⚠️ Consent flow error: $e");
    }

    // 2. iOS App Tracking Transparency (ATT - Apple Guideline 5.1.2)
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
      try {
        const attChannel = MethodChannel('com.codex.story.official/att');
        await attChannel
            .invokeMethod<int>('requestTrackingAuthorization')
            .timeout(const Duration(seconds: 15), onTimeout: () => null);
      } catch (e) {
        debugPrint("⚠️ iOS ATT request error: $e");
      }
    }

    // 3. Reklam SDK'sını başlat (başarısız olursa bir kez tekrar dene)
    try {
      await MobileAds.instance
          .initialize()
          .timeout(const Duration(seconds: 10));
      debugPrint("✅ MobileAds SDK initialized.");
    } catch (e) {
      debugPrint("⚠️ MobileAds initialization error (retrying): $e");
      await Future.delayed(const Duration(seconds: 4));
      try {
        await MobileAds.instance
            .initialize()
            .timeout(const Duration(seconds: 10));
        debugPrint("✅ MobileAds SDK initialized on retry.");
      } catch (e2) {
        debugPrint("⚠️ MobileAds retry initialization error: $e2");
      }
    } finally {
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
    // Resolve current theme mode and effective dark flag from provider +
    // platform brightness. Refreshed on every rebuild so didChangePlatformBrightness
    // and provider updates both flow through to MaterialApp + child widgets.
    final themeMode = ref.watch(themeModeProvider);
    final platformBrightness =
        WidgetsBinding.instance.platformDispatcher.platformBrightness;
    _isDarkMode = isDarkResolved(themeMode, platformBrightness);

    if (!_isInitialized) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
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
          backgroundColor: Colors.white,
          body: Center(
            child: Image.asset(
              'assets/images/logo1.png',
              width: 300,
              height: 300,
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
      theme: AppTheme.darkTheme(),
      darkTheme: AppTheme.darkTheme(),
      themeMode: ThemeMode.dark,
      scrollBehavior: kIsWeb ? const _WebSmoothScrollBehavior() : null,
      home: ProfileCheckWrapper(_currentUser?.uid, true, toggleTheme),
    );
  }
}
