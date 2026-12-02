import 'package:cached_network_image/cached_network_image.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shimmer/shimmer.dart';

import '../../screens/story_detail_screen.dart';
import '../../theme/mobile_folio_theme.dart';
import '../../utils/category_helper.dart';
import '../../utils/firestore_constants.dart';
import '../mobile/folio_bento.dart';

/// Distinct Home row design #2: dual-deck horizontal magazine grid pairing two
/// stacked horizontal bookplates per column with alternating dark/paper tones.
class FolioDispatchGrid extends StatelessWidget {
  final String title;
  final Future<List<Map<String, dynamic>>> future;
  final Function(BuildContext, String, Map<String, dynamic>)? onLongPress;
  final VoidCallback? onSeeAll;
  final Color? accentColor;

  const FolioDispatchGrid({
    super.key,
    required this.title,
    required this.future,
    this.onLongPress,
    this.onSeeAll,
    this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return FutureBuilder<List<Map<String, dynamic>>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting &&
            !snapshot.hasData) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FolioSectionHeader(
                title: title,
                accentColor: accentColor ?? t.statusSuccess,
              ),
              const SizedBox(height: 12),
              _buildShimmer(t),
            ],
          );
        }

        final docs = _filterNonAdult(snapshot.data ?? const []);
        if (docs.length < 2) return const SizedBox.shrink();

        final int pairCount = (docs.length / 2).ceil();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FolioSectionHeader(
              title: title,
              accentColor: accentColor ?? t.statusSuccess,
              actionLabel: onSeeAll != null ? l10n.seeAll : null,
              onActionTap: onSeeAll,
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 222,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: pairCount,
                itemBuilder: (context, colIndex) {
                  final topStory = docs[colIndex * 2];
                  final hasBottom = (colIndex * 2 + 1) < docs.length;
                  final bottomStory =
                      hasBottom ? docs[colIndex * 2 + 1] : null;
                  final bool flipContrast = colIndex.isOdd;

                  return Padding(
                    padding: EdgeInsets.only(
                      right: colIndex == pairCount - 1 ? 0 : 12,
                    ),
                    child: SizedBox(
                      width: 274,
                      child: Column(
                        children: [
                          Expanded(
                            child: _CheckerboardBookplate(
                              data: topStory,
                              isDarkPlate: !flipContrast,
                              isPetrolTint: false,
                              onLongPress: onLongPress,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Expanded(
                            child: bottomStory != null
                                ? _CheckerboardBookplate(
                                    data: bottomStory,
                                    isDarkPlate: false,
                                    isPetrolTint: flipContrast,
                                    onLongPress: onLongPress,
                                  )
                                : const SizedBox.shrink(),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  List<Map<String, dynamic>> _filterNonAdult(List<Map<String, dynamic>> list) {
    return list.where((data) {
      final cats =
          (data['categories'] as List?)?.map((e) => e.toString()).toList() ??
              const [];
      return !cats.contains('Yetişkin');
    }).toList();
  }

  Widget _buildShimmer(FolioTokens t) {
    return SizedBox(
      height: 222,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 3,
        itemBuilder: (context, index) => Padding(
          padding: const EdgeInsets.only(right: 12),
          child: Shimmer.fromColors(
            baseColor: t.surfaceElevated,
            highlightColor: t.surfaceCard,
            child: Column(
              children: [
                Container(
                  width: 274,
                  height: 104,
                  decoration: BoxDecoration(
                    color: t.surfaceCard,
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.midRadius),
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  width: 274,
                  height: 104,
                  decoration: BoxDecoration(
                    color: t.surfaceCard,
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.midRadius),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CheckerboardBookplate extends StatelessWidget {
  final Map<String, dynamic> data;
  final bool isDarkPlate;
  final bool isPetrolTint;
  final Function(BuildContext, String, Map<String, dynamic>)? onLongPress;

  const _CheckerboardBookplate({
    required this.data,
    required this.isDarkPlate,
    required this.isPetrolTint,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;
    final docId = (data['_id'] ?? data['id'] ?? '').toString();
    final storyTitle = (data['title'] ?? '').toString();
    final author =
        (data['realAuthorName'] ?? data['authorName'] ?? '').toString();
    final coverUrl =
        (data['coverUrl'] ?? FirestoreConstants.placeholderImage).toString();
    final bool isCompleted = data['isCompleted'] == true;
    final rawCategories = (data['categories'] as List?) ?? const [];
    final rawCat = rawCategories.isNotEmpty ? rawCategories.first.toString() : '';
    final translatedCat = rawCat.isNotEmpty
        ? CategoryHelper.getTranslatedCategory(context, rawCat)
        : (isCompleted ? l10n.completed : l10n.stories);

    final Color bgColor;
    final Color borderColor;
    final Color primaryText;
    final Color secondaryText;
    final Color pillBg;
    final Color pillFg;

    if (isDarkPlate) {
      bgColor = t.contrastBlock;
      borderColor = t.contrastBlock;
      primaryText = t.contrastInk;
      secondaryText = t.contrastInk.withValues(alpha: 0.72);
      pillBg = t.signalCoral.withValues(alpha: 0.22);
      pillFg = t.signalCoral;
    } else if (isPetrolTint) {
      bgColor = t.petrolTeal.withValues(alpha: 0.09);
      borderColor = t.petrolTeal.withValues(alpha: 0.30);
      primaryText = t.inkPrimary;
      secondaryText = t.inkSecondary;
      pillBg = t.petrolTeal.withValues(alpha: 0.16);
      pillFg = t.petrolTeal;
    } else {
      bgColor = t.surfaceCard;
      borderColor = t.borderSubtle;
      primaryText = t.inkPrimary;
      secondaryText = t.inkSecondary;
      pillBg = t.statusSuccess.withValues(alpha: 0.14);
      pillFg = t.statusSuccess;
    }

    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (c) => StoryDetailScreen(
              storyId: docId,
              storyTitle: storyTitle,
              imageUrl: coverUrl,
            ),
          ),
        );
      },
      onLongPress:
          onLongPress != null ? () => onLongPress!(context, docId, data) : null,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          border: Border.all(color: borderColor, width: FolioMetrics.hairline),
        ),
        child: Row(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius:
                      BorderRadius.circular(FolioMetrics.innerRadius + 1),
                  child: CachedNetworkImage(
                    imageUrl: coverUrl,
                    width: 60,
                    height: 82,
                    fit: BoxFit.cover,
                    memCacheHeight: 220,
                    errorWidget: (c, u, e) => Container(
                      width: 60,
                      height: 82,
                      color: t.surfaceElevated,
                      child: Icon(Icons.auto_stories_rounded,
                          color: t.inkMuted, size: 22),
                    ),
                  ),
                ),
                if (isCompleted)
                  Positioned(
                    bottom: 4,
                    right: 4,
                    child: Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        color: t.statusSuccess,
                        shape: BoxShape.circle,
                        border: Border.all(color: bgColor, width: 1.5),
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        size: 11,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: pillBg,
                            borderRadius:
                                BorderRadius.circular(FolioMetrics.innerRadius),
                          ),
                          child: Text(
                            folioUpper(context, translatedCat),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: FolioTypography.mono(
                              color: pillFg,
                              fontSize: 8.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    storyTitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: FolioTypography.display(
                      color: primaryText,
                      fontSize: 13.8,
                      letterSpacing: -0.3,
                      height: 1.18,
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          author,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: FolioTypography.body(
                            color: secondaryText,
                            fontSize: 11,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: isDarkPlate
                              ? t.contrastInk.withValues(alpha: 0.12)
                              : t.surfaceElevated,
                          borderRadius: BorderRadius.circular(7),
                        ),
                        child: Icon(
                          Icons.arrow_forward_rounded,
                          size: 13,
                          color: isDarkPlate ? t.contrastInk : t.inkPrimary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
