import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../../screens/writing_streak_screen.dart';
import '../../screens/follow_list_screen.dart';

class WriterStatsCard extends StatelessWidget {
  final String userId;
  final VoidCallback? onTapStories;

  const WriterStatsCard({
    super.key,
    required this.userId,
    this.onTapStories,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .snapshots(),
      builder: (context, userSnapshot) {
        return StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('stories')
              .where('authorId', isEqualTo: userId)
              .snapshots(),
          builder: (context, storySnapshot) {
            int totalReads = 0;
            int storyCount = 0;
            int followersCount = 0;
            int streakCount = 0;

            if (userSnapshot.hasData && userSnapshot.data!.exists) {
              final userData =
                  userSnapshot.data!.data() as Map<String, dynamic>;
              followersCount = (userData['followerCount'] ??
                      userData['stats']?['followers'] ??
                      0)
                  .toInt();
              final stats = userData['stats'] as Map<String, dynamic>? ?? {};
              streakCount = (userData['streak'] ?? stats['streak'] ?? 0).toInt();
            }

            if (storySnapshot.hasData) {
              storyCount = storySnapshot.data!.docs.length;
              for (var doc in storySnapshot.data!.docs) {
                final data = doc.data() as Map<String, dynamic>;
                final stats = data['stats'] as Map<String, dynamic>? ?? {};
                totalReads += (stats['views'] as num? ?? 0).toInt();
              }
            }

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: FolioBentoCard(
                borderRadius: FolioMetrics.outerRadius,
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
                backgroundColor: t.surfaceCard,
                borderColor: t.borderSubtle,
                child: Row(
                  children: [
                    Expanded(
                      child: _buildInteractiveStatItem(
                        context: context,
                        t: t,
                        label: l10n.writerStories,
                        value: storyCount.toString(),
                        icon: Icons.auto_stories_rounded,
                        color: t.signalCoral,
                        onTap: onTapStories,
                      ),
                    ),
                    _buildDivider(t),
                    Expanded(
                      child: _buildInteractiveStatItem(
                        context: context,
                        t: t,
                        label: l10n.writerReads,
                        value: _formatNumber(totalReads),
                        icon: Icons.trending_up_rounded,
                        color: t.petrolTeal,
                      ),
                    ),
                    _buildDivider(t),
                    Expanded(
                      child: _buildInteractiveStatItem(
                        context: context,
                        t: t,
                        label: l10n.streakTitle,
                        value: '$streakCount',
                        icon: Icons.local_fire_department_rounded,
                        color: t.statusWarning,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const WritingStreakScreen(),
                            ),
                          );
                        },
                      ),
                    ),
                    _buildDivider(t),
                    Expanded(
                      child: _buildInteractiveStatItem(
                        context: context,
                        t: t,
                        label: l10n.writerFollowers,
                        value: _formatNumber(followersCount),
                        icon: Icons.people_alt_rounded,
                        color: t.inkPrimary,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => FollowListScreen(
                                userId: userId,
                                isFollowers: true,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildDivider(FolioTokens t) {
    return Container(
      height: 36,
      width: FolioMetrics.hairline,
      color: t.borderSubtle,
    );
  }

  Widget _buildInteractiveStatItem({
    required BuildContext context,
    required FolioTokens t,
    required String label,
    required String value,
    required IconData icon,
    required Color color,
    VoidCallback? onTap,
  }) {
    final content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
          ),
          child: Icon(icon, color: color, size: 17),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: FolioTypography.mono(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: t.inkPrimary,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 2),
        Text(
          label.toUpperCase(),
          style: FolioTypography.mono(
            fontSize: 9,
            color: t.inkMuted,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
        ),
      ],
    );

    if (onTap == null) return content;

    return InkWell(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: content,
      ),
    );
  }

  String _formatNumber(int number) {
    if (number >= 1000000) return '${(number / 1000000).toStringAsFixed(1)}M';
    if (number >= 1000) return '${(number / 1000).toStringAsFixed(1)}K';
    return number.toString();
  }
}
