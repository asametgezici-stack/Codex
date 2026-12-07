import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../admin_info_card.dart';
import '../admin_action_tile.dart';

class AdminDashboardTab extends StatelessWidget {
  final bool isFixingData;
  final VoidCallback onShowNotification;
  final VoidCallback onShowLanguageNotification;
  final VoidCallback onCreateIndexes;
  final VoidCallback onRepairSystem;
  final VoidCallback? onRepairUserProfiles;
  final VoidCallback? onRebuildDiscoveryFeeds;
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
    this.onJumpToTab,
  });

  Widget _buildSmartQueueCard(
    BuildContext context, {
    required String label,
    required Stream<QuerySnapshot> stream,
    required IconData icon,
    required Color color,
    int? targetTabIndex,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return StreamBuilder<QuerySnapshot>(
      stream: stream,
      builder: (context, snap) {
        final count = snap.data?.docs.length ?? 0;
        final hasItems = count > 0;
        return InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: targetTabIndex != null && onJumpToTab != null
              ? () => onJumpToTab!(targetTabIndex)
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
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.yonetimPaneli, style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white
                  : Colors.grey[800],
            ),
          ),
          const SizedBox(height: 16),
          // Smart Live Moderation & Delivery Health Queue
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _buildSmartQueueCard(
                context,
                label: l10n.adminDashPendingApproval,
                stream: FirebaseFirestore.instance
                    .collection('users')
                    .where('verificationRequested', isEqualTo: true)
                    .snapshots(),
                icon: Icons.verified_user_rounded,
                color: Colors.orange,
                targetTabIndex: 5,
              ),
              _buildSmartQueueCard(
                context,
                label: l10n.adminDashPayoutRequest,
                stream: FirebaseFirestore.instance
                    .collection('withdrawal_requests')
                    .where('status', isEqualTo: 'pending')
                    .snapshots(),
                icon: Icons.payments_rounded,
                color: Colors.green,
                targetTabIndex: 4,
              ),
              _buildSmartQueueCard(
                context,
                label: l10n.writerSubscription,
                stream: FirebaseFirestore.instance
                    .collection('users')
                    .where('subscriptionRequested', isEqualTo: true)
                    .snapshots(),
                icon: Icons.workspace_premium_rounded,
                color: Colors.purple,
                targetTabIndex: 6,
              ),
              _buildSmartQueueCard(
                context,
                label: l10n.feedbackTitle,
                stream: FirebaseFirestore.instance
                    .collection('user_feedback')
                    .limit(50)
                    .snapshots(),
                icon: Icons.inbox_rounded,
                color: Colors.blue,
                targetTabIndex: 12,
              ),
              _buildSmartQueueCard(
                context,
                label: l10n.report,
                stream: FirebaseFirestore.instance
                    .collection('reports')
                    .where('status', isEqualTo: 'pending')
                    .snapshots(),
                icon: Icons.flag_rounded,
                color: Colors.redAccent,
                targetTabIndex: 13,
              ),
              _buildSmartQueueCard(
                context,
                label: l10n.adminDashNotifQueue,
                stream: FirebaseFirestore.instance
                    .collection('notification_retry_queue')
                    .where('status', whereIn: ['pending', 'failed'])
                    .snapshots(),
                icon: Icons.notifications_active_rounded,
                color: Colors.redAccent,
              ),
            ],
          ),
          const SizedBox(height: 20),
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('purchases')
                .orderBy('createdAt', descending: true)
                .limit(200)
                .snapshots(),
            builder: (context, saleSnap) {
              double totalRevenue = 0;
              int totalTransactions = 0;
              if (saleSnap.hasData) {
                for (var doc in saleSnap.data!.docs) {
                  final data = doc.data() as Map<String, dynamic>;
                  final explicitTL = (data['priceTL'] as num?)?.toDouble();
                  if (explicitTL != null && explicitTL > 0) {
                    totalRevenue += explicitTL;
                  } else if (data['type'] == 'coins') {
                    final coins = ((data['coinAmount'] ?? data['amount'] ?? 0) as num).toDouble();
                    totalRevenue += coins * 3.0;
                  }
                }
                totalTransactions = saleSnap.data!.docs.length;
              }
              return StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('withdrawal_requests')
                    .where('status', isEqualTo: 'paid')
                    .snapshots(),
                builder: (context, withdrawSnap) {
                  double totalExpenses = 0;
                  if (withdrawSnap.hasData) {
                    for (var doc in withdrawSnap.data!.docs) {
                      final wData = doc.data() as Map<String, dynamic>;
                      totalExpenses += (wData['amount'] as num?)?.toDouble() ?? 0.0;
                    }
                  }
                  double netProfit = totalRevenue - totalExpenses;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                              value: "${totalRevenue.toStringAsFixed(0)} ₺",
                              color: Colors.green,
                              icon: Icons.trending_up),
                          AdminInfoCard(
                              title: l10n.expenseHeader,
                              value: "${totalExpenses.toStringAsFixed(0)} ₺",
                              color: Colors.red,
                              icon: Icons.trending_down),
                          AdminInfoCard(
                              title: l10n.netProfit,
                              value: "${netProfit.toStringAsFixed(0)} ₺",
                              color: Colors.blue,
                              icon: Icons.account_balance_wallet),
                          AdminInfoCard(
                              title: l10n.satis,
                              value: "$totalTransactions",
                              color: Colors.amber,
                              icon: Icons.shopping_bag),
                        ],
                      ),
                      const SizedBox(height: 32),
                      Text(l10n.quickActions, style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 16),
                      if (onRebuildDiscoveryFeeds != null)
                        AdminActionTile(
                          title: l10n.adminDashRefreshEngineTitle,
                          subtitle: l10n.adminDashRefreshEngineDesc,
                          icon: Icons.auto_graph_rounded,
                          color: Colors.teal,
                          isLoading: isFixingData,
                          onTap: onRebuildDiscoveryFeeds!,
                        ),
                      AdminActionTile(
                        title: l10n.topluSistemMesaji,
                        subtitle: l10n.tumKullanicilaraBildirimGonderir,
                        icon: Icons.campaign,
                        color: Colors.orange,
                        onTap: onShowNotification,
                      ),
                      AdminActionTile(
                        title: l10n.dileOzelTopluBildirim,
                        subtitle: l10n.kullanicilarinCihazDilineGoreEmojiliCicekli,
                        icon: Icons.translate_rounded,
                        color: Colors.pinkAccent,
                        onTap: onShowLanguageNotification,
                      ),
                      AdminActionTile(
                        title: l10n.siralamayiGuncelle,
                        subtitle: l10n.kayitSirasiVerileriniOnarir,
                        icon: Icons.shield,
                        color: Colors.amber,
                        isLoading: isFixingData,
                        onTap: onCreateIndexes,
                      ),
                      AdminActionTile(
                        title: l10n.kapsamliSistemOnarimi,
                        subtitle: l10n.deletesGhostDataAndSyncsCounters,
                        icon: Icons.health_and_safety,
                        color: Colors.green,
                        isLoading: isFixingData,
                        onTap: onRepairSystem,
                      ),
                      if (onRepairUserProfiles != null)
                        AdminActionTile(
                          title: l10n.adminDashRepairProfileTitle,
                          subtitle: l10n.adminDashRepairProfileDesc,
                          icon: Icons.person_search,
                          color: Colors.deepPurple,
                          isLoading: isFixingData,
                          onTap: onRepairUserProfiles!,
                        ),
                    ],
                  );
                },
              );
            },
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }
}
