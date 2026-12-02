import 'package:codex_app/utils/category_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../theme/mobile_folio_theme.dart';

class SearchCategoryList extends StatelessWidget {
  final List<String> allCategories;
  final String? selectedCategory;
  final Function(String) onCategorySelected;

  const SearchCategoryList({
    super.key,
    required this.allCategories,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.folio;

    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        itemCount: allCategories.length,
        itemBuilder: (context, index) {
          final category = allCategories[index];
          final translated =
              CategoryHelper.getTranslatedCategory(context, category);
          final isSelected = selectedCategory == category;

          return GestureDetector(
            onTap: () {
              HapticFeedback.selectionClick();
              onCategorySelected(category);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutCubic,
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: isSelected ? t.contrastBlock : t.surfaceCard,
                borderRadius:
                    BorderRadius.circular(FolioMetrics.innerRadius + 2),
                border: Border.all(
                  color: isSelected ? t.signalCoral : t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
              alignment: Alignment.center,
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
                  ],
                  Text(
                    translated,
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
