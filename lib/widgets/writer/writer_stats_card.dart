import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance.collection('users').doc(userId).snapshots(),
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
              final userData = userSnapshot.data!.data() as Map<String, dynamic>;
              followersCount = (userData['followerCount'] ?? userData['stats']?['followers'] ?? 0).toInt();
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

            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF161722) : Colors.white,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.35 : 0.05),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                  if (streakCount > 0)
                    BoxShadow(
                      color: const Color(0xFFFF9800).withValues(alpha: isDark ? 0.08 : 0.05),
                      blurRadius: 16,
                      spreadRadius: 1,
                    ),
                ],
                border: Border.all(
                  color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.06),
                  width: 1.1,
                ),
              ),
              child: Row(
                children: [
                  // 1. Stories
                  Expanded(
                    child: _buildInteractiveStatItem(
                      context: context,
                      label: l10n.writerStories,
                      value: storyCount.toString(),
                      icon: Icons.auto_stories_rounded,
                      color: const Color(0xFFFF9800),
                      isDark: isDark,
                      onTap: onTapStories,
                    ),
                  ),
                  _buildDivider(isDark),

                  // 2. Total Reads
                  Expanded(
                    child: _buildInteractiveStatItem(
                      context: context,
                      label: l10n.writerReads,
                      value: _formatNumber(totalReads),
                      icon: Icons.trending_up_rounded,
                      color: const Color(0xFF38B2AC),
                      isDark: isDark,
                    ),
                  ),
                  _buildDivider(isDark),

                  // 3. Writing Streak
                  Expanded(
                    child: _buildInteractiveStatItem(
                      context: context,
                      label: l10n.streakTitle,
                      value: '$streakCount',
                      icon: Icons.local_fire_department_rounded,
                      color: const Color(0xFFFF5722),
                      isDark: isDark,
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
                  _buildDivider(isDark),

                  // 4. Followers
                  Expanded(
                    child: _buildInteractiveStatItem(
                      context: context,
                      label: l10n.writerFollowers,
                      value: _formatNumber(followersCount),
                      icon: Icons.people_alt_rounded,
                      color: const Color(0xFF805AD5),
                      isDark: isDark,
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
            );
          },
        );
      },
    );
  }

  Widget _buildDivider(bool isDark) {
    return Container(
      height: 36,
      width: 1,
      color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.06),
    );
  }

  Widget _buildInteractiveStatItem({
    required BuildContext context,
    required String label,
    required String value,
    required IconData icon,
    required Color color,
    required bool isDark,
    VoidCallback? onTap,
  }) {
    final content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 18),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: GoogleFonts.outfit(
            fontSize: 18,
            fontWeight: FontWeight.w900,
            color: isDark ? Colors.white : Colors.black87,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: GoogleFonts.outfit(
            fontSize: 10.5,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white60 : Colors.black54,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
        ),
      ],
    );

    if (onTap == null) return content;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      splashColor: color.withValues(alpha: 0.15),
      highlightColor: color.withValues(alpha: 0.08),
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
