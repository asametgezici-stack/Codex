import 'package:flutter/material.dart';
import '../../services/leaderboard_service.dart';
import '../../screens/public_profile_screen.dart';
import '../../database/models/cached_user.dart';
import '../../theme/mobile_folio_theme.dart';
import '../common/codex_cached_image.dart';
import '../mobile/folio_bento.dart';
import '../user_badge_widget.dart';

class LeaderboardTile extends StatelessWidget {
  final CachedUser user;
  final int rank;
  final String selectedMetricKey;
  final Map<String, String> metrics;

  const LeaderboardTile({
    super.key,
    required this.user,
    required this.rank,
    required this.selectedMetricKey,
    required this.metrics,
  });

  String _formatCompact(int score) {
    if (score >= 1000000) return '${(score / 1000000).toStringAsFixed(1)}M';
    if (score >= 1000) return '${(score / 1000).toStringAsFixed(1)}K';
    return '$score';
  }

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final score = LeaderboardService.getScore(user, selectedMetricKey);
    final String scoreFormatted = _formatCompact(score);
    final int? delta = (user.stats?['rankDelta'] as num?)?.toInt();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
      child: FolioBentoCard(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        borderRadius: FolioMetrics.midRadius,
        backgroundColor: t.surfaceElevated,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => PublicProfileScreen(userId: user.uid)),
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: t.surfaceCard,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: t.borderSubtle),
              ),
              child: Text(
                "$rank",
                style: FolioTypography.mono(
                  color: t.inkSecondary,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.all(1.8),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: (user.stats?['weeklyLaurelTier'] ?? '').toString().isNotEmpty
                    ? Border.all(
                        color: user.stats?['weeklyLaurelTier'] == 'gold'
                            ? const Color(0xFFFBBF24)
                            : user.stats?['weeklyLaurelTier'] == 'silver'
                                ? const Color(0xFFCBD5E1)
                                : const Color(0xFFD97706),
                        width: 2,
                      )
                    : null,
              ),
              child: CodexAvatar(
                imageUrl: user.photoURL,
                name: user.displayName ?? user.username,
                radius: 19,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      user.displayName ?? user.username,
                      style: FolioTypography.body(
                        color: t.inkPrimary,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  UserBadgeWidget(userData: user.toMap(), iconSize: 15),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                FolioMonoBadge(
                  label: "$scoreFormatted ${metrics[selectedMetricKey] ?? ""}".trim(),
                  backgroundColor: t.signalCoral.withValues(alpha: 0.12),
                  textColor: t.signalCoral,
                  borderColor: t.signalCoral.withValues(alpha: 0.25),
                  fontSize: 10.5,
                ),
                if (delta != null && delta != 0)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      delta > 0 ? '▲ +$delta' : '▼ $delta',
                      style: FolioTypography.mono(
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        color: delta > 0 ? t.statusSuccess : t.statusDanger,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
