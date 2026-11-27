import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../widgets/responsive_layout.dart';
import 'web/web_main_screen.dart';
import 'match_screen.dart';
import 'write_screen.dart';
import 'profile_screen.dart';
import 'chat/chat_list_screen.dart';
import 'coin_store_screen.dart';
import 'notification_screen.dart';
import 'discussion_screen.dart';
import 'search_screen.dart';
import '../services/app_config_service.dart';
import '../widgets/home/home_view.dart';
import '../widgets/main/main_drawer.dart';
import 'dart:ui';
import '../widgets/main/floating_bottom_nav_bar.dart';
import '../widgets/podcast/mini_player_widget.dart'; // New: Mini Player

class MainScreen extends ConsumerStatefulWidget {
  final VoidCallback toggleTheme;
  final bool isDarkMode;

  const MainScreen(
      {super.key, required this.toggleTheme, required this.isDarkMode});

  static _MainScreenState? _instance;

  /// Programmatically switch the active tab in MainScreen (0: Home, 1: Discussion, 2: Write, 3: Explore, 4: Profile)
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
  late PageController _mainPageController;

  String get currentUserId => FirebaseAuth.instance.currentUser?.uid ?? "";
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  /// Shared Firestore user document stream — prevents 3 duplicate listeners.
  Stream<DocumentSnapshot>? _userDocStream;
  String _cachedUserId = '';

  /// Scroll-aware nav bar visibility
  bool _isNavBarVisible = true;

  @override
  void initState() {
    super.initState();
    MainScreen._instance = this;
    _mainPageController = PageController(initialPage: _secilenIndex);
  }

  @override
  void dispose() {
    if (MainScreen._instance == this) {
      MainScreen._instance = null;
    }
    _mainPageController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    if (!_isNavBarVisible) {
      setState(() => _isNavBarVisible = true);
    }
    if (index == _secilenIndex && index == 0) {
      HomeView.scrollToTop();
      return;
    }
    setState(() => _secilenIndex = index);
    _mainPageController.jumpToPage(index);
  }

  void _onPageChanged(int index) {
    if (!_isNavBarVisible) {
      setState(() => _isNavBarVisible = true);
    }
    setState(() => _secilenIndex = index);
  }

