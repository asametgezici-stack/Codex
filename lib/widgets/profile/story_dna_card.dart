import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/utils/category_helper.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../story_world/radar_chart_widget.dart';

/// "Story DNA" card — personalised genre radar chart on user profiles.
/// Uses the existing genre_affinity map from Firestore user stats.
class StoryDnaCard extends StatelessWidget {
  /// Map of genre name → read count (from `stats.genre_affinity`)
  final Map<String, dynamic> genreAffinity;

  const StoryDnaCard({
    super.key,
    required this.genreAffinity,
  });

  @override
  Widget build(BuildContext context) {
    if (genreAffinity.isEmpty) return const SizedBox.shrink();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final loc = AppLocalizations.of(context)!;

    // Sort by value descending, take top 6 for radar visibility
    final sorted = genreAffinity.entries.toList()
      ..sort((a, b) => ((b.value as num).toDouble()).compareTo((a.value as num).toDouble()));
    final top = sorted.take(6).toList();
    if (top.isEmpty) return const SizedBox.shrink();

    // Normalise to 1-10 scale for the RadarChartWidget
    final maxVal = (top.first.value as num).toDouble();
    final traits = <String, double>{};
    final percentages = <String, double>{};
    final total = sorted.fold<double>(0, (sum, e) => sum + (e.value as num).toDouble());

    for (final entry in top) {
      final val = (entry.value as num).toDouble();
      final translatedKey = CategoryHelper.getTranslatedCategory(context, entry.key);
      traits[translatedKey] = maxVal > 0 ? (val / maxVal * 10).clamp(1, 10) : 1;
      percentages[translatedKey] = total > 0 ? (val / total * 100) : 0;
    }

    if (!kIsWeb) {
      final t = context.folio;
      return FolioBentoCard(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: t.petrolTeal.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Icon(Icons.fingerprint_rounded, color: t.petrolTeal, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        loc.storyDnaTitle,
                        style: FolioTypography.display(color: t.inkPrimary, fontSize: 17),
                      ),
                      Text(
                        loc.storyDnaSubtitle,
                        style: FolioTypography.body(color: t.inkSecondary, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Center(
              child: RadarChartWidget(
                traits: traits,
                size: 180,
                color: t.petrolTeal,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: percentages.entries.map((e) {
                return FolioMonoBadge(
                  label: '${e.key} %${e.value.toStringAsFixed(0)}',
                  backgroundColor: t.surfaceElevated,
                  textColor: t.inkPrimary,
                  borderColor: t.borderSubtle,
                );
              }).toList(),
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
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [const Color(0xFF1E1E36), const Color(0xFF252546)]
              : [const Color(0xFFF5F0FF), const Color(0xFFEDE7F6)],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.deepPurple.withValues(alpha: 0.1),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.deepPurple.withValues(alpha: isDark ? 0.15 : 0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.deepPurple.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.fingerprint, color: Colors.deepPurple, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      loc.storyDnaTitle,
                      style: GoogleFonts.outfit(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    Text(
                      loc.storyDnaSubtitle,
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        color: isDark ? Colors.white54 : Colors.black45,
                      ),
                    ),
                  ],
                ),
              ),
              // DNA icon animated glow
              Icon(Icons.bubble_chart_rounded,
                  color: Colors.deepPurple.withValues(alpha: 0.3), size: 28),
            ],
          ),
          const SizedBox(height: 16),

          // Radar chart
          Center(
            child: RadarChartWidget(
              traits: traits,
              size: 180,
              color: Colors.deepPurple,
            ),
          ),
          const SizedBox(height: 16),

          // Genre percentage chips
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: percentages.entries.map((e) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.06)
                      : Colors.deepPurple.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isDark
                        ? Colors.white12
                        : Colors.deepPurple.withValues(alpha: 0.15),
                  ),
                ),
                child: Text(
                  '${e.key} %${e.value.toStringAsFixed(0)}',
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white70 : Colors.deepPurple,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
