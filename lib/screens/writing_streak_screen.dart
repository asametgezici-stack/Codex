import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../services/streak_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';

class WritingStreakScreen extends StatefulWidget {
  const WritingStreakScreen({super.key});
  @override
  State<WritingStreakScreen> createState() => _WritingStreakScreenState();
}

class _WritingStreakScreenState extends State<WritingStreakScreen> {
  StreakInfo _streak = StreakInfo.empty;
  Map<String, int> _heatmap = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final service = StreakService();
    final info = await service.getStreakInfo();
    final days = await service.getWritingDays(days: 365);
    if (mounted) setState(() { _streak = info; _heatmap = days; _isLoading = false; });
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
                label: folioUpper(context, l10n.streakTitle),
                fontSize: 12.5,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
              ),
            ),
          ],
        ),
      ),
      body: _isLoading
          ? const SingleChildScrollView(child: SearchResultSkeleton(count: 4))
          : RefreshIndicator(
              color: t.signalCoral,
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 36),
                children: [
                  _buildStreakHeader(l10n),
                  const SizedBox(height: 16),
                  _buildStatsGrid(l10n),
                  const SizedBox(height: 16),
                  _buildHeatmapCalendar(l10n),
                  if (!_streak.isActiveToday && _streak.currentStreak > 0) ...[
                    const SizedBox(height: 16),
                    _buildRescueCard(l10n),
                  ],
                ],
              ),
            ),
    );
  }

  Widget _buildStreakHeader(AppLocalizations l10n) {
    final t = context.folio;
    final bool hasStreak = _streak.currentStreak > 0;
    return FolioBentoCard(
      backgroundColor: hasStreak ? t.contrastBlock : t.surfaceCard,
      borderColor: hasStreak ? t.contrastBlock : t.borderSubtle,
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              FolioMonoBadge(
                label: hasStreak
                    ? folioUpper(context, l10n.streak)
                    : folioUpper(context, l10n.streakStatusResting),
                backgroundColor: hasStreak ? t.signalCoral : t.surfaceElevated,
                textColor: hasStreak ? Colors.white : t.inkMuted,
                borderColor: hasStreak ? t.signalCoral : t.borderSubtle,
              ),
              Text(hasStreak ? '🔥' : '❄️', style: const TextStyle(fontSize: 32)),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            '${_streak.currentStreak}',
            style: FolioTypography.display(
              color: hasStreak ? t.contrastInk : t.inkPrimary,
              fontSize: 64,
              letterSpacing: -2.0,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.streakDaysInRow,
            style: FolioTypography.body(
              color: hasStreak
                  ? t.contrastInk.withValues(alpha: 0.78)
                  : t.inkSecondary,
              fontSize: 15.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (_streak.maxStreak > _streak.currentStreak) ...[
            const SizedBox(height: 10),
            Text(
              l10n.streakLongest(_streak.maxStreak),
              style: FolioTypography.mono(
                color: hasStreak
                    ? t.contrastInk.withValues(alpha: 0.6)
                    : t.inkMuted,
                fontSize: 12,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildHeatmapCalendar(AppLocalizations l10n) {
    final t = context.folio;
    final now = DateTime.now();
    const weeks = 16;
    // Snap grid start cleanly to Monday so weekday labels (Mo/We/Fr/Su) align 100%!
    final currentMonday = now.subtract(Duration(days: now.weekday - 1));
    final startDate = currentMonday.subtract(const Duration(days: (weeks - 1) * 7));

    return FolioBentoCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.streakCalendar,
            style: FolioTypography.display(color: t.inkPrimary, fontSize: 16),
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Builder(builder: (context) {
                final l10n = AppLocalizations.of(context)!;
                final mon = DateTime(2024, 1, 1);
                final fmt = DateFormat.E(l10n.localeName);
                final dayLabels = [
                  fmt.format(mon),
                  '',
                  fmt.format(mon.add(const Duration(days: 2))),
                  '',
                  fmt.format(mon.add(const Duration(days: 4))),
                  '',
                  fmt.format(mon.add(const Duration(days: 6))),
                ];
                return Column(
                  children: dayLabels
                      .map((d) => SizedBox(
                            height: 16,
                            child: Text(
                              d,
                              style: FolioTypography.mono(
                                color: t.inkMuted,
                                fontSize: 9,
                              ),
                            ),
                          ))
                      .toList(),
                );
              }),
              const SizedBox(width: 6),
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  reverse: true,
                  child: Row(
                    children: List.generate(weeks, (weekIdx) {
                      return Column(
                        children: List.generate(7, (dayIdx) {
                          final date =
                              startDate.add(Duration(days: weekIdx * 7 + dayIdx));
                          if (date.isAfter(now)) {
                            return const SizedBox(width: 16, height: 16);
                          }
                          final key =
                              '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
                          final words = _heatmap[key] ?? 0;
                          final intensity = words == 0
                              ? 0.0
                              : (words / (_streak.dailyGoal * 2)).clamp(0.25, 1.0);
                          return Container(
                            width: 14,
                            height: 14,
                            margin: const EdgeInsets.all(1),
                            decoration: BoxDecoration(
                              color: words > 0
                                  ? t.signalCoral.withValues(alpha: intensity)
                                  : t.surfaceElevated,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          );
                        }),
                      );
                    }),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                l10n.streakLessLabel,
                style: FolioTypography.mono(color: t.inkMuted, fontSize: 10),
              ),
              const SizedBox(width: 4),
              ...List.generate(
                5,
                (i) => Container(
                  width: 12,
                  height: 12,
                  margin: const EdgeInsets.symmetric(horizontal: 1.5),
                  decoration: BoxDecoration(
                    color: i == 0
                        ? t.surfaceElevated
                        : t.signalCoral.withValues(alpha: 0.25 + i * 0.18),
                    borderRadius: BorderRadius.circular(2.5),
                  ),
                ),
              ),
              const SizedBox(width: 4),
              Text(
                l10n.streakMoreLabel,
                style: FolioTypography.mono(color: t.inkMuted, fontSize: 10),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid(AppLocalizations l10n) {
    return Row(
      children: [
        _statCard('📝', '${_streak.totalWrittenWords}', l10n.streakWords),
        const SizedBox(width: 10),
        _statCard('🎯', '${_streak.dailyGoal}', l10n.streakDailyGoal),
        const SizedBox(width: 10),
        _statCard('🏆', '${_streak.maxStreak}', l10n.streakRecordStreak),
      ],
    );
  }

  Widget _statCard(String emoji, String value, String label) {
    final t = context.folio;
    return Expanded(
      child: FolioBentoCard(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
        borderRadius: FolioMetrics.midRadius,
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 6),
            Text(
              value,
              style: FolioTypography.display(color: t.inkPrimary, fontSize: 19),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: FolioTypography.mono(color: t.inkSecondary, fontSize: 10.5),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRescueCard(AppLocalizations l10n) {
    final t = context.folio;
    return FolioBentoCard(
      backgroundColor: t.signalCoral.withValues(alpha: 0.1),
      borderColor: t.signalCoral.withValues(alpha: 0.35),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const Text('⚡', style: TextStyle(fontSize: 28)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.streakFreezing,
                  style: FolioTypography.display(
                    color: t.signalCoral,
                    fontSize: 15.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.streakFreezingDesc,
                  style: FolioTypography.body(color: t.inkSecondary, fontSize: 12.5),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          FolioTactileButton(
            label: l10n.streakRescue,
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            onPressed: () async {
              final ok = await StreakService().rescueStreak();
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(ok ? l10n.streakRescued : l10n.streakNotEnoughCoins),
                    backgroundColor: ok ? t.statusSuccess : t.statusDanger,
                  ),
                );
                if (ok) _load();
              }
            },
          ),
        ],
      ),
    );
  }
}
