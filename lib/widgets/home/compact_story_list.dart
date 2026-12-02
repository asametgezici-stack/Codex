import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../screens/story_detail_screen.dart';
import '../../theme/mobile_folio_theme.dart';
import '../../utils/firestore_constants.dart';
import '../mobile/folio_bento.dart';
import '../skeleton/skeleton_loaders.dart';

/// Compact 3-track Neo-Swiss index container inside a single `22dp` Bento card.
class CompactStoryList extends StatelessWidget {
  final String title;
  final IconData titleIcon;
  final Color titleIconColor;
  final Future<List<Map<String, dynamic>>> future;
  final Color headerColor;

  const CompactStoryList({
    super.key,
    required this.title,
    this.titleIcon = Icons.library_books_rounded,
    this.titleIconColor = Colors.orange,
    required this.future,
    required this.headerColor,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.folio;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FolioSectionHeader(
          title: title,
          accentColor: t.signalCoral,
        ),
        const SizedBox(height: 12),
        FutureBuilder<List<Map<String, dynamic>>>(
          future: future,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting &&
                !snapshot.hasData) {
              return _buildShimmer();
            }
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const SizedBox.shrink();
            }

            final stories = snapshot.data!.where((data) {
              final categories = (data['categories'] as List?)
                      ?.map((e) => e.toString())
                      .toList() ??
                  [];
              return !categories.contains('Yetişkin');
            }).take(3).toList();

            if (stories.isEmpty) return const SizedBox.shrink();

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: FolioBentoCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: List.generate(stories.length, (index) {
                    return Column(
                      children: [
                        _CompactStoryTile(data: stories[index], index: index),
                        if (index < stories.length - 1)
                          Divider(
                            height: 1,
                            indent: 14,
                            endIndent: 14,
                            color: t.borderSubtle,
                          ),
                      ],
                    );
                  }),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildShimmer() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: SkeletonShim(
        child: Column(
          children: List.generate(
            3,
            (i) => Container(
              height: 74,
              margin: const EdgeInsets.only(bottom: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CompactStoryTile extends StatelessWidget {
  final Map<String, dynamic> data;
  final int index;

  const _CompactStoryTile({
    required this.data,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final docId = data['_id'] as String? ?? '';
    final title = (data['title'] ?? '').toString();
    final author = (data['realAuthorName'] ?? data['authorName'] ?? '').toString();
    final coverUrl = data['coverUrl'] ?? FirestoreConstants.placeholderImage;
    final stats = data['stats'] as Map<String, dynamic>? ?? {};

    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (c) => StoryDetailScreen(
              storyTitle: title,
              imageUrl: coverUrl,
              storyId: docId,
            ),
          ),
        );
      },
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        child: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: t.surfaceElevated,
                borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
                border: Border.all(
                  color: t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
              child: Text(
                (index + 1).toString().padLeft(2, '0'),
                style: FolioTypography.mono(
                  color: index == 0 ? t.signalCoral : t.inkPrimary,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(FolioMetrics.innerRadius + 2),
              child: CachedNetworkImage(
                imageUrl: coverUrl,
                width: 48,
                height: 64,
                fit: BoxFit.cover,
                memCacheHeight: 200,
                errorWidget: (c, u, e) => Container(
                  width: 48,
                  height: 64,
                  color: t.surfaceElevated,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: FolioTypography.display(
                      color: t.inkPrimary,
                      fontSize: 14.5,
                      letterSpacing: -0.25,
                      height: 1.18,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    author,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: FolioTypography.body(
                      color: t.inkSecondary,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Icon(Icons.visibility_rounded, size: 11, color: t.inkMuted),
                      const SizedBox(width: 3),
                      Text(
                        _formatNumber(stats['views'] ?? 0),
                        style: FolioTypography.mono(
                          color: t.inkMuted,
                          fontSize: 10,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Icon(
                        Icons.star_rounded,
                        size: 11,
                        color: t.signalCoral,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        _formatNumber(stats['likes'] ?? 0),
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
            Icon(
              Icons.arrow_forward_rounded,
              size: 16,
              color: t.inkMuted,
            ),
          ],
        ),
      ),
    );
  }

  String _formatNumber(dynamic number) {
    final n = (number is num) ? number.toInt() : 0;
    if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return n.toString();
  }
}
