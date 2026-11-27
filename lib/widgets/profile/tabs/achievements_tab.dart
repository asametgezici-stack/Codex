import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../../utils/badge_helper.dart';
import '../story_dna_card.dart';
import '../reader_level_badge.dart';
import '../../../services/xp_service.dart';

class AchievementsTab extends StatelessWidget {
  final String userId;
  final bool isDark;
  final Map<String, dynamic> stats;
  final List<Map<String, dynamic>> badges;

  const AchievementsTab({
    super.key,
    required this.userId,
    required this.isDark,
    required this.stats,
    required this.badges,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textColor = isDark ? Colors.white : Colors.black87;

    final content = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Global Rank Header (Premium Glass)
          _RankCard(currentUserId: userId, l10n: l10n, isDark: isDark),

          const SizedBox(height: 24),

          // 1b. Reader Level + XP Progress
          _buildXpSection(context, l10n),

          const SizedBox(height: 24),

          // 1c. Story DNA — genre affinity radar chart
          if ((stats['genre_affinity'] as Map?)?.isNotEmpty ?? false) ...[
            StoryDnaCard(
              genreAffinity:
                  Map<String, dynamic>.from(stats['genre_affinity'] as Map),
            ),
            const SizedBox(height: 32),
          ] else ...[
            const SizedBox(height: 8),
          ],
          
          // 2. Statistics Grid (Box Style)
          Text(
            l10n.readingStats.toUpperCase(),
            style: GoogleFonts.outfit(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 16),
          _buildStatsGrid(l10n, isDark),

          const SizedBox(height: 32),

          // 3. Badges Collection
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.badgeCollection.toUpperCase(),
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                  letterSpacing: 1.2,
                ),
              ),
              Text(
                "${badges.where((b) => (b['level'] ?? 0) > 0).length}/${badges.length}",
                style: GoogleFonts.outfit(color: Colors.grey, fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildBadgesList(l10n, isDark, textColor),
          
          const SizedBox(height: 40),
        ],
      ),
    );

    return kIsWeb
        ? content
        : SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: content,
          );
  }

  Widget _buildXpSection(BuildContext context, AppLocalizations l10n) {
    final l10n = AppLocalizations.of(context)!;
    final xp = ((stats['xp'] as num?) ?? 0).toInt();
    final isTr = l10n.localeName == 'tr';
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [const Color(0xFF1F2A40), const Color(0xFF26344C)]
              : [const Color(0xFFE3F2FD), const Color(0xFFE8EAF6)],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
            color: isDark ? Colors.white10 : Colors.indigo.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          // Trophy icon
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Color(ReaderLevel.fromXp(xp).color).withOpacity(0.15),
            ),
            child: Icon(
              Icons.emoji_events_rounded,
              color: Color(ReaderLevel.fromXp(xp).color),
              size: 30,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isTr
                      ? ReaderLevel.fromXp(xp).nameTr
                      : ReaderLevel.fromXp(xp).name,
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Color(ReaderLevel.fromXp(xp).color),
                  ),
                ),
                const SizedBox(height: 6),
                XpProgressBar(xp: xp, width: double.infinity),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid(AppLocalizations l10n, bool isDark) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth > 600 ? 4 : 2;
        return GridView.count(
          crossAxisCount: crossAxisCount,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.5,
          children: [
            _buildStatCard(l10n.words, stats['words'] ?? 0, Icons.text_fields_rounded, Colors.blue, isDark),
            _buildStatCard(l10n.works, stats['works'] ?? 0, Icons.auto_stories_outlined, Colors.green, isDark),
            _buildStatCard(l10n.chapterUpper, stats['chapters'] ?? 0, Icons.menu_book_rounded, Colors.purple, isDark),
            _buildStatCard(l10n.comments, stats['comments'] ?? 0, Icons.chat_bubble_outline_rounded, Colors.pink, isDark),
          ],
        );
      },
    );
  }

  Widget _buildStatCard(String label, dynamic value, IconData icon, Color color, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.02),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? Colors.white10 : Colors.black.withOpacity(0.05)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 16, color: color.withOpacity(0.8)),
              const SizedBox(width: 8),
              Text(
                _formatValue(value),
                style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            label.toLowerCase(),
            style: GoogleFonts.outfit(fontSize: 11, color: Colors.grey),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildBadgesList(AppLocalizations l10n, bool isDark, Color textColor) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: badges.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final badge = badges[index];
        final int level = badge['level'] ?? 0;
        final double progress = (badge['progress'] as num?)?.toDouble() ?? 0.0;
        final bool isUnlocked = level > 0;
        final Color rankColor = BadgeHelper.getBorderColor(level);

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.02),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: isUnlocked ? rankColor.withOpacity(0.3) : (isDark ? Colors.white10 : Colors.black12)),
          ),
          child: Row(
            children: [
              // Badge Icon Shadowed Circle
              Container(
                width: 54, height: 54,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isUnlocked ? rankColor.withOpacity(0.1) : (isDark ? Colors.white10 : Colors.grey[200]),
                  border: Border.all(color: isUnlocked ? rankColor : Colors.grey[400]!, width: 2),
                ),
                child: Icon(
                  isUnlocked ? (badge['icon'] as IconData?) : Icons.lock_outline_rounded,
                  color: isUnlocked ? rankColor : Colors.grey[500],
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          badge['name'] ?? '',
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: isUnlocked ? textColor : Colors.grey,
                          ),
                        ),
                        if (isUnlocked)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: rankColor,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              BadgeHelper.getLevelName(level, l10n).toUpperCase(),
                              style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.white),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: progress.clamp(0.0, 1.0),
                        backgroundColor: isDark ? Colors.white10 : Colors.black12,
                        color: isUnlocked ? rankColor : Colors.grey,
                        minHeight: 6,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          isUnlocked ? (badge['isMax'] == true ? "MAX" : "${badge['current']} / ${badge['target']}") : l10n.locked,
                          style: GoogleFonts.outfit(fontSize: 11, color: Colors.grey),
                        ),
                        if (isUnlocked && !(badge['isMax'] == true))
                          Text(
                            "${(progress * 100).toInt()}%",
                            style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.bold, color: rankColor),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _formatValue(dynamic val) {
    if (val == null) return "0";
    if (val is! num) return val.toString();
    if (val >= 1000000) return "${(val / 1000000).toStringAsFixed(1)}M";
    if (val >= 1000) return "${(val / 1000).toStringAsFixed(1)}K";
    return val.toString();
  }
}

class _RankCard extends StatelessWidget {
  final String currentUserId;
  final AppLocalizations l10n;
  final bool isDark;

  const _RankCard({required this.currentUserId, required this.l10n, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .orderBy('codexCoins', descending: true)
          .limit(100)
          .snapshots(),
      builder: (context, snapshot) {
        int rank = 0;
        if (snapshot.hasData) {
          for (int i = 0; i < snapshot.data!.docs.length; i++) {
            if (snapshot.data!.docs[i].id == currentUserId) {
              rank = i + 1;
              break;
            }
          }
        }

        return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFF39C12), Color(0xFFE67E22)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.orange.withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              )
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.emoji_events_rounded, color: Colors.white, size: 32),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.globalRanking,
                      style: GoogleFonts.outfit(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                    Text(
                      rank > 0 ? "#$rank" : "...",
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 34,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
