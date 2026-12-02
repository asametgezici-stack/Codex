import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../providers/locale_provider.dart';
import '../../utils/web_url_helper.dart';
import 'widgets/web_app_shell.dart';

import 'profile/web_settings_subpages.dart';
import '../../widgets/web/web_info_dialog.dart';

import 'library/web_library_screen.dart';
import 'explore/web_explore_screen.dart';
import 'web_discussion_screen.dart';
import 'web_chat_screen.dart';
import 'profile/web_public_profile_screen.dart';
import 'profile/web_profile_screen.dart';
import 'profile/web_settings_screen.dart';
import 'admin/web_admin_screen.dart';
import 'story_detail/web_story_detail_screen.dart';
import 'story_detail/web_reading_screen.dart';
import 'discussion/web_discussion_detail_screen.dart';
import 'leaderboard/web_leaderboard_screen.dart';
import 'notification/web_notification_screen.dart';

import 'codys/web_codys_screen.dart';
import 'home/web_home_screen.dart';
import 'write/web_write_screen.dart';
import 'dashboard/web_story_dashboard_screen.dart';
import '../interactive_story_dashboard_screen.dart';
import '../../services/popup_announcement_service.dart';

class WebMainScreen extends ConsumerStatefulWidget {
  final VoidCallback toggleTheme;
  final bool isDarkMode;
  final int initialTabIndex;
  final String? initialExploreQuery;

  const WebMainScreen({
    super.key,
    required this.toggleTheme,
    required this.isDarkMode,
    this.initialTabIndex = 0,
    this.initialExploreQuery,
  });

  @override
  ConsumerState<WebMainScreen> createState() => _WebMainScreenState();
}

class _WebMainScreenState extends ConsumerState<WebMainScreen> {
  AppLocalizations? get l10n => AppLocalizations.of(context);
  int _selectedIndex = 0;
  final Set<int> _activatedTabs = <int>{};
  String? _exploreCategory;
  String? _exploreQuery;
  String? _chatInitialUserId;
  final TextEditingController _searchController = TextEditingController();
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

  static const List<String> _routes = [
    '/',
    '/explore',
    '/discussions',
    '/messages',
    '/write',
    '/library',
    '/profile',
  ];

