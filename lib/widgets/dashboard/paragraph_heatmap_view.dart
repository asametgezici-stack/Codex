import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../services/reader_analytics_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';

/// Interactive visual heatmap component for authors to inspect reader attention and drop-offs
class ParagraphHeatmapView extends StatefulWidget {
  final String storyId;
  final List<DocumentSnapshot> chapters;

  const ParagraphHeatmapView({
    super.key,
    required this.storyId,
    required this.chapters,
  });

  @override
  State<ParagraphHeatmapView> createState() => _ParagraphHeatmapViewState();
}

class _ParagraphHeatmapViewState extends State<ParagraphHeatmapView> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  String? _selectedChapterId;

  @override
  void initState() {
    super.initState();
    if (widget.chapters.isNotEmpty) {
      _selectedChapterId = widget.chapters.first.id;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bool isTr = l10n.localeName == 'tr';

    if (widget.chapters.isEmpty) {
      if (!kIsWeb) {
        final t = context.folio;
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: FolioBentoCard(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.auto_graph_rounded, size: 46, color: t.inkMuted),
                  const SizedBox(height: 12),
                  Text(
                    l10n.isiHaritasiIcinHenuz,
                    textAlign: TextAlign.center,
                    style: FolioTypography.body(color: t.inkMuted, fontSize: 13.5),
                  ),
                ],
              ),
            ),
          ),
        );
      }
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.auto_graph_rounded, size: 54, color: Colors.grey.withValues(alpha: 0.4)),
              const SizedBox(height: 16),
              Text(l10n.isiHaritasiIcinHenuz, textAlign: TextAlign.center,
                style: GoogleFonts.outfit(color: Colors.grey, fontSize: 14),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Chapter selector dropdown pill
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            decoration: !kIsWeb
                ? BoxDecoration(
                    color: context.folio.surfaceCard,
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    border: Border.all(
                      color: context.folio.borderSubtle,
                      width: FolioMetrics.hairline,
                    ),
                  )
                : BoxDecoration(
                    color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isDark ? Colors.white.withValues(alpha: 0.1) : Colors.black.withValues(alpha: 0.05),
                    ),
                  ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: widget.chapters.any((c) => c.id == _selectedChapterId)
                    ? _selectedChapterId
                    : (widget.chapters.isNotEmpty ? widget.chapters.first.id : null),
                isExpanded: true,
                dropdownColor: !kIsWeb
                    ? context.folio.surfaceCard
                    : (isDark ? const Color(0xFF1E1E2E) : Colors.white),
                icon: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: !kIsWeb ? context.folio.signalCoral : Colors.orange,
                ),
                items: widget.chapters.map((doc) {
                  final data = doc.data() as Map<String, dynamic>?;
                  final title = data?['title'] ?? "Bölüm ${doc.id}";
                  return DropdownMenuItem<String>(
                    value: doc.id,
                    child: Text(
                      title,
                      style: !kIsWeb
                          ? FolioTypography.body(
                              fontWeight: FontWeight.w600,
                              color: context.folio.inkPrimary,
                            )
                          : GoogleFonts.outfit(
                              fontWeight: FontWeight.w600,
                              color: isDark ? Colors.white : Colors.black87,
                            ),
                    ),
                  );
                }).toList(),
                onChanged: (newId) {
                  if (newId != null) {
                    setState(() {
                      _selectedChapterId = newId;
                    });
                  }
                },
              ),
            ),
          ),
        ),

        // Legend bar
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildLegendPill("✨ Climax / Zirve", const Color(0xFFFFD700), isDark),
                const SizedBox(width: 8),
                _buildLegendPill("🔴 Terk Noktası", const Color(0xFFFF4D4D), isDark),
                const SizedBox(width: 8),
                _buildLegendPill("⚡ Hızlı Atlanan", const Color(0xFFFFA500), isDark),
                const SizedBox(width: 8),
                _buildLegendPill("🟢 Dengeli Akış", const Color(0xFF4CAF50), isDark),
              ],
            ),
          ),
        ),

        const SizedBox(height: 8),

        // Heatmap stream list
        if (_selectedChapterId != null)
          StreamBuilder<Map<int, ParagraphHeatmapData>>(
            stream: ReaderAnalyticsService.instance
                .streamChapterHeatmap(widget.storyId, _selectedChapterId!),
            builder: (context, snapshot) {
              final heatmapData = snapshot.data ?? {};
              if (heatmapData.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.analytics_outlined,
                          size: 36,
                          color: isDark ? Colors.white30 : Colors.black26,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          isTr
                              ? 'Bu bölüm için henüz paragraf okuma verisi yok'
                              : 'No paragraph reading analytics recorded for this chapter yet',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.outfit(
                            fontSize: 13,
                            color: isDark ? Colors.white54 : Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              final sortedKeys = heatmapData.keys.toList()..sort();

              return ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: sortedKeys.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final pIdx = sortedKeys[index];
                  final metric = heatmapData[pIdx]!;

                  return _buildHeatmapParagraphCard(metric, pIdx, isDark);
                },
              );
            },
          ),
      ],
    );
  }

  Widget _buildLegendPill(String title, Color color, bool isDark) {
    if (!kIsWeb) {
      return FolioMonoBadge(
        label: title,
        backgroundColor: color.withValues(alpha: 0.12),
        textColor: color,
        borderColor: color.withValues(alpha: 0.3),
        fontSize: 10.5,
      );
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        title,
        style: GoogleFonts.outfit(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }

  Widget _buildHeatmapParagraphCard(
      ParagraphHeatmapData metric, int index, bool isDark) {
    Color accentColor;
    String badgeText;
    IconData badgeIcon;

    switch (metric.category) {
      case HeatmapCategory.climax:
        accentColor = const Color(0xFFFFD700);
        badgeText = "ZİRVE ODAK (CLIMAX)";
        badgeIcon = Icons.auto_awesome;
        break;
      case HeatmapCategory.dropOff:
        accentColor = const Color(0xFFFF4D4D);
        badgeText = "RİSKLİ TERK NOKTASI";
        badgeIcon = Icons.warning_amber_rounded;
        break;
      case HeatmapCategory.fastSkimmed:
        accentColor = const Color(0xFFFFA500);
        badgeText = "HIZLI GEÇİLDİ";
        badgeIcon = Icons.speed_rounded;
        break;
      case HeatmapCategory.normal:
        accentColor = const Color(0xFF4CAF50);
        badgeText = "DENGELİ OKUMA";
        badgeIcon = Icons.check_circle_outline;
        break;
    }

    if (!kIsWeb) {
      final t = context.folio;
      return FolioBentoCard(
        padding: const EdgeInsets.all(14),
        borderRadius: FolioMetrics.midRadius,
        borderColor: accentColor.withValues(alpha: 0.45),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                FolioMonoBadge(
                  icon: badgeIcon,
                  label: badgeText,
                  backgroundColor: accentColor.withValues(alpha: 0.14),
                  textColor: accentColor,
                  borderColor: accentColor.withValues(alpha: 0.35),
                  fontSize: 9.5,
                ),
                const Spacer(),
                Text(
                  l10n.paragrafIndex1(index + 1),
                  style: FolioTypography.mono(fontSize: 11, color: t.inkMuted),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStatMini("Görüntülenme", "${metric.viewCount}", isDark),
                _buildStatMini("Ort. Süre",
                    "${metric.averageDwellSeconds.toStringAsFixed(1)}s", isDark),
                _buildStatMini("Terk", "${metric.dropOffCount}", isDark),
                _buildStatMini("Alıntı", "${metric.highlightCount}", isDark),
              ],
            ),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E2E).withValues(alpha: 0.6) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: accentColor.withValues(alpha: 0.4), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: accentColor.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(badgeIcon, size: 13, color: accentColor),
                    const SizedBox(width: 4),
                    Text(
                      badgeText,
                      style: GoogleFonts.outfit(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: accentColor,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Text(l10n.paragrafIndex1(index + 1), style: GoogleFonts.outfit(
                  fontSize: 12,
                  color: isDark ? Colors.white60 : Colors.black45,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStatMini("Görüntülenme", "${metric.viewCount}", isDark),
              _buildStatMini("Ort. Kalma Süresi", "${metric.averageDwellSeconds.toStringAsFixed(1)}s", isDark),
              _buildStatMini("Terk Sayısı", "${metric.dropOffCount}", isDark),
              _buildStatMini("Alıntı / Beğeni", "${metric.highlightCount}", isDark),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatMini(String title, String value, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.outfit(
            fontSize: 10,
            color: isDark ? Colors.white54 : Colors.black45,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: GoogleFonts.outfit(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.black87,
          ),
        ),
      ],
    );
  }
}
