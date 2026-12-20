import 'dart:async' show Completer, StreamSubscription, unawaited;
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
import 'package:path_provider/path_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:appflowy_editor/appflowy_editor.dart';
import 'package:app_links/app_links.dart';
import 'package:timeago/timeago.dart' as timeago;

import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'firebase_options.dart';
import 'screens/announcements_screen.dart';
import 'screens/book_club_screen.dart';
import 'screens/privacy_security_screen.dart';
import 'screens/story_detail_screen.dart';
import 'screens/discussion_detail_screen.dart';
import 'screens/chat/chat_detail_screen.dart';
import 'screens/chat/channels/channel_chat_screen.dart';
import 'screens/notification_screen.dart';
import 'screens/coin_store_screen.dart';
import 'screens/public_profile_screen.dart';
import 'screens/profile_check_wrapper.dart';
import 'screens/codex_splash_screen.dart';
import 'services/app_version_service.dart';
import 'services/notification_service.dart';
import 'services/smart_retention_notification_service.dart';
import 'services/app_config_service.dart';
import 'services/ad_helper.dart';
import 'services/music_service.dart';
import 'services/home_widget_service.dart';
import 'screens/reading_screen.dart';
import 'screens/quote_studio_screen.dart';
import 'screens/leaderboard_screen.dart';
import 'screens/founding_author_screen.dart';
import 'screens/wallet_screen.dart';
import 'screens/legal_disclosure_screen.dart';
import 'screens/help_support_screen.dart';
import 'screens/live_support_chat_screen.dart';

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

  // Google Play Fotoğraf ve Video İzinleri Politikası uyumu: Android Photo Picker zorunlu kullanımı
  final ImagePickerPlatform imagePickerImplementation =
      ImagePickerPlatform.instance;
  if (imagePickerImplementation is ImagePickerAndroid) {
    imagePickerImplementation.useAndroidPhotoPicker = true;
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

  // Hydrate ThemeMode before first frame to avoid light/dark splash flash
  await ThemeModeNotifier.preload();
  unawaited(AppVersionService.instance.load());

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
    if (retryAttempt < 8) {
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

  final String type = (data['type'] ?? '').toString().trim().toLowerCase();
  final String route = (data['route'] ?? '').toString().trim().toLowerCase();
  final String relatedId = (data['relatedId'] ?? '').toString().trim();
  final String mentionContext =
      (data['mentionContext'] ?? '').toString().trim().toLowerCase();
  final String title =
      (data['_title'] ?? data['title'] ?? fallbackTitle ?? 'Codex')
          .toString();

  // 1. Platform Announcements / Updates & News
  const announcementTypes = {
    'platform_announcement',
    'announcement',
    'news',
    'update',
    'broadcast',
  };
  if (announcementTypes.contains(type) ||
      route == 'announcements' ||
      route.startsWith('codex://announcements')) {
    final String annId =
        (data['announcementId'] ?? '').toString().trim().isNotEmpty
            ? data['announcementId'].toString().trim()
            : relatedId;
    nav.push(
      MaterialPageRoute(
        builder: (context) => AnnouncementsScreen(
          initialAnnouncementId: annId.isNotEmpty ? annId : null,
        ),
      ),
    );
    return;
  }

  // 1b. Account Security Alerts
  if (type == 'security_login') {
    nav.push(
      MaterialPageRoute(
        builder: (context) => const PrivacySecurityScreen(),
      ),
    );
    return;
  }

  // 2. Direct Messages / Chat
  if (type == 'chat' || type == 'message' || type == 'direct_message') {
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
            otherUserName: title.isNotEmpty
                ? title
                : (AppLocalizations.of(context)?.user ?? 'User'),
            otherUserImg:
                (data['senderImg'] ?? data['userImage'] ?? '').toString(),
          ),
        ),
      );
      return;
    }
  }

  // 3. Discussions (posts, comments, replies, likes, reposts, discussion mentions)
  const discussionTypes = {
    'discussion',
    'discussion_like',
    'discussion_comment',
    'discussion_reply',
    'discussion_repost',
    'reply',
    'repost',
  };
  final String discussionId =
      (data['discussionId'] ?? data['postId'] ?? '').toString().trim().isNotEmpty
          ? (data['discussionId'] ?? data['postId']).toString().trim()
          : ((discussionTypes.contains(type) ||
                  (type == 'mention' && mentionContext == 'discussion'))
              ? relatedId
              : '');
  if (discussionId.isNotEmpty) {
    nav.push(
      MaterialPageRoute(
        builder: (context) => DiscussionDetailScreen(postId: discussionId),
      ),
    );
    return;
  }

  // 4. Book Clubs
  const clubTypes = {'book_club', 'club_message', 'club_invite'};
  if (clubTypes.contains(type) ||
      route == 'clubs' ||
      route == 'codex://clubs' ||
      (data['clubId'] ?? '').toString().trim().isNotEmpty) {
    nav.push(
      MaterialPageRoute(builder: (context) => const BookClubScreen()),
    );
    return;
  }

  // 4b. Smart Discovery Rich Routes (Leaderboard, Founding Author, Quote Studio, Wallet)
  if (route == 'leaderboard' || route == 'codex://leaderboard') {
    nav.push(
      MaterialPageRoute(builder: (context) => const LeaderboardScreen()),
    );
    return;
  }
  if (route == 'founding_author' ||
      route == 'codex://founding-author' ||
      type == 'founding_author_approved' ||
      type == 'founding_author_rejected' ||
      type == 'admin_founding_author') {
    nav.push(
      MaterialPageRoute(builder: (context) => const FoundingAuthorScreen()),
    );
    return;
  }
  if (route == 'quote_studio' || route == 'codex://quote-studio') {
    nav.push(
      MaterialPageRoute(builder: (context) => const QuoteStudioScreen()),
    );
    return;
  }
  if (route == 'wallet' || route == 'codex://wallet') {
    nav.push(
      MaterialPageRoute(builder: (context) => const WalletScreen()),
    );
    return;
  }

  // 5. Stories & Chapters (likes, comments, gifts, tips, co-author, smart picks)
  const storyTypes = {
    'story',
    'like',
    'comment',
    'story_comment',
    'chapter_comment',
    'inline_comment',
    'chapter',
    'new_chapter',
    'new_story',
    'story_like',
    'chapter_like',
    'library_add',
    'gift',
    'gift_chapter',
    'co_author_invite',
    'co_author_accepted',
    'co_author_declined',
    'co_author_added',
    'like_comment',
    'smart_discovery',
    'tip',
    'patron',
    'content_sale',
  };

  final String storyId =
      (data['storyId'] ?? '').toString().trim().isNotEmpty
          ? data['storyId'].toString().trim()
          : ((storyTypes.contains(type) ||
                  (type == 'mention' && mentionContext == 'story_comment'))
              ? relatedId
              : '');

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

  // 5b. Live Support notifications (Admin queue alert vs User reply)
  if (type == 'live_support_request' || type == 'live_support_reply') {
    final String ticketId =
        (data['ticketId'] ?? relatedId).toString().trim();
    if (ticketId.isNotEmpty) {
      nav.push(
        MaterialPageRoute(
          builder: (context) => LiveSupportChatScreen(
            ticketId: ticketId,
            isStaffMode: type == 'live_support_request',
          ),
        ),
      );
      return;
    }
    nav.push(
      MaterialPageRoute(
        builder: (context) => const HelpSupportScreen(initialTabIndex: 1),
      ),
    );
    return;
  }

  // 6. Premium / Subscriptions
  if (type == 'subscription_expiring' || type == 'subscription_expired') {
    nav.push(
      MaterialPageRoute(
        builder: (context) => const CoinStoreScreen(initialFocusPremium: true),
      ),
    );
    return;
  }

  // 7. Follows & Writer Subscriptions -> User Profile
  const profileTypes = {
    'follow',
    'new_follower',
    'subscriber',
    'new_subscriber',
    'writer_sub_expiring',
    'writer_sub_expired',
    'writer_subscription_expiring',
    'writer_subscription_expired',
  };
  if (profileTypes.contains(type)) {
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

  // 8. Fallback -> In-App Notifications Inbox
  nav.push(
    MaterialPageRoute(
      builder: (context) => const NotificationScreen(),
    ),
  );
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});
  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> with WidgetsBindingObserver {
  bool _isInitialized = false;
  bool _splashComplete = false;
  bool _adsInitStarted = false;
  bool _precachedImages = false;
  bool? _lastOverlayIsDark;
  User? _currentUser;
  Uri? _pendingDeepLink;
  Map<String, dynamic>? _pendingNotificationData;
  String? _pendingNotificationFallbackTitle;
  String? _lastDispatchedNotifKey;
  DateTime? _lastDispatchedNotifAt;
  late AppLinks _appLinks;
  ReceivePort? _foregroundPort;
  StreamSubscription<User?>? _authSub;
  StreamSubscription<Uri>? _deepLinkSub;
  StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>? _configSub;
  StreamSubscription<RemoteMessage>? _fcmOpenedSub;

  void _queueOrHandleNotification(
    Map<String, dynamic> data, {
    String? fallbackTitle,
  }) {
    if (data.isEmpty) return;
    final key =
        '${data['type']}|${data['announcementId']}|${data['storyId']}|${data['discussionId']}|${data['chatId']}|${data['relatedId']}|${data['route']}';
    final now = DateTime.now();
    if (_lastDispatchedNotifKey == key &&
        _lastDispatchedNotifAt != null &&
        now.difference(_lastDispatchedNotifAt!) < const Duration(seconds: 2)) {
      return;
    }

    if (_isInitialized &&
        _splashComplete &&
        _firebaseInitialized &&
        navigatorKey.currentState != null) {
      _lastDispatchedNotifKey = key;
      _lastDispatchedNotifAt = now;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _handleNotificationData(data, fallbackTitle: fallbackTitle);
        }
      });
    } else {
      _pendingNotificationData = Map<String, dynamic>.from(data);
      _pendingNotificationFallbackTitle = fallbackTitle;
    }
  }

  void _flushPendingNotificationIfReady() {
    if (!_isInitialized || !_splashComplete || !_firebaseInitialized) return;
    final data = _pendingNotificationData;
    if (data == null || data.isEmpty) return;
    final fallbackTitle = _pendingNotificationFallbackTitle;
    _pendingNotificationData = null;
    _pendingNotificationFallbackTitle = null;

    // Wait briefly so AnimatedSwitcher mounts ProfileCheckWrapper/MainScreen as root.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(milliseconds: 450), () {
        if (!mounted) return;
        _queueOrHandleNotification(data, fallbackTitle: fallbackTitle);
      });
    });
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    NotificationService.onNotificationTap = (data) {
      _queueOrHandleNotification(data);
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
      if (!kIsWeb) {
        SmartRetentionNotificationService.recordAppOpen();
      }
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
    _authSub?.cancel();
    _deepLinkSub?.cancel();
    _configSub?.cancel();
    _fcmOpenedSub?.cancel();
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

    // Check initial link (queue until initialization + splash complete)
    final initialUri = await _appLinks.getInitialLink();
    if (initialUri != null) {
      if (_isInitialized && _splashComplete && _firebaseInitialized) {
        _handleDeepLink(initialUri);
      } else {
        _pendingDeepLink = initialUri;
      }
    }

    // Listen to link changes
    _deepLinkSub = _appLinks.uriLinkStream.listen((uri) {
      if (_isInitialized && _splashComplete && _firebaseInitialized) {
        _handleDeepLink(uri);
      } else {
        _pendingDeepLink = uri;
      }
    });
  }

  void _flushPendingDeepLinkIfReady() {
    if (!_isInitialized || !_splashComplete || !_firebaseInitialized) return;
    final uri = _pendingDeepLink;
    if (uri == null) return;
    _pendingDeepLink = null;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _handleDeepLink(uri);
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
      // Canonical URL is /story/<username>/<storyId> (3 segments); legacy is /story/<storyId> (2 segments)
      final String? storyId = qp['id'] ??
          (segments.length >= 3
              ? segments[2]
              : (segments.length == 2 ? segments[1] : null));
      if (storyId != null && storyId.isNotEmpty) {
        _navigateToStory(storyId);
      }
    } else if (path.startsWith('/read') || path.startsWith('/listen')) {
      final storyId = qp['storyId'] ?? (segments.length > 1 ? segments[1] : null);
      final chapterId =
          qp['chapterId'] ?? (segments.length > 2 ? segments[2] : null);
      if (storyId != null &&
          storyId.isNotEmpty &&
          chapterId != null &&
          chapterId.isNotEmpty) {
        _navigateToReading(storyId, chapterId);
      } else if (storyId != null && storyId.isNotEmpty) {
        _navigateToStory(storyId);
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
    } else if (path.startsWith('/quote-studio')) {
      navigatorKey.currentState?.push(
        MaterialPageRoute(builder: (_) => const QuoteStudioScreen()),
      );
    } else if (path.startsWith('/privacy') ||
        path.startsWith('/terms') ||
        path.startsWith('/rules') ||
        path.startsWith('/legal')) {
      navigatorKey.currentState?.push(
        MaterialPageRoute(builder: (_) => const LegalDisclosureScreen()),
      );
    } else if (path.startsWith('/help') || path.startsWith('/contact')) {
      navigatorKey.currentState?.push(
        MaterialPageRoute(builder: (_) => const HelpSupportScreen()),
      );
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
        final cleanLower = clean.toLowerCase();
        // Fast O(1) lookup via global usernames/{slug} registry first
        final regDoc = await FirebaseFirestore.instance
            .collection('usernames')
            .doc(cleanLower)
            .get();
        if (regDoc.exists &&
            (regDoc.data()?['uid'] ?? '').toString().isNotEmpty) {
          resolvedId = regDoc.data()!['uid'].toString();
        } else {
          final candidates = <String>{
            idOrUsername,
            clean,
            '@$clean',
            cleanLower,
            '@$cleanLower',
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
      // 1. Initialize Firebase FIRST (mandatory before any auth/firestore widget mounts)
      if (!_firebaseInitialized || Firebase.apps.isEmpty) {
        if (Firebase.apps.isNotEmpty) {
          final existing = Firebase.app();
          final expectedProjectId =
              DefaultFirebaseOptions.currentPlatform.projectId;
          if (existing.options.projectId == expectedProjectId) {
            _firebaseInitialized = true;
          } else {
            debugPrint(
              '⚠️ Wrong Firebase project detected (${existing.options.projectId}), resetting to $expectedProjectId...',
            );
            try {
              await existing.delete();
            } catch (e) {
              debugPrint('Failed deleting mismatched FirebaseApp: $e');
            }
          }
        }
        if (!_firebaseInitialized || Firebase.apps.isEmpty) {
          for (int i = 0; i < 4; i++) {
            try {
              await Firebase.initializeApp(
                options: DefaultFirebaseOptions.currentPlatform,
              ).timeout(const Duration(seconds: 12));
              _firebaseInitialized = true;
              break;
            } on FirebaseException catch (e) {
              if (e.code == 'duplicate-app') {
                _firebaseInitialized = true;
                break;
              }
              debugPrint("Firebase init attempt ${i + 1} failed: $e");
              if (i < 3) {
                await Future.delayed(Duration(milliseconds: 400 * (i + 1)));
              }
            } catch (e) {
              if (e.toString().contains('duplicate-app')) {
                _firebaseInitialized = true;
                break;
              }
              debugPrint("Firebase init attempt ${i + 1} failed: $e");
              if (i < 3) {
                await Future.delayed(Duration(milliseconds: 400 * (i + 1)));
              }
            }
          }
        }
      }

      // 2. Initialize Hive safely (with explicit path fallback on slow hot-restart channels)
      bool hiveReady = false;
      try {
        await Hive.initFlutter().timeout(const Duration(seconds: 12));
        hiveReady = true;
      } catch (e) {
        debugPrint("⚠️ Hive.initFlutter() slow/failed ($e) — trying fallback path");
        if (!kIsWeb) {
          try {
            final dir = await getApplicationDocumentsDirectory()
                .timeout(const Duration(seconds: 8));
            Hive.init(dir.path);
            hiveReady = true;
          } catch (e2) {
            debugPrint("⚠️ Hive fallback path failed: $e2");
          }
        }
      }

      if (hiveReady) {
        // Register Hive Adapters (Using higher IDs to avoid collision with AppDatabase 0-3)
        if (!Hive.isAdapterRegistered(10)) {
          Hive.registerAdapter(ChatMessageAdapter());
        }
        if (!Hive.isAdapterRegistered(11)) {
          Hive.registerAdapter(ChatSummaryAdapter());
        }

        await Future.wait([
          () async {
            try {
              await AppDatabase.initialize();
            } catch (e) {
              debugPrint("❌ AppDatabase error: $e");
            }
          }(),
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
            debugPrint("⚠️ Hive box initialization timed out");
            return [];
          },
        );
      }

      // Sync home screen widget without blocking splash exit
      unawaited(HomeWidgetService.instance.updateWidgetData().catchError((_) {}));

      // Check auth state - only if Firebase is available
      if (!_firebaseInitialized || Firebase.apps.isEmpty) {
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
        _authSub = FirebaseAuth.instance.authStateChanges().listen((user) {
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
        _flushPendingDeepLinkIfReady();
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
      _configSub = FirebaseFirestore.instance
          .collection('app_config')
          .doc('general')
          .snapshots()
          .listen((doc) {
        if (doc.exists && doc.data() != null) {
          AppConfig.updateConfigFromMap(doc.data()!);
        }
      }, onError: (e) {
        debugPrint("Config dinleme hatası: $e");
      });
    } catch (e) {
      debugPrint("Config yükleme hatası: $e");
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

    // 5. Handle initial & resumed notifications (queued safely until splash completes)
    try {
      FirebaseMessaging.instance.getInitialMessage().then((message) {
        if (message != null && mounted) {
          _queueOrHandleNotification(
            Map<String, dynamic>.from(message.data),
            fallbackTitle: message.notification?.title,
          );
        }
      }).catchError((e) {
        debugPrint("Initial message hatası: $e");
      });

      NotificationService.getInitialLocalNotificationPayload().then((payload) {
        if (payload != null && payload.isNotEmpty && mounted) {
          _queueOrHandleNotification(payload);
        }
      }).catchError((e) {
        debugPrint("Initial local notification hatası: $e");
      });

      _fcmOpenedSub =
          FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        if (!mounted) return;
        _queueOrHandleNotification(
          Map<String, dynamic>.from(message.data),
          fallbackTitle: message.notification?.title,
        );
      });
    } catch (e) {
      debugPrint("FCM listener hatası: $e");
    }
    _flushPendingNotificationIfReady();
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
    final selectedLocale = ref.watch(localeProvider);
    final bool showSplash = !_isInitialized || !_splashComplete;

    // Single MaterialApp with persistent navigatorKey prevents teardown & dropped cold deep links.
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppLocalizations.of(context)?.appName ?? 'Codex',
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
              if (supported.languageCode.toLowerCase() ==
                  userLocale.languageCode.toLowerCase()) {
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
            if (locale.languageCode.toLowerCase() ==
                deviceLocale.languageCode.toLowerCase()) {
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
      home: AnimatedSwitcher(
        duration: const Duration(milliseconds: 520),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (child, animation) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        child: showSplash
            ? CodexSplashScreen(
                key: const ValueKey('codex_animated_splash'),
                isReady: _isInitialized,
                onFinished: () {
                  if (mounted && !_splashComplete) {
                    setState(() => _splashComplete = true);
                    _flushPendingDeepLinkIfReady();
                    _flushPendingNotificationIfReady();
                  }
                },
              )
            : (!_firebaseInitialized || Firebase.apps.isEmpty)
                ? Scaffold(
                    key: const ValueKey('codex_init_retry'),
                    backgroundColor: const Color(0xFF0E1017),
                    body: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(28),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.cloud_off_rounded,
                              color: Color(0xFFF97316),
                              size: 48,
                            ),
                            const SizedBox(height: 14),
                            Text(
                              'Codex',
                              style: FolioTypography.display(
                                color: const Color(0xFFFAF7F2),
                                fontSize: 22,
                              ),
                            ),
                            const SizedBox(height: 18),
                            ElevatedButton.icon(
                              onPressed: () {
                                setState(() {
                                  _isInitialized = false;
                                  _splashComplete = false;
                                });
                                _initializeApp();
                              },
                              icon: const Icon(Icons.refresh_rounded, size: 18),
                              label: Builder(
                                builder: (ctx) => Text(
                                  AppLocalizations.of(ctx)?.retry ?? 'Retry',
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFF97316),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 22,
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                : ProfileCheckWrapper(
                    _currentUser?.uid,
                    isDark,
                    toggleTheme,
                    key: const ValueKey('codex_profile_wrapper'),
                  ),
      ),
    );
  }
}
