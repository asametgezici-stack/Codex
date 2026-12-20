import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/common/codex_cached_image.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';

import 'public_profile_screen.dart';

class MySubscriptionsScreen extends StatefulWidget {
  final String currentUserId;
  final int initialTabIndex;

  const MySubscriptionsScreen({
    super.key,
    required this.currentUserId,
    this.initialTabIndex = 0,
  });

  @override
  State<MySubscriptionsScreen> createState() => _MySubscriptionsScreenState();
}

class _MySubscriptionsScreenState extends State<MySubscriptionsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  Future<QuerySnapshot>? _mySubsFuture;
  Future<QuerySnapshot>? _mySubscribersFuture;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 2,
      vsync: this,
      initialIndex: widget.initialTabIndex.clamp(0, 1),
    );
    _refreshLists();
  }

  /// One-shot `.get()` instead of 2 permanent 100-doc `.snapshots()` streams (Billing Shield).
  void _refreshLists() {
    _mySubsFuture = FirebaseFirestore.instance
        .collection('users')
        .doc(widget.currentUserId)
        .collection('activeSubscriptions')
        .orderBy('subscribedAt', descending: true)
        .limit(100)
        .get();
    _mySubscribersFuture = FirebaseFirestore.instance
        .collection('users')
        .doc(widget.currentUserId)
        .collection('subscribers')
        .orderBy('subscribedAt', descending: true)
        .limit(100)
        .get();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  String _formatDate(Timestamp? timestamp) {
    if (timestamp == null) return '';
    final date = timestamp.toDate();
    return "${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}";
  }

  String _calculateDuration(
    Timestamp? subscribedAt,
    AppLocalizations l10n, {
    bool isSubscriberTab = false,
  }) {
    if (subscribedAt == null) return '';
    final start = subscribedAt.toDate();
    final now = DateTime.now();
    final difference = now.difference(start);

    final int months = (difference.inDays / 30).floor();
    if (months == 0) {
      if (difference.inDays == 0) {
        return isSubscriberTab ? l10n.bugunKatildi : l10n.bugunKatildin;
      }
      return isSubscriberTab
          ? l10n.daysSubscribedOther(difference.inDays.toString())
          : l10n.daysSubscribedSelf(difference.inDays.toString());
    } else {
      return isSubscriberTab
          ? l10n.monthsSubscribedOther(months.toString())
          : l10n.monthsSubscribedSelf(months.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 62,
        leadingWidth: 64,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Center(
            child: FolioIconButton(
              icon: Icons.arrow_back_rounded,
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        title: Row(
          children: [
            Flexible(
              child: FolioMonoBadge(
                label: folioUpper(context, l10n.mySubscriptionsTitle),
                fontSize: 12.5,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
              ),
            ),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(54),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 4, 14, 10),
            child: Container(
              height: 40,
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
                indicator: BoxDecoration(
                  color: t.contrastBlock,
                  borderRadius: BorderRadius.circular(11),
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                labelColor: t.contrastInk,
                unselectedLabelColor: t.inkSecondary,
                labelStyle: FolioTypography.mono(
                  color: t.contrastInk,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                ),
                unselectedLabelStyle: FolioTypography.mono(
                  color: t.inkSecondary,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                ),
                tabs: [
                  Tab(text: l10n.mySubscriptionsTitle),
                  Tab(text: l10n.mySubscribers),
                ],
              ),
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildSubscriptionList(
            context: context,
            l10n: l10n,
            collectionName: 'activeSubscriptions',
            isSubscriberTab: false,
          ),
          _buildSubscriptionList(
            context: context,
            l10n: l10n,
            collectionName: 'subscribers',
            isSubscriberTab: true,
          ),
        ],
      ),
    );
  }

  Widget _buildSubscriptionList({
    required BuildContext context,
    required AppLocalizations l10n,
    required String collectionName,
    required bool isSubscriberTab,
  }) {
    final t = context.folio;
    return RefreshIndicator(
      color: t.signalCoral,
      onRefresh: () async {
        setState(_refreshLists);
      },
      child: FutureBuilder<QuerySnapshot>(
      future: isSubscriberTab ? _mySubscribersFuture : _mySubsFuture,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: FolioBentoCard(
                child: Text(
                  l10n.error(snapshot.error.toString()),
                  style: FolioTypography.body(color: t.statusDanger, fontSize: 14),
                ),
              ),
            ),
          );
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SingleChildScrollView(child: SearchResultSkeleton(count: 5));
        }

        final now = DateTime.now();
        final docs = (snapshot.data?.docs ?? []).where((doc) {
          final data = doc.data() as Map<String, dynamic>? ?? {};
          final rawExp = data['expiryDate'];
          DateTime? exp;
          if (rawExp is Timestamp) {
            exp = rawExp.toDate();
          } else if (rawExp is String) {
            exp = DateTime.tryParse(rawExp);
          }
          return exp != null && exp.isAfter(now);
        }).toList();
        final dCount = docs.length;

        if (dCount == 0) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: FolioBentoCard(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: t.signalCoral.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: t.signalCoral.withValues(alpha: 0.25),
                        ),
                      ),
                      child: Icon(
                        isSubscriberTab
                            ? Icons.people_outline_rounded
                            : Icons.person_add_disabled_rounded,
                        size: 30,
                        color: t.signalCoral,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      isSubscriberTab
                          ? l10n.henuzAbonenizBulunmuyor
                          : l10n.henuzHicbirYazaraAboneDegilsiniz,
                      style: FolioTypography.display(color: t.inkPrimary, fontSize: 17),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isSubscriberTab
                          ? l10n.keepSharingStoriesCta
                          : l10n.sevdiginizYazarlariDesteklemekIcin,
                      style: FolioTypography.body(
                        color: t.inkSecondary,
                        fontSize: 13.5,
                        height: 1.45,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
              child: FolioBentoCard(
                backgroundColor: t.contrastBlock,
                borderColor: t.contrastBlock,
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: t.signalCoral,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.stars_rounded, color: Colors.white, size: 24),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            (isSubscriberTab
                                    ? l10n.toplamAbone
                                    : l10n.toplamAbonelik)
                                .toUpperCase(),
                            style: FolioTypography.mono(
                              color: t.contrastInk.withValues(alpha: 0.72),
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '$dCount',
                            style: FolioTypography.display(
                              color: t.contrastInk,
                              fontSize: 28,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(14, 2, 14, 28),
                itemCount: docs.length,
                itemBuilder: (context, index) {
                  final doc = docs[index];
                  final data = doc.data() as Map<String, dynamic>;

                  final String targetId = isSubscriberTab
                      ? (data['readerId'] ?? doc.id)
                      : (data['writerId'] ?? doc.id);
                  final String targetName = (isSubscriberTab
                          ? data['readerName']
                          : data['writerName']) ??
                      l10n.anonymous;
                  final String? targetPic = (isSubscriberTab
                      ? data['readerPic']
                      : data['writerPic']) as String?;
                  final Timestamp? subscribedAt =
                      (data['firstSubscribedAt'] ?? data['subscribedAt'])
                          as Timestamp?;
                  final Timestamp? expiryTs = data['expiryDate'] as Timestamp?;
                  final int daysLeft = expiryTs != null
                      ? expiryTs.toDate().difference(now).inDays.clamp(0, 365)
                      : 99;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: FolioBentoCard(
                      padding: const EdgeInsets.all(14),
                      borderRadius: FolioMetrics.midRadius,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (c) => PublicProfileScreen(userId: targetId),
                          ),
                        );
                      },
                      child: Row(
                        children: [
                          CodexAvatar(
                            imageUrl: targetPic,
                            name: targetName,
                            radius: 24,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  targetName,
                                  style: FolioTypography.body(
                                    color: t.inkPrimary,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.calendar_today_rounded,
                                      size: 11.5,
                                      color: t.inkMuted,
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      _formatDate(subscribedAt),
                                      style: FolioTypography.mono(
                                        color: t.inkMuted,
                                        fontSize: 11.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          FolioMonoBadge(
                            label: (!isSubscriberTab && daysLeft <= 3)
                                ? l10n.subDaysLeftShort(daysLeft)
                                : _calculateDuration(
                                    subscribedAt,
                                    l10n,
                                    isSubscriberTab: isSubscriberTab,
                                  ),
                            backgroundColor: (!isSubscriberTab && daysLeft <= 3)
                                ? Colors.amber.withValues(alpha: 0.16)
                                : t.signalCoral.withValues(alpha: 0.12),
                            textColor: (!isSubscriberTab && daysLeft <= 3)
                                ? Colors.amber.shade800
                                : t.signalCoral,
                            borderColor: (!isSubscriberTab && daysLeft <= 3)
                                ? Colors.amber.withValues(alpha: 0.4)
                                : t.signalCoral.withValues(alpha: 0.25),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
      ),
    );
  }
}