  /// Returns the shared user document stream, creating it only when the UID changes.
  Stream<DocumentSnapshot>? _getUserDocStream() {
    final uid = currentUserId;
    if (uid.isEmpty) return null;
    if (uid != _cachedUserId || _userDocStream == null) {
      _cachedUserId = uid;
      _userDocStream = FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .snapshots();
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

    return PopScope(
      canPop: _secilenIndex == 0,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && _secilenIndex != 0) {
          // Geri tuşuna basıldığında anasayfaya dön
          if (!_isNavBarVisible) {
            setState(() => _isNavBarVisible = true);
          }
          setState(() => _secilenIndex = 0);
          _mainPageController.jumpToPage(0);
        }
      },
      child: ResponsiveLayout(
        webBody: WebMainScreen(
            toggleTheme: widget.toggleTheme, isDarkMode: widget.isDarkMode),
        mobileBody: Scaffold(
          key: _scaffoldKey,
          extendBody: true,
          extendBodyBehindAppBar: true,
          endDrawer: MainDrawer(
            currentUserId: currentUserId,
            isDarkMode: widget.isDarkMode,
            toggleTheme: widget.toggleTheme,
          ),
          // Floating Button logic maintained but slightly adjusted position if needed, or keeping standard
          floatingActionButton: _secilenIndex == 0
              ? Padding(
                  // Samsung ve diğer cihazlarda sistem navigasyon bar'ının ve scroll-to-top butonunun üstünde kalması için
                  padding: EdgeInsets.only(
                      bottom: 172.0 + MediaQuery.of(context).padding.bottom),
                  child: FloatingActionButton(
                    heroTag: 'match_fab',
                    onPressed: () {
                      try {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (c) => const MatchScreen()));
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(l10n.error(e.toString()))));
                      }
                    },
                    backgroundColor: Colors.green.shade600,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Image.asset('assets/images/logo1.png', fit: BoxFit.contain),
                    ),
                  ),
                )
              : null,
          body: NotificationListener<ScrollNotification>(
            onNotification: _handleScrollNotification,
            child: Stack(
            children: [
              // Layer 1: Content
              Positioned.fill(
                child: PageView(
                  controller: _mainPageController,
                  onPageChanged: _onPageChanged,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    const HomeView(), // Handles its own top padding (0)
                    const DiscussionScreen(), // Handles its own full-height collapsible header
                    _buildPageWithPadding(context, const WriteScreen()),
                    _buildPageWithPadding(context, const SearchScreen()),
                    ProfileScreen(
                        toggleTheme: widget.toggleTheme,
                        isDarkMode: widget
                            .isDarkMode), // Profile might handle its own or needs padding
                  ],
                ),
              ),

              // Layer 2: Custom AppBar (Hidden on Discussion [1] and Profile [4] since they have their own headers)
              if (_secilenIndex != 4 && _secilenIndex != 1)
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: RepaintBoundary(
                  child: _buildFloatingAppBar(context, isDark),
                ),
                ),

              // Layer 3: Mini Player
              Positioned(
                bottom: 85 + MediaQuery.of(context).padding.bottom,
                left: 0,
                right: 0,
                child: const MiniPlayerWidget(),
              ),

              // Layer 4: Floating Nav Bar (scroll-aware with instant-recovery gesture)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    if (!_isNavBarVisible) {
                      setState(() => _isNavBarVisible = true);
                    }
                  },
                  child: AnimatedSlide(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeOutCubic,
                    offset: _isNavBarVisible ? Offset.zero : const Offset(0, 1.25),
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeInOut,
                      opacity: _isNavBarVisible ? 1.0 : 0.0,
                      child: FloatingBottomNavBar(
                        currentIndex: _secilenIndex,
                        isDark: isDark,
                        onTap: _onItemTapped,
                        items: [
                          BottomNavigationBarItem(
                              icon: const Icon(Icons.home_filled), label: l10n.home),
                          BottomNavigationBarItem(
                              icon: const Icon(Icons.forum_outlined),
                              activeIcon: const Icon(Icons.forum),
                              label: l10n.discussionTitle),
                          BottomNavigationBarItem(
                              icon: const Icon(Icons.add_circle_outline),
                              label: l10n.write),
                          BottomNavigationBarItem(
                              icon: const Icon(Icons.search), label: l10n.explore),
                          BottomNavigationBarItem(
                              icon: const Icon(Icons.person_outline),
                              label: l10n.profile),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          ),
        ),
      ), // PopScope child kapanışı
    );
  }

  /// Detect scroll direction from any child page and toggle nav bar visibility.
  bool _handleScrollNotification(ScrollNotification notification) {
    // Sadece dikey kaydırmalarda çalıştır (yatay kaydırmaları yoksay)
    if (notification.metrics.axis != Axis.vertical) {
      return false;
    }

    // Kullanıcının parmak yönünü doğrudan algıla
    if (notification is UserScrollNotification) {
      if (notification.direction == ScrollDirection.forward) {
        // Kullanıcı yukarı kaydırıyor (parmak aşağı çekiliyor) -> Anında nav bar'ı aç
        if (!_isNavBarVisible) {
          setState(() => _isNavBarVisible = true);
        }
      } else if (notification.direction == ScrollDirection.reverse) {
        // Kullanıcı aşağı kaydırıyor (parmak yukarı itiliyor) -> 70px sonrasında gizle
        if (notification.metrics.pixels > 70 && _isNavBarVisible) {
          setState(() => _isNavBarVisible = false);
        }
      }
    } else if (notification is ScrollUpdateNotification) {
      final delta = notification.scrollDelta ?? 0;
      final pixels = notification.metrics.pixels;

      // Sayfa tepesine yaklaşıldığında veya en alt sınırda daima görünür yap
      if ((pixels <= 50 || pixels >= notification.metrics.maxScrollExtent - 40) && !_isNavBarVisible) {
        setState(() => _isNavBarVisible = true);
        return false;
      }

      // En ufak yukarı kaydırma hareketinde (delta < -0.8) anında nav bar açılsın
      if (delta < -0.8 && !_isNavBarVisible) {
        setState(() => _isNavBarVisible = true);
      }
      // Hızlı aşağı kaydırmada gizlensin
      else if (delta > 3 && pixels > 70 && _isNavBarVisible) {
        setState(() => _isNavBarVisible = false);
      }
    } else if (notification is ScrollEndNotification) {
      if (notification.metrics.pixels <= 80 && !_isNavBarVisible) {
        setState(() => _isNavBarVisible = true);
      }
    }

    return false; // Bildirimi tüketme
  }

  Widget _buildPageWithPadding(BuildContext context, Widget child) {
    final topPadding = MediaQuery.of(context).padding.top + 56.0;
    return Padding(
      padding: EdgeInsets.only(top: topPadding),
      child: child,
    );
  }

  Widget _buildFloatingAppBar(BuildContext context, bool isDark) {
    final bool isHome = _secilenIndex == 0;
    final topPadding = MediaQuery.of(context).padding.top;

    return ClipRRect(
      child: BackdropFilter(
        filter:
            ImageFilter.blur(sigmaX: isHome ? 0 : 12, sigmaY: isHome ? 0 : 12),
        child: Container(
          height: topPadding + 56.0,
          padding: EdgeInsets.only(
              top: topPadding,
              left: 16,
              right: 16),
          decoration: BoxDecoration(
              gradient: isHome
                  ? LinearGradient(colors: [
                      Colors.black.withValues(alpha: 0.7),
                      Colors.transparent
                    ], begin: Alignment.topCenter, end: Alignment.bottomCenter)
                  : null,
              color: isHome
                  ? null
                  : (isDark ? const Color(0xFF0F0F16) : Colors.white)
                      .withValues(alpha: 0.96),
              border: isHome
                  ? null
                  : Border(
                      bottom: BorderSide(
                          color: isDark ? Colors.white12 : Colors.black.withValues(alpha: 0.08)))),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Logo area
              (AppConfig.logoUrl != null && AppConfig.logoUrl!.startsWith('http'))
                  ? Image.network(AppConfig.logoUrl!,
                      height: 42,
                      fit: BoxFit.contain,
                      errorBuilder: (c, e, s) =>
                          Image.asset('assets/images/logo.png', height: 42))
                  : Image.asset('assets/images/logo.png',
                      height: 42, fit: BoxFit.contain),

              // Actions
              Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _buildCoinBadge(isDark),
                  const SizedBox(width: 8),
                  _buildIconAction(
                      icon: Icons.mark_chat_unread_outlined,
                      isDark: isDark,
                      stream: _getUserDocStream(),
                      docField: 'unreadMessagesCount',
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (c) => const ChatListScreen()))),
                  const SizedBox(width: 8),
                  _buildIconAction(
                      icon: Icons.notifications_outlined,
                      isDark: isDark,
                      stream: _getUserDocStream(),
                      docField: 'unreadCount',
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (c) => const NotificationScreen()))),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: Icon(Icons.menu,
                        color: isDark || isHome ? Colors.white : Colors.black87,
                        size: 28),
                    onPressed: () => _scaffoldKey.currentState?.openEndDrawer(),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCoinBadge(bool isDark) {
    bool isHome = _secilenIndex == 0;
    Color textColor = isHome ? Colors.white : Colors.orange;
    Color iconColor = Colors.orange;
    Color bgColor = isHome
        ? Colors.black45
        : (const Color.fromARGB(255, 19, 62, 119).withValues(alpha: 0.1));

    return StreamBuilder<DocumentSnapshot>(
      stream: _getUserDocStream(),
      builder: (c, s) {
        if (currentUserId.isEmpty || !s.hasData || s.data?.data() == null) {
          return const SizedBox.shrink();
        }
        final data = s.data!.data() as Map<String, dynamic>;
        int coins = (data['codexCoins'] as num?)?.toInt() ?? 0;
        return InkWell(
          onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (c) => const CoinStoreScreen())),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.orange.withValues(alpha: 0.5))),
            child: Row(children: [
              Icon(Icons.diamond, size: 14, color: iconColor),
              const SizedBox(width: 4),
              Text("$coins",
                  style: GoogleFonts.outfit(
                      color: textColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 13)),
            ]),
          ),
        );
      },
    );
  }

  Widget _buildIconAction(
      {GlobalKey? key,
      required IconData icon,
      required bool isDark,
      required Stream<DocumentSnapshot?>? stream,
      required VoidCallback onTap,
      String? docField}) {
    bool isHome = _secilenIndex == 0;
    Color color = isHome || isDark ? Colors.white : Colors.black87;

    return StreamBuilder(
        stream: stream,
        builder: (context, snapshot) {
          int count = 0;
          if (snapshot.hasError) {
            // Stream error — silently ignore in production
          } else if (snapshot.hasData && snapshot.data != null) {
            final dynamic dataObj = snapshot.data;
            if (docField != null && dataObj is DocumentSnapshot) {
              final ds = dataObj;
              if (ds.exists && ds.data() != null) {
                final data = ds.data() as Map<String, dynamic>;
                final val = data[docField];
                if (val is num) {
                  count = val.toInt();
                } else if (val is String) {
                  count = int.tryParse(val) ?? 0;
                }
              }
            } else if (dataObj is int) {
              count = dataObj;
            } else if (dataObj is num) {
              count = dataObj.toInt();
            }
          }

          return Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                key: key,
                icon: Icon(icon, color: color),
                onPressed: onTap,
                constraints: const BoxConstraints(),
                padding: const EdgeInsets.all(8),
              ),
              if (count > 0)
                Positioned(
                  right: 4,
                  top: 4,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      count > 99 ? '99+' : '$count',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          );
        });
  }
}
