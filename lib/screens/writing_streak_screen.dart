import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../services/streak_service.dart';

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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0D0D1A) : Colors.grey.shade50,
      appBar: AppBar(
        title: Text(l10n.streakTitle, style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent, elevation: 0,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(onRefresh: _load, child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildStreakHeader(isDark, l10n),
                const SizedBox(height: 24),
                _buildHeatmapCalendar(isDark, l10n),
                const SizedBox(height: 24),
                _buildStatsGrid(isDark, l10n),
                if (!_streak.isActiveToday) ...[
                  const SizedBox(height: 24),
                  _buildRescueCard(isDark, l10n),
                ],
              ],
            )),
    );
  }

  Widget _buildStreakHeader(bool isDark, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: _streak.currentStreak > 0
              ? [const Color(0xFFf12711), const Color(0xFFf5af19)]
              : [Colors.grey.shade700, Colors.grey.shade600],
          begin: Alignment.topLeft, end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: (_streak.currentStreak > 0 ? Colors.orange : Colors.grey).withValues(alpha: 0.3), blurRadius: 20, offset: const Offset(0, 8))],
      ),
      child: Column(children: [
        Text(_streak.currentStreak > 0 ? '🔥' : '❄️', style: const TextStyle(fontSize: 56)),
        const SizedBox(height: 12),
        Text('${_streak.currentStreak}', style: GoogleFonts.outfit(color: Colors.white, fontSize: 64, fontWeight: FontWeight.w900)),
        Text(l10n.streakDaysInRow, style: GoogleFonts.outfit(color: Colors.white70, fontSize: 16)),
        if (_streak.maxStreak > _streak.currentStreak) ...[
          const SizedBox(height: 8),
          Text(l10n.streakLongest(_streak.maxStreak), style: GoogleFonts.outfit(color: Colors.white54, fontSize: 13)),
        ],
      ]),
    );
  }

  Widget _buildHeatmapCalendar(bool isDark, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    // GitHub-style contribution heatmap (last 16 weeks)
    final now = DateTime.now();
    final weeks = 16;
    final startDate = now.subtract(Duration(days: weeks * 7 - 1));

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? Colors.white12 : Colors.grey.shade200),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(l10n.streakCalendar, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16, color: isDark ? Colors.white : Colors.black87)),
        const SizedBox(height: 16),
        // Day labels
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Day of week labels
          Column(children: ['Pzt', '', 'Çar', '', 'Cum', '', 'Paz'].map((d) => SizedBox(
            height: 16, child: Text(d, style: TextStyle(fontSize: 9, color: isDark ? Colors.white38 : Colors.grey)),
          )).toList()),
          const SizedBox(width: 4),
          // Heatmap grid
          Expanded(child: SingleChildScrollView(scrollDirection: Axis.horizontal, reverse: true, child: Row(
            children: List.generate(weeks, (weekIdx) {
              return Column(children: List.generate(7, (dayIdx) {
                final date = startDate.add(Duration(days: weekIdx * 7 + dayIdx));
                if (date.isAfter(now)) return const SizedBox(width: 16, height: 16);
                final key = '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
                final words = _heatmap[key] ?? 0;
                final intensity = words == 0 ? 0.0 : (words / (_streak.dailyGoal * 2)).clamp(0.2, 1.0);
                return Container(
                  width: 14, height: 14, margin: const EdgeInsets.all(1),
                  decoration: BoxDecoration(
                    color: words > 0
                        ? Colors.green.withValues(alpha: intensity)
                        : (isDark ? Colors.white.withValues(alpha: 0.06) : Colors.grey.shade200),
                    borderRadius: BorderRadius.circular(3),
                  ),
                );
              }));
            }),
          ))),
        ]),
        const SizedBox(height: 12),
        // Legend
        Row(mainAxisAlignment: MainAxisAlignment.end, children: [
          Text(l10n.streakLessLabel, style: TextStyle(fontSize: 10, color: isDark ? Colors.white38 : Colors.grey)),
          ...List.generate(5, (i) => Container(
            width: 12, height: 12, margin: const EdgeInsets.symmetric(horizontal: 1),
            decoration: BoxDecoration(
              color: i == 0 ? (isDark ? Colors.white.withValues(alpha: 0.06) : Colors.grey.shade200) : Colors.green.withValues(alpha: 0.2 + i * 0.2),
              borderRadius: BorderRadius.circular(2),
            ),
          )),
          Text(' ${l10n.streakMoreLabel}', style: TextStyle(fontSize: 10, color: isDark ? Colors.white38 : Colors.grey)),
        ]),
      ]),
    );
  }

  Widget _buildStatsGrid(bool isDark, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    return Row(children: [
      _statCard('📝', '${_streak.totalWrittenWords}', l10n.streakWords, isDark),
      const SizedBox(width: 12),
      _statCard('🎯', '${_streak.dailyGoal}', l10n.streakDailyGoal, isDark),
      const SizedBox(width: 12),
      _statCard('🏆', '${_streak.maxStreak}', l10n.streakRecordStreak, isDark),
    ]);
  }

  Widget _statCard(String emoji, String value, String label, bool isDark) {
    return Expanded(child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? Colors.white10 : Colors.grey.shade200),
      ),
      child: Column(children: [
        Text(emoji, style: const TextStyle(fontSize: 24)),
        const SizedBox(height: 8),
        Text(value, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 20, color: isDark ? Colors.white : Colors.black87)),
        Text(label, style: GoogleFonts.outfit(fontSize: 11, color: isDark ? Colors.white54 : Colors.grey)),
      ]),
    ));
  }

  Widget _buildRescueCard(bool isDark, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.orange.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.orange.withValues(alpha: 0.3)),
      ),
      child: Row(children: [
        const Text('⚡', style: TextStyle(fontSize: 32)),
        const SizedBox(width: 16),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(l10n.streakFreezing, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.orange)),
          const SizedBox(height: 4),
          Text(l10n.streakFreezingDesc, style: GoogleFonts.outfit(fontSize: 12, color: isDark ? Colors.white54 : Colors.grey.shade600)),
        ])),
        ElevatedButton(
          onPressed: () async {
            final ok = await StreakService().rescueStreak();
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text(ok ? l10n.streakRescued : l10n.streakNotEnoughCoins),
                backgroundColor: ok ? Colors.green : Colors.red,
              ));
              if (ok) _load();
            }
          },
          style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
          child: Text(l10n.streakRescue),
        ),
      ]),
    );
  }
}
