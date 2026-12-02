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

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final score = LeaderboardService.getScore(user, selectedMetricKey);
    final String scoreFormatted = score > 10000 ? "${(score / 1000).toStringAsFixed(1)}K" : "$score";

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
            CodexAvatar(
              imageUrl: user.photoURL,
              name: user.displayName ?? user.username,
              radius: 19,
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
            FolioMonoBadge(
              label: "$scoreFormatted ${metrics[selectedMetricKey] ?? ""}".trim(),
              backgroundColor: t.signalCoral.withValues(alpha: 0.12),
              textColor: t.signalCoral,
              borderColor: t.signalCoral.withValues(alpha: 0.25),
              fontSize: 10.5,
            ),
          ],
        ),
      ),
    );
  }
}
