import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../data/global_data.dart';
import '../../utils/category_helper.dart';

/// Horizontal glassmorphic genre & mood chips bar for quick home feed filtering
class HomeGenreChipsBar extends StatefulWidget {
  final String selectedCategory;
  final ValueChanged<String> onCategorySelected;

  const HomeGenreChipsBar({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  @override
  State<HomeGenreChipsBar> createState() => _HomeGenreChipsBarState();
}

class _HomeGenreChipsBarState extends State<HomeGenreChipsBar> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Featured quick filter list: "All", "Trending", plus top popular genres
    final List<Map<String, dynamic>> items = [
      {'id': 'all', 'label': l10n.all, 'icon': Icons.auto_awesome_rounded},
      {'id': 'trending', 'label': l10n.popularTrend, 'icon': Icons.local_fire_department_rounded},
      for (final cat in allAppCategories.take(8))
        {
          'id': cat,
          'label': CategoryHelper.getTranslatedCategory(context, cat),
          'icon': _getCategoryIcon(cat),
        },
    ];

    return SizedBox(
      height: 42,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final item = items[index];
          final String id = item['id'];
          final String label = item['label'];
          final IconData icon = item['icon'];
          final bool isSelected = widget.selectedCategory == id;

          return GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              widget.onCategorySelected(id);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 240),
              curve: Curves.easeOutCubic,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: isSelected
                    ? const LinearGradient(
                        colors: [Color(0xFFFF9800), Color(0xFFFF5722)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : LinearGradient(
                        colors: isDark
                            ? [
                                Colors.white.withValues(alpha: 0.08),
                                Colors.white.withValues(alpha: 0.03),
                              ]
                            : [
                                Colors.black.withValues(alpha: 0.05),
                                Colors.black.withValues(alpha: 0.02),
                              ],
                      ),
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFFFF9800).withValues(alpha: 0.8)
                      : (isDark
                          ? Colors.white.withValues(alpha: 0.1)
                          : Colors.black.withValues(alpha: 0.08)),
                  width: isSelected ? 1.4 : 1.0,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: const Color(0xFFFF9800).withValues(alpha: 0.38),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ]
                    : null,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    icon,
                    size: 15,
                    color: isSelected
                        ? Colors.white
                        : (isDark ? Colors.white70 : Colors.black87),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    label,
                    style: GoogleFonts.outfit(
                      fontSize: 12.5,
                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                      color: isSelected
                          ? Colors.white
                          : (isDark ? Colors.white.withValues(alpha: 0.85) : Colors.black87),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'romance':
      case 'romantik':
        return Icons.favorite_rounded;
      case 'fantasy':
      case 'fantastik':
        return Icons.auto_stories_rounded;
      case 'sci-fi':
      case 'bilim kurgu':
        return Icons.rocket_launch_rounded;
      case 'mystery':
      case 'gizem':
        return Icons.search_rounded;
      case 'horror':
      case 'korku':
        return Icons.psychology_rounded;
      case 'poetry':
      case 'şiir':
        return Icons.draw_rounded;
      case 'adventure':
      case 'macera':
        return Icons.explore_rounded;
      case 'thriller':
      case 'gerilim':
        return Icons.flash_on_rounded;
      default:
        return Icons.book_rounded;
    }
  }
}