  static int _resolveInitialTabIndex() {
    try {
      final initial = WebUrlHelper.getInitialFullPath().toLowerCase().trim();
      final current = WebUrlHelper.getCurrentFullPath().toLowerCase().trim();
      final path = (initial.isNotEmpty && initial != '/') ? initial : current;
      if (path.startsWith('/explore')) return 1;
      if (path.startsWith('/discussion') || path.startsWith('/forum') || path.startsWith('/post')) return 2;
      if (path.startsWith('/message') || path.startsWith('/chat')) return 3;
      if (path.startsWith('/write')) return 4;
      if (path.startsWith('/library')) return 5;
      if (path.startsWith('/profile') && !path.startsWith('/user')) return 6;
    } catch (_) {}
    return 0;
  }

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialTabIndex != 0 ? widget.initialTabIndex : _resolveInitialTabIndex();
    _exploreQuery = widget.initialExploreQuery;
    _activatedTabs.add(_selectedIndex);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _initFromUrl();
        PopupAnnouncementService.checkAndShowPopup(context);
      }
    });
    WebUrlHelper.onPopState((path) {
      if (mounted) _handlePopState(path);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _initFromUrl() {
    final initial = WebUrlHelper.getInitialFullPath();
    final current = WebUrlHelper.getCurrentFullPath();
    final path = (initial.isNotEmpty && initial != '/') ? initial : current;
    _handlePath(path, isInitial: true);
  }

  void _handlePopState(String fullPath) {
    if (!mounted) return;
    final uri = Uri.tryParse(fullPath) ?? Uri.parse(fullPath.isEmpty ? '/' : fullPath);
    final path = uri.path.toLowerCase().trim();

    final bool isMainTab = path == '/' ||
        path == '/explore' ||
        path == '/discussions' || path == '/forum' || (path == '/post' && !uri.queryParameters.containsKey('id')) ||
        path == '/messages' || (path == '/chat' && !uri.queryParameters.containsKey('userId') && !uri.queryParameters.containsKey('id')) ||
        path == '/write' ||
        path == '/library' ||
        (path == '/profile' && uri.pathSegments.length <= 1 && !uri.queryParameters.containsKey('id'));

    if (Navigator.of(context).canPop()) {
      if (isMainTab) {
        Navigator.of(context).popUntil((route) => route.isFirst);
        _handlePath(fullPath, isPop: true);
        return;
      } else {
        Navigator.of(context).pop();
        return;
      }
    }

    _handlePath(fullPath, isPop: true);
  }

  void _updateTabTitle(int index) {
    final l10n = AppLocalizations.of(context);
    if (l10n != null) {
      final activeLocale = ref.read(localeProvider) ?? Localizations.localeOf(context);
      final langCode = activeLocale.languageCode;
      
      switch (index) {
        case 0:
          WebUrlHelper.setSeo(
            title: l10n.homeTab,
            description: l10n.localeName == 'tr'
                ? "Codex: Binlerce hikaye, roman, sesli kitap ve web edebiyatı eserini keşfedin, kendi hikayenizi yazın."
                : "Codex: Discover thousands of online stories, webnovels, audiobooks, and write your own works in 60 languages.",
            keywords: ["Codex", l10n.homeTab, "hikaye oku", "roman oku", "read stories", "online novel", "webnovel"],
            path: "/",
            langCode: langCode,
          );
          break;
        case 1:
          WebUrlHelper.setSeo(
            title: l10n.explore,
            description: l10n.localeName == 'tr'
                ? "Codex Keşfet: Fantastik, Bilim Kurgu, Romantik, Gerilim ve daha fazlası. Binlerce eseri türe göre keşfedin."
                : "Codex Explore: Fantasy, Sci-Fi, Romance, Thriller and more. Browse thousands of novels by category.",
            keywords: ["Codex", l10n.explore, "kategoriler", "türler", "genres", "search", "browse books"],
            path: "/explore",
            langCode: langCode,
          );
          break;
        case 2:
          WebUrlHelper.setSeo(
            title: l10n.discussionTitle,
            description: l10n.localeName == 'tr'
                ? "Codex Tartışma & Kitap Kulübü: Okurlar ve yazarlarla edebiyat sohbetleri, kitap analizleri ve etkinlikler."
                : "Codex Community Discussions: Book clubs, literature debates, writing events, and author talks.",
            keywords: ["Codex", l10n.discussionTitle, "forum", "kitap kulübü", "topluluk", "community"],
            path: "/discussions",
            langCode: langCode,
          );
          break;
        case 3:
          WebUrlHelper.setSeo(
            title: l10n.messagesTab,
            description: l10n.messagesTab,
            path: "/messages",
            langCode: langCode,
          );
          break;
        case 4:
          WebUrlHelper.setSeo(
            title: l10n.writeTab,
            description: l10n.localeName == 'tr'
                ? "Codex Yazarlık Stüdyosu: Kendi romanınızı, hikayenizi veya şiirinizi yazın, yayınlayın ve gelir elde edin."
                : "Codex Writer Studio: Write and publish your novels, interact with readers, and monetize your work.",
            keywords: ["Codex", l10n.writeTab, "yazarlık", "hikaye yaz", "kitap yayınla", "publish book", "writer"],
            path: "/write",
            langCode: langCode,
          );
          break;
        case 5:
          WebUrlHelper.setSeo(
            title: l10n.library,
            description: l10n.localeName == 'tr'
                ? "Codex Kütüphanesi: Okuduğunuz kitaplar, favori serileriniz ve özel okuma listeleriniz."
                : "Codex Library: Your reading lists, favorite series, and book collections.",
            keywords: ["Codex", l10n.library, "kütüphane", "okuma listesi", "bookmarks", "reading list"],
            path: "/library",
            langCode: langCode,
          );
          break;
        case 6:
          WebUrlHelper.setSeo(
            title: l10n.profile,
            description: l10n.profile,
            path: "/profile",
            langCode: langCode,
          );
          break;
      }
    }
  }

  Future<void> _openPublicUserRoute(
    String fullPath,
    String idOrUsername,
    AppLocalizations? l10n,
  ) async {
    String resolvedId = idOrUsername;
    try {
      final directDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(idOrUsername)
          .get();
      if (!directDoc.exists) {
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
    } catch (_) {}

    if (!mounted) return;
    _pushSubpage(
      '/user/$resolvedId',
      WebPublicProfileScreen(userId: resolvedId),
      title: "${l10n?.profilCodex ?? 'Profile'} - Codex",
    );
  }

  void _pushSubpage(String path, Widget screen, {String? title}) {
    if (title != null && title.isNotEmpty) {
      WebUrlHelper.setTitle(title);
    }
    WebUrlHelper.setUrl(path);
    Navigator.push(context, MaterialPageRoute(builder: (c) => screen)).then((res) {
      if (res is int && mounted) {
        _onNavigateTab(res);
      } else if (res is Map && mounted) {
        final int idx = res['tab'] ?? 0;
        final String? q = res['query'];
        _onNavigateTab(idx, query: q);
      } else {
        final current = WebUrlHelper.getCurrentFullPath().toLowerCase();
        final pushed = path.toLowerCase().split('?').first;
        if (current.startsWith(pushed)) {
          WebUrlHelper.replaceUrl(_routes[_selectedIndex]);
          _updateTabTitle(_selectedIndex);
        }
      }
    });
  }

  void _handlePath(String fullPath, {bool isInitial = false, bool isPop = false}) {
    final l10n = AppLocalizations.of(context);
    final uri = Uri.tryParse(fullPath) ?? Uri.parse(fullPath.isEmpty ? '/' : fullPath);
    final path = uri.path.toLowerCase().trim();
    final queryParams = uri.queryParameters;

    int targetIndex = 0;
    bool isSubpage = false;

    if (path.startsWith('/explore')) {
      targetIndex = 1;
      final cat = queryParams['category'];
      final q = queryParams['q'];
      if (cat != null && cat.isNotEmpty) _exploreCategory = cat;
      if (q != null && q.isNotEmpty) _exploreQuery = q;
    } else if (path.startsWith('/discussion') || path.startsWith('/forum') || path.startsWith('/post')) {
      final discussionId = queryParams['id'] ?? 
          (uri.pathSegments.length > 1 ? uri.pathSegments[1] : null);
      if (discussionId != null && discussionId.isNotEmpty) {
        isSubpage = true;
        _pushSubpage(fullPath, WebDiscussionDetailScreen(postId: discussionId), title: l10n?.tartismaCodex ?? 'Discussion - Codex');
      } else {
        targetIndex = 2;
      }
    } else if (path.startsWith('/message') || path.startsWith('/chat')) {
      targetIndex = 3;
      final uid = queryParams['userId'] ?? queryParams['id'] ?? (uri.pathSegments.length > 1 ? uri.pathSegments[1] : null);
      if (uid != null && uid.isNotEmpty) {
        _chatInitialUserId = uid;
      }
    } else if (path.startsWith('/write')) {
      targetIndex = 4;
    } else if (path.startsWith('/library')) {
      targetIndex = 5;
    } else if (path.startsWith('/settings')) {
      isSubpage = true;
      final tabParam = queryParams['tab'] ?? (uri.pathSegments.length > 1 ? uri.pathSegments[1] : null);
      _pushSubpage(
        fullPath,
        WebSettingsScreen(initialTab: tabParam),
        title: l10n?.ayarlarCodex ?? 'Settings - Codex',
      );
    } else if (path.startsWith('/wallet')) {
      isSubpage = true;
      _pushSubpage(fullPath, const WebWalletPage(), title: l10n?.writerWallet ?? 'Wallet - Codex');
    } else if (path.startsWith('/subscribers')) {
      isSubpage = true;
      _pushSubpage(
        fullPath,
        WebSubscriptionsPage(currentUserId: currentUserId, initialTabIndex: 1),
        title: l10n?.mySubscribers ?? 'Subscribers - Codex',
      );
    } else if (path.startsWith('/subscriptions') || path.startsWith('/my-subscriptions')) {
      isSubpage = true;
      _pushSubpage(fullPath, WebSubscriptionsPage(currentUserId: currentUserId), title: l10n?.mySubscriptionsTitle ?? 'Subscriptions - Codex');
    } else if (path.startsWith('/pricing-settings') || path.startsWith('/story-pricing')) {
      isSubpage = true;
      _pushSubpage(fullPath, const WebStoryPricingPage(), title: l10n?.storyPricingSettings ?? 'Pricing Settings - Codex');
    } else if (path.startsWith('/blocked-users') || path.startsWith('/blocked')) {
      isSubpage = true;
      _pushSubpage(fullPath, const WebBlockedUsersPage(), title: l10n?.blockUser ?? 'Blocked Users - Codex');
    } else if (path.startsWith('/book-club') || path.startsWith('/bookclub')) {
      isSubpage = true;
      _pushSubpage(fullPath, const WebBookClubPage(), title: l10n?.bookClubTitle ?? 'Book Club - Codex');
    } else if (path.startsWith('/writing-marathon') || path.startsWith('/marathon')) {
      isSubpage = true;
      _pushSubpage(fullPath, const WebWritingMarathonPage(), title: l10n?.writingMarathon ?? 'Writing Marathon - Codex');
    } else if (path.startsWith('/writing-streak') || path.startsWith('/streak')) {
      isSubpage = true;
      _pushSubpage(fullPath, const WebWritingStreakPage(), title: l10n?.writingStreak ?? 'Writing Streak - Codex');
    } else if (path.startsWith('/reading-challenges') || path.startsWith('/challenges')) {
      isSubpage = true;
      _pushSubpage(fullPath, const WebReadingChallengesPage(), title: l10n?.readingChallenges ?? 'Reading Challenges - Codex');
    } else if (path.startsWith('/wrapped') || path.startsWith('/codex-wrapped')) {
      isSubpage = true;
      _pushSubpage(fullPath, const WebCodexWrappedPage(), title: l10n?.codexWrapped1 ?? 'Codex Wrapped');
    } else if (path.startsWith('/legal') || path.startsWith('/legal-disclosure') || path.startsWith('/legal-notice')) {
      isSubpage = true;
      WebUrlHelper.setTitle(l10n?.legalNotice ?? 'Legal Notice - Codex');
      WebInfoDialog.show(context, initialTab: 3).then((_) {
        final current = WebUrlHelper.getCurrentFullPath().toLowerCase();
        if (current.startsWith(path)) {
          WebUrlHelper.replaceUrl(_routes[_selectedIndex]);
          _updateTabTitle(_selectedIndex);
        }
      });
    } else if (path.startsWith('/rules') || path.startsWith('/community-rules')) {
      isSubpage = true;
      WebUrlHelper.setTitle(l10n?.rules ?? 'Rules - Codex');
      WebInfoDialog.show(context, initialTab: 1).then((_) {
        final current = WebUrlHelper.getCurrentFullPath().toLowerCase();
        if (current.startsWith(path)) {
          WebUrlHelper.replaceUrl(_routes[_selectedIndex]);
          _updateTabTitle(_selectedIndex);
        }
      });
    } else if (path.startsWith('/privacy') || path.startsWith('/privacy-policy')) {
      isSubpage = true;
      WebUrlHelper.setTitle(l10n?.privacyPolicyTitle ?? 'Privacy Policy - Codex');
      WebInfoDialog.show(context, initialTab: 2).then((_) {
        final current = WebUrlHelper.getCurrentFullPath().toLowerCase();
        if (current.startsWith(path)) {
          WebUrlHelper.replaceUrl(_routes[_selectedIndex]);
          _updateTabTitle(_selectedIndex);
        }
      });
    } else if (path.startsWith('/terms') || path.startsWith('/terms-of-use')) {
      isSubpage = true;
      WebUrlHelper.setTitle(l10n?.termsOfUseTitle ?? 'Terms of Use - Codex');
      WebInfoDialog.show(context, initialTab: 1).then((_) {
        final current = WebUrlHelper.getCurrentFullPath().toLowerCase();
        if (current.startsWith(path)) {
          WebUrlHelper.replaceUrl(_routes[_selectedIndex]);
          _updateTabTitle(_selectedIndex);
        }
      });
    } else if (path.startsWith('/about') || path.startsWith('/about-us')) {
      isSubpage = true;
      WebUrlHelper.setTitle(l10n?.aboutUs ?? 'About Us - Codex');
      WebInfoDialog.show(context, initialTab: 0).then((_) {
        final current = WebUrlHelper.getCurrentFullPath().toLowerCase();
        if (current.startsWith(path)) {
          WebUrlHelper.replaceUrl(_routes[_selectedIndex]);
          _updateTabTitle(_selectedIndex);
        }
      });
    } else if (path.startsWith('/contact') || path.startsWith('/support')) {
      isSubpage = true;
      WebUrlHelper.setTitle(l10n?.contact ?? 'Contact - Codex');
      WebInfoDialog.show(context, initialTab: 4).then((_) {
        final current = WebUrlHelper.getCurrentFullPath().toLowerCase();
        if (current.startsWith(path)) {
          WebUrlHelper.replaceUrl(_routes[_selectedIndex]);
          _updateTabTitle(_selectedIndex);
        }
      });
    } else if (path.startsWith('/admin')) {
      isSubpage = true;
      _pushSubpage(fullPath, const WebAdminScreen(), title: l10n?.yoneticiPaneliCodex ?? 'Admin Panel - Codex');
    } else if (path.startsWith('/profile') && uri.pathSegments.length <= 1 && !queryParams.containsKey('id')) {
      targetIndex = 6;
    } else if (path.startsWith('/user') || path.startsWith('/profile')) {
      final rawUserParam = Uri.decodeComponent(
        (queryParams['id'] ?? (uri.pathSegments.length > 1 ? uri.pathSegments[1] : '')).trim(),
      );
      if (rawUserParam.isNotEmpty) {
        isSubpage = true;
        _openPublicUserRoute(fullPath, rawUserParam, l10n);
      }
    } else if (path.startsWith('/read')) {
      final storyId = queryParams['storyId'] ?? (uri.pathSegments.length > 1 ? uri.pathSegments[1] : null);
      final chapterId = queryParams['chapterId'] ?? (uri.pathSegments.length > 2 ? uri.pathSegments[2] : null);
      if (storyId != null && chapterId != null) {
        isSubpage = true;
        _pushSubpage(
          fullPath,
          WebReadingScreen(storyId: storyId, chapterId: chapterId),
        );
      }
    } else if (path.startsWith('/story')) {
      final storyId = queryParams['id'] ?? 
          (uri.pathSegments.length > 1 ? uri.pathSegments[1] : null);
      if (storyId != null && storyId.isNotEmpty) {
        isSubpage = true;
        final title = queryParams['title'] ?? 'Codex';
        _pushSubpage(
          fullPath,
          WebStoryDetailScreen(
            storyId: storyId,
            storyTitle: queryParams['title'] ?? '',
            imageUrl: queryParams['cover'] ?? '',
          ),
          title: '$title - Codex',
        );
      }
    } else if (path.startsWith('/leaderboard')) {
      isSubpage = true;
      _pushSubpage(fullPath, const WebLeaderboardScreen(), title: '${l10n?.leaderboard ?? "Leaderboard"} - Codex');
    } else if (path.startsWith('/notification')) {
      isSubpage = true;
      _pushSubpage(fullPath, const WebNotificationScreen(), title: '${l10n?.notifications ?? "Notifications"} - Codex');
    } else if (path.startsWith('/codys') || path.startsWith('/discover')) {
      isSubpage = true;
      _pushSubpage(fullPath, const WebCodysScreen(), title: "Cody's - Codex");
    } else if (path.startsWith('/manage-story') || path.startsWith('/manage') || path.startsWith('/story-dashboard')) {
      final storyId = queryParams['id'] ?? 
          (uri.pathSegments.length > 1 ? uri.pathSegments[1] : null);
      if (storyId != null && storyId.isNotEmpty) {
        isSubpage = true;
        final title = queryParams['title'] ?? (l10n?.books ?? 'Story');
        WebUrlHelper.setTitle('$title - ${l10n?.manageStory ?? "Manage"} - Codex');

        FirebaseFirestore.instance.collection('stories').doc(storyId).get().then((docSnap) {
          if (!mounted) return;
          final storyData = docSnap.exists ? docSnap.data()! : <String, dynamic>{'title': title};
          final isPublished = storyData['isPublished'] == true;
          final isInteractive = storyData['storyFormat'] == 'interactive';

          _pushSubpage(
            fullPath,
            isInteractive
                ? InteractiveStoryDashboardScreen(
                    storyData: storyData,
                    storyId: storyId,
                    isPublished: isPublished,
                  )
                : WebStoryDashboardScreen(
                    storyData: storyData,
                    storyId: storyId,
                    isPublished: isPublished,
                  ),
            title: '$title - ${l10n?.manageStory ?? "Manage"} - Codex',
          );
        });
      } else {
        targetIndex = 4;
      }
    } else {
      // Default: main Home (or root)
      targetIndex = 0;
    }

    // When navigating back to a root tab from any subpage, automatically dismiss open subpages
    if (!isSubpage && !isInitial && !isPop) {
      if (Navigator.of(context).canPop()) {
        Navigator.of(context).popUntil((route) => route.isFirst);
      }
    }

    if (_selectedIndex != targetIndex) {
      setState(() {
        _selectedIndex = targetIndex;
        _activatedTabs.add(targetIndex);
      });
    } else {
      _activatedTabs.add(targetIndex);
    }
    if (!isSubpage) {
      _updateTabTitle(targetIndex);
    }
  }

  void _onNavigateTab(int index, {String? category, String? query}) {
    if (index < 0 || index >= _routes.length) return;
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).popUntil((route) => route.isFirst);
    }
    setState(() {
      _selectedIndex = index;
      _activatedTabs.add(index);
      if (category != null) _exploreCategory = category;
      if (query != null) _exploreQuery = query;
    });

    final l10n = AppLocalizations.of(context);
    final activeLocale = ref.read(localeProvider) ?? Localizations.localeOf(context);
    final langCode = activeLocale.languageCode;

    if (index == 1 && category != null && category.isNotEmpty) {
      WebUrlHelper.setUrl('/explore?category=${Uri.encodeComponent(category)}');
      WebUrlHelper.setSeo(
        title: '$category - ${l10n?.explore ?? "Explore"}',
        description: "$category - ${l10n?.explore ?? 'Explore'} | Codex",
        keywords: [category, l10n?.explore ?? "explore", "novel", "genre"],
        path: '/explore?category=${Uri.encodeComponent(category)}',
        langCode: langCode,
      );
    } else if (index == 1 && query != null && query.isNotEmpty) {
      WebUrlHelper.setUrl('/explore?q=${Uri.encodeComponent(query)}');
      WebUrlHelper.setSeo(
        title: '$query - ${l10n?.explore ?? "Explore"}',
        description: "$query - ${l10n?.explore ?? 'Explore'} | Codex",
        keywords: [query, l10n?.explore ?? "explore", "search", "novel"],
        path: '/explore?q=${Uri.encodeComponent(query)}',
        langCode: langCode,
      );
    } else {
      WebUrlHelper.setUrl(_routes[index]);
      _updateTabTitle(index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return WebAppShell(
      selectedTabIndex: _selectedIndex,
      onSelectTab: _onNavigateTab,
      returnPath: _routes[_selectedIndex],
      searchController: _searchController,
      child: IndexedStack(
        index: _selectedIndex,
        children: [
          _activatedTabs.contains(0)
              ? WebHomeScreen(onNavigateTab: _onNavigateTab)
              : const SizedBox.shrink(),
          _activatedTabs.contains(1)
              ? WebExploreScreen(
                  initialCategory: _exploreCategory,
                  initialQuery: _exploreQuery,
                )
              : const SizedBox.shrink(),
          _activatedTabs.contains(2)
              ? WebDiscussionScreen(isDarkMode: widget.isDarkMode)
              : const SizedBox.shrink(),
          _activatedTabs.contains(3)
              ? WebChatScreen(
                  isDarkMode: widget.isDarkMode,
                  initialUserId: _chatInitialUserId,
                )
              : const SizedBox.shrink(),
          _activatedTabs.contains(4)
              ? const WebWriteScreen()
              : const SizedBox.shrink(),
          _activatedTabs.contains(5)
              ? WebLibraryScreen(onNavigateTab: _onNavigateTab)
              : const SizedBox.shrink(),
          _activatedTabs.contains(6)
              ? WebProfileScreen(
                  toggleTheme: widget.toggleTheme,
                  isDarkMode: widget.isDarkMode,
                  onNavigateTab: _onNavigateTab,
                )
              : const SizedBox.shrink(),
        ],
      ),
    );
  }
}

