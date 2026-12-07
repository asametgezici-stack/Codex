import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';
import '../services/hive_cache_service.dart';
import '../services/user_session_stream.dart';
import '../utils/badge_helper.dart';
import '../widgets/profile/profile_header.dart';
import '../widgets/profile/tabs/my_stories_tab.dart';
import '../widgets/profile/tabs/boards_tab.dart';
import '../widgets/profile/tabs/discussions_tab.dart';
import '../widgets/profile/tabs/reading_lists_tab.dart';
import '../widgets/profile/tabs/subscriptions_tab.dart';
import '../widgets/profile/tabs/achievements_tab.dart';
import 'codex_wrapped_screen.dart';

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
    _tabController = TabController(length: 6, vsync: this);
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
    if (cached != null) {
      _userData = cached;
      _hasInitialData = true;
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
    final t = context.folio;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        title: Text(
          l10n.logout,
          style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
        ),
        content: Text(
          l10n.logoutConfirmation,
          style: FolioTypography.body(color: t.inkSecondary, fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              l10n.cancel.toUpperCase(),
              style: FolioTypography.mono(color: t.inkSecondary, fontWeight: FontWeight.w700),
            ),
          ),
          FolioTactileButton(
            label: l10n.yes.toUpperCase(),
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            onPressed: () async {
              Navigator.pop(ctx);
              await FirebaseAuth.instance.signOut();
            },
          ),
        ],
      ),
    );
  }

  /// Core Firestore sync logic — shared between interactive and silent variants.
  Future<void> _performStatsSync() async {
    final firestore = FirebaseFirestore.instance;
    final userRef = firestore.collection('users').doc(currentUserId);

    final results = await Future.wait([
      userRef.get(),
      userRef.collection('followers').get(),
      userRef.collection('following').get(),
      firestore
          .collection('stories')
          .where('authorId', isEqualTo: currentUserId)
          .where('isPublished', isEqualTo: true)
          .get(),
      userRef.collection('library').get(),
      userRef.collection('reading_days').count().get(),
    ]);

    final userDoc = results[0] as DocumentSnapshot<Map<String, dynamic>>;
    final followersSnap = results[1] as QuerySnapshot<Map<String, dynamic>>;
    final followingSnap = results[2] as QuerySnapshot<Map<String, dynamic>>;
    final storiesSnap = results[3] as QuerySnapshot<Map<String, dynamic>>;
    final librarySnap = results[4] as QuerySnapshot<Map<String, dynamic>>;
    final readingDaysCount = (results[5] as AggregateQuerySnapshot).count ?? 0;

    final existingData = userDoc.data() ?? {};
    final existingStats = existingData['stats'] is Map
        ? Map<String, dynamic>.from(existingData['stats'] as Map)
        : <String, dynamic>{};

    final int validFollowers = followersSnap.docs.length;
    final int validFollowing = followingSnap.docs.length;

    int totalViews = 0;
    int totalWrittenWords = 0;
    final int workCount = storiesSnap.docs.length;

    for (var doc in storiesSnap.docs) {
      final data = doc.data();
      final sStats = data['stats'] is Map
          ? Map<String, dynamic>.from(data['stats'] as Map)
          : <String, dynamic>{};
      totalViews += (sStats['views'] as num? ?? 0).toInt();
      final wWords = (sStats['totalWords'] as num?) ??
          (sStats['wordCount'] as num?) ??
          (data['wordCount'] as num?) ??
          0;
      totalWrittenWords += wWords.toInt();
    }

    int savedLibraryCount = 0;
    int booksReadCount = 0;
    int chaptersReadCount = 0;
    for (var doc in librarySnap.docs) {
      final data = doc.data();
      final isSavedFlag = data['isSaved'];
      final hasAddedAt = data['addedAt'] != null;
      if (isSavedFlag == true || (isSavedFlag != false && hasAddedAt)) {
        savedLibraryCount++;
      }
      final readChapters = data['readChapters'];
      final readListCount = readChapters is List ? readChapters.length : 0;
      final hasReadHistory = data['lastReadAt'] != null ||
          data['lastChapterId'] != null ||
          readListCount > 0 ||
          ((data['progress'] as num?) ?? 0) > 0;
      if (hasReadHistory) {
        booksReadCount++;
        chaptersReadCount += readListCount > 0 ? readListCount : 1;
      }
    }

    final int mergedXp = BadgeHelper.resolveXp(existingData, existingStats);
    final int existingWritten =
        (existingStats['written_words'] as num?)?.toInt() ?? 0;
    final int existingBooks = (existingStats['books'] as num?)?.toInt() ?? 0;
    final int existingChapters =
        (existingStats['chapters'] as num?)?.toInt() ?? 0;
    final int existingDaysActive =
        (existingStats['days_active'] as num?)?.toInt() ?? 0;
    final int maxStreak = (existingStats['max_streak'] as num?)?.toInt() ?? 0;

    final int syncedWritten =
        totalWrittenWords > existingWritten ? totalWrittenWords : existingWritten;
    final int syncedBooks =
        booksReadCount > existingBooks ? booksReadCount : existingBooks;
    final int syncedChapters =
        chaptersReadCount > existingChapters ? chaptersReadCount : existingChapters;
    final int syncedDaysActive = [
      existingDaysActive,
      readingDaysCount,
      maxStreak,
    ].reduce((a, b) => a > b ? a : b);

    await userRef.update({
      'xp': mergedXp,
      'followerCount': validFollowers,
      'stats.xp': mergedXp,
      'stats.followers': validFollowers,
      'stats.following': validFollowing,
      'stats.works': workCount,
      'stats.views': totalViews,
      'stats.written_words': syncedWritten,
      'stats.library_count': savedLibraryCount,
      'stats.books': syncedBooks,
      'stats.chapters': syncedChapters,
      'stats.days_active': syncedDaysActive,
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

    if (currentUserId.isEmpty) {
      final t = context.folio;
      return Scaffold(
        backgroundColor: t.bgCanvas,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.person_off_outlined, size: 58, color: t.inkMuted),
              const SizedBox(height: 16),
              Text(
                l10n.loginRequired,
                style: FolioTypography.body(color: t.inkSecondary, fontSize: 16),
              ),
            ],
          ),
        ),
      );
    }

    return StreamBuilder<DocumentSnapshot>(
      stream: UserSessionStream.instance.streamFor(currentUserId),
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
          return const SingleChildScrollView(child: StoryDetailSkeleton());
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
        final t = context.folio;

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
                        preferredSize: const Size.fromHeight(54),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 6, horizontal: 14),
                          decoration: BoxDecoration(
                            color: t.bgCanvas,
                            border: Border(
                              bottom: BorderSide(
                                color: t.borderSubtle,
                                width: FolioMetrics.hairline,
                              ),
                            ),
                          ),
                          child: Container(
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              color: t.surfaceCard,
                              borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                              border: Border.all(
                                color: t.borderSubtle,
                                width: FolioMetrics.hairline,
                              ),
                            ),
                            child: TabBar(
                              controller: _tabController,
                              indicatorColor: Colors.transparent,
                              indicator: BoxDecoration(
                                color: t.contrastBlock,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              labelColor: t.contrastInk,
                              unselectedLabelColor: t.inkSecondary,
                              labelStyle: FolioTypography.mono(
                                color: t.contrastInk,
                                fontWeight: FontWeight.w700,
                                fontSize: 11,
                              ),
                              unselectedLabelStyle: FolioTypography.mono(
                                color: t.inkSecondary,
                                fontWeight: FontWeight.w600,
                                fontSize: 11,
                              ),
                              isScrollable: true,
                              dividerColor: Colors.transparent,
                              labelPadding: const EdgeInsets.symmetric(horizontal: 14),
                              indicatorSize: TabBarIndicatorSize.tab,
                              tabs: [
                                Tab(text: l10n.stories.toUpperCase()),
                                Tab(text: l10n.boards.toUpperCase()),
                                Tab(text: l10n.discussionTitle.toUpperCase()),
                                Tab(text: l10n.readingLists.toUpperCase()),
                                Tab(text: l10n.subProfileTabUpper),
                                Tab(text: l10n.achievements.toUpperCase()),
                              ],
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
                  SubscriptionsTab(
                      userId: currentUserId,
                      isOwnProfile: true),
                  AchievementsTab(
                      userId: currentUserId,
                      isDark: widget.isDarkMode,
                      stats: stats,
                      badges: badges,
                      userData: userData),
                ],
              ),
            ),
            if (_isLoading)
              Container(
                color: Colors.black26,
                child: Center(
                  child: CircularProgressIndicator(color: t.signalCoral),
                ),
              ),
          ],
        );

        final profileScaffold = Scaffold(
          backgroundColor: t.bgCanvas,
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
                child: GestureDetector(
                  onTap: () => _boardsTabKey.currentState?.pickAndUploadImage(),
                  child: Container(
                    width: 54,
                    height: 54,
                    decoration: BoxDecoration(
                      color: t.signalCoral,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: t.contrastBlock, width: 1.5),
                    ),
                    child: const Icon(Icons.add_a_photo_rounded, color: Colors.white, size: 22),
                  ),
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
