import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../theme/mobile_folio_theme.dart';
import '../../utils/category_helper.dart';

/// Stateless horizontal Neo-Swiss command filter strip powered by [FolioTokens].
class HomeGenreChipsBar extends StatelessWidget {
  final String selectedCategory;
  final ValueChanged<String> onCategorySelected;

  const HomeGenreChipsBar({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final isTr = l10n.localeName == 'tr';

    final List<Map<String, dynamic>> items = [
      {'id': 'all', 'label': l10n.all, 'icon': Icons.grid_view_rounded},
      {
        'id': 'format:text',
        'label': isTr ? 'Roman' : 'Fiction',
        'icon': Icons.menu_book_rounded,
      },
      {
        'id': 'format:audio',
        'label': l10n.audioStory,
        'icon': Icons.headphones_rounded,
      },
      {
        'id': 'format:interactive',
        'label': l10n.formatInteractive,
        'icon': Icons.alt_route_rounded,
      },
      {
        'id': 'Fantastik',
        'label': CategoryHelper.getTranslatedCategory(context, 'Fantastik'),
        'icon': Icons.auto_stories_rounded,
      },
      {
        'id': 'Gizem & Polisiye',
        'label':
            CategoryHelper.getTranslatedCategory(context, 'Gizem & Polisiye'),
        'icon': Icons.search_rounded,
      },
      {
        'id': 'Romantik',
        'label': CategoryHelper.getTranslatedCategory(context, 'Romantik'),
        'icon': Icons.favorite_outline_rounded,
      },
      {
        'id': 'trending',
        'label': l10n.popularTrend,
        'icon': Icons.local_fire_department_rounded,
      },
    ];

    return SizedBox(
      height: 38,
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
          final bool isSelected = selectedCategory == id;

          return GestureDetector(
            onTap: () {
              HapticFeedback.selectionClick();
              onCategorySelected(id);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutCubic,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(FolioMetrics.innerRadius + 2),
                color: isSelected ? t.contrastBlock : t.surfaceCard,
                border: Border.all(
                  color: isSelected ? t.signalCoral : t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (isSelected) ...[
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: t.signalCoral,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 6),
                  ] else ...[
                    Icon(icon, size: 13.5, color: t.inkSecondary),
                    const SizedBox(width: 6),
                  ],
                  Text(
                    label,
                    style: FolioTypography.display(
                      color: isSelected ? t.contrastInk : t.inkPrimary,
                      fontSize: 12.5,
                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                      letterSpacing: -0.2,
                      height: 1.0,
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
}
