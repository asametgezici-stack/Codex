import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../theme/app_theme.dart';
import '../skeleton/skeleton_loaders.dart';
import 'paragraph_heatmap_view.dart';

class AnalyticsCard extends StatefulWidget {
  final String storyId;
  final Map<String, dynamic> storyStats;

  const AnalyticsCard({
    super.key,
    required this.storyId,
    required this.storyStats,
  });

  @override
  State<AnalyticsCard> createState() => _AnalyticsCardState();
}

class _AnalyticsCardState extends State<AnalyticsCard> {
  int _selectedAnalyticsTab = 0;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bool isTurkish = Localizations.localeOf(context).languageCode == 'tr';

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('chapters')
          .orderBy('publishedDate')
          .snapshots(),
      builder: (context, chapterSnapshot) {
        final l10n = AppLocalizations.of(context)!;
        if (!chapterSnapshot.hasData) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: SearchResultSkeleton(count: 2),
          );
        }

        final chapters = chapterSnapshot.data!.docs;
        final codex = CodexTokens.of(context);

        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: codex.surfaceCard,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: codex.borderSubtle,
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.05),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            children: [
                  // --- High-End Pill Navigation Tab Bar ---
                  Container(
                    margin: const EdgeInsets.all(12),
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.02),
                      ),
                    ),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      child: Row(
                        children: [
                          _buildTabItem(l10n.genel, 0, isDark, Icons.dashboard_rounded),
                          _buildTabItem(l10n.akisKayip, 1, isDark, Icons.analytics_rounded),
                          _buildTabItem(l10n.audience, 2, isDark, Icons.people_rounded),
                          _buildTabItem(l10n.gunlukOkuma, 3, isDark, Icons.insights_rounded),
                          _buildTabItem(l10n.coinGelir, 4, isDark, Icons.monetization_on_rounded),
                          _buildTabItem(isTurkish ? 'Isı Haritası' : 'Heatmap', 5, isDark, Icons.local_fire_department_rounded),
                        ],
                      ),
                    ),
                  ),

                  // --- Main Content Switcher ---
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 350),
                    transitionBuilder: (child, animation) => FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0.02, 0),
                          end: Offset.zero,
                        ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutQuad)),
                        child: child,
                      ),
                    ),
                    child: Container(
                      key: ValueKey(_selectedAnalyticsTab),
                      height: 380,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      child: _buildSelectedTabContent(chapters, l10n, isDark, isTurkish),
                    ),
                  ),
                ],
              ),
        );
      },
    );
  }

  Widget _buildTabItem(String title, int index, bool isDark, IconData icon) {
    bool isSelected = _selectedAnalyticsTab == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedAnalyticsTab = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        margin: const EdgeInsets.only(right: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          gradient: isSelected
              ? const LinearGradient(
                  colors: [Colors.orangeAccent, Colors.deepOrange],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: isSelected ? null : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.orangeAccent.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  )
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 14,
              color: isSelected ? Colors.white : Colors.grey.shade500,
            ),
            const SizedBox(width: 6),
            Text(
              title,
              style: GoogleFonts.outfit(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                fontSize: 12,
                color: isSelected ? Colors.white : Colors.grey.shade500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectedTabContent(List<DocumentSnapshot> chapters, AppLocalizations l10n, bool isDark, bool isTurkish) {
    switch (_selectedAnalyticsTab) {
      case 0:
        return _buildGeneralStats(widget.storyStats, chapters, l10n, isDark, isTurkish);
      case 1:
        return _buildFlowAnalysisTab(chapters, widget.storyStats, l10n, isDark, isTurkish);
      case 2:
        return _buildAudienceTab(widget.storyStats, l10n, isDark, isTurkish);
      case 3:
        return _buildRetentionChart(l10n, isDark, isTurkish);
      case 4:
        return _buildCoinSalesTab(widget.storyStats, chapters, l10n, isDark, isTurkish);
      case 5:
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: ParagraphHeatmapView(
            storyId: widget.storyId,
            chapters: chapters,
          ),
        );
      default:
        return const SizedBox.shrink();
    }
  }

  // ═══════════════════════════════════════════════
  // ─── Tab 0: General Overview ───────────────────
  // ═══════════════════════════════════════════════
  Widget _buildGeneralStats(
      Map<String, dynamic> stats, List<DocumentSnapshot> chapters, AppLocalizations l10n, bool isDark, bool isTurkish) {
    int totalComments = stats['comments'] ?? 0;
    int totalLikes = stats['likes'] ?? 0;
    int totalReads = stats['views'] ?? 0;
    int readSeconds = stats['totalReadSeconds'] ?? 0;

    String readTimeStr = readSeconds < 60
        ? "$readSeconds sn"
        : "${(readSeconds / 60).toStringAsFixed(1)} dk";

    String bestChapter = "-";
    int maxLike = -1;
    for (var doc in chapters) {
      var d = doc.data() as Map<String, dynamic>;
      if ((d['likes'] ?? 0) > maxLike) {
        maxLike = d['likes'] ?? 0;
        bestChapter = d['title'] ?? '-';
      }
    }

    double likeRatio = totalReads > 0 ? (totalLikes / totalReads).clamp(0.0, 1.0) : 0.0;
    double commentRatio = totalReads > 0 ? (totalComments / totalReads).clamp(0.0, 1.0) : 0.0;
    double readFinishRatio = 0.0;
    if (chapters.length > 1) {
      final firstViews = ((chapters.first.data() as Map<String, dynamic>?)?['views'] as num?)?.toDouble() ?? 0.0;
      final lastViews = ((chapters.last.data() as Map<String, dynamic>?)?['views'] as num?)?.toDouble() ?? 0.0;
      if (firstViews > 0) {
        readFinishRatio = (lastViews / firstViews).clamp(0.0, 1.0);
      }
    } else if (totalReads > 0) {
      readFinishRatio = 1.0;
    }

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          // Circular Activity Rings Row
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withValues(alpha: 0.02) : Colors.black.withValues(alpha: 0.01),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.black.withValues(alpha: 0.02),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CircularActivityRing(
                  value: readFinishRatio,
                  label: isTurkish ? 'Okunma Oranı' : 'Read Ratio',
                  valText: _formatCount(totalReads),
                  color: Colors.blueAccent,
                  icon: Icons.remove_red_eye_rounded,
                  isDark: isDark,
                ),
                CircularActivityRing(
                  value: likeRatio,
                  label: isTurkish ? 'Beğeni Oranı' : 'Like Ratio',
                  valText: _formatCount(totalLikes),
                  color: Colors.pinkAccent,
                  icon: Icons.favorite_rounded,
                  isDark: isDark,
                ),
                CircularActivityRing(
                  value: commentRatio,
                  label: isTurkish ? 'Yorum Oranı' : 'Comment Ratio',
                  valText: _formatCount(totalComments),
                  color: Colors.tealAccent,
                  icon: Icons.chat_bubble_rounded,
                  isDark: isDark,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _buildHighlightRow(Icons.timer_outlined, l10n.avgReadingTime, readTimeStr, Colors.orange, isDark),
          const SizedBox(height: 8),
          _buildHighlightRow(Icons.star_outline_rounded, l10n.mostLikedChapter, bestChapter, Colors.purple, isDark),
        ],
      ),
    );
  }

  Widget _buildHighlightRow(IconData icon, String label, String value, Color color, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.03) : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.03)),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: 0.2),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.outfit(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════
  // ─── Tab 1: Flow & Drop-off Analysis ───────────
  // ═══════════════════════════════════════════════
  Widget _buildFlowAnalysisTab(List<DocumentSnapshot> chapters, Map<String, dynamic> stats, AppLocalizations l10n, bool isDark, bool isTurkish) {
      final l10n = AppLocalizations.of(context)!;
    if (chapters.isEmpty) {
      return _buildEmptyChartState(l10n.noData, l10n.notEnoughChaptersForAnalysis, Icons.analytics_outlined);
    }

    final views = (stats['views'] ?? 0) as int;
    final likes = (stats['likes'] ?? 0) as int;
    final comments = (stats['comments'] ?? 0) as int;

    double engagementScore = 0;
    if (views > 0) {
      engagementScore = ((likes * 2 + comments * 3) / (views + 1)) * 10;
    }

    List<FlSpot> dropOffSpots = [];
    int firstChapterViews = 0;

    for (int i = 0; i < chapters.length; i++) {
      final data = chapters[i].data() as Map<String, dynamic>;
      final chapterViews = (data['views'] ?? 0) as int;

      if (i == 0) firstChapterViews = chapterViews;

      double ratio = 100.0;
      if (firstChapterViews > 0) {
        ratio = (chapterViews / firstChapterViews) * 100;
      } else if (i > 0) {
        ratio = 0;
      }
      dropOffSpots.add(FlSpot(i.toDouble(), ratio.clamp(0, 100)));
    }

    final int completionRate = dropOffSpots.isNotEmpty ? dropOffSpots.last.y.toInt() : 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isTurkish ? 'Etkileşim Skoru' : l10n.engagementScore,
                  style: GoogleFonts.outfit(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.bold),
                ),
                Text(
                  engagementScore.toStringAsFixed(1),
                  style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.orangeAccent),
                ),
              ],
            ),
            _buildStatChip(
              isTurkish ? 'Bölüm Bitirme Oranı' : 'Book Completion Rate',
              "$completionRate%",
              Colors.greenAccent,
              isDark,
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          isTurkish ? 'Bölümler Arası Geçiş Oranı (%)' : l10n.chapterTransitionRate,
          style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey.shade500),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: LineChart(
            LineChartData(
              gridData: FlGridData(
                show: true,
                drawVerticalLine: false,
                horizontalInterval: 25,
                getDrawingHorizontalLine: (val) => FlLine(
                  color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.03),
                  strokeWidth: 1,
                ),
              ),
              titlesData: FlTitlesData(
                show: true,
                rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) {
                      int idx = value.toInt();
                      if (idx >= 0 && idx < chapters.length) {
                        return Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            "B${idx + 1}",
                            style: GoogleFonts.outfit(fontSize: 9, color: Colors.grey, fontWeight: FontWeight.bold),
                          ),
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 32,
                    getTitlesWidget: (value, meta) => Text(
                      "${value.toInt()}%",
                      style: GoogleFonts.outfit(fontSize: 9, color: Colors.grey, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
              borderData: FlBorderData(show: false),
              minY: 0,
              maxY: 100,
              lineBarsData: [
                LineChartBarData(
                  spots: dropOffSpots,
                  isCurved: true,
                  gradient: const LinearGradient(colors: [Colors.orangeAccent, Colors.redAccent]),
                  barWidth: 4,
                  dotData: const FlDotData(show: true),
                  belowBarData: BarAreaData(
                    show: true,
                    gradient: LinearGradient(
                      colors: [
                        Colors.orangeAccent.withValues(alpha: 0.15),
                        Colors.orangeAccent.withValues(alpha: 0.0),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.orangeAccent.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.orangeAccent.withValues(alpha: 0.15)),
          ),
          child: Row(
            children: [
              const Icon(Icons.lightbulb_outline_rounded, color: Colors.orangeAccent, size: 16),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  isTurkish
                      ? "Akış Önerisi: Okurların %$completionRate kadarı eseri sonuna kadar okudu. İlk bölümlerdeki cliffhanger (merak unsuru) oranlarını güçlendirebilirsiniz."
                      : "Flow Recommendation: Around $completionRate% of readers finished the book. Try adding stronger cliffhangers in early chapters to retain more audience.",
                  style: GoogleFonts.outfit(
                    fontSize: 10,
                    color: isDark ? Colors.white70 : Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ═══════════════════════════════════════════════
  // ─── Tab 2: Audience & Reader Profiles ─────────
  // ═══════════════════════════════════════════════
  Widget _buildAudienceTab(Map<String, dynamic> stats, AppLocalizations l10n, bool isDark, bool isTurkish) {
      final l10n = AppLocalizations.of(context)!;
    final demographics = stats['demographics'] as Map<String, dynamic>?;

    // Sum for Age counts to compute actual percentages (never synthesize fake metrics)
    final Map<String, dynamic> realAgeMap = demographics?['age'] as Map<String, dynamic>? ?? {};
    double totalAgeCount = realAgeMap.values.fold(0.0, (sum, val) => sum + ((val as num?)?.toDouble() ?? 0.0));

    final Map<String, double> ageMap = {};
    if (totalAgeCount > 0) {
      realAgeMap.forEach((key, value) {
        ageMap[key] = (((value as num?)?.toDouble() ?? 0.0) / totalAgeCount) * 100.0;
      });
    }

    // Sum for Gender counts to compute actual percentages
    final Map<String, dynamic> realGenderMap = demographics?['gender'] as Map<String, dynamic>? ?? {};
    double totalGenderCount = realGenderMap.values.fold(0.0, (sum, val) => sum + ((val as num?)?.toDouble() ?? 0.0));

    final Map<String, double> genderMap = {};
    if (totalGenderCount > 0) {
      realGenderMap.forEach((key, value) {
        genderMap[key] = (((value as num?)?.toDouble() ?? 0.0) / totalGenderCount) * 100.0;
      });
    }

    // Real recorded reader RPG level breakdown
    final Map<String, dynamic> realTiers = stats['readerTiers'] as Map<String, dynamic>? ?? {};
    final int novices = ((realTiers['novice'] ?? realTiers['novices'] ?? 0) as num).toInt();
    final int bookworms = ((realTiers['bookworm'] ?? realTiers['bookworms'] ?? 0) as num).toInt();
    final int scholars = ((realTiers['scholar'] ?? realTiers['scholars'] ?? 0) as num).toInt();
    final int sages = ((realTiers['sage'] ?? realTiers['sages'] ?? 0) as num).toInt();

    // Emotions breakdown from actual reaction events
    final Map<String, dynamic> realEmotions = stats['reactions'] as Map<String, dynamic>? ?? {};
    double totalEmotionsCount = realEmotions.values.fold(0.0, (sum, val) => sum + ((val as num?)?.toDouble() ?? 0.0));

    final Map<String, double> emotionsMap = {
      'excited': 0.0,
      'inLove': 0.0,
      'amazed': 0.0,
      'sad': 0.0,
      'neutral': 0.0,
    };
    if (totalEmotionsCount > 0) {
      realEmotions.forEach((key, value) {
        emotionsMap[key] = (((value as num?)?.toDouble() ?? 0.0) / totalEmotionsCount) * 100.0;
      });
    }

    // Reading Preferences breakdown
    final Map<String, dynamic> realPreferences = stats['preferences'] as Map<String, dynamic>? ?? {};
    double totalPrefCount = realPreferences.values.fold(0.0, (sum, val) => sum + ((val as num?)?.toDouble() ?? 0.0));

    double textPct = 0.0;
    double audioPct = 0.0;
    double scrollPct = 0.0;
    if (totalPrefCount > 0) {
      textPct = (((realPreferences['text'] as num?)?.toDouble() ?? 0.0) / totalPrefCount) * 100.0;
      audioPct = (((realPreferences['audio'] as num?)?.toDouble() ?? 0.0) / totalPrefCount) * 100.0;
      scrollPct = (((realPreferences['scroll'] as num?)?.toDouble() ?? 0.0) / totalPrefCount) * 100.0;
    }

    // Geography breakdown
    final Map<String, dynamic> realGeography = stats['geography'] as Map<String, dynamic>? ?? {};
    double totalGeoCount = realGeography.values.fold(0.0, (sum, val) => sum + ((val as num?)?.toDouble() ?? 0.0));

    final List<MapEntry<String, double>> geographyEntries = [];
    if (totalGeoCount > 0) {
      realGeography.forEach((key, value) {
        geographyEntries.add(MapEntry(key, (((value as num?)?.toDouble() ?? 0.0) / totalGeoCount) * 100.0));
      });
      geographyEntries.sort((a, b) => b.value.compareTo(a.value));
    }

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row 1: Age & Gender Kırılımı
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 6,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white.withValues(alpha: 0.02) : Colors.black.withValues(alpha: 0.01),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.black.withValues(alpha: 0.02),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isTurkish ? 'YAŞ GRUPLARI' : l10n.ageGroups.toUpperCase(),
                        style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.w800, color: Colors.grey),
                      ),
                      const SizedBox(height: 8),
                      if (ageMap.isEmpty)
                        Text(
                          isTurkish ? 'Henüz yaş verisi yok' : 'No age data yet',
                          style: GoogleFonts.outfit(fontSize: 11, color: Colors.grey),
                        )
                      else
                        ...ageMap.entries.map((e) {
                          return _buildLinearStatRow(e.key, e.value, Colors.deepPurpleAccent, isDark);
                        }),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 5,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white.withValues(alpha: 0.02) : Colors.black.withValues(alpha: 0.01),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.black.withValues(alpha: 0.02),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isTurkish ? 'CİNSİYET DAĞILIMI' : l10n.gender.toUpperCase(),
                        style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.w800, color: Colors.grey),
                      ),
                      const SizedBox(height: 8),
                      if (genderMap.isEmpty)
                        Text(
                          l10n.henuzCinsiyetVerisiBulunmuyor,
                          style: GoogleFonts.outfit(fontSize: 11, color: Colors.grey),
                        )
                      else
                        ...genderMap.entries.map((e) {
                          String label = e.key;
                          if (label == 'female') label = l10n.female;
                          else if (label == 'male') label = l10n.male;
                          else label = isTurkish ? 'Diğer' : 'Other';

                          final double val = e.value;
                          final Color col = e.key == 'female' ? Colors.pinkAccent : (e.key == 'male' ? Colors.blueAccent : Colors.tealAccent);
                          return _buildLinearStatRow(label, val, col, isDark);
                        }),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Yepyeni Bölüm 1: Duygusal Reaksiyon Dağılımı (Emotions)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withValues(alpha: 0.02) : Colors.black.withValues(alpha: 0.01),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.black.withValues(alpha: 0.02),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isTurkish ? 'OKUYUCU REAKSİYONLARI (DUYGU)' : 'READER EMOTIONAL REACTIONS',
                  style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.w800, color: Colors.grey),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildEmojiReaction('🥳', isTurkish ? 'Heyecanlı' : 'Excited', emotionsMap['excited']!, Colors.amber, isDark),
                    _buildEmojiReaction('😍', isTurkish ? 'Aşık' : 'In Love', emotionsMap['inLove']!, Colors.pinkAccent, isDark),
                    _buildEmojiReaction('😲', isTurkish ? 'Hayran' : 'Amazed', emotionsMap['amazed']!, Colors.cyanAccent, isDark),
                    _buildEmojiReaction('😢', isTurkish ? 'Hüzünlü' : 'Sad', emotionsMap['sad']!, Colors.indigoAccent, isDark),
                    _buildEmojiReaction('😐', isTurkish ? 'Düz' : 'Neutral', emotionsMap['neutral']!, Colors.grey, isDark),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Yepyeni Bölüm 2: Okuma Modu Tercihleri & Coğrafi Konum Dağılımı
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 6,
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white.withValues(alpha: 0.02) : Colors.black.withValues(alpha: 0.01),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.black.withValues(alpha: 0.02),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isTurkish ? 'OKUMA MODU TERCİHİ' : 'READING MODE PREFERENCES',
                        style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.w800, color: Colors.grey),
                      ),
                      const SizedBox(height: 12),
                      _buildPreferencesBar(textPct, audioPct, scrollPct, isDark, isTurkish),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 5,
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white.withValues(alpha: 0.02) : Colors.black.withValues(alpha: 0.01),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.black.withValues(alpha: 0.02),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isTurkish ? 'COĞRAFİ KONUM' : 'GEOGRAPHICAL DISTRIBUTION',
                        style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.w800, color: Colors.grey),
                      ),
                      const SizedBox(height: 8),
                      if (geographyEntries.isEmpty)
                        Text(
                          isTurkish ? 'Henüz konum verisi yok' : 'No location data yet',
                          style: GoogleFonts.outfit(fontSize: 11, color: Colors.grey),
                        )
                      else
                        ...geographyEntries.take(3).map((entry) {
                          return _buildGeographyTile('🌍', entry.key, entry.value, Colors.orangeAccent, isDark);
                        }),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // RPG Level Distribution
          Text(
            isTurkish ? 'OKUYUCU SEVİYE GRUPLARI (RPG)' : 'READER EXPERIENCE TIERS',
            style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.w800, color: Colors.grey),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildTierBadge(isTurkish ? 'Bilge' : 'Sage', "Lv 40+", sages, Colors.amber),
              _buildTierBadge(isTurkish ? 'Alim' : 'Scholar', "Lv 20-39", scholars, Colors.indigoAccent),
              _buildTierBadge(isTurkish ? 'Kitapkurdu' : 'Bookworm', "Lv 5-19", bookworms, Colors.teal),
              _buildTierBadge(isTurkish ? 'Çömez' : 'Novice', "Lv 1-4", novices, Colors.grey),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmojiReaction(String emoji, String label, double pct, Color color, bool isDark) {
    return Column(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 20)),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.outfit(fontSize: 9, color: Colors.grey, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 2),
        Text(
          "${pct.toInt()}%",
          style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.w900, color: color),
        ),
      ],
    );
  }

  Widget _buildPreferencesBar(double textPct, double audioPct, double scrollPct, bool isDark, bool isTurkish) {
    final int textFlex = textPct > 0 ? textPct.round().clamp(1, 100) : 0;
    final int audioFlex = audioPct > 0 ? audioPct.round().clamp(1, 100) : 0;
    final int scrollFlex = scrollPct > 0 ? scrollPct.round().clamp(1, 100) : 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: SizedBox(
            height: 10,
            child: Row(
              children: [
                if (textFlex > 0)
                  Expanded(
                    flex: textFlex,
                    child: Container(color: Colors.blueAccent),
                  ),
                if (audioFlex > 0)
                  Expanded(
                    flex: audioFlex,
                    child: Container(color: Colors.orangeAccent),
                  ),
                if (scrollFlex > 0)
                  Expanded(
                    flex: scrollFlex,
                    child: Container(color: Colors.tealAccent),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Column(
          children: [
            _buildLegendItem(isTurkish ? "Metin Okuma" : "Text Reading", "${textPct.toInt()}%", Colors.blueAccent),
            const SizedBox(height: 4),
            _buildLegendItem(isTurkish ? "Sesli Dinleme" : "Audio Narrator", "${audioPct.toInt()}%", Colors.orangeAccent),
            const SizedBox(height: 4),
            _buildLegendItem(isTurkish ? "İmmersif Kaydırma" : "Auto Scroll", "${scrollPct.toInt()}%", Colors.tealAccent),
          ],
        ),
      ],
    );
  }

  Widget _buildLegendItem(String label, String pct, Color color) {
    return Row(
      children: [
        Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          "$label ($pct)",
          style: GoogleFonts.outfit(fontSize: 9, color: Colors.grey, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildGeographyTile(String flag, String country, double pct, Color color, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      margin: const EdgeInsets.only(bottom: 6),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.02) : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.black.withValues(alpha: 0.02),
        ),
      ),
      child: Row(
        children: [
          Text(flag, style: const TextStyle(fontSize: 14)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              country,
              style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.bold),
            ),
          ),
          Text(
            "${pct.toInt()}%",
            style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.w900, color: color),
          ),
        ],
      ),
    );
  }

  Widget _buildLinearStatRow(String label, double pct, Color color, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.bold, color: isDark ? Colors.white70 : Colors.black87),
              ),
              Text(
                "${pct.toInt()}%",
                style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.w900, color: color),
              ),
            ],
          ),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: pct / 100.0,
              minHeight: 5,
              backgroundColor: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation(color),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTierBadge(String title, String level, int count, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withValues(alpha: 0.3)),
          ),
          child: Column(
            children: [
              Text(
                title,
                style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.w900, color: color),
              ),
              Text(
                level,
                style: GoogleFonts.outfit(fontSize: 8, color: Colors.grey, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          _formatCount(count),
          style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  // ═══════════════════════════════════════════════
  // ─── Tab 3: Daily Reads (Retention) ────────────
  // ═══════════════════════════════════════════════
  Widget _buildRetentionChart(AppLocalizations l10n, bool isDark, bool isTurkish) {
      final l10n = AppLocalizations.of(context)!;
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('daily_stats')
          .orderBy('date', descending: false)
          .limitToLast(14)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const SearchResultSkeleton(count: 2);
        }

        final docs = snapshot.data!.docs;
        if (docs.isEmpty) {
          return _buildEmptyChartState(l10n.noDailyData, l10n.dailyDataDesc, Icons.insights_rounded);
        }

        List<FlSpot> spots = [];
        List<String> dateLabels = [];
        double maxY = 0;

        for (int i = 0; i < docs.length; i++) {
          final data = docs[i].data() as Map<String, dynamic>;
          double val = (data['views'] ?? 0).toDouble();
          if (val > maxY) maxY = val;
          spots.add(FlSpot(i.toDouble(), val));

          String rawDate = docs[i].id;
          try {
            var parts = rawDate.split('-');
            dateLabels.add("${parts[2]}/${parts[1]}");
          } catch (e) {
            dateLabels.add(rawDate);
          }
        }

        if (maxY < 5) maxY = 5;

        // Aggregate real recorded hourly buckets if present on daily_stats docs
        int morningSum = 0;
        int afternoonSum = 0;
        int eveningSum = 0;
        int nightSum = 0;
        for (final doc in docs) {
          final data = doc.data() as Map<String, dynamic>;
          final hourly = data['hourly'] as Map<String, dynamic>?;
          if (hourly != null) {
            morningSum += (hourly['morning'] as num?)?.toInt() ?? 0;
            afternoonSum += (hourly['afternoon'] as num?)?.toInt() ?? 0;
            eveningSum += (hourly['evening'] as num?)?.toInt() ?? 0;
            nightSum += (hourly['night'] as num?)?.toInt() ?? 0;
          }
        }
        final int totalHourly = morningSum + afternoonSum + eveningSum + nightSum;
        final int morningPct = totalHourly > 0 ? ((morningSum / totalHourly) * 100).round() : 0;
        final int afternoonPct = totalHourly > 0 ? ((afternoonSum / totalHourly) * 100).round() : 0;
        final int eveningPct = totalHourly > 0 ? ((eveningSum / totalHourly) * 100).round() : 0;
        final int nightPct = totalHourly > 0 ? (100 - morningPct - afternoonPct - eveningPct).clamp(0, 100) : 0;

        String? peakLabel;
        if (totalHourly > 0) {
          final buckets = <String, int>{
            if (isTurkish) 'Sabah': morningSum else 'Morning': morningSum,
            if (isTurkish) 'Öğle': afternoonSum else 'Afternoon': afternoonSum,
            if (isTurkish) 'Akşam': eveningSum else 'Evening': eveningSum,
            if (isTurkish) 'Gece': nightSum else 'Night': nightSum,
          };
          peakLabel = buckets.entries.reduce((a, b) => a.value >= b.value ? a : b).key;
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  isTurkish ? '14 Günlük Okuma Grafiği' : l10n.dailyReadsTitle,
                  style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 13),
                ),
                if (peakLabel != null)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.amber.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.wb_twilight_rounded, size: 10, color: Colors.amber),
                        const SizedBox(width: 4),
                        Text(
                          isTurkish ? 'En Aktif: $peakLabel' : 'Peak: $peakLabel',
                          style: GoogleFonts.outfit(fontSize: 9, fontWeight: FontWeight.w900, color: Colors.amber),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),

            // Line Chart upgraded with glowing gradient Bezier curve
            Expanded(
              flex: 7,
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(show: false),
                  titlesData: FlTitlesData(
                    show: true,
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          int index = value.toInt();
                          if (index >= 0 && index < dateLabels.length && index % 2 == 0) {
                            return Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Text(
                                dateLabels[index],
                                style: GoogleFonts.outfit(fontSize: 9, color: Colors.grey, fontWeight: FontWeight.bold),
                              ),
                            );
                          }
                          return const SizedBox.shrink();
                        },
                        interval: 1,
                        reservedSize: 26,
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  lineTouchData: LineTouchData(
                    touchTooltipData: LineTouchTooltipData(
                      getTooltipColor: (_) => Colors.black87,
                      getTooltipItems: (spots) => spots
                          .map((spot) => LineTooltipItem(
                                "${spot.y.toInt()}",
                                GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.bold),
                              ))
                          .toList(),
                    ),
                  ),
                  minX: 0,
                  maxX: (docs.length - 1).toDouble(),
                  minY: 0,
                  maxY: maxY * 1.2,
                  lineBarsData: [
                    LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      gradient: const LinearGradient(colors: [Colors.cyanAccent, Colors.purpleAccent]),
                      barWidth: 4,
                      isStrokeCapRound: true,
                      dotData: const FlDotData(show: false),
                      belowBarData: BarAreaData(
                        show: true,
                        gradient: LinearGradient(
                          colors: [Colors.cyanAccent.withValues(alpha: 0.18), Colors.purpleAccent.withValues(alpha: 0.0)],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 8),
            Text(
              isTurkish ? 'GÜNÜN AKTİF OKUMA SAATLERİ' : 'READING TIME HEATMAP (24H)',
              style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.w800, color: Colors.grey),
            ),
            const SizedBox(height: 6),
            if (totalHourly == 0)
              Text(
                isTurkish ? 'Saatlik dağılım henüz kaydedilmedi' : 'No hourly breakdown recorded yet',
                style: GoogleFonts.outfit(fontSize: 11, color: Colors.grey),
              )
            else
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildHeatmapChip(isTurkish ? 'Sabah' : 'Morning', "06-12", "$morningPct%", Colors.yellow.shade700, isDark),
                  _buildHeatmapChip(isTurkish ? 'Öğle' : 'Afternoon', "12-18", "$afternoonPct%", Colors.orange, isDark),
                  _buildHeatmapChip(isTurkish ? 'Akşam' : 'Evening', "18-00", "$eveningPct%", Colors.amber, isDark),
                  _buildHeatmapChip(isTurkish ? 'Gece' : 'Night', "00-06", "$nightPct%", Colors.indigoAccent, isDark),
                ],
              ),
          ],
        );
      },
    );
  }

  Widget _buildHeatmapChip(String timeStr, String hours, String percent, Color col, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.03) : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.03)),
      ),
      child: Column(
        children: [
          Text(
            timeStr,
            style: GoogleFonts.outfit(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.grey),
          ),
          Text(
            percent,
            style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.w900, color: col),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════
  // ─── Tab 4: Coins & Sales Income ───────────────
  // ═══════════════════════════════════════════════
  Widget _buildCoinSalesTab(Map<String, dynamic> stats, List<DocumentSnapshot> chapters, AppLocalizations l10n, bool isDark, bool isTurkish) {
    final int chapterPrice = ((stats['customChapterPrice'] ?? 0) as num).toInt();
    final bool isPaidStory = (stats['isPaid'] == true) ||
        (stats['isOriginal'] == true) ||
        chapterPrice > 0;

    if (!isPaidStory) {
      return _buildEmptyChartState(
        isTurkish ? 'Ücretsiz Eser' : 'Free Story',
        isTurkish
            ? 'Bu eser ücretsizdir. Gelir istatistiklerini görebilmek için ayarlar panelinden eseri premium / ücretli yapmalısınız.'
            : 'This story is free. Change pricing options in settings to start earning coins.',
        Icons.monetization_on_outlined,
      );
    }

    final int effectivePrice = chapterPrice > 0 ? chapterPrice : 5;
    final int freeChapters = ((stats['freeChapters'] ?? 3) as num).toInt();
    final int totalChapters = chapters.length;
    final int premiumChaptersCount = (totalChapters - freeChapters).clamp(0, 9999);

    final int recordedUnlocks = ((stats['unlockedCount'] ?? 0) as num).toInt();
    final int rawCoinsEarned = stats['coinsEarned'] != null
        ? ((stats['coinsEarned'] as num).toInt())
        : (recordedUnlocks * effectivePrice);
    final int platformFee = (rawCoinsEarned * 0.30).round();
    final int netEarned = rawCoinsEarned - platformFee;

    double conversionRate = 0.0;
    if (premiumChaptersCount > 0 && chapters.isNotEmpty) {
      final firstChapterViews = ((chapters.first.data() as Map<String, dynamic>?)?['views'] as num?)?.toInt() ?? 0;
      int premiumTotalViews = 0;
      for (int i = freeChapters; i < chapters.length; i++) {
        final d = chapters[i].data() as Map<String, dynamic>?;
        premiumTotalViews += ((d?['views'] ?? 0) as num).toInt();
      }
      final double avgPremiumViews = premiumTotalViews / premiumChaptersCount;
      if (firstChapterViews > 0) {
        conversionRate = (avgPremiumViews / firstChapterViews) * 100.0;
      }
    }

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: _buildFinancialStatTile(
                  isTurkish ? 'Net Kazanç' : 'Net Income',
                  "$netEarned Coins",
                  Colors.amber,
                  isDark,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildFinancialStatTile(
                  isTurkish ? 'Dönüşüm Oranı' : 'Conversion Rate',
                  "${conversionRate.toStringAsFixed(1)}%",
                  Colors.teal,
                  isDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Financial Funnel Breakdown Pipeline
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withValues(alpha: 0.02) : Colors.black.withValues(alpha: 0.01),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.04)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isTurkish ? 'FİNANSAL GELİR PIPELINE' : 'FINANCIAL REVENUE PIPELINE',
                  style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.w800, color: Colors.grey),
                ),
                const SizedBox(height: 12),
                _buildRowItem(isTurkish ? 'Brüt Kazanç' : 'Gross Coins', "$rawCoinsEarned Coins", Colors.grey),
                const SizedBox(height: 8),
                _buildRowItem(isTurkish ? 'Platform Payı (%30)' : 'Platform Fee (30%)', "-$platformFee Coins", Colors.redAccent),
                const Divider(height: 20, color: Colors.grey),
                _buildRowItem(
                  isTurkish ? 'Net Gelir (Yazara Kalan)' : 'Net Creator Income',
                  "$netEarned Coins",
                  Colors.amber,
                  isHeader: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Earnings Optimization Card
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.amber.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.amber.withValues(alpha: 0.15)),
            ),
            child: Row(
              children: [
                const Icon(Icons.tips_and_updates_rounded, color: Colors.amber, size: 18),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    isTurkish
                        ? (rawCoinsEarned == 0
                            ? "Henüz kaydedilmiş bölüm kilidi açma geliri yok. Okuyucular ücretli bölümleri açtıkça gerçek kazancınız burada görünecektir."
                            : "Dönüşüm oranınız %${conversionRate.toStringAsFixed(1)} seviyesinde. Bölüm başı ücretlendirme (${effectivePrice} Coin) performansınızı buradan takip edebilirsiniz.")
                        : (rawCoinsEarned == 0
                            ? "No chapter unlock revenue recorded yet. Real earnings will appear here as readers unlock paid chapters."
                            : "Your conversion rate is ${conversionRate.toStringAsFixed(1)}%. Track your chapter pricing ($effectivePrice Coins) performance here."),
                    style: GoogleFonts.outfit(
                      fontSize: 10,
                      color: isDark ? Colors.white70 : Colors.black87,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFinancialStatTile(String label, String value, Color col, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: col.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: col.withValues(alpha: 0.18)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w900, color: col),
          ),
        ],
      ),
    );
  }

  Widget _buildRowItem(String label, String value, Color valColor, {bool isHeader = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.outfit(
            fontSize: isHeader ? 13 : 12,
            fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.outfit(
            fontSize: isHeader ? 14 : 12,
            fontWeight: FontWeight.bold,
            color: valColor,
          ),
        ),
      ],
    );
  }

  Widget _buildStatChip(String label, String value, Color color, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            "$label: $value",
            style: GoogleFonts.outfit(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white70 : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════
  // ─── Shared UI Components ──────────────────────
  // ═══════════════════════════════════════════════
  Widget _buildEmptyChartState(String title, String subtitle, IconData icon) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 48, color: Colors.grey.withValues(alpha: 0.2)),
          const SizedBox(height: 12),
          Text(
            title,
            style: GoogleFonts.outfit(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: GoogleFonts.outfit(fontSize: 11, color: Colors.grey[400]),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  String _formatCount(int count) {
    if (count <= 0) return "0";
    if (count >= 1000000) {
      return "${(count / 1000000).toStringAsFixed(1)}M";
    } else if (count >= 1000) return "${(count / 1000).toStringAsFixed(1)}K";
    return "$count";
  }
}

// ═══════════════════════════════════════════════
// ─── Custom Circular Activity Ring Painter ─────
// ═══════════════════════════════════════════════
class CircularActivityRing extends StatelessWidget {
  final double value;
  final String label;
  final String valText;
  final Color color;
  final IconData icon;
  final bool isDark;

  const CircularActivityRing({
    super.key,
    required this.value,
    required this.label,
    required this.valText,
    required this.color,
    required this.icon,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 58,
              height: 58,
              child: CircularProgressIndicator(
                value: value,
                strokeWidth: 5,
                backgroundColor: color.withValues(alpha: 0.12),
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.05),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 18),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          valText,
          style: GoogleFonts.outfit(
            fontSize: 14,
            fontWeight: FontWeight.w900,
            color: isDark ? Colors.white : Colors.black87,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.outfit(
            fontSize: 9,
            color: Colors.grey.shade500,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

