import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WebCollectionsBanner extends StatelessWidget {
  final void Function(int index, {String? category, String? query})? onNavigateTab;

  const WebCollectionsBanner({super.key, this.onNavigateTab});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final headerColor = isDark ? Colors.white : Colors.black87;

    final collections = [
      {
        'title': l10n.collectionNightReadsTitle,
        'subtitle': l10n.collectionNightReadsSubtitle,
        'category': 'Gizem',
        'icon': Icons.nights_stay_rounded,
        'colors': [const Color(0xFF2C1654), const Color(0xFF140D26)],
        'accent': const Color(0xFF9D4EDD),
      },
      {
        'title': l10n.collectionEpicWorldsTitle,
        'subtitle': l10n.collectionEpicWorldsSubtitle,
        'category': 'Fantastik',
        'icon': Icons.auto_awesome,
        'colors': [const Color(0xFF0D3B37), const Color(0xFF071F1D)],
        'accent': const Color(0xFF00B4D8),
      },
      {
        'title': l10n.collectionHeartbeatTitle,
        'subtitle': l10n.collectionHeartbeatSubtitle,
        'category': 'Romantik',
        'icon': Icons.favorite_rounded,
        'colors': [const Color(0xFF4A1525), const Color(0xFF240A12)],
        'accent': const Color(0xFFFF4D6D),
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Colors.orangeAccent, Colors.orange]),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.collections_bookmark_rounded, color: Colors.white, size: 16),
              ),
              const SizedBox(width: 10),
              Text(l10n.ozelKoleksiyonlar, style: GoogleFonts.outfit(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: headerColor,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 750;

              if (!isWide) {
                return Column(
                  children: collections.map((col) => _buildCollectionCard(context, col)).toList(),
                );
              }

              return Row(
                children: collections.map((col) {
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: _buildCollectionCard(context, col),
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildCollectionCard(BuildContext context, Map<String, dynamic> col) {
    final l10n = AppLocalizations.of(context)!;
    return _CollectionHoverCard(
      title: col['title'] as String,
      subtitle: col['subtitle'] as String,
      category: col['category'] as String,
      icon: col['icon'] as IconData,
      colors: col['colors'] as List<Color>,
      accent: col['accent'] as Color,
      onTap: () {
        if (onNavigateTab != null) {
          onNavigateTab!(1, category: col['category'] as String);
        }
      },
    );
  }
}

class _CollectionHoverCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final String category;
  final IconData icon;
  final List<Color> colors;
  final Color accent;
  final VoidCallback onTap;

  const _CollectionHoverCard({
    required this.title,
    required this.subtitle,
    required this.category,
    required this.icon,
    required this.colors,
    required this.accent,
    required this.onTap,
  });

  @override
  State<_CollectionHoverCard> createState() => _CollectionHoverCardState();
}

class _CollectionHoverCardState extends State<_CollectionHoverCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          height: 155,
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: widget.colors,
            ),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: _isHovered ? widget.accent.withValues(alpha: 0.6) : widget.accent.withValues(alpha: 0.2),
              width: _isHovered ? 1.5 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: widget.accent.withValues(alpha: 0.18),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Stack(
            children: [
              // Large faint background icon
              Positioned(
                right: -10,
                bottom: -10,
                child: Icon(
                  widget.icon,
                  size: 90,
                  color: Colors.white.withValues(alpha: 0.07),
                ),
              ),

              // Content
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: widget.accent.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(widget.icon, color: widget.accent, size: 18),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: _isHovered ? widget.accent : Colors.white.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(l10n.tagGlobal, style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 12),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.subtitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.outfit(
                          color: Colors.white.withValues(alpha: 0.75),
                          fontSize: 12,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
