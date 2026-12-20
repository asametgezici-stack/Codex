import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import '../../screens/wallet_screen.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';

/// 1-Read Nocturnal Author Analytics V2 (100% Web Parity)
/// Reads 1 cached document (`stories/{storyId}/analytics/summary`) instead of
/// 107+ live `.snapshots()` reads across chapters, daily_stats & transactions!
class StoryAnalyticsV2Card extends StatefulWidget {
  final String storyId;
  final Map<String, dynamic> storyData;

  const StoryAnalyticsV2Card({
    super.key,
    required this.storyId,
    required this.storyData,
  });

  @override
  State<StoryAnalyticsV2Card> createState() => _StoryAnalyticsV2CardState();
}

class _StoryAnalyticsV2CardState extends State<StoryAnalyticsV2Card> {
  static final Map<String, (DateTime, Map<String, dynamic>)> _memCache = {};

  bool _loading = true;
  bool _syncing = false;
  String _trendMetric = 'views'; // 'views' | 'completions' | 'netEarnedCoins'
  Map<String, dynamic> _summary = const {};
  String? _selectedChapterId;
  Map<String, dynamic>? _heatmap;
  bool _loadingHeatmap = false;

  @override
  void initState() {
    super.initState();
    _loadSummary();
  }

  Future<void> _loadSummary({bool force = false}) async {
    if (!force) {
      final cached = _memCache[widget.storyId];
      if (cached != null &&
          DateTime.now().difference(cached.$1) < const Duration(minutes: 5)) {
        if (mounted) {
          setState(() {
            _summary = cached.$2;
            _loading = false;
          });
        }
        return;
      }
    }
    if (mounted) setState(() => _loading = true);
    try {
      final snap = await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('analytics')
          .doc('summary')
          .get();
      if (snap.exists && snap.data() != null) {
        final d = Map<String, dynamic>.from(snap.data()!);
        _memCache[widget.storyId] = (DateTime.now(), d);
        if (mounted) setState(() => _summary = d);
      } else {
        await _triggerBackfill(silent: true);
      }
    } catch (_) {
      // Fallback to storyData stats smoothly
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _triggerBackfill({bool silent = false}) async {
    if (_syncing) return;
    if (mounted) setState(() => _syncing = true);
    try {
      final res = await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('backfillStoryAnalyticsSummary')
          .call({'storyId': widget.storyId});
      final raw = (res.data as Map?)?['summary'];
      if (raw is Map) {
        final d = Map<String, dynamic>.from(raw);
        _memCache[widget.storyId] = (DateTime.now(), d);
        if (mounted) setState(() => _summary = d);
      }
    } catch (e) {
      if (!silent && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _syncing = false);
    }
  }

  Future<void> _toggleChapterHeatmap(String chapterId) async {
    if (_selectedChapterId == chapterId) {
      setState(() {
        _selectedChapterId = null;
        _heatmap = null;
      });
      return;
    }
    setState(() {
      _selectedChapterId = chapterId;
      _loadingHeatmap = true;
      _heatmap = null;
    });
    try {
      final snap = await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('chapters')
          .doc(chapterId)
          .collection('analytics')
          .doc('heatmap')
          .get();
      if (mounted) {
        setState(() {
          _heatmap = snap.exists ? snap.data() : null;
          _loadingHeatmap = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loadingHeatmap = false);
    }
  }

  String _fmtMMSS(double sec) {
    final s = sec.isFinite ? sec.round().clamp(0, 359999) : 0;
    final m = s ~/ 60;
    final rem = s % 60;
    return '$m:${rem.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final isTr = Localizations.localeOf(context).languageCode == 'tr';

    final storyStats =
        Map<String, dynamic>.from((widget.storyData['stats'] as Map?) ?? {});
    final totals =
        Map<String, dynamic>.from((_summary['totals'] as Map?) ?? {});
    final rev =
        Map<String, dynamic>.from((_summary['revenue'] as Map?) ?? {});
    final audience =
        Map<String, dynamic>.from((_summary['audience'] as Map?) ?? {});
    final isPaidStory = widget.storyData['isOriginal'] == true &&
        widget.storyData['isPaid'] != false;
    final freeChapters =
        (widget.storyData['freeChapters'] as num?)?.toInt() ?? 3;

    final storyViews = ((totals['storyViews'] as num?)?.toInt() ?? 0).clamp(
      (storyStats['views'] as num?)?.toInt() ?? 0,
      999999999,
    );
    final chapterReads =
        ((totals['chapterReads'] as num?)?.toInt() ?? 0).clamp(storyViews, 999999999);
    final completions = (totals['chapterCompletions'] as num?)?.toInt() ?? 0;
    final completionPct = chapterReads > 0
        ? ((completions / chapterReads) * 100).round().clamp(0, 100)
        : 0;
    final totalDwellSec = (totals['totalDwellSeconds'] as num?)?.toDouble() ?? 0;
    final avgDwellSec = chapterReads > 0 ? totalDwellSec / chapterReads : 0.0;
    final netCoins = (rev['netEarnedCoins'] as num?)?.toDouble() ?? 0.0;
    final payoutTL = (rev['estimatedPayoutTL'] as num?)?.toDouble() ?? netCoins;
    final payoutUSD =
        (rev['estimatedPayoutUSD'] as num?)?.toDouble() ?? (netCoins * 0.025);

    // Chapter funnel rows
    final rawChaps = (_summary['chapters'] as Map?) ?? {};
    final chapterRows = rawChaps.entries.map((e) {
      final m = Map<String, dynamic>.from((e.value as Map?) ?? {});
      m['id'] = e.key.toString();
      return m;
    }).toList()
      ..sort((a, b) =>
          ((a['index'] as num?)?.toInt() ?? 999)
              .compareTo((b['index'] as num?)?.toInt() ?? 999));
    final maxChapViews = chapterRows.fold<int>(
        1, (mx, r) => ((r['views'] as num?)?.toInt() ?? 0) > mx ? (r['views'] as num).toInt() : mx);

    // Chronological 30-day trend
    final rawDaily = (_summary['daily30'] as Map?) ?? {};
    final dailyList = rawDaily.entries.map((e) {
      final m = Map<String, dynamic>.from((e.value as Map?) ?? {});
      m['date'] = e.key.toString();
      return m;
    }).toList()
      ..sort((a, b) => (a['date'] as String).compareTo(b['date'] as String));
    final recentDaily =
        dailyList.length > 30 ? dailyList.sublist(dailyList.length - 30) : dailyList;
    final maxDailyVal = recentDaily.fold<double>(1.0, (mx, d) {
      final v = (d[_trendMetric] as num?)?.toDouble() ?? 0.0;
      return v > mx ? v : mx;
    });

    // 24-hour UTC distribution
    final rawHourly = (_summary['hourlyUtc'] as Map?) ?? {};
    final hourlyVals = List.generate(24, (h) {
      final k = h.toString().padLeft(2, '0');
      return (rawHourly[k] as num?)?.toInt() ?? 0;
    });
    final maxHour = hourlyVals.fold<int>(1, (mx, v) => v > mx ? v : mx);

    if (_loading) {
      return const Padding(
        padding: EdgeInsets.all(32),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Nocturnal Telemetry Banner
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: t.contrastBlock,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: t.signalCoral.withValues(alpha: 0.35)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FolioMonoBadge(
                label: l10n.ecoV2Analytics1ReadBadge,
                backgroundColor: t.signalCoral.withValues(alpha: 0.18),
                textColor: t.signalCoral,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ElevatedButton.icon(
                    onPressed: _syncing ? null : () => _triggerBackfill(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white.withValues(alpha: 0.1),
                      foregroundColor: t.contrastInk,
                      visualDensity: VisualDensity.compact,
                    ),
                    icon: _syncing
                        ? const SizedBox(
                            width: 13,
                            height: 13,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.white),
                          )
                        : Icon(Icons.refresh_rounded,
                            size: 15, color: t.signalCoral),
                    label: Text(l10n.ecoV2AnalyticsBackfillBtn,
                        style: const TextStyle(fontSize: 12)),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const WalletScreen()),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: t.signalCoral,
                      foregroundColor: Colors.white,
                      visualDensity: VisualDensity.compact,
                    ),
                    icon: const Icon(Icons.account_balance_wallet_rounded,
                        size: 15),
                    label: Text(l10n.ecoV2AnalyticsOpenWallet,
                        style: const TextStyle(fontSize: 12)),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // 4 Executive KPI Cards
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1.55,
          children: [
            _kpiTile(
              t,
              l10n.views,
              '$storyViews',
              '$chapterReads ${l10n.chapters.toLowerCase()}',
              Icons.visibility_rounded,
              t.signalCoral,
            ),
            _kpiTile(
              t,
              l10n.ecoV2AnalyticsCompletionRate,
              '$completionPct%',
              '$completions',
              Icons.trending_up_rounded,
              t.statusSuccess,
            ),
            _kpiTile(
              t,
              l10n.ecoV2AnalyticsAvgReadTime,
              _fmtMMSS(avgDwellSec),
              '${(totalDwellSec / 60).round()} ${l10n.ecoV2WrappedMinUnit}',
              Icons.timer_outlined,
              t.petrolTeal,
            ),
            _kpiTile(
              t,
              l10n.ecoV2AnalyticsNetRevenue,
              '${netCoins.toStringAsFixed(1)} C',
              isTr
                  ? '≈ ${payoutTL.toStringAsFixed(2)} ₺'
                  : '≈ \$${payoutUSD.toStringAsFixed(2)}',
              Icons.monetization_on_rounded,
              Colors.amber,
            ),
          ],
        ),
        const SizedBox(height: 14),

        // 30-Day Chronological Trend Card
        FolioBentoCard(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.dailyReadsTitle,
                      style: FolioTypography.display(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: t.inkPrimary),
                    ),
                  ),
                  Wrap(
                    spacing: 4,
                    children: [
                      _metricPill(t, 'views', l10n.views),
                      _metricPill(t, 'completions', '%'),
                      _metricPill(t, 'netEarnedCoins', 'C'),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (recentDaily.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Center(
                    child: Text(
                      '—',
                      style: FolioTypography.body(color: t.inkMuted),
                    ),
                  ),
                )
              else
                SizedBox(
                  height: 100,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: recentDaily.map((d) {
                      final val = (d[_trendMetric] as num?)?.toDouble() ?? 0;
                      final frac = (val / maxDailyVal).clamp(0.06, 1.0);
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 1.2),
                          child: FractionallySizedBox(
                            heightFactor: frac,
                            alignment: Alignment.bottomCenter,
                            child: Container(
                              decoration: BoxDecoration(
                                color: t.signalCoral.withValues(alpha: 0.85),
                                borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(3)),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Paid vs Bonus Coin Revenue Card
        FolioBentoCard(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.ecoV2AnalyticsPaidVsBonus,
                style: FolioTypography.display(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                    color: t.inkPrimary),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _revChip(t, 'Gross', '${(rev['grossCoins'] as num?)?.toInt() ?? 0} C'),
                  _revChip(t, 'Paid 70%', '${(rev['paidCoinsSpent'] as num?)?.toInt() ?? 0} C'),
                  _revChip(t, 'Bonus 10%', '${(rev['bonusCoinsSpent'] as num?)?.toInt() ?? 0} C'),
                  _revChip(t, 'Unlocks', '${(rev['singleChapterUnlocks'] as num?)?.toInt() ?? 0}'),
                  _revChip(t, 'Bulk', '${(rev['bulkPurchases'] as num?)?.toInt() ?? 0}'),
                  _revChip(t, 'Tips', '${((rev['tipsCoinsNet'] as num?)?.toDouble() ?? 0).toStringAsFixed(1)} C'),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Chapter Retention & Paywall Funnel + Paragraph Heatmap Drill-Down
        FolioBentoCard(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.ecoV2AnalyticsPaywallFunnel,
                style: FolioTypography.display(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: t.inkPrimary),
              ),
              const SizedBox(height: 10),
              if (chapterRows.isEmpty)
                Text('—', style: FolioTypography.body(color: t.inkMuted))
              else
                ...chapterRows.asMap().entries.map((entry) {
                  final idx = entry.key;
                  final ch = entry.value;
                  final cid = ch['id'].toString();
                  final views = (ch['views'] as num?)?.toInt() ?? 0;
                  final comps = (ch['completions'] as num?)?.toInt() ?? 0;
                  final rate = views > 0 ? ((comps / views) * 100).round().clamp(0, 100) : 0;
                  final frac = (views / maxChapViews).clamp(0.04, 1.0);
                  final chCoins = (ch['netEarnedCoins'] as num?)?.toDouble() ?? 0;
                  final isSelected = _selectedChapterId == cid;
                  final isPaywallBoundary = isPaidStory && idx == freeChapters;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (isPaywallBoundary)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Row(
                            children: [
                              const Icon(Icons.lock_rounded,
                                  size: 13, color: Colors.amber),
                              const SizedBox(width: 6),
                              Text(
                                'PAYWALL · CH. ${idx + 1}+',
                                style: FolioTypography.mono(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.amber),
                              ),
                            ],
                          ),
                        ),
                      InkWell(
                        borderRadius: BorderRadius.circular(10),
                        onTap: () => _toggleChapterHeatmap(cid),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      '${idx + 1}. ${ch['title'] ?? ''}',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: FolioTypography.body(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w700,
                                        color: t.inkPrimary,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '$views · $rate%${chCoins > 0 ? ' · +${chCoins.toStringAsFixed(1)}C' : ''}',
                                    style: FolioTypography.mono(
                                        fontSize: 10.5, color: t.inkSecondary),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 5),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: LinearProgressIndicator(
                                  value: frac,
                                  minHeight: 7,
                                  backgroundColor: t.surfaceElevated,
                                  color: isSelected
                                      ? Colors.amber
                                      : t.signalCoral,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (isSelected)
                        Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: t.contrastBlock,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: _loadingHeatmap
                              ? const SizedBox(
                                  height: 44,
                                  child: Center(
                                      child: CircularProgressIndicator(
                                          strokeWidth: 2)))
                              : _buildMiniHeatmap(t),
                        ),
                    ],
                  );
                }),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Audience Platforms & 24h Peak Hours
        FolioBentoCard(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.ecoV2AnalyticsPeakHours,
                style: FolioTypography.display(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                    color: t.inkPrimary),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 60,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: hourlyVals.map((v) {
                    final frac = (v / maxHour).clamp(0.08, 1.0);
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 0.8),
                        child: FractionallySizedBox(
                          heightFactor: frac,
                          alignment: Alignment.bottomCenter,
                          child: Container(
                            decoration: BoxDecoration(
                              color: t.petrolTeal,
                              borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(2)),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                l10n.ecoV2AnalyticsAudiencePlatforms,
                style: FolioTypography.mono(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: t.inkSecondary),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  ...((audience['platforms'] as Map?) ?? {}).entries.map(
                        (e) => _revChip(t, e.key.toString().toUpperCase(),
                            '${e.value}'),
                      ),
                  ...((audience['tiers'] as Map?) ?? {}).entries.map(
                        (e) => _revChip(t, e.key.toString(), '${e.value}'),
                      ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMiniHeatmap(FolioTokens t) {
    final views = (_heatmap?['views'] as Map?) ?? {};
    final drops = (_heatmap?['dropOffs'] as Map?) ?? {};
    if (views.isEmpty) {
      return Text(
        'No paragraph telemetry yet.',
        style: FolioTypography.body(fontSize: 11.5, color: t.contrastInk),
      );
    }
    final keys = views.keys.map((k) => k.toString()).toList()
      ..sort((a, b) => (int.tryParse(a) ?? 0).compareTo(int.tryParse(b) ?? 0));
    final maxV = views.values.fold<int>(
        1, (mx, v) => ((v as num?)?.toInt() ?? 0) > mx ? (v as num).toInt() : mx);
    return SizedBox(
      height: 54,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: keys.take(45).map((k) {
          final v = (views[k] as num?)?.toInt() ?? 0;
          final d = (drops[k] as num?)?.toInt() ?? 0;
          final frac = (v / maxV).clamp(0.1, 1.0);
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0.7),
              child: FractionallySizedBox(
                heightFactor: frac,
                alignment: Alignment.bottomCenter,
                child: Container(
                  decoration: BoxDecoration(
                    color: d > v * 0.25 ? Colors.redAccent : t.signalCoral,
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(2)),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _kpiTile(FolioTokens t, String label, String value, String sub,
      IconData icon, Color accent) {
    return FolioBentoCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FolioTypography.mono(
                      fontSize: 9.5,
                      fontWeight: FontWeight.w700,
                      color: t.inkMuted),
                ),
              ),
              Icon(icon, size: 16, color: accent),
            ],
          ),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: FolioTypography.display(
                fontSize: 20, fontWeight: FontWeight.w800, color: t.inkPrimary),
          ),
          Text(
            sub,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: FolioTypography.mono(fontSize: 10, color: t.inkSecondary),
          ),
        ],
      ),
    );
  }

  Widget _metricPill(FolioTokens t, String key, String label) {
    final active = _trendMetric == key;
    return GestureDetector(
      onTap: () => setState(() => _trendMetric = key),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: active ? t.signalCoral : t.surfaceElevated,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: FolioTypography.mono(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: active ? Colors.white : t.inkSecondary),
        ),
      ),
    );
  }

  Widget _revChip(FolioTokens t, String k, String v) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: t.surfaceElevated,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: t.borderSubtle),
      ),
      child: Text(
        '$k: $v',
        style: FolioTypography.mono(
            fontSize: 11, fontWeight: FontWeight.w700, color: t.inkPrimary),
      ),
    );
  }
}
