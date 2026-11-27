import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/hive_cache_service.dart';
import '../services/notification_service.dart';
import '../utils/badge_helper.dart';
import '../widgets/profile/public_profile_header.dart';
import '../widgets/profile/tabs/my_stories_tab.dart';
import '../widgets/profile/tabs/boards_tab.dart';
import '../widgets/profile/tabs/discussions_tab.dart';
import '../widgets/profile/tabs/reading_lists_tab.dart';
import '../widgets/profile/tabs/achievements_tab.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import '../services/discussion_service.dart';
import '../services/wallet_service.dart';
import 'web/profile/web_public_profile_screen.dart';

class PublicProfileScreen extends StatefulWidget {
  final String userId;

  const PublicProfileScreen({super.key, required this.userId});

  @override
  State<PublicProfileScreen> createState() => _PublicProfileScreenState();
}

class _PublicProfileScreenState extends State<PublicProfileScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  bool isFollowing = false;
  bool isBlocked = false;
  bool isBlockedByThem = false;
  bool isSubscribedToWriter = false;
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";
  final DiscussionService _discussionService = DiscussionService();
  bool _isAdmin = false;
  final GlobalKey<BoardsTabState> _boardsTabKey = GlobalKey<BoardsTabState>();

  // Cache-first: instant UI data
  Map<String, dynamic> _cachedUserData = {};
  bool _hasCachedData = false;

  @override
  void initState() {
    super.initState();
    final bool isOfficial = widget.userId == "codex_library_official";
    // Güncellenen tab sayısı: Stories, Boards, Discussions, Reading Lists, Achievements (Toplam 5)
    _tabController = TabController(length: isOfficial ? 1 : 5, vsync: this);
    _tabController.addListener(() {
      if (mounted) setState(() {});
    });
    _loadCachedData();
    _checkFollowStatus();
    _checkBlockStatus();
    _checkAdminStatus();
    _checkSubscriptionStatus();
    _syncStatsSilent();
  }

  void _checkSubscriptionStatus() async {
    if (currentUserId.isEmpty) return;
    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(currentUserId)
        .collection('activeSubscriptions')
        .doc(widget.userId)
        .get();
        
    if (mounted) {
      if (doc.exists) {
        final expiryDate = (doc.data()?['expiryDate'] as Timestamp?)?.toDate();
        if (expiryDate != null && expiryDate.isAfter(DateTime.now())) {
          setState(() => isSubscribedToWriter = true);
        } else {
          setState(() => isSubscribedToWriter = false);
        }
      } else {
        setState(() => isSubscribedToWriter = false);
      }
    }
  }

  void _checkAdminStatus() async {
    if (currentUserId.isEmpty) return;
    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(currentUserId)
        .get();
    if (mounted) setState(() => _isAdmin = doc.data()?['role'] == 'admin');
  }

  Future<void> _syncStats() async {
    try {
      final storiesSnap = await FirebaseFirestore.instance
          .collection('stories')
          .where('authorId', isEqualTo: widget.userId)
          .where('isPublished', isEqualTo: true)
          .get();

      int totalViews = 0;
      int workCount = storiesSnap.docs.length;

      for (var doc in storiesSnap.docs) {
        final data = doc.data();
        final sStats = data['stats'] as Map<String, dynamic>? ?? {};
        totalViews += (sStats['views'] as num? ?? 0).toInt();
      }

      await FirebaseFirestore.instance
          .collection('users')
          .doc(widget.userId)
          .update({
        'stats.works': workCount,
        'stats.views': totalViews,
      });

      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.success), backgroundColor: Colors.green));
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.error(e.toString())),
            backgroundColor: Colors.red));
      }
    }
  }

  Future<void> _syncStatsSilent() async {
    try {
      final storiesSnap = await FirebaseFirestore.instance
          .collection('stories')
          .where('authorId', isEqualTo: widget.userId)
          .where('isPublished', isEqualTo: true)
          .get();

      int totalViews = 0;
      int workCount = storiesSnap.docs.length;

      for (var doc in storiesSnap.docs) {
        final data = doc.data();
        final sStats = data['stats'] as Map<String, dynamic>? ?? {};
        totalViews += (sStats['views'] as num? ?? 0).toInt();
      }

      await FirebaseFirestore.instance
          .collection('users')
          .doc(widget.userId)
          .update({
        'stats.works': workCount,
        'stats.views': totalViews,
      });
    } catch (e) {
      debugPrint("Silent sync stats error: $e");
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _checkFollowStatus() async {
    if (currentUserId.isEmpty) return;
    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(currentUserId)
        .collection('following')
        .doc(widget.userId)
        .get();
    if (mounted) setState(() => isFollowing = doc.exists);
  }

  void _checkBlockStatus() async {
    if (currentUserId.isEmpty) return;

    try {
      // Biz onları engelledik mi?
      final blockedByMe = await _discussionService.isUserBlocked(widget.userId);

      // Onlar bizi engelledi mi?
      bool blockedByThem = false;
      try {
        final blockedByThemDoc = await FirebaseFirestore.instance
            .collection('users')
            .doc(widget.userId)
            .collection('blocked_users')
            .doc(currentUserId)
            .get();
        blockedByThem = blockedByThemDoc.exists;
      } catch (e) {
        // İzin hatası - muhtemelen engellenmiş olabilir
        debugPrint('Blocked check error: $e');
      }

      if (mounted) {
        setState(() {
          isBlocked = blockedByMe;
          isBlockedByThem = blockedByThem;
        });
      }
    } catch (e) {
      debugPrint('Block status check error: $e');
    }
  }

  Future<void> _toggleFollow() async {
    if (currentUserId.isEmpty) return;

    try {
      final l10n = AppLocalizations.of(context)!;
      await NotificationService.toggleFollow(
        targetUserId: widget.userId,
        isFollowing: isFollowing,
        l10n: l10n,
      );
      if (mounted) setState(() => isFollowing = !isFollowing);
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.error(e.toString()))));
      }
    }
  }

  Future<void> _reportUser(String reason) async {
    if (currentUserId.isEmpty) return;
    try {
      await _discussionService.reportUser(widget.userId, reason);
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.reportSent)));
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.error(e.toString()))));
      }
    }
  }

  Future<void> _blockUser(Map<String, dynamic> userData) async {
    if (currentUserId.isEmpty) return;
    final l10n = AppLocalizations.of(context)!;
    try {
      await _discussionService.blockUser(widget.userId,
          userData['name'] ?? l10n.author, userData['profilePic']);
      if (mounted) {
          final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.userBlocked)));
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
          final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.error(e.toString()))));
      }
    }
  }

  void _showReportDialog() {
    final l10n = AppLocalizations.of(context)!;
    final TextEditingController reasonController = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.reportUser),
        content: TextField(
          controller: reasonController,
          decoration: InputDecoration(hintText: l10n.reportReason),
          maxLines: 3,
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
          ElevatedButton(
            onPressed: () {
              if (reasonController.text.trim().isNotEmpty) {
                Navigator.pop(ctx);
                _reportUser(reasonController.text.trim());
              }
            },
            child: Text(l10n.send),
          ),
        ],
      ),
    ).then((_) => reasonController.dispose());
  }

  void _showSubscribeDialog(Map<String, dynamic> userData) {
    if (currentUserId.isEmpty) return;
    if (isSubscribedToWriter) return; 
    
    final l10n = AppLocalizations.of(context)!;
    final int price = userData['subscriptionPriceCoins'] ?? 50;
    final String benefits = userData['subscriptionBenefits'] ?? '';
    
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.yazaraAboneOl),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.buYazariDestekleyerekDaha, 
                style: const TextStyle(fontWeight: FontWeight.w500, fontStyle: FontStyle.italic)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.amber.withValues(alpha: 0.1),
                border: Border.all(color: Colors.amber.withValues(alpha: 0.5)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   Row(
                    children: [
                      const Icon(Icons.stars, color: Colors.amber, size: 20),
                      const SizedBox(width: 8),
                      Text(l10n.monthlySupportCoins(price), style: const TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  if (benefits.isNotEmpty) ...[
                    const Divider(height: 16),
                    Text(l10n.sizeOzelAvantajlar, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    const SizedBox(height: 4),
                    Text(benefits, style: const TextStyle(fontSize: 13)),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(l10n.onayladiginizdaBelirtilenMiktarCuzdaninizdan,
              style: const TextStyle(fontSize: 12, color: Colors.grey)
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel.toUpperCase()),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(ctx);
              _processSubscription(price);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.amber, foregroundColor: Colors.black),
            child: Text(l10n.confirmUpper),
          ),
        ],
      ),
    );
  }

  Future<void> _processSubscription(int price) async {
    final success = await WalletService.subscribeToWriter(
      readerId: currentUserId,
      writerId: widget.userId,
      coinPrice: price,
    );
    
    if (mounted) {
      final l10n = AppLocalizations.of(context)!;
      if (success) {
        setState(() => isSubscribedToWriter = true);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.abonelikBasarili), backgroundColor: Colors.green),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.yetersizBakiyeHata), backgroundColor: Colors.red),
        );
      }
    }
  }

  void _loadCachedData() {
    final cached = HiveCacheService.get(
      '${HiveCacheService.keyPublicProfile}${widget.userId}',
      maxAgeMinutes: 60,
    );
    if (cached != null && mounted) {
      setState(() {
        _cachedUserData = cached;
        _hasCachedData = true;
      });
    }
  }

  void _cacheProfileData(Map<String, dynamic> userData) {
    final serializable = <String, dynamic>{};
    userData.forEach((key, value) {
      if (value is String || value is num || value is bool || value == null ||
          value is List || value is Map) {
        serializable[key] = value;
      }
    });
    HiveCacheService.put(
      '${HiveCacheService.keyPublicProfile}${widget.userId}',
      serializable,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return WebPublicProfileScreen(userId: widget.userId);
    }

    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(widget.userId)
          .snapshots(),
      builder: (context, snapshot) {
        // Use cached data while Firestore is loading
        Map<String, dynamic> resolvedUserData;
        bool hasRealData = snapshot.hasData && snapshot.data!.exists;

        if (!hasRealData && !_hasCachedData) {
          if (!snapshot.hasData) {
            return const Scaffold(
                body: Center(child: CircularProgressIndicator()));
          }
        }

        // Bizi engelleyen kullanıcı - Instagram tarzı "Kullanıcı bulunamadı"
        if (isBlockedByThem) {
            final l10n = AppLocalizations.of(context)!;
          return Scaffold(
            appBar: AppBar(
              title: Text(l10n.profile),
              centerTitle: true,
            ),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.person_off_outlined,
                      size: 80, color: Colors.grey.shade400),
                  const SizedBox(height: 16),
                  Text(
                    l10n.userNotFound,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.grey.shade600,
                        ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        }

        // Biz engelledik - engel kaldırma seçeneği göster
        if (isBlocked) {
            final l10n = AppLocalizations.of(context)!;
          return Scaffold(
            appBar: AppBar(
              title: Text(l10n.profile),
              centerTitle: true,
            ),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      shape: BoxShape.circle,
                    ),
                    child:
                        Icon(Icons.block, size: 60, color: Colors.red.shade400),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    l10n.youBlockedThisUser,
                    style: Theme.of(context).textTheme.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Text(l10n.buKullaniciylaEtkilesimeGecemezsiniz, style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.grey.shade600,
                          ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 32),
                  OutlinedButton.icon(
                    onPressed: () async {
                      await _discussionService.unblockUser(widget.userId);
                      if (!context.mounted) return;
                      setState(() => isBlocked = false);
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(l10n.userUnblocked)));
                    },
                    icon: const Icon(Icons.lock_open),
                    label: Text(l10n.unblock),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 12),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        if (hasRealData) {
          resolvedUserData = snapshot.data!.data() as Map<String, dynamic>? ?? {};
          if (resolvedUserData['isDeleted'] == true || resolvedUserData['deleted'] == true || resolvedUserData['status'] == 'deleted') {
            final l10n = AppLocalizations.of(context)!;
            return Scaffold(
              appBar: AppBar(title: Text(l10n.profile), centerTitle: true),
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.no_accounts_rounded, size: 80, color: Colors.grey.shade400),
                    const SizedBox(height: 16),
                    Text(
                      l10n.userNotFound,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Colors.grey.shade600,
                          ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          }
          _cacheProfileData(resolvedUserData);
        } else {
          resolvedUserData = _cachedUserData;
        }
        final userData = resolvedUserData;
        // Safe casting for stats Map
        final Map<String, dynamic> stats = userData['stats'] != null
            ? Map<String, dynamic>.from(userData['stats'] as Map)
            : {};
        final badges = BadgeHelper.calculateBadges(stats, l10n, userData);

        int maxLevel = 0;
        for (var b in badges) {
          if (b['level'] > maxLevel) maxLevel = b['level'];
        }
        Color rankColor = BadgeHelper.getBorderColor(maxLevel);

        final bool isOfficial = widget.userId == "codex_library_official";

        return Scaffold(
          body: NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) => [
              PublicProfileHeader(
                userData: userData,
                userId: widget.userId,
                currentUserId: currentUserId,
                isFollowing: isFollowing,
                onToggleFollow: _toggleFollow,
                rankColor: rankColor,
                onReport: _showReportDialog,
                onBlock: () => _blockUser(userData),
                onSync: _isAdmin ? _syncStats : null,
                badges: badges,
                isWriterSubscribable: userData['isSubscribedAuthor'] == true,
                isSubscribed: isSubscribedToWriter,
                onSubscribe: () => _showSubscribeDialog(userData),
                onTapStories: () => _tabController.animateTo(0),
              ),
              if (!isOfficial)
                SliverPersistentHeader(
                  pinned: true,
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
                              color: isDark
                                  ? const Color(0xFF0D0D1A).withValues(alpha: 0.85)
                                  : Colors.grey.shade50.withValues(alpha: 0.85),
                              border: Border(
                                  bottom: BorderSide(
                                      color: isDark
                                          ? Colors.white.withValues(alpha: 0.08)
                                          : Colors.black.withValues(alpha: 0.04),
                                      width: 0.5)),
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                color: isDark
                                    ? Colors.white.withValues(alpha: 0.06)
                                    : Colors.black.withValues(alpha: 0.03),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: isDark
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
                  ),
                )
              else
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 20, horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center, // Centered
                      children: [
                        const Divider(),
                        const SizedBox(height: 10),
                        Text(
                          l10n.stories.toUpperCase(),
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Colors.orange,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Container(height: 2, width: 40, color: Colors.orange),
                      ],
                    ),
                  ),
                ),
            ],
            body: TabBarView(
              controller: _tabController,
              children: isOfficial
                  ? [MyStoriesTab(userId: widget.userId)]
                  : [
                      MyStoriesTab(userId: widget.userId),
                      BoardsTab(
                          key: _boardsTabKey,
                          userId: widget.userId, currentUserId: currentUserId),
                      DiscussionsTab(
                          userId: widget.userId, currentUserId: currentUserId),
                      ReadingListsTab(
                          userId: widget.userId,
                          currentUserId: currentUserId,
                          isDark: isDark,
                          userData: userData),
                      AchievementsTab(
                          userId: widget.userId,
                          isDark: isDark,
                          stats: stats,
                          badges: badges),
                    ],
            ),
          ),
          floatingActionButton: AnimatedBuilder(
            animation: _tabController,
            builder: (context, _) {
              final bool showFAB = _tabController.index == 1 &&
                  !_tabController.indexIsChanging &&
                  widget.userId == currentUserId;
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
      },
    );
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate(this._widget);
  final PreferredSizeWidget _widget;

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
