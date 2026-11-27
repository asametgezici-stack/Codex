import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:google_fonts/google_fonts.dart';

import '../services/hive_cache_service.dart';
import '../utils/badge_helper.dart';
import '../widgets/profile/profile_header.dart';
import '../widgets/profile/tabs/my_stories_tab.dart';
import '../widgets/profile/tabs/boards_tab.dart';
import '../widgets/profile/tabs/discussions_tab.dart';
import '../widgets/profile/tabs/reading_lists_tab.dart';
import '../widgets/profile/tabs/achievements_tab.dart';
import 'codex_wrapped_screen.dart';
import 'web/profile/web_profile_screen.dart';

class ProfileScreen extends StatefulWidget {
  final VoidCallback toggleTheme;
  final bool isDarkMode;

  const ProfileScreen({
    super.key,
    required this.toggleTheme,
    required this.isDarkMode,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  String currentUserId = "";
  bool _isLoading = false;

  // Cache-first: instant UI data
  Map<String, dynamic> _userData = {};
  bool _hasInitialData = false;
  final GlobalKey<BoardsTabState> _boardsTabKey = GlobalKey<BoardsTabState>();

  @override
  void initState() {
    super.initState();
    currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";
    _tabController = TabController(length: 5, vsync: this);
    _tabController.addListener(() {
      if (mounted) setState(() {});
    });
    _loadCachedData();
    _syncProfileStatsSilent();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  /// Load cached profile data for instant UI
  void _loadCachedData() {
    if (currentUserId.isEmpty) return;
    final cached = HiveCacheService.get(
      '${HiveCacheService.keyProfile}$currentUserId',
      maxAgeMinutes: 60,
    );
    if (cached != null && mounted) {
      setState(() {
        _userData = cached;
        _hasInitialData = true;
      });
    }
  }

  /// Cache profile data after Firestore load
  void _cacheProfileData(Map<String, dynamic> userData) {
    // Filter out non-serializable data before caching
    final serializable = <String, dynamic>{};
    userData.forEach((key, value) {
      if (value is String || value is num || value is bool || value == null ||
          value is List || value is Map) {
        serializable[key] = value;
      }
    });
    HiveCacheService.put(
      '${HiveCacheService.keyProfile}$currentUserId',
      serializable,
    );
  }

  void _showLogoutDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.logout),
        content: Text(l10n.logoutConfirmation),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel.toUpperCase()),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await FirebaseAuth.instance.signOut();
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text(l10n.yes.toUpperCase(),
                style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  /// Core Firestore sync logic — shared between interactive and silent variants.
  Future<void> _performStatsSync() async {
    final firestore = FirebaseFirestore.instance;
    final followersSnap = await firestore
        .collection('users')
        .doc(currentUserId)
        .collection('followers')
        .get();
    final followingSnap = await firestore
        .collection('users')
        .doc(currentUserId)
        .collection('following')
        .get();

    final int validFollowers = followersSnap.docs.length;
    final int validFollowing = followingSnap.docs.length;

    final storiesSnap = await firestore
        .collection('stories')
        .where('authorId', isEqualTo: currentUserId)
        .where('isPublished', isEqualTo: true)
        .get();

    int totalViews = 0;
    int workCount = storiesSnap.docs.length;

    for (var doc in storiesSnap.docs) {
      final data = doc.data();
      final sStats = data['stats'] as Map<String, dynamic>? ?? {};
      totalViews += (sStats['views'] as num? ?? 0).toInt();
    }

    await firestore.collection('users').doc(currentUserId).update({
      'followerCount': validFollowers,
      'stats.followers': validFollowers,
      'stats.following': validFollowing,
      'stats.works': workCount,
      'stats.views': totalViews,
    });
  }

  Future<void> _syncProfileStats() async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context)!;
    setState(() => _isLoading = true);

    try {
      await _performStatsSync();
      if (mounted) {
        messenger.showSnackBar(SnackBar(
            content: Text(l10n.success), backgroundColor: Colors.green));
      }
    } catch (e) {
      if (mounted) {
        messenger.showSnackBar(SnackBar(
            content: Text(l10n.error(e.toString())),
            backgroundColor: Colors.red));
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _syncProfileStatsSilent() async {
    if (currentUserId.isEmpty) return;
    try {
      await _performStatsSync();
    } catch (_) {
      // Silent sync — errors are non-critical
    }
  }


  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (kIsWeb) {
      return WebProfileScreen(
        toggleTheme: widget.toggleTheme,
        isDarkMode: widget.isDarkMode,
      );
    }

    if (currentUserId.isEmpty) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.person_off_outlined, size: 64, color: Colors.grey[400]),
              const SizedBox(height: 16),
              Text(
                l10n.loginRequired,
                style: TextStyle(fontSize: 18, color: Colors.grey[600]),
              ),
            ],
          ),
        ),
      );
    }

    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .snapshots(),
      builder: (context, snapshot) {
        // Use cached data while Firestore is loading
        Map<String, dynamic> userData;
        if (snapshot.hasData && snapshot.data!.exists) {
          userData = snapshot.data!.data() as Map<String, dynamic>? ?? {};
          // Cache for next time
          _cacheProfileData(userData);
        } else if (_hasInitialData) {
          userData = _userData;
        } else if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        } else {
          userData = {};
        }

        // Safe casting for stats Map
        final Map<String, dynamic> stats = userData['stats'] != null
            ? Map<String, dynamic>.from(userData['stats'] as Map)
            : {};

        List<Map<String, dynamic>> badges =
            BadgeHelper.calculateBadges(stats, l10n, userData);

        int maxLevel = 0;
        for (var b in badges) {
          if (b['level'] > (maxLevel)) maxLevel = b['level'];
        }
        Color rankColor = BadgeHelper.getBorderColor(maxLevel);

        final screenWidth = MediaQuery.of(context).size.width;
        final isDesktopWeb = kIsWeb || screenWidth >= 900;

        final bodyWidget = Stack(
          children: [
            NestedScrollView(
              headerSliverBuilder: (context, innerBoxIsScrolled) {
                return [
                  ProfileHeader(
                    userData: userData,
                    currentUserId: currentUserId,
                    isDark: widget.isDarkMode,
                    toggleTheme: widget.toggleTheme,
                    onLogout: () => _showLogoutDialog(context),
                    onSync: _syncProfileStats,
                    rankColor: rankColor,
                    badges: badges,
                    onTapStories: () => _tabController.animateTo(0),
                    onTapReads: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (c) => const CodexWrappedScreen()),
                    ),
                  ),
                  SliverPersistentHeader(
                    delegate: _SliverAppBarDelegate(
                      PreferredSize(
                        preferredSize: const Size.fromHeight(52),
                        child: ClipRect(
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 6, horizontal: 16),
                              decoration: BoxDecoration(
                                color: widget.isDarkMode
                                    ? const Color(0xFF0D0D1A).withValues(alpha: 0.85)
                                    : Colors.grey.shade50.withValues(alpha: 0.85),
                                border: Border(
                                    bottom: BorderSide(
                                        color: widget.isDarkMode
                                            ? Colors.white.withValues(alpha: 0.08)
                                            : Colors.black.withValues(alpha: 0.04),
                                        width: 0.5)),
                              ),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: widget.isDarkMode
                                      ? Colors.white.withValues(alpha: 0.06)
                                      : Colors.black.withValues(alpha: 0.03),
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: widget.isDarkMode
                                        ? Colors.white.withValues(alpha: 0.08)
                                        : Colors.black.withValues(alpha: 0.04),
                                  ),
                                ),
                                child: TabBar(
                                  controller: _tabController,
                                  indicatorColor: Colors.transparent,
                                  indicator: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFFFF8C00),
                                        Color(0xFFE65100),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.orange.withValues(alpha: 0.3),
                                        blurRadius: 8,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  labelColor: Colors.white,
                                  unselectedLabelColor: Colors.grey,
                                  labelStyle: GoogleFonts.outfit(
                                      fontWeight: FontWeight.w700, fontSize: 11),
                                  unselectedLabelStyle: GoogleFonts.outfit(
                                      fontWeight: FontWeight.w500, fontSize: 11),
                                  isScrollable: true,
                                  dividerColor: Colors.transparent,
                                  labelPadding: const EdgeInsets.symmetric(
                                      horizontal: 14),
                                  indicatorPadding: const EdgeInsets.symmetric(
                                      vertical: 3),
                                  tabs: [
                                    Tab(text: l10n.stories.toUpperCase()),
                                    Tab(text: l10n.boards.toUpperCase()),
                                    Tab(text: l10n.discussionTitle.toUpperCase()),
                                    Tab(text: l10n.readingLists.toUpperCase()),
                                    Tab(text: l10n.achievements.toUpperCase()),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      widget.isDarkMode,
                    ),
                    pinned: true,
                  ),
                ];
              },
              body: TabBarView(
                controller: _tabController,
                children: [
                  MyStoriesTab(userId: currentUserId),
                  BoardsTab(
                      key: _boardsTabKey,
                      userId: currentUserId, currentUserId: currentUserId),
                  DiscussionsTab(
                      userId: currentUserId, currentUserId: currentUserId),
                  ReadingListsTab(
                      userId: currentUserId,
                      currentUserId: currentUserId,
                      isDark: widget.isDarkMode,
                      userData: userData),
                  AchievementsTab(
                      userId: currentUserId,
                      isDark: widget.isDarkMode,
                      stats: stats,
                      badges: badges),
                ],
              ),
            ),
            if (_isLoading)
              Container(
                color: Colors.black26,
                child: const Center(child: CircularProgressIndicator()),
              ),
          ],
        );

        final profileScaffold = Scaffold(
          body: bodyWidget,
          floatingActionButton: AnimatedBuilder(
            animation: _tabController,
            builder: (context, _) {
              final bool showFAB =
                  _tabController.index == 1 && !_tabController.indexIsChanging;
              if (!showFAB) return const SizedBox.shrink();

              return Padding(
                padding: EdgeInsets.only(
                    bottom: 85 + MediaQuery.of(context).padding.bottom),
                child: FloatingActionButton(
                  onPressed: () =>
                      _boardsTabKey.currentState?.pickAndUploadImage(),
                  backgroundColor: Colors.orange,
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  child:
                      const Icon(Icons.add_a_photo_rounded, color: Colors.white),
                ),
              );
            },
          ),
        );

        return isDesktopWeb
            ? Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1060),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.08),
                          blurRadius: 20,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: profileScaffold,
                  ),
                ),
              )
            : profileScaffold;
      },
    );
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate(this._widget, this.isDark);
  final PreferredSizeWidget _widget;
  final bool isDark;

  @override
  double get minExtent => _widget.preferredSize.height;
  @override
  double get maxExtent => _widget.preferredSize.height;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return _widget;
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) => false;
}
