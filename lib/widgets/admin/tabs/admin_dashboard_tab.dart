import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import '../admin_action_tile.dart';
import '../admin_info_card.dart';

/// Billing-safe overview dashboard using 1-read `app_config/admin_stats` + bounded `.get(limit: 30)`
/// instead of 8 live `.snapshots()` streams.
class AdminDashboardTab extends StatefulWidget {
  final bool isFixingData;
  final VoidCallback onShowNotification;
  final VoidCallback onShowLanguageNotification;
  final VoidCallback onCreateIndexes;
  final VoidCallback onRepairSystem;
  final VoidCallback? onRepairUserProfiles;
  final VoidCallback? onRebuildDiscoveryFeeds;
  final VoidCallback? onRebuildLeaderboards;
  final ValueChanged<int>? onJumpToTab;

  const AdminDashboardTab({
    super.key,
    required this.isFixingData,
    required this.onShowNotification,
    required this.onShowLanguageNotification,
    required this.onCreateIndexes,
    required this.onRepairSystem,
    this.onRepairUserProfiles,
    this.onRebuildDiscoveryFeeds,
    this.onRebuildLeaderboards,
    this.onJumpToTab,
  });

  @override
  State<AdminDashboardTab> createState() => _AdminDashboardTabState();
}

class _AdminDashboardTabState extends State<AdminDashboardTab> {
  Map<String, dynamic> _counts = const {};
  double _totalRevenue = 0;
  double _totalExpenses = 0;
  int _totalTransactions = 0;

  @override
  void initState() {
    super.initState();
    _loadSnapshot();
  }

  Future<void> _loadSnapshot() async {
    final db = FirebaseFirestore.instance;
    try {
      final results = await Future.wait([
        db.collection('app_config').doc('admin_stats').get(),
        db
            .collection('purchases')
            .orderBy('createdAt', descending: true)
            .limit(30)
            .get(),
        db
            .collection('withdrawal_requests')
            .where('status', isEqualTo: 'paid')
            .limit(30)
            .get(),
      ]);
      final statsDoc =
          results[0] as DocumentSnapshot<Map<String, dynamic>>;
      final salesSnap = results[1] as QuerySnapshot<Map<String, dynamic>>;
      final wdSnap = results[2] as QuerySnapshot<Map<String, dynamic>>;

      double rev = 0;
      for (final doc in salesSnap.docs) {
        final data = doc.data();
        final explicitTL = (data['priceTL'] as num?)?.toDouble();
        if (explicitTL != null && explicitTL > 0) {
          rev += explicitTL;
        } else if (data['type'] == 'coins') {
          final coins =
              ((data['coinAmount'] ?? data['amount'] ?? 0) as num).toDouble();
          rev += coins * 3.0;
        }
      }
      double exp = 0;
      for (final doc in wdSnap.docs) {
        exp += (doc.data()['amount'] as num?)?.toDouble() ?? 0.0;
      }
      if (!mounted) return;
      setState(() {
        _counts = Map<String, dynamic>.from(
          (statsDoc.data()?['counts'] as Map?) ?? const {},
        );
        _totalRevenue = rev;
        _totalExpenses = exp;
        _totalTransactions = salesSnap.docs.length;
      });
    } catch (_) {}
  }

