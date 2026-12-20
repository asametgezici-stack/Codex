import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../services/user_session_stream.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import 'reading_streak_detail_sheet.dart';

/// Interactive daily reading streak monolith aligned with Kinetic Folio Bento.
class ReadingStreakCard extends StatelessWidget {
  final VoidCallback? onTap;

  const ReadingStreakCard({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final uid = FirebaseAuth.instance.currentUser?.uid;

    if (uid == null || uid.isEmpty) {
      return const SizedBox.shrink();
    }

    return StreamBuilder<DocumentSnapshot>(
      stream: UserSessionStream.instance.streamFor(uid),
      builder: (context, snapshot) {
        final data = snapshot.data?.data() as Map<String, dynamic>? ?? {};
        final streaks = data['streaks'] as Map<String, dynamic>? ?? {};
        final rStreak = streaks['reading'] as Map<String, dynamic>? ?? {};
        final int streak =
            ((rStreak['current'] ?? data['readingStreak'] ?? data['streak'] ?? 0) as num)
                .toInt();
        final String? lastReadingDate =
            (rStreak['lastDate'] ?? data['lastReadingDate'])?.toString();
        final now = DateTime.now();
        final todayKey =
            '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
        final int rawTodayMinutes =
            ((rStreak['todayMinutes'] ?? data['dailyReadingMinutes'] ?? data['todayMinutes'] ?? 0) as num)
                .toInt();
        // Reset daily minutes visually after midnight if user hasn't read today yet
        final int todayMinutes = lastReadingDate == todayKey ? rawTodayMinutes : 0;
        final int targetMinutes =
            ((rStreak['dailyTargetMinutes'] ?? data['stats']?['dailyTargetMinutes'] ?? 25) as num)
                .toInt()
                .clamp(5, 180);
        final double progress = (todayMinutes / targetMinutes).clamp(0.0, 1.0);
        final int percent = (progress * 100).toInt();

        final t = context.folio;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: FolioBentoCard(
            onTap: () {
              if (onTap != null) {
                onTap!();
              } else {
                ReadingStreakDetailSheet.show(
                  context,
                  streak: streak,
                  todayMinutes: todayMinutes,
                  targetMinutes: targetMinutes,
                  lastReadingDate: lastReadingDate,
                );
              }
            },
            padding: const EdgeInsets.all(12),
            borderColor: t.signalCoral.withValues(alpha: 0.4),
            child: Row(
              children: [
                // Coral Flame Monolith Block
                Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    color: t.signalCoral,
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.innerRadius + 4),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.local_fire_department_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                      const SizedBox(height: 1),
                      Text(
                        '$streak',
                        style: FolioTypography.mono(
                          color: Colors.white,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              l10n.dailyReadingStreak(streak),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: FolioTypography.display(
                                color: t.inkPrimary,
                                fontSize: 14.5,
                                letterSpacing: -0.3,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          FolioMonoBadge(
                            label: '$percent%',
                            backgroundColor:
                                t.signalCoral.withValues(alpha: 0.14),
                            textColor: t.signalCoral,
                            borderColor: t.signalCoral.withValues(alpha: 0.35),
                            fontSize: 9.5,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 7),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(3),
                        child: Container(
                          height: 5,
                          width: double.infinity,
                          color: t.surfaceElevated,
                          alignment: Alignment.centerLeft,
                          child: FractionallySizedBox(
                            widthFactor: progress,
                            child: Container(color: t.signalCoral),
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        l10n.dailyGoalProgress(todayMinutes, targetMinutes),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.mono(
                          color: t.inkSecondary,
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.arrow_forward_rounded,
                  size: 16,
                  color: t.inkMuted,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
