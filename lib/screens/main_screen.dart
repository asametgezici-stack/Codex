import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/audio_player_provider.dart';
import '../services/app_config_service.dart';
import '../services/user_session_stream.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/home/home_view.dart';
import '../widgets/main/main_drawer.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/mobile/split_kinetic_nav_bar.dart';
import '../widgets/podcast/mini_player_widget.dart';
import '../widgets/responsive_layout.dart';
import 'chat/chat_list_screen.dart';
import 'coin_store_screen.dart';
import 'discussion_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';
import 'search_screen.dart';
import 'web/web_main_screen.dart';
import 'write_screen.dart';

class MainScreen extends ConsumerStatefulWidget {
  final VoidCallback toggleTheme;
  final bool isDarkMode;

  const MainScreen({
    super.key,
    required this.toggleTheme,
    required this.isDarkMode,
  });

  static _MainScreenState? _instance;

  /// Programmatically switch the active tab in MainScreen
  /// (`0`: Home, `1`: Discussion, `2`: Write, `3`: Explore, `4`: Profile).
  static bool switchTab(int index) {
    if (_instance != null && _instance!.mounted) {
      _instance!._onItemTapped(index);
      return true;
    }
    return false;
  }

  @override
  ConsumerState<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> {
  int _secilenIndex = 0;
  final Set<int> _activatedTabs = {0};

  String get currentUserId => FirebaseAuth.instance.currentUser?.uid ?? '';
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  /// Shared Firestore user document stream — prevents duplicate listeners.
  Stream<DocumentSnapshot>? _userDocStream;
  String _cachedUserId = '';

  /// Scroll-aware nav bar visibility without triggering full-tree rebuilds.
  final ValueNotifier<bool> _navBarVisible = ValueNotifier<bool>(true);

  @override
  void initState() {
    super.initState();
    MainScreen._instance = this;
  }

  @override
  void dispose() {
    if (MainScreen._instance == this) {
      MainScreen._instance = null;
    }
    _navBarVisible.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    _navBarVisible.value = true;
    // Release any stale focus/IME connection in the previous tab before switching
    FocusManager.instance.primaryFocus?.unfocus();
    if (index == _secilenIndex && index == 0) {
      HomeView.scrollToTop();
      return;
    }
    setState(() {
      _activatedTabs.add(index);
      _secilenIndex = index;
    });
  }

  Widget _buildTabLayer(int tabIndex, Widget child) {
    final bool isActive = _secilenIndex == tabIndex;
    return ExcludeFocus(
      excluding: !isActive,
      child: TickerMode(
        enabled: isActive,
        child: child,
      ),
    );
  }

  /// Returns the shared broadcast user document stream.
  Stream<DocumentSnapshot>? _getUserDocStream() {
    final uid = currentUserId;
    if (uid.isEmpty) return null;
    if (uid != _cachedUserId || _userDocStream == null) {
      _cachedUserId = uid;
      _userDocStream = UserSessionStream.instance.streamFor(uid);
    }
    return _userDocStream;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (l10n == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final bool isAudioPlaying = ref.watch(
      globalAudioPlayerProvider.select((s) => s.isPlaying),
    );
    final t = context.folio;

    return PopScope(
      canPop: _secilenIndex == 0,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && _secilenIndex != 0) {
          _navBarVisible.value = true;
          setState(() => _secilenIndex = 0);
        }
      },
      child: ResponsiveLayout(
        webBody: WebMainScreen(
          toggleTheme: widget.toggleTheme,
          isDarkMode: widget.isDarkMode,
        ),
        mobileBody: Scaffold(
          key: _scaffoldKey,
          backgroundColor: t.bgCanvas,
          resizeToAvoidBottomInset: false,
          extendBody: true,
          extendBodyBehindAppBar: true,
          endDrawer: MainDrawer(
            currentUserId: currentUserId,
            isDarkMode: isDark,
            toggleTheme: widget.toggleTheme,
          ),
          body: NotificationListener<ScrollNotification>(
            onNotification: _handleScrollNotification,
            child: Stack(
              children: [
                // Layer 1: Lazy-mounted IndexedStack isolated from user-doc stream & IME insets
                Positioned.fill(
                  child: IndexedStack(
                    index: _secilenIndex,
                    children: [
                      _buildTabLayer(0, const HomeView()),
                      _buildTabLayer(
                        1,
                        _activatedTabs.contains(1)
                            ? const DiscussionScreen()
                            : const SizedBox.shrink(),
                      ),
                      _buildTabLayer(
                        2,
                        _activatedTabs.contains(2)
                            ? _buildPageWithPadding(
                                context, const WriteScreen())
                            : const SizedBox.shrink(),
                      ),
                      _buildTabLayer(
                        3,
                        _activatedTabs.contains(3)
                            ? _buildPageWithPadding(
                                context, const SearchScreen())
                            : const SizedBox.shrink(),
                      ),
                      _buildTabLayer(
                        4,
                        _activatedTabs.contains(4)
                            ? ProfileScreen(
                                toggleTheme: widget.toggleTheme,
                                isDarkMode: isDark,
                              )
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                ),

                // Chrome Overlays (Top Header, Mini Player, Nav Bar) subscribed separately
                Positioned.fill(
                  child: StreamBuilder<DocumentSnapshot>(
                    stream: _getUserDocStream(),
                    builder: (context, snapshot) {
                      final data = (snapshot.hasData &&
                              snapshot.data != null &&
                              snapshot.data!.exists &&
                              snapshot.data!.data() != null)
                          ? snapshot.data!.data() as Map<String, dynamic>
                          : null;

                      final int coins =
                          (data?['codexCoins'] as num?)?.toInt() ?? 0;
                      final int unreadMsgs =
                          _parseBadgeCount(data?['unreadMessagesCount']);
                      final int unreadNotifs =
                          _parseBadgeCount(data?['unreadCount']);
                      final String? avatarUrl =
                          data?['profilePic'] as String?;
                      final String rawName =
                          (data?['name'] ?? data?['username'] ?? '')
                              .toString();
                      final String? initials = rawName.trim().isNotEmpty
                          ? rawName
                              .trim()
                              .split(RegExp(r'\s+'))
                              .take(2)
                              .map((w) => w.isNotEmpty ? w[0] : '')
                              .join()
                          : null;

                      return Stack(
                        children: [
                          // Layer 2: Kinetic Top Header (hidden on Discussion [1] and Profile [4])
                          if (_secilenIndex != 4 && _secilenIndex != 1)
                            Positioned(
                              top: 0,
                              left: 0,
                              right: 0,
                              child: RepaintBoundary(
                                child: _buildKineticTopBar(
                                  context: context,
                                  isDark: isDark,
                                  hasUser:
                                      currentUserId.isNotEmpty && data != null,
                                  coins: coins,
                                  unreadMsgs: unreadMsgs,
                                  unreadNotifs: unreadNotifs,
                                ),
                              ),
                            ),

                          // Layer 3: Floating Mini Player (hidden cleanly at leaf when IME is open)
                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: 0,
                            child: Builder(
                              builder: (insetContext) {
                                if (MediaQuery.viewInsetsOf(insetContext)
                                        .bottom >
                                    40) {
                                  return const SizedBox.shrink();
                                }
                                return Padding(
                                  padding: EdgeInsets.only(
                                    bottom: 84 +
                                        MediaQuery.paddingOf(insetContext)
                                            .bottom,
                                  ),
                                  child: const MiniPlayerWidget(),
                                );
                              },
                            ),
                          ),

                          // Layer 4: Split Kinetic Capsule Nav Bar (hidden at leaf when IME is open)
                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: 0,
                            child: Builder(
                              builder: (insetContext) {
                                if (MediaQuery.viewInsetsOf(insetContext)
                                        .bottom >
                                    40) {
                                  return const SizedBox.shrink();
                                }
                                return ValueListenableBuilder<bool>(
                                  valueListenable: _navBarVisible,
                                  builder: (context, isVisible, navChild) {
                                    return GestureDetector(
                                      behavior: HitTestBehavior.translucent,
                                      onTap: () {
                                        if (!isVisible) {
                                          _navBarVisible.value = true;
                                        }
                                      },
                                      child: AnimatedSlide(
                                        duration:
                                            const Duration(milliseconds: 250),
                                        curve: Curves.easeOutCubic,
                                        offset: isVisible
                                            ? Offset.zero
                                            : const Offset(0, 1.25),
                                        child: AnimatedOpacity(
                                          duration:
                                              const Duration(milliseconds: 200),
                                          curve: Curves.easeInOut,
                                          opacity: isVisible ? 1.0 : 0.0,
                                          child: navChild,
                                        ),
                                      ),
                                    );
                                  },
                                  child: SplitKineticNavBar(
                                    currentIndex: _secilenIndex,
                                    isDark: isDark,
                                    isAudioPlaying: isAudioPlaying,
                                    profileAvatarUrl: avatarUrl,
                                    profileInitials: initials,
                                    onTap: _onItemTapped,
                                    items: [
                                      BottomNavigationBarItem(
                                        icon: const Icon(
                                            Icons.grid_view_rounded),
                                        label: l10n.home,
                                      ),
                                      BottomNavigationBarItem(
                                        icon:
                                            const Icon(Icons.forum_outlined),
                                        activeIcon:
                                            const Icon(Icons.forum_rounded),
                                        label: l10n.discussionTitle,
                                      ),
                                      BottomNavigationBarItem(
                                        icon: const Icon(Icons.edit_square),
                                        label: l10n.write,
                                      ),
                                      BottomNavigationBarItem(
                                        icon: const Icon(
                                            Icons.explore_outlined),
                                        activeIcon:
                                            const Icon(Icons.explore_rounded),
                                        label: l10n.explore,
                                      ),
                                      BottomNavigationBarItem(
                                        icon: const Icon(
                                            Icons.person_outline_rounded),
                                        label: l10n.profile,
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Detect vertical scroll direction to toggle floating navigation bar.
  bool _handleScrollNotification(ScrollNotification notification) {
    if (notification.metrics.axis != Axis.vertical) {
      return false;
    }

    if (notification is UserScrollNotification) {
      if (notification.direction == ScrollDirection.forward) {
        if (!_navBarVisible.value) _navBarVisible.value = true;
      } else if (notification.direction == ScrollDirection.reverse) {
        if (notification.metrics.pixels > 70 && _navBarVisible.value) {
          _navBarVisible.value = false;
        }
      }
    } else if (notification is ScrollUpdateNotification) {
      final delta = notification.scrollDelta ?? 0;
      final pixels = notification.metrics.pixels;

      if ((pixels <= 50 || pixels >= notification.metrics.maxScrollExtent - 40) &&
          !_navBarVisible.value) {
        _navBarVisible.value = true;
        return false;
      }

      if (delta < -0.8 && !_navBarVisible.value) {
        _navBarVisible.value = true;
      } else if (delta > 3 && pixels > 70 && _navBarVisible.value) {
        _navBarVisible.value = false;
      }
    } else if (notification is ScrollEndNotification) {
      if (notification.metrics.pixels <= 80 && !_navBarVisible.value) {
        _navBarVisible.value = true;
      }
    }

    return false;
  }

  Widget _buildPageWithPadding(BuildContext context, Widget child) {
    final topPadding = MediaQuery.paddingOf(context).top + 62.0;
    return Padding(
      padding: EdgeInsets.only(top: topPadding),
      child: child,
    );
  }

  Widget _buildKineticTopBar({
    required BuildContext context,
    required bool isDark,
    required bool hasUser,
    required int coins,
    required int unreadMsgs,
    required int unreadNotifs,
  }) {
    final t = context.folio;
    final topPadding = MediaQuery.paddingOf(context).top;

    return Container(
      height: topPadding + 60.0,
      padding: EdgeInsets.fromLTRB(16, topPadding + 4, 10, 4),
      decoration: BoxDecoration(
        color: t.bgCanvas.withValues(alpha: 0.94),
        border: Border(
          bottom: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
      ),
      child: Row(
        children: [
          // Brand Lockup (Preserves dynamic AppConfig logo fallback)
          Expanded(
            child: Row(
              children: [
                (AppConfig.logoUrl != null &&
                        AppConfig.logoUrl!.startsWith('http'))
                    ? Image.network(
                        AppConfig.logoUrl!,
                        height: 42,
                        fit: BoxFit.contain,
                        errorBuilder: (c, e, s) =>
                            Image.asset('assets/images/logo.png', height: 42),
                      )
                    : Image.asset(
                        'assets/images/logo.png',
                        height: 42,
                        fit: BoxFit.contain,
                      ),
              ],
            ),
          ),

          // Actions Row
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (hasUser) ...[
                _buildCoinPill(context, t, coins),
                const SizedBox(width: 2),
              ],
              FolioIconButton(
                icon: Icons.mark_chat_unread_outlined,
                badgeCount: unreadMsgs,
                size: 38,
                borderRadius: 10,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (c) => const ChatListScreen()),
                ),
              ),
              FolioIconButton(
                icon: Icons.notifications_outlined,
                badgeCount: unreadNotifs,
                size: 38,
                borderRadius: 10,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (c) => const NotificationScreen(),
                  ),
                ),
              ),
              FolioIconButton(
                icon: Icons.menu_rounded,
                size: 38,
                borderRadius: 10,
                backgroundColor: t.contrastBlock,
                iconColor: t.contrastInk,
                borderColor: t.contrastBlock,
                onPressed: () => _scaffoldKey.currentState?.openEndDrawer(),
              ),
            ],
          ),
        ],
      ),
    );
  }

  int _parseBadgeCount(dynamic val) {
    if (val is num) return val.toInt();
    if (val is String) return int.tryParse(val) ?? 0;
    return 0;
  }

  Widget _buildCoinPill(BuildContext context, FolioTokens t, int coins) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        Navigator.push(
          context,
          MaterialPageRoute(builder: (c) => const CoinStoreScreen()),
        );
      },
      child: Container(
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: t.signalCoral.withValues(alpha: 0.45),
            width: FolioMetrics.hairline,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.diamond_rounded, size: 13, color: t.signalCoral),
            const SizedBox(width: 5),
            Text(
              '$coins',
              style: FolioTypography.mono(
                color: t.inkPrimary,
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