  Widget _buildSmartQueueCard(
    BuildContext context, {
    required String label,
    required int count,
    required IconData icon,
    required Color color,
    int? targetTabIndex,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final hasItems = count > 0;
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: targetTabIndex != null && widget.onJumpToTab != null
          ? () => widget.onJumpToTab!(targetTabIndex)
          : null,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: hasItems
              ? color.withValues(alpha: isDark ? 0.16 : 0.1)
              : (isDark ? const Color(0xFF171722) : Colors.grey.shade100),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: hasItems
                ? color.withValues(alpha: 0.45)
                : (isDark ? Colors.white10 : Colors.black12),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: hasItems ? color : Colors.grey),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '$count',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                    color: hasItems
                        ? color
                        : (isDark ? Colors.white60 : Colors.black54),
                  ),
                ),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white70 : Colors.black87,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final netProfit = _totalRevenue - _totalExpenses;

    return RefreshIndicator(
      onRefresh: _loadSnapshot,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.yonetimPaneli,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w900,
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white
                    : Colors.grey[800],
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _buildSmartQueueCard(
                  context,
                  label: l10n.adminDashPendingApproval,
                  count: (_counts['pendingVerifications'] as num?)?.toInt() ?? 0,
                  icon: Icons.verified_user_rounded,
                  color: Colors.orange,
                  targetTabIndex: 5,
                ),
                _buildSmartQueueCard(
                  context,
                  label: l10n.adminDashPayoutRequest,
                  count: (_counts['pendingWithdrawals'] as num?)?.toInt() ?? 0,
                  icon: Icons.payments_rounded,
                  color: Colors.green,
                  targetTabIndex: 4,
                ),
                _buildSmartQueueCard(
                  context,
                  label: l10n.writerSubscription,
                  count: (_counts['pendingSubscriptions'] as num?)?.toInt() ?? 0,
                  icon: Icons.workspace_premium_rounded,
                  color: Colors.purple,
                  targetTabIndex: 6,
                ),
                _buildSmartQueueCard(
                  context,
                  label: l10n.feedbackTitle,
                  count: (_counts['unreadFeedback'] as num?)?.toInt() ?? 0,
                  icon: Icons.inbox_rounded,
                  color: Colors.blue,
                  targetTabIndex: 12,
                ),
                _buildSmartQueueCard(
                  context,
                  label: l10n.report,
                  count: (_counts['pendingReports'] as num?)?.toInt() ?? 0,
                  icon: Icons.flag_rounded,
                  color: Colors.redAccent,
                  targetTabIndex: 13,
                ),
                _buildSmartQueueCard(
                  context,
                  label: l10n.adminDashNotifQueue,
                  count: (_counts['retryQueue'] as num?)?.toInt() ?? 0,
                  icon: Icons.notifications_active_rounded,
                  color: Colors.redAccent,
                ),
              ],
            ),
            const SizedBox(height: 20),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.4,
              children: [
                AdminInfoCard(
                  title: l10n.gelir,
                  value: '${_totalRevenue.toStringAsFixed(0)} ₺',
                  color: Colors.green,
                  icon: Icons.trending_up,
                ),
                AdminInfoCard(
                  title: l10n.expenseHeader,
                  value: '${_totalExpenses.toStringAsFixed(0)} ₺',
                  color: Colors.red,
                  icon: Icons.trending_down,
                ),
                AdminInfoCard(
                  title: l10n.netProfit,
                  value: '${netProfit.toStringAsFixed(0)} ₺',
                  color: Colors.blue,
                  icon: Icons.account_balance_wallet,
                ),
                AdminInfoCard(
                  title: l10n.satis,
                  value: '$_totalTransactions',
                  color: Colors.amber,
                  icon: Icons.shopping_bag,
                ),
              ],
            ),
            const SizedBox(height: 32),
            Text(
              l10n.quickActions,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            if (widget.onRebuildDiscoveryFeeds != null)
              AdminActionTile(
                title: l10n.adminDashRefreshEngineTitle,
                subtitle: l10n.adminDashRefreshEngineDesc,
                icon: Icons.auto_graph_rounded,
                color: Colors.teal,
                isLoading: widget.isFixingData,
                onTap: widget.onRebuildDiscoveryFeeds!,
              ),
            if (widget.onRebuildLeaderboards != null)
              AdminActionTile(
                title: l10n.adminRebuildLeaderboardsBtn,
                subtitle: l10n.adminLeaderboardRebuilt,
                icon: Icons.emoji_events_rounded,
                color: Colors.deepOrange,
                isLoading: widget.isFixingData,
                onTap: widget.onRebuildLeaderboards!,
              ),
            AdminActionTile(
              title: l10n.topluSistemMesaji,
              subtitle: l10n.tumKullanicilaraBildirimGonderir,
              icon: Icons.campaign,
              color: Colors.orange,
              onTap: widget.onShowNotification,
            ),
            AdminActionTile(
              title: l10n.dileOzelTopluBildirim,
              subtitle: l10n.kullanicilarinCihazDilineGoreEmojiliCicekli,
              icon: Icons.translate_rounded,
              color: Colors.pinkAccent,
              onTap: widget.onShowLanguageNotification,
            ),
            AdminActionTile(
              title: l10n.siralamayiGuncelle,
              subtitle: l10n.kayitSirasiVerileriniOnarir,
              icon: Icons.shield,
              color: Colors.amber,
              isLoading: widget.isFixingData,
              onTap: widget.onCreateIndexes,
            ),
            AdminActionTile(
              title: l10n.kapsamliSistemOnarimi,
              subtitle: l10n.deletesGhostDataAndSyncsCounters,
              icon: Icons.health_and_safety,
              color: Colors.green,
              isLoading: widget.isFixingData,
              onTap: widget.onRepairSystem,
            ),
            if (widget.onRepairUserProfiles != null)
              AdminActionTile(
                title: l10n.adminDashRepairProfileTitle,
                subtitle: l10n.adminDashRepairProfileDesc,
                icon: Icons.person_search,
                color: Colors.deepPurple,
                isLoading: widget.isFixingData,
                onTap: widget.onRepairUserProfiles!,
              ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
