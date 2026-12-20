import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../screens/codex_wrapped_screen.dart';
import '../../screens/growth_hub_screen.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../mobile/folio_buttons.dart';

/// Kinetic Folio bottom sheet showcasing the user's daily reading streak,
/// weekly activity calendar, goal progress, and Codex Wrapped shortcut.
class ReadingStreakDetailSheet extends StatelessWidget {
  final int streak;
  final int todayMinutes;
  final int targetMinutes;
  final String? lastReadingDate;

  const ReadingStreakDetailSheet({
    super.key,
    required this.streak,
    required this.todayMinutes,
    this.targetMinutes = 25,
    this.lastReadingDate,
  });

  static Future<void> show(
    BuildContext context, {
    required int streak,
    required int todayMinutes,
    int targetMinutes = 25,
    String? lastReadingDate,
  }) {
    HapticFeedback.mediumImpact();
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => ReadingStreakDetailSheet(
        streak: streak,
        todayMinutes: todayMinutes,
        targetMinutes: targetMinutes,
        lastReadingDate: lastReadingDate,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;
    final int safeTarget = targetMinutes <= 0 ? 1 : targetMinutes;
    final double progress = (todayMinutes / safeTarget).clamp(0.0, 1.0);
    final int percent = (progress * 100).toInt();

    final now = DateTime.now();
    final todayDateOnly = DateTime(now.year, now.month, now.day);
    final currentWeekday = now.weekday; // 1 = Monday, 7 = Sunday
    final monday = todayDateOnly.subtract(Duration(days: currentWeekday - 1));
    DateFormat dayFormatter;
    try {
      dayFormatter = DateFormat.E(l10n.localeName);
    } catch (_) {
      dayFormatter = DateFormat.E('en');
    }

    DateTime? streakEndDay;
    if (streak > 0) {
      if (lastReadingDate != null && lastReadingDate!.isNotEmpty) {
        final parsed = DateTime.tryParse(lastReadingDate!);
        if (parsed != null) {
          final parsedOnly = DateTime(parsed.year, parsed.month, parsed.day);
          if (todayDateOnly.difference(parsedOnly).inDays <= 1) {
            streakEndDay = parsedOnly;
          }
        }
      } else if (todayMinutes > 0) {
        streakEndDay = todayDateOnly;
      }
    }

    return Container(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 12,
        bottom: MediaQuery.of(context).padding.bottom + 20,
      ),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(FolioMetrics.outerRadius + 4),
        ),
        border: Border(
          top: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Pull Handle
          Container(
            width: 38,
            height: 4,
            decoration: BoxDecoration(
              color: t.borderSubtle,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 16),

          // Title Row
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: t.signalCoral.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  border: Border.all(
                    color: t.signalCoral.withValues(alpha: 0.35),
                    width: FolioMetrics.hairline,
                  ),
                ),
                child: Icon(
                  Icons.local_fire_department_rounded,
                  color: t.signalCoral,
                  size: 21,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  l10n.dailyReadingStreak(streak),
                  style: FolioTypography.display(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                    color: t.inkPrimary,
                  ),
                ),
              ),
              FolioIconButton(
                icon: Icons.close_rounded,
                size: 36,
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Weekly Activity Flame Row
          FolioBentoCard(
            backgroundColor: t.surfaceElevated,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(7, (i) {
                final dayDate = monday.add(Duration(days: i));
                final dayNum = i + 1;
                final isToday = dayNum == currentWeekday;
                bool isActive = false;
                if (streakEndDay != null && streak > 0) {
                  final diff = streakEndDay.difference(dayDate).inDays;
                  isActive = diff >= 0 && diff < streak;
                }

                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      dayFormatter.format(dayDate).toUpperCase(),
                      style: FolioTypography.mono(
                        fontSize: 10,
                        fontWeight: isToday ? FontWeight.w800 : FontWeight.w500,
                        color: isToday ? t.signalCoral : t.inkMuted,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isActive
                            ? t.signalCoral.withValues(alpha: isToday ? 0.2 : 0.12)
                            : t.surfaceCard,
                        border: Border.all(
                          color: isToday
                              ? t.signalCoral
                              : (isActive
                                  ? t.signalCoral.withValues(alpha: 0.4)
                                  : t.borderSubtle),
                          width: isToday ? 1.5 : FolioMetrics.hairline,
                        ),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.local_fire_department_rounded,
                          size: 17,
                          color: isActive ? t.signalCoral : t.inkMuted,
                        ),
                      ),
                    ),
                  ],
                );
              }),
            ),
          ),
          const SizedBox(height: 14),

          // Today's Reading Goal Progress Box
          FolioBentoCard(
            padding: const EdgeInsets.all(16),
            borderColor: t.signalCoral.withValues(alpha: 0.35),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        l10n.dailyGoalProgress(todayMinutes, targetMinutes),
                        style: FolioTypography.display(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: t.inkPrimary,
                        ),
                      ),
                    ),
                    FolioMonoBadge(
                      label: l10n.percentValueLabel(percent.toString()),
                      backgroundColor: t.signalCoral.withValues(alpha: 0.14),
                      textColor: t.signalCoral,
                      borderColor: t.signalCoral.withValues(alpha: 0.3),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(3),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 7,
                    backgroundColor: t.surfaceElevated,
                    color: t.signalCoral,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Growth Hub Shortcut Action
          InkWell(
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const GrowthHubScreen(),
                ),
              );
            },
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: t.signalCoral.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                border: Border.all(
                  color: t.signalCoral.withValues(alpha: 0.35),
                  width: FolioMetrics.hairline,
                ),
              ),
              child: Row(
                children: [
                  Icon(Icons.bolt_rounded, color: t.signalCoral, size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      l10n.ecoV2GrowthHubTitle,
                      style: FolioTypography.display(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                        color: t.inkPrimary,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: t.signalCoral,
                    size: 14,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),

          // Codex Wrapped Shortcut Action
          InkWell(
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CodexWrappedScreen(),
                ),
              );
            },
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: t.contrastBlock,
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                border: Border.all(
                  color: t.contrastInk.withValues(alpha: 0.1),
                  width: FolioMetrics.hairline,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.auto_awesome_rounded,
                    color: t.signalCoral,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.codexWrapped1,
                          style: FolioTypography.display(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: t.contrastInk,
                          ),
                        ),
                        Text(
                          l10n.codexWrappedDesc,
                          style: FolioTypography.body(
                            fontSize: 11.5,
                            color: t.contrastInk.withValues(alpha: 0.7),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: t.contrastInk.withValues(alpha: 0.55),
                    size: 14,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
