import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';
import '../services/hive_cache_service.dart';
import '../services/notification_service.dart';
import '../utils/badge_helper.dart';
import '../widgets/profile/public_profile_header.dart';
import '../widgets/profile/tabs/my_stories_tab.dart';
import '../widgets/profile/tabs/boards_tab.dart';
import '../widgets/profile/tabs/discussions_tab.dart';
import '../widgets/profile/tabs/reading_lists_tab.dart';
import '../widgets/profile/tabs/subscriptions_tab.dart';
import '../widgets/profile/tabs/achievements_tab.dart';
import '../services/discussion_service.dart';
import '../services/economy_config_service.dart';
import '../services/wallet_service.dart';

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
  DateTime? _writerSubExpiry;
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
    // Güncellenen tab sayısı: Stories, Boards, Discussions, Reading Lists, Subscriptions, Achievements (Toplam 6)
    _tabController = TabController(length: isOfficial ? 1 : 6, vsync: this);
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
          setState(() {
            isSubscribedToWriter = true;
            _writerSubExpiry = expiryDate;
          });
        } else {
          setState(() {
            isSubscribedToWriter = false;
            _writerSubExpiry = null;
          });
        }
      } else {
        setState(() {
          isSubscribedToWriter = false;
          _writerSubExpiry = null;
        });
      }
    }
  }

  void _checkAdminStatus() async {
    if (currentUserId.isEmpty) return;
    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(currentUserId)
        .get();
    final d = doc.data();
    final isAdmin = d?['role'] == 'admin' || d?['isAdmin'] == true;
    if (mounted) {
      setState(() => _isAdmin = isAdmin);
      if (isAdmin && currentUserId != widget.userId) {
        _syncStatsSilent();
      }
    }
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
    if (currentUserId != widget.userId && !_isAdmin) return;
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
    final t = context.folio;
    final TextEditingController reasonController = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        title: Text(
          l10n.reportUser,
          style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
        ),
        content: TextField(
          controller: reasonController,
          style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
          decoration: InputDecoration(
            hintText: l10n.reportReason,
            hintStyle: FolioTypography.body(color: t.inkMuted, fontSize: 14),
            filled: true,
            fillColor: t.surfaceElevated,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
              borderSide: BorderSide(color: t.borderSubtle),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
              borderSide: BorderSide(color: t.borderSubtle),
            ),
          ),
          maxLines: 3,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              l10n.cancel,
              style: FolioTypography.body(color: t.inkSecondary, fontWeight: FontWeight.w600),
            ),
          ),
          FolioTactileButton(
            label: l10n.send,
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            onPressed: () {
              if (reasonController.text.trim().isNotEmpty) {
                Navigator.pop(ctx);
                _reportUser(reasonController.text.trim());
              }
            },
          ),
        ],
      ),
    ).then((_) => reasonController.dispose());
  }

  bool get _canRenewWriterSub {
    if (!isSubscribedToWriter || _writerSubExpiry == null) return false;
    final remaining = _writerSubExpiry!.difference(DateTime.now());
    return remaining.inSeconds > 0 && remaining.inHours <= 72;
  }

  void _showSubscribeDialog(Map<String, dynamic> userData) {
    if (currentUserId.isEmpty) return;
    if (isSubscribedToWriter && !_canRenewWriterSub) return;

    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final cfg = EconomyConfigService.current;
    final rawPrice =
        userData['subscriptionPriceCoins'] ?? userData['subscriptionPrice'];
    final int price =
        cfg.clampWriterSubPrice(rawPrice is num ? rawPrice : null);
    final List<String> benefitItems = EconomyConfig.parseBenefitsList(
      userData['subscriptionBenefits'] ?? userData['subscriptionBenefitsText'],
    );
    final String benefits = benefitItems.join('\n• ');
    final bool isRenewing = _canRenewWriterSub;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        title: Text(
          l10n.yazaraAboneOl,
          style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.buYazariDestekleyerekDaha,
              style: FolioTypography.body(color: t.inkSecondary, fontSize: 13.5)
                  .copyWith(fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: t.signalCoral.withValues(alpha: 0.08),
                border: Border.all(color: t.signalCoral.withValues(alpha: 0.35)),
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.stars_rounded, color: t.signalCoral, size: 19),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          l10n.monthlySupportCoins(price),
                          style: FolioTypography.body(
                            color: t.inkPrimary,
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (benefits.isNotEmpty) ...[
                    Divider(height: 16, color: t.borderSubtle),
                    Text(
                      l10n.sizeOzelAvantajlar,
                      style: FolioTypography.mono(
                        color: t.signalCoral,
                        fontWeight: FontWeight.w700,
                        fontSize: 11.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '• $benefits',
                      style: FolioTypography.body(color: t.inkSecondary, fontSize: 13),
                    ),
                  ],
                ],
              ),
            ),
            if (isRenewing) ...[
              const SizedBox(height: 10),
              Text(
                l10n.subRenewPreservesDays,
                style: FolioTypography.body(
                  color: const Color(0xFF059669),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            const SizedBox(height: 14),
            Text(
              l10n.onayladiginizdaBelirtilenMiktarCuzdaninizdan,
              style: FolioTypography.body(color: t.inkMuted, fontSize: 12),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              folioUpper(context, l10n.cancel),
              style: FolioTypography.mono(color: t.inkSecondary, fontWeight: FontWeight.w700),
            ),
          ),
          FolioTactileButton(
            label: l10n.confirmUpper,
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            onPressed: () async {
              Navigator.pop(ctx);
              _processSubscription(price);
            },
          ),
        ],
      ),
    );
  }

  Future<void> _processSubscription(int price) async {
    final res = await WalletService.subscribeToWriterDetailed(
      readerId: currentUserId,
      writerId: widget.userId,
      expectedCoinPrice: price,
    );

    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;

    if (res['success'] == true) {
      final rawExp = res['expiryDate']?.toString();
      final parsedExp = rawExp != null ? DateTime.tryParse(rawExp) : null;
      setState(() {
        isSubscribedToWriter = true;
        _writerSubExpiry =
            parsedExp ?? DateTime.now().add(const Duration(days: 30));
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            res['renewed'] == true
                ? l10n.subExtendedSuccess
                : l10n.abonelikBasarili,
          ),
          backgroundColor: Colors.green,
        ),
      );
      return;
    }

    final errCode = res['error']?.toString() ?? '';
    String errMsg;
    if (errCode == 'INSUFFICIENT_FUNDS') {
      errMsg = l10n.yetersizBakiyeHata;
    } else if (errCode == 'ALREADY_SUBSCRIBED') {
      errMsg = l10n.subAlreadyActiveError;
    } else if (errCode == 'PRICE_CHANGED') {
      final newP = res['currentPrice'];
      errMsg = l10n.subPriceChangedError(newP ?? '');
    } else {
      errMsg = res['message']?.toString() ?? l10n.yetersizBakiyeHata;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(errMsg), backgroundColor: Colors.red),
    );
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

        final t = context.folio;

        if (!hasRealData && !_hasCachedData) {
          if (!snapshot.hasData) {
            return Scaffold(
              backgroundColor: t.bgCanvas,
              body: const SingleChildScrollView(child: StoryDetailSkeleton()),
            );
          }
        }

        if (isBlockedByThem) {
          final l10n = AppLocalizations.of(context)!;
          return Scaffold(
            backgroundColor: t.bgCanvas,
            appBar: AppBar(
              backgroundColor: t.bgCanvas,
              surfaceTintColor: Colors.transparent,
              elevation: 0,
              title: Text(l10n.profile, style: FolioTypography.display(color: t.inkPrimary, fontSize: 20)),
              centerTitle: true,
            ),
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: FolioBentoCard(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.person_off_outlined, size: 64, color: t.inkMuted),
                      const SizedBox(height: 14),
                      Text(
                        l10n.userNotFound,
                        style: FolioTypography.display(color: t.inkSecondary, fontSize: 18),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }

        if (isBlocked) {
          final l10n = AppLocalizations.of(context)!;
          return Scaffold(
            backgroundColor: t.bgCanvas,
            appBar: AppBar(
              backgroundColor: t.bgCanvas,
              surfaceTintColor: Colors.transparent,
              elevation: 0,
              title: Text(l10n.profile, style: FolioTypography.display(color: t.inkPrimary, fontSize: 20)),
              centerTitle: true,
            ),
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: FolioBentoCard(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: t.statusDanger.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: t.statusDanger.withValues(alpha: 0.3)),
                        ),
                        child: Icon(Icons.block_rounded, size: 32, color: t.statusDanger),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        l10n.youBlockedThisUser,
                        style: FolioTypography.display(color: t.inkPrimary, fontSize: 19),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l10n.buKullaniciylaEtkilesimeGecemezsiniz,
                        style: FolioTypography.body(color: t.inkSecondary, fontSize: 13.5),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      FolioTactileButton(
                        label: l10n.unblock,
                        leadingIcon: Icons.lock_open_rounded,
                        variant: FolioButtonVariant.outlineHairline,
                        onPressed: () async {
                          await _discussionService.unblockUser(widget.userId);
                          if (!context.mounted) return;
                          setState(() => isBlocked = false);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(l10n.userUnblocked)),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }

        if (hasRealData) {
          resolvedUserData = snapshot.data!.data() as Map<String, dynamic>? ?? {};
          if (resolvedUserData['isDeleted'] == true ||
              resolvedUserData['deleted'] == true ||
              resolvedUserData['status'] == 'deleted') {
            final l10n = AppLocalizations.of(context)!;
            return Scaffold(
              backgroundColor: t.bgCanvas,
              appBar: AppBar(
                backgroundColor: t.bgCanvas,
                surfaceTintColor: Colors.transparent,
                elevation: 0,
                title: Text(l10n.profile, style: FolioTypography.display(color: t.inkPrimary, fontSize: 20)),
                centerTitle: true,
              ),
              body: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: FolioBentoCard(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.no_accounts_rounded, size: 64, color: t.inkMuted),
                        const SizedBox(height: 14),
                        Text(
                          l10n.userNotFound,
                          style: FolioTypography.display(color: t.inkSecondary, fontSize: 18),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }
          _cacheProfileData(resolvedUserData);
        } else {
          resolvedUserData = _cachedUserData;
        }
        final userData = resolvedUserData;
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
          backgroundColor: t.bgCanvas,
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
                canRenewSubscription: _canRenewWriterSub,
                onSubscribe: () => _showSubscribeDialog(userData),
                onTapStories: () => _tabController.animateTo(0),
              ),
              if (!isOfficial)
                SliverPersistentHeader(
                  pinned: true,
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
                              Tab(text: folioUpper(context, l10n.stories)),
                              Tab(text: folioUpper(context, l10n.boards)),
                              Tab(text: folioUpper(context, l10n.discussionTitle)),
                              Tab(text: folioUpper(context, l10n.readingLists)),
                              Tab(text: l10n.subProfileTabUpper),
                              Tab(text: folioUpper(context, l10n.achievements)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                )
              else
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                    child: Row(
                      children: [
                        FolioMonoBadge(
                          label: l10n.officialArchiveCatalogUpper,
                          icon: Icons.auto_stories_rounded,
                          backgroundColor: const Color(0xFF141413),
                          textColor: const Color(0xFFF2C97D),
                          borderColor:
                              const Color(0xFFD9A441).withValues(alpha: 0.45),
                        ),
                        const SizedBox(width: 10),
                        Expanded(child: Divider(color: t.borderSubtle)),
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
                      SubscriptionsTab(
                          userId: widget.userId,
                          isOwnProfile: widget.userId == currentUserId),
                      AchievementsTab(
                          userId: widget.userId,
                          isDark: isDark,
                          stats: stats,
                          badges: badges,
                          userData: userData),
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
