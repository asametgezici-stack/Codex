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

/// Distinct Home row design #1: wide panoramic editorial dossier cards
/// featuring a book-spine color rib, framed jacket cover, 2-line story
/// synopsis excerpt, chapter metadata, and author signature.
class EditorialSynopsisShelf extends StatelessWidget {
  final String title;
  final Future<List<Map<String, dynamic>>> future;
  final Function(BuildContext, String, Map<String, dynamic>)? onLongPress;
  final VoidCallback? onSeeAll;
  final Color? accentColor;

  const EditorialSynopsisShelf({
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
                accentColor: accentColor ?? t.petrolTeal,
              ),
              const SizedBox(height: 12),
              _buildShimmer(t),
            ],
          );
        }

        final docs = _filterNonAdult(snapshot.data ?? const []);
        if (docs.isEmpty) return const SizedBox.shrink();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FolioSectionHeader(
              title: title,
              accentColor: accentColor ?? t.petrolTeal,
              actionLabel: onSeeAll != null ? l10n.seeAll : null,
              onActionTap: onSeeAll,
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 168,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: docs.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(
                      right: index == docs.length - 1 ? 0 : 12,
                    ),
                    child: _SynopsisDossierCard(
                      data: docs[index],
                      index: index,
                      onLongPress: onLongPress,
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
      height: 168,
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
            child: Container(
              width: 296,
              height: 164,
              decoration: BoxDecoration(
                color: t.surfaceCard,
                borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SynopsisDossierCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final int index;
  final Function(BuildContext, String, Map<String, dynamic>)? onLongPress;

  const _SynopsisDossierCard({
    required this.data,
    required this.index,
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
    final summary =
        (data['description'] ?? data['summary'] ?? '').toString().trim();
    final stats = data['stats'] as Map<String, dynamic>? ?? const {};
    final chapters =
        ((data['chapterCount'] ?? data['totalChapters'] ?? stats['chapters'] ?? 1)
                as num)
            .toInt();
    final views = (stats['views'] as num?)?.toInt() ?? 0;

    final rawCategories = (data['categories'] as List?) ?? const [];
    final rawCat = rawCategories.isNotEmpty ? rawCategories.first.toString() : '';
    final translatedCat = rawCat.isNotEmpty
        ? CategoryHelper.getTranslatedCategory(context, rawCat)
        : '';

    final spinePalette = [t.signalCoral, t.petrolTeal, t.inkPrimary];
    final spineColor = spinePalette[index % spinePalette.length];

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
      onLongPress: onLongPress != null ? () => onLongPress!(context, docId, data) : null,
      child: Container(
        width: 298,
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          border: Border.all(
            color: t.borderSubtle,
            width: FolioMetrics.hairline,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Row(
          children: [
            // Archival left book-spine accent strip
            Container(
              width: 5,
              height: double.infinity,
              color: spineColor,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 14, 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Book jacket with subtle page-edge offset shadow card
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned(
                          right: -3,
                          top: 4,
                          bottom: 4,
                          width: 82,
                          child: Container(
                            decoration: BoxDecoration(
                              color: t.surfaceElevated,
                              borderRadius:
                                  BorderRadius.circular(FolioMetrics.innerRadius),
                              border: Border.all(
                                color: t.borderSubtle,
                                width: FolioMetrics.hairline,
                              ),
                            ),
                          ),
                        ),
                        ClipRRect(
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.innerRadius + 1),
                          child: CachedNetworkImage(
                            imageUrl: coverUrl,
                            width: 86,
                            height: double.infinity,
                            fit: BoxFit.cover,
                            memCacheHeight: 280,
                            errorWidget: (c, u, e) => Container(
                              width: 86,
                              color: t.surfaceElevated,
                              child: Icon(
                                Icons.menu_book_rounded,
                                color: t.inkMuted,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 14),
                    // Editorial synopsis and metadata column
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              if (translatedCat.isNotEmpty)
                                Flexible(
                                  child: FolioMonoBadge(
                                    label: folioUpper(context, translatedCat),
                                    backgroundColor:
                                        spineColor.withValues(alpha: 0.12),
                                    textColor: spineColor,
                                    borderColor: Colors.transparent,
                                    fontSize: 8.5,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 2,
                                    ),
                                  ),
                                ),
                              if (translatedCat.isNotEmpty)
                                const SizedBox(width: 6),
                              Text(
                                '$chapters ${l10n.localeName == 'tr' ? 'Bölüm' : 'Ch'}',
                                style: FolioTypography.mono(
                                  color: t.inkMuted,
                                  fontSize: 9.5,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            storyTitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: FolioTypography.display(
                              color: t.inkPrimary,
                              fontSize: 15.5,
                              letterSpacing: -0.35,
                              height: 1.15,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Expanded(
                            child: Text(
                              summary.isNotEmpty
                                  ? summary
                                  : l10n.editorsChoiceDesc,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: FolioTypography.body(
                                color: t.inkSecondary,
                                fontSize: 11.8,
                                height: 1.35,
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Icon(
                                Icons.edit_rounded,
                                size: 11,
                                color: spineColor,
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  author,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: FolioTypography.mono(
                                    color: t.inkSecondary,
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Icon(
                                Icons.visibility_rounded,
                                size: 11,
                                color: t.inkMuted,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                _formatCompact(views),
                                style: FolioTypography.mono(
                                  color: t.inkMuted,
                                  fontSize: 10,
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
            ),
          ],
        ),
      ),
    );
  }

  String _formatCompact(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return '$count';
  }
}
