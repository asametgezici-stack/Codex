import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../screens/search_screen.dart';

/// Bento-style spotlight showcasing Interactive (Branching) and Duet (Collaborative) stories
class InteractiveDuetSpotlight extends StatelessWidget {
  const InteractiveDuetSpotlight({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 3,
                height: 18,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2),
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFF9800), Color(0xFFFF5722)],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                l10n.differentExperiences,
                style: GoogleFonts.outfit(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              // 1. Interactive Stories Bento Card
              Expanded(
                child: _buildBentoCard(
                  context: context,
                  isDark: isDark,
                  title: l10n.interactiveStoriesTitle,
                  subtitle: l10n.interactiveStoriesSubtitle,
                  badgeText: l10n.interactiveStoriesBadge,
                  icon: Icons.alt_route_rounded,
                  accentColor: const Color(0xFFFF9800),
                  gradientColors: isDark
                      ? [
                          const Color(0xFF2A1C0E),
                          const Color(0xFF19121E),
                        ]
                      : [
                          const Color(0xFFFFF3E0),
                          const Color(0xFFFBE9E7),
                        ],
                  onTap: () {
                    HapticFeedback.mediumImpact();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (c) => SearchScreen(
                          initialQuery: "interaktif",
                          initialFilterTitle: l10n.interactiveStoriesTitle,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 12),

              // 2. Duet Collaborative Stories Bento Card
              Expanded(
                child: _buildBentoCard(
                  context: context,
                  isDark: isDark,
                  title: l10n.duetStoriesTitle,
                  subtitle: l10n.duetStoriesSubtitle,
                  badgeText: l10n.duetStoriesBadge,
                  icon: Icons.groups_rounded,
                  accentColor: const Color(0xFF00B0FF),
                  gradientColors: isDark
                      ? [
                          const Color(0xFF0F1E2E),
                          const Color(0xFF141926),
                        ]
                      : [
                          const Color(0xFFE1F5FE),
                          const Color(0xFFE8EAF6),
                        ],
                  onTap: () {
                    HapticFeedback.mediumImpact();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (c) => SearchScreen(
                          initialQuery: "düet",
                          initialFilterTitle: l10n.duetStoriesTitle,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBentoCard({
    required BuildContext context,
    required bool isDark,
    required String title,
    required String subtitle,
    required String badgeText,
    required IconData icon,
    required Color accentColor,
    required List<Color> gradientColors,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 155,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: gradientColors,
          ),
          border: Border.all(
            color: accentColor.withValues(alpha: isDark ? 0.3 : 0.4),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: accentColor.withValues(alpha: isDark ? 0.12 : 0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            children: [
              // Background Watermark Icon
              Positioned(
                right: -12,
                bottom: -12,
                child: Icon(
                  icon,
                  size: 90,
                  color: accentColor.withValues(alpha: isDark ? 0.08 : 0.06),
                ),
              ),

              // Card Content
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Top Badge & Icon
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: accentColor.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: accentColor.withValues(alpha: 0.3),
                            ),
                          ),
                          child: Text(
                            badgeText.toUpperCase(),
                            style: GoogleFonts.outfit(
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              color: accentColor,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                        Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: accentColor.withValues(alpha: 0.15),
                          ),
                          child: Icon(icon, color: accentColor, size: 16),
                        ),
                      ],
                    ),

                    // Title & Subtitle
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: GoogleFonts.outfit(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: isDark ? Colors.white : Colors.black87,
                            height: 1.15,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          subtitle,
                          style: GoogleFonts.outfit(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: isDark ? Colors.white60 : Colors.black54,
                            height: 1.2,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
