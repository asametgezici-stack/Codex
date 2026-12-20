import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../../theme/mobile_folio_theme.dart';
import '../../mobile/folio_bento.dart';
import '../../../utils/badge_helper.dart';
import '../story_dna_card.dart';
import '../reader_level_badge.dart';
import '../../../services/xp_service.dart';

class AchievementsTab extends StatelessWidget {
  final String userId;
  final bool isDark;
  final Map<String, dynamic> stats;
  final List<Map<String, dynamic>> badges;
  final Map<String, dynamic> userData;

  const AchievementsTab({
    super.key,
    required this.userId,
    required this.isDark,
    required this.stats,
    required this.badges,
    this.userData = const {},
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textColor = isDark ? Colors.white : Colors.black87;
    final resolvedXp = BadgeHelper.resolveXp(userData, stats);

    final content = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Global Rank Header (Real XP Ranking)
          _RankCard(
            currentUserId: userId,
            userXp: resolvedXp,
            l10n: l10n,
            isDark: isDark,
          ),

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
            folioUpper(context, l10n.readingStats),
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
                folioUpper(context, l10n.badgeCollection),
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
    final xp = BadgeHelper.resolveXp(userData, stats);
    if (!kIsWeb) {
      final t = context.folio;
      final level = ReaderLevel.fromXp(xp);
      final levelColor = Color(level.color);
      return FolioBentoCard(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: levelColor.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                border: Border.all(
                  color: levelColor.withValues(alpha: 0.35),
                  width: FolioMetrics.hairline,
                ),
              ),
              child: Icon(
                Icons.emoji_events_rounded,
                color: levelColor,
                size: 26,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    level.localizedName(l10n),
                    style: FolioTypography.display(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: t.inkPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  XpProgressBar(xp: xp, width: double.infinity),
                ],
              ),
            ),
          ],
        ),
      );
    }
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
            color: isDark ? Colors.white10 : Colors.indigo.withValues(alpha: 0.1)),
      ),
      child: Row(
        children: [
          // Trophy icon
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Color(ReaderLevel.fromXp(xp).color).withValues(alpha: 0.15),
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
                  ReaderLevel.fromXp(xp).localizedName(l10n),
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
    if (!kIsWeb) {
      return Builder(
        builder: (context) {
          final t = context.folio;
          return FolioBentoCard(
            padding: const EdgeInsets.all(14),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(icon, size: 17, color: color),
                    const SizedBox(width: 8),
                    Text(
                      _formatValue(value),
                      style: FolioTypography.display(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: t.inkPrimary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  label.toUpperCase(),
                  style: FolioTypography.mono(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: t.inkMuted,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          );
        },
      );
    }
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.02),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.05)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 16, color: color.withValues(alpha: 0.8)),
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

        final String description = (badge['description'] ?? '').toString().trim();
        final bool isMax = badge['isMax'] == true;
        final int currentVal = (badge['current'] as num?)?.toInt() ?? 0;
        final int targetVal = (badge['target'] as num?)?.toInt() ?? 1;
        final int pct = isMax ? 100 : (progress.clamp(0.0, 1.0) * 100).round();
        final String progressLabel = isMax
            ? "MAX (${_formatValue(currentVal)})"
            : "${_formatValue(currentVal)} / ${_formatValue(targetVal)}";

        if (!kIsWeb) {
          final t = context.folio;
          return FolioBentoCard(
            padding: const EdgeInsets.all(16),
            borderColor: isUnlocked ? rankColor.withValues(alpha: 0.45) : null,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: isUnlocked
                        ? rankColor.withValues(alpha: 0.14)
                        : t.surfaceElevated,
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.midRadius),
                    border: Border.all(
                      color: isUnlocked ? rankColor : t.borderSubtle,
                      width: isUnlocked ? 1.5 : FolioMetrics.hairline,
                    ),
                  ),
                  child: Icon(
                    isUnlocked
                        ? (badge['icon'] as IconData?)
                        : Icons.lock_outline_rounded,
                    color: isUnlocked ? rankColor : t.inkMuted,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(
                              badge['name'] ?? '',
                              overflow: TextOverflow.ellipsis,
                              style: FolioTypography.display(
                                fontWeight: FontWeight.w800,
                                fontSize: 15,
                                color: isUnlocked ? t.inkPrimary : t.inkMuted,
                              ),
                            ),
                          ),
                          if (isUnlocked) ...[
                            const SizedBox(width: 8),
                            FolioMonoBadge(
                              label: BadgeHelper.getLevelName(level, l10n)
                                  .toUpperCase(),
                              backgroundColor: rankColor,
                              textColor: Colors.white,
                            ),
                          ],
                        ],
                      ),
                      if (description.isNotEmpty) ...[
                        const SizedBox(height: 3),
                        Text(
                          description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: FolioTypography.body(
                            fontSize: 12,
                            color: t.inkSecondary,
                          ),
                        ),
                      ],
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(3),
                        child: LinearProgressIndicator(
                          value: progress.clamp(0.0, 1.0),
                          backgroundColor: t.surfaceElevated,
                          color: isUnlocked
                              ? rankColor
                              : (progress > 0 ? t.petrolTeal : t.inkMuted),
                          minHeight: 5,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            progressLabel,
                            style: FolioTypography.mono(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w600,
                              color: isUnlocked ? t.inkSecondary : t.inkMuted,
                            ),
                          ),
                          Text(
                            "$pct%",
                            style: FolioTypography.mono(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: isUnlocked
                                  ? rankColor
                                  : (progress > 0 ? t.petrolTeal : t.inkMuted),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.02),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: isUnlocked ? rankColor.withValues(alpha: 0.3) : (isDark ? Colors.white10 : Colors.black12)),
          ),
          child: Row(
            children: [
              // Badge Icon Shadowed Circle
              Container(
                width: 54, height: 54,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isUnlocked ? rankColor.withValues(alpha: 0.1) : (isDark ? Colors.white10 : Colors.grey[200]),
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
                        Flexible(
                          child: Text(
                            badge['name'] ?? '',
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: isUnlocked ? textColor : Colors.grey,
                            ),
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
                    if (description.isNotEmpty) ...[
                      const SizedBox(height: 3),
                      Text(
                        description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: progress.clamp(0.0, 1.0),
                        backgroundColor: isDark ? Colors.white10 : Colors.black12,
                        color: isUnlocked ? rankColor : Colors.teal,
                        minHeight: 6,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          progressLabel,
                          style: GoogleFonts.outfit(fontSize: 11, color: Colors.grey),
                        ),
                        Text(
                          "$pct%",
                          style: GoogleFonts.outfit(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: isUnlocked ? rankColor : Colors.grey,
                          ),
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
    final rounded = val.round();
    if (rounded >= 1000000) return "${(rounded / 1000000).toStringAsFixed(1)}M";
    if (rounded >= 1000) return "${(rounded / 1000).toStringAsFixed(1)}K";
    return rounded.toString();
  }
}

class _RankCard extends StatefulWidget {
  final String currentUserId;
  final int userXp;
  final AppLocalizations l10n;
  final bool isDark;

  const _RankCard({
    required this.currentUserId,
    required this.userXp,
    required this.l10n,
    required this.isDark,
  });

  @override
  State<_RankCard> createState() => _RankCardState();
}

class _RankCardState extends State<_RankCard> {
  int? _rank;
  int? _topPercent;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadRealXpRank();
  }

  @override
  void didUpdateWidget(covariant _RankCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.userXp != widget.userXp ||
        oldWidget.currentUserId != widget.currentUserId) {
      _loadRealXpRank();
    }
  }

  Future<void> _loadRealXpRank() async {
    if (widget.userXp <= 0) {
      if (mounted) {
        setState(() {
          _rank = null;
          _topPercent = null;
          _loading = false;
        });
      }
      return;
    }

    if (mounted) setState(() => _loading = true);
    try {
      final usersCol = FirebaseFirestore.instance.collection('users');
      final results = await Future.wait([
        usersCol.where('stats.xp', isGreaterThan: widget.userXp).count().get(),
        usersCol.where('stats.xp', isGreaterThan: 0).count().get(),
      ]);
      final higherCount = results[0].count ?? 0;
      final totalRanked = results[1].count ?? 1;
      final computedRank = higherCount + 1;
      final denom = totalRanked >= computedRank ? totalRanked : computedRank;
      final pct = ((computedRank / denom) * 100).ceil().clamp(1, 100);

      if (mounted) {
        setState(() {
          _rank = computedRank;
          _topPercent = pct;
          _loading = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _rank = null;
          _topPercent = null;
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final String rankText = _loading
        ? "..."
        : (_rank != null && _rank! > 0 ? "#$_rank" : "—");
    final String? subtitle = _loading
        ? null
        : (_rank != null && _topPercent != null
            ? l10n.profileTopPercentXp(_topPercent!, widget.userXp)
            : l10n.profileEarnXpForRank);

    if (!kIsWeb) {
      final t = context.folio;
      return Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: t.contrastBlock,
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          border: Border.all(
            color: t.signalCoral.withValues(alpha: 0.35),
            width: FolioMetrics.hairline,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: t.signalCoral.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                border: Border.all(
                  color: t.signalCoral.withValues(alpha: 0.35),
                  width: FolioMetrics.hairline,
                ),
              ),
              child: Icon(
                Icons.emoji_events_rounded,
                color: t.signalCoral,
                size: 26,
              ),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    folioUpper(context, widget.l10n.globalRanking),
                    style: FolioTypography.mono(
                      color: t.contrastInk.withValues(alpha: 0.7),
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    rankText,
                    style: FolioTypography.display(
                      color: t.contrastInk,
                      fontSize: 34,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: FolioTypography.mono(
                        color: t.signalCoral,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      );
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
            color: Colors.orange.withValues(alpha: 0.3),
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
              color: Colors.white.withValues(alpha: 0.2),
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
                  widget.l10n.globalRanking,
                  style: GoogleFonts.outfit(
                    color: Colors.white.withValues(alpha: 0.8),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
                Text(
                  rankText,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                if (subtitle != null)
                  Text(
                    subtitle,
                    style: GoogleFonts.outfit(
                      color: Colors.white.withValues(alpha: 0.9),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
