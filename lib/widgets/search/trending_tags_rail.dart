import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../theme/mobile_folio_theme.dart';

class TrendingTagItem {
  final String slug;
  final String label;
  final int count;

  const TrendingTagItem({
    required this.slug,
    required this.label,
    required this.count,
  });
}

/// Wattpad-style clickable Trending Tags & Tropes rail for Explore.
class TrendingTagsRail extends StatelessWidget {
  final List<TrendingTagItem> tags;
  final String? selectedTagSlug;
  final void Function(String tagQuery, String displayTitle) onTagSelected;

  const TrendingTagsRail({
    super.key,
    required this.tags,
    this.selectedTagSlug,
    required this.onTagSelected,
  });

  @override
  Widget build(BuildContext context) {
    if (tags.isEmpty) return const SizedBox.shrink();
    final t = context.folio;

    // Split into 2 compact horizontal rows for rich tag density like Wattpad
    final topRow = <TrendingTagItem>[];
    final bottomRow = <TrendingTagItem>[];
    for (int i = 0; i < tags.length; i++) {
      if (i.isEven) {
        topRow.add(tags[i]);
      } else {
        bottomRow.add(tags[i]);
      }
    }

    Widget buildChip(TrendingTagItem item, bool isHot) {
      final isSelected = selectedTagSlug == item.slug;
      return GestureDetector(
        onTap: () {
          HapticFeedback.selectionClick();
          onTagSelected('tag:${item.slug}', '#${item.label}');
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          margin: const EdgeInsets.only(right: 8),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: isSelected
                ? t.signalCoral
                : isHot
                    ? t.signalCoral.withValues(alpha: 0.08)
                    : t.surfaceCard,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected
                  ? t.signalCoral
                  : isHot
                      ? t.signalCoral.withValues(alpha: 0.35)
                      : t.borderSubtle,
              width: FolioMetrics.hairline,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isHot && !isSelected) ...[
                Icon(
                  Icons.local_fire_department_rounded,
                  size: 13,
                  color: t.signalCoral,
                ),
                const SizedBox(width: 4),
              ],
              Text(
                '#${item.label}',
                style: FolioTypography.body(
                  color: isSelected ? Colors.white : t.inkPrimary,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (item.count > 0) ...[
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 5.5, vertical: 1.5),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? Colors.white.withValues(alpha: 0.22)
                        : t.surfaceElevated,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '${item.count}',
                    style: FolioTypography.mono(
                      color: isSelected ? Colors.white : t.inkMuted,
                      fontSize: 9.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              for (int i = 0; i < topRow.length; i++) buildChip(topRow[i], i < 2),
            ],
          ),
          if (bottomRow.isNotEmpty) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                for (int i = 0; i < bottomRow.length; i++)
                  buildChip(bottomRow[i], i == 0),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
