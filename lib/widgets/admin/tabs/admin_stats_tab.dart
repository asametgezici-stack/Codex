import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import '../../../providers/admin_auth_provider.dart';
import '../../../theme/mobile_folio_theme.dart';
import '../../mobile/folio_bento.dart';

/// Billing-Safe Role-Scoped Pre-Aggregated Admin Analytics Tab.
/// Reads 1 single document (`app_config/admin_stats`) instead of scanning
/// `users` + `stories` from `Source.server`.
class AdminStatsTab extends StatefulWidget {
  final StaffAccess? staffAccess;

  const AdminStatsTab({
    super.key,
    this.staffAccess,
  });

  @override
  State<AdminStatsTab> createState() => _AdminStatsTabState();
}

class _AdminStatsTabState extends State<AdminStatsTab> {
  bool _loading = true;
  bool _refreshingServer = false;
  Map<String, dynamic> _statsDoc = const {};

  @override
  void initState() {
    super.initState();
    _loadCachedSummary();
  }

  Future<void> _loadCachedSummary() async {
    if (mounted) setState(() => _loading = true);
    try {
      final snap = await FirebaseFirestore.instance
          .collection('app_config')
          .doc('admin_stats')
          .get();
      if (mounted) {
        setState(() {
          _statsDoc = snap.data() ?? const {};
          _loading = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _triggerServerRecompute() async {
    if (_refreshingServer) return;
    setState(() => _refreshingServer = true);
    try {
      await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('adminRefreshPlatformStats')
          .call();
      await _loadCachedSummary();
    } on FirebaseFunctionsException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message ?? e.code)),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString())),
        );
      }
    } finally {
      if (mounted) setState(() => _refreshingServer = false);
    }
  }

  List<Widget> _buildRoleScopedKpis(
    AppLocalizations l10n,
    FolioTokens t,
    Map<String, dynamic> counts,
  ) {
    final staff = widget.staffAccess;
    final isSuper = staff?.isSuperAdmin ?? true;
    final cards = <Widget>[];

    if (isSuper ||
        (staff?.hasAnyRole([
              'moderation_admin',
              'finance_admin',
              'editorial_admin',
              'community_admin',
            ]) ??
            false)) {
      cards.add(
        _kpi(
          l10n.adminStatsTotalUsersUpper,
          '${counts['users'] ?? 0}',
          Icons.people_rounded,
          t.signalCoral,
        ),
      );
    }

    if (isSuper ||
        (staff?.hasAnyRole([
              'editorial_admin',
              'moderation_admin',
              'community_admin',
            ]) ??
            false)) {
      cards.add(
        _kpi(
          l10n.adminStatsTotalStoriesUpper,
          '${counts['publishedStories'] ?? 0} / ${counts['stories'] ?? 0}',
          Icons.auto_stories_rounded,
          const Color(0xFF3FA7B8),
        ),
      );
    }

    if (isSuper || (staff?.canAccessLiveSupport ?? false)) {
      cards.add(
        _kpi(
          folioUpper(context, l10n.liveSupportTitle),
          '${counts['waitingSupport'] ?? 0}',
          Icons.headset_mic_rounded,
          Colors.amber,
        ),
      );
    }

    if (isSuper || (staff?.hasRole('support_agent') ?? false)) {
      cards.add(
        _kpi(
          l10n.webAdminSupportMessagesUpper,
          '${counts['unreadFeedback'] ?? 0}',
          Icons.inbox_rounded,
          Colors.lightBlueAccent,
        ),
      );
    }

    if (isSuper ||
        (staff?.hasAnyRole(['moderation_admin', 'community_admin']) ?? false)) {
      cards.add(
        _kpi(
          folioUpper(context, l10n.adminV2ModModeration),
          '${counts['pendingReports'] ?? 0}',
          Icons.flag_rounded,
          Colors.redAccent,
        ),
      );
    }

    if (isSuper || (staff?.hasRole('finance_admin') ?? false)) {
      cards.add(
        _kpi(
          l10n.webAdminPendingWithdrawalsUpper,
          '${counts['pendingWithdrawals'] ?? 0}',
          Icons.account_balance_wallet_rounded,
          Colors.green,
        ),
      );
    }

    if (isSuper || (staff?.hasRole('editorial_admin') ?? false)) {
      cards.add(
        _kpi(
          l10n.webAdminBadgeRequestsUpper,
          '${(counts['pendingVerifications'] as num? ?? 0).toInt() + (counts['pendingSubscriptions'] as num? ?? 0).toInt()}',
          Icons.verified_rounded,
          Colors.purpleAccent,
        ),
      );
    }

    if (isSuper || (staff?.hasRole('community_admin') ?? false)) {
      cards.add(
        _kpi(
          folioUpper(context, l10n.bookClubsTitle),
          '${counts['bookClubs'] ?? 0}',
          Icons.groups_rounded,
          Colors.indigoAccent,
        ),
      );
    }

    if (isSuper) {
      cards.add(
        _kpi(
          folioUpper(context, l10n.adminDashNotifQueue),
          '${counts['retryQueue'] ?? 0}',
          Icons.notifications_active_rounded,
          Colors.deepOrangeAccent,
        ),
      );
    }

    if (cards.isEmpty) {
      cards.add(
        _kpi(
          folioUpper(context, l10n.liveSupportTitle),
          '${counts['waitingSupport'] ?? 0}',
          Icons.headset_mic_rounded,
          t.signalCoral,
        ),
      );
    }
    return cards;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final staff = widget.staffAccess;
    final showLeaderboards = (staff?.isSuperAdmin ?? true) ||
        (staff?.hasAnyRole([
              'editorial_admin',
              'moderation_admin',
              'community_admin',
            ]) ??
            false);

    final counts = Map<String, dynamic>.from(
      (_statsDoc['counts'] as Map?) ?? const {},
    );
    final topStories = (_statsDoc['topStories'] as List? ?? const [])
        .whereType<Map>()
        .map((e) => Map<String, dynamic>.from(e))
        .toList();
    final topWriters = (_statsDoc['topWriters'] as List? ?? const [])
        .whereType<Map>()
        .map((e) => Map<String, dynamic>.from(e))
        .toList();

    final kpiCards = _buildRoleScopedKpis(l10n, t, counts);

    return RefreshIndicator(
      color: t.signalCoral,
      onRefresh: _loadCachedSummary,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 48),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: t.contrastBlock,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: t.signalCoral.withValues(alpha: 0.35)),
            ),
            child: Wrap(
              spacing: 12,
              runSpacing: 10,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FolioMonoBadge(
                      label: folioUpper(context, l10n.webAdminStatsOverview),
                      backgroundColor: t.signalCoral.withValues(alpha: 0.18),
                      textColor: t.signalCoral,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l10n.adminV2ModOverview,
                      style: FolioTypography.display(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: t.contrastInk,
                      ),
                    ),
                  ],
                ),
                ElevatedButton.icon(
                  onPressed: _refreshingServer ? null : _triggerServerRecompute,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: t.signalCoral,
                    foregroundColor: Colors.white,
                  ),
                  icon: _refreshingServer
                      ? const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.refresh_rounded, size: 16),
                  label: Text(l10n.adminV2RefreshStatsBtn),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          if (_loading)
            const Padding(
              padding: EdgeInsets.all(32),
              child: Center(child: CircularProgressIndicator()),
            )
          else ...[
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.9,
              children: kpiCards,
            ),
            if (showLeaderboards && topStories.isNotEmpty) ...[
              const SizedBox(height: 18),
              FolioSectionHeader(
                title: folioUpper(context, l10n.adminStatsTabPopularStories),
                padding: EdgeInsets.zero,
              ),
              const SizedBox(height: 8),
              for (final s in topStories.take(10))
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: ListTile(
                    dense: true,
                    tileColor: t.surfaceCard,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(color: t.borderSubtle),
                    ),
                    title: Text(
                      (s['title'] ?? l10n.basliksiz).toString(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      (s['authorName'] ?? l10n.unknown).toString(),
                    ),
                    trailing: Text(
                      '${s['views'] ?? 0}',
                      style: FolioTypography.mono(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: t.signalCoral,
                      ),
                    ),
                  ),
                ),
            ],
            if (showLeaderboards && topWriters.isNotEmpty) ...[
              const SizedBox(height: 18),
              FolioSectionHeader(
                title: folioUpper(context, l10n.webAdminStatsTopWriters),
                padding: EdgeInsets.zero,
              ),
              const SizedBox(height: 8),
              for (final w in topWriters.take(10))
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: ListTile(
                    dense: true,
                    tileColor: t.surfaceCard,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(color: t.borderSubtle),
                    ),
                    title: Text(
                      (w['name'] ?? l10n.adminStatsCodexUserFallback)
                          .toString(),
                    ),
                    subtitle: Text((w['username'] ?? '').toString()),
                    trailing: Text(
                      l10n.adminStatsFollowersCountFmt(
                        '${w['followers'] ?? 0}',
                      ),
                      style: FolioTypography.mono(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF3FA7B8),
                      ),
                    ),
                  ),
                ),
            ],
          ],
        ],
      ),
    );
  }

  Widget _kpi(String label, String val, IconData icon, Color color) {
    final t = context.folio;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: t.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FolioTypography.mono(
                    fontSize: 10.5,
                    color: t.inkMuted,
                  ),
                ),
              ),
            ],
          ),
          Text(
            val,
            style: FolioTypography.display(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: t.inkPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
