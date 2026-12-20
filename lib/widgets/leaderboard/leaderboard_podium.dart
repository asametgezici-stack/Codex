import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/leaderboard_service.dart';
import '../../screens/public_profile_screen.dart';
import '../../database/models/cached_user.dart';
import '../../theme/mobile_folio_theme.dart';
import '../common/codex_cached_image.dart';
import '../mobile/folio_bento.dart';
import '../user_badge_widget.dart';

class LeaderboardPodium extends StatelessWidget {
  final List<CachedUser> topThree;
  final String selectedMetricKey;
  final Map<String, String> metrics;

  const LeaderboardPodium({
    super.key,
    required this.topThree,
    required this.selectedMetricKey,
    required this.metrics,
  });

  @override
  Widget build(BuildContext context) {
    if (topThree.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (topThree.length >= 2) ...[
            Expanded(child: _buildPodiumItem(context, topThree[1], 2, t.petrolTeal, l10n)),
            const SizedBox(width: 6),
          ],
          Expanded(child: _buildPodiumItem(context, topThree[0], 1, t.signalCoral, l10n)),
          if (topThree.length >= 3) ...[
            const SizedBox(width: 6),
            Expanded(child: _buildPodiumItem(context, topThree[2], 3, t.inkSecondary, l10n)),
          ],
        ],
      ),
    );
  }

  String _formatCompact(int score) {
    if (score >= 1000000) return '${(score / 1000000).toStringAsFixed(1)}M';
    if (score >= 1000) return '${(score / 1000).toStringAsFixed(1)}K';
    return '$score';
  }

  Widget _buildPodiumItem(
      BuildContext context, CachedUser user, int rank, Color accent, AppLocalizations l10n) {
    final t = context.folio;
    final score = LeaderboardService.getScore(user, selectedMetricKey);
    final String scoreFormatted = _formatCompact(score);
    final int? delta = (user.stats?['rankDelta'] as num?)?.toInt();
    final String laurelTier = (user.stats?['weeklyLaurelTier'] ?? '').toString();
    final Color ringColor = laurelTier == 'gold'
        ? const Color(0xFFFBBF24)
        : laurelTier == 'silver'
            ? const Color(0xFFCBD5E1)
            : laurelTier == 'bronze'
                ? const Color(0xFFD97706)
                : accent;
    final double avatarRadius = rank == 1 ? 36 : 28;
    final bool isFirst = rank == 1;

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => PublicProfileScreen(userId: user.uid)),
      ),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.topCenter,
            clipBehavior: Clip.none,
            children: [
              if (isFirst)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Icon(Icons.emoji_events_rounded, color: ringColor, size: 24),
                ),
              Padding(
                padding: EdgeInsets.only(top: isFirst ? 24 : 0),
                child: Container(
                  padding: const EdgeInsets.all(2.5),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: ringColor,
                      width: (isFirst || laurelTier.isNotEmpty) ? 2.5 : 1.5,
                    ),
                  ),
                  child: CodexAvatar(
                    imageUrl: user.photoURL,
                    name: user.displayName ?? user.username,
                    radius: avatarRadius,
                  ),
                ),
              ),
              Positioned(
                bottom: -6,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: isFirst ? t.contrastBlock : accent,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: t.bgCanvas, width: 1.5),
                  ),
                  child: Text(
                    "0$rank",
                    style: FolioTypography.mono(
                      color: isFirst ? t.contrastInk : Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            user.displayName ?? user.username,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: FolioTypography.body(
              color: t.inkPrimary,
              fontWeight: FontWeight.w700,
              fontSize: isFirst ? 14 : 12.5,
            ),
            textAlign: TextAlign.center,
          ),
          UserBadgeWidget(userData: user.toMap(), iconSize: 14),
          const SizedBox(height: 4),
          FolioMonoBadge(
            label: "$scoreFormatted ${metrics[selectedMetricKey] ?? ""}".trim(),
            backgroundColor: t.surfaceCard,
            textColor: accent,
            borderColor: t.borderSubtle,
            fontSize: 9.5,
          ),
          if (delta != null && delta != 0)
            Padding(
              padding: const EdgeInsets.only(top: 3),
              child: Text(
                delta > 0 ? '▲ +$delta' : '▼ $delta',
                style: FolioTypography.mono(
                  fontSize: 9.5,
                  fontWeight: FontWeight.w800,
                  color: delta > 0 ? t.statusSuccess : t.statusDanger,
                ),
              ),
            ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            height: isFirst ? 64 : (rank == 2 ? 46 : 36),
            decoration: BoxDecoration(
              color: isFirst ? t.contrastBlock : t.surfaceCard,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
              border: Border.all(
                color: isFirst ? t.contrastBlock : t.borderSubtle,
                width: FolioMetrics.hairline,
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              "#$rank",
              style: FolioTypography.display(
                color: isFirst ? t.contrastInk : t.inkSecondary,
                fontSize: isFirst ? 20 : 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
