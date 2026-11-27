import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:codex_app/gen_l10n/app_localizations.dart';

class FeaturedCollectionsSlider extends StatefulWidget {
  final Function(String query, String title) onCollectionSelected;

  const FeaturedCollectionsSlider(
      {super.key, required this.onCollectionSelected});

  @override
  State<FeaturedCollectionsSlider> createState() =>
      _FeaturedCollectionsSliderState();
}

class _FeaturedCollectionsSliderState extends State<FeaturedCollectionsSlider> {
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.88);
    _startAutoScroll();
  }

  void _startAutoScroll() {
    Future.delayed(const Duration(seconds: 4), () {
      if (!mounted) return;
      final next = (_currentPage + 1) % 4; // 4 collections
      _pageController.animateToPage(
        next,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
      _startAutoScroll();
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final List<Map<String, dynamic>> collections = [
      {
        "title": l10n.bestOfWeek,
        "subtitle": l10n.bestOfWeekDesc,
        "query": "collection:weekly_best",
        "colors": [const Color(0xFF6C5CE7), const Color(0xFFA29BFE)],
        "icon": Icons.trending_up_rounded,
      },
      {
        "title": l10n.editorsChoice,
        "subtitle": l10n.editorsChoiceDesc,
        "query": "collection:editors_choice",
        "colors": [const Color(0xFFE17055), const Color(0xFFFAB1A0)],
        "icon": Icons.verified_rounded,
      },
      {
        "title": l10n.hiddenGems,
        "subtitle": l10n.hiddenGemsDesc,
        "query": "collection:hidden_gems",
        "colors": [const Color(0xFF00B894), const Color(0xFF55EFC4)],
        "icon": Icons.diamond_rounded,
      },
      {
        "title": l10n.shortAndSweet,
        "subtitle": l10n.shortAndSweetDesc,
        "query": "collection:short_stories",
        "colors": [const Color(0xFF0984E3), const Color(0xFF74B9FF)],
        "icon": Icons.timelapse_rounded,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF6C5CE7).withValues(alpha: 0.22),
                      const Color(0xFFA29BFE).withValues(alpha: 0.1),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: const Color(0xFF6C5CE7).withValues(alpha: 0.25),
                  ),
                ),
                child: const Icon(Icons.collections_bookmark_rounded,
                    color: Color(0xFFA29BFE), size: 16),
              ),
              const SizedBox(width: 9),
              Text(
                l10n.featuredCollections,
                style: GoogleFonts.outfit(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.08)
                      : Colors.black.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  l10n.curatedBadge,
                  style: GoogleFonts.outfit(
                    color: isDark ? Colors.white60 : Colors.black54,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Glassmorphic PageView
        SizedBox(
          height: 160,
          child: PageView.builder(
            controller: _pageController,
            physics: const BouncingScrollPhysics(),
            itemCount: collections.length,
            onPageChanged: (i) => setState(() => _currentPage = i),
            itemBuilder: (context, index) {
              final item = collections[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: _GlassCollectionCard(
                  title: item['title'],
                  subtitle: item['subtitle'],
                  colors: item['colors'],
                  icon: item['icon'],
                  isDark: isDark,
                  onTap: () => widget.onCollectionSelected(
                      item['query'], item['title']),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 10),

        // Dot Indicators
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            collections.length,
            (i) {
              final isCurrent = i == _currentPage;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: isCurrent ? 20 : 6,
                height: 4,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: isCurrent
                      ? (collections[i]['colors'] as List<Color>).first
                      : (isDark
                          ? Colors.white.withValues(alpha: 0.2)
                          : Colors.black12),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _GlassCollectionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<Color> colors;
  final IconData icon;
  final bool isDark;
  final VoidCallback onTap;

  const _GlassCollectionCard({
    required this.title,
    required this.subtitle,
    required this.colors,
    required this.icon,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: colors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: colors.first.withValues(alpha: 0.35),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Stack(
            children: [
              // Large background icon
              Positioned(
                right: -25,
                bottom: -25,
                child: Icon(
                  icon,
                  size: 150,
                  color: Colors.white.withValues(alpha: 0.1),
                ),
              ),

              // Glass panel overlay
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 0.5, sigmaY: 0.5),
                    child: Container(
                      color: Colors.white.withValues(alpha: 0.05),
                    ),
                  ),
                ),
              ),

              // Content
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Icon badge
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: Colors.white.withValues(alpha: 0.2)),
                      ),
                      child: Icon(icon, color: Colors.white, size: 22),
                    ),
                    const SizedBox(height: 14),

                    // Title
                    Text(
                      title,
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),

                    // Subtitle
                    Text(
                      subtitle,
                      style: GoogleFonts.outfit(
                        color: Colors.white.withValues(alpha: 0.85),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              // Explore arrow
              Positioned(
                right: 16,
                bottom: 16,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.arrow_forward_rounded,
                      color: Colors.white, size: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
