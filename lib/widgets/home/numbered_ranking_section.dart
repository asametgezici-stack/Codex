import 'package:cached_network_image/cached_network_image.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../screens/story_detail_screen.dart';
import '../../theme/mobile_folio_theme.dart';
import '../../utils/firestore_constants.dart';
import '../skeleton/skeleton_loaders.dart';

/// Dark Cinematic Top 10 ranked story stage matching Web's dark obsidian contrast band.
class NumberedRankingSection extends StatelessWidget {
  final String title;
  final Future<List<Map<String, dynamic>>> future;
  final Color headerColor;
  final Function(BuildContext, String, Map<String, dynamic>)? onLongPress;

  const NumberedRankingSection({
    super.key,
    required this.title,
    required this.future,
    required this.headerColor,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0E1015),
              Color(0xFF151923),
              Color(0xFF101218),
            ],
          ),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.11),
            width: 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.24),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 5,
                        height: 20,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF623D),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: FolioTypography.display(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Padding(
                    padding: const EdgeInsets.only(left: 15),
                    child: Text(
                      l10n.homeTopTenStageSub,
                      style: FolioTypography.body(
                        color: Colors.white.withValues(alpha: 0.65),
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 214,
              child: FutureBuilder<List<Map<String, dynamic>>>(
                future: future,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting &&
                      !snapshot.hasData) {
                    return _buildShimmer();
                  }
                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const SizedBox.shrink();
                  }

                  final stories = snapshot.data!.take(10).toList();
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.only(left: 14, right: 10),
                    physics: const BouncingScrollPhysics(),
                    itemCount: stories.length,
                    itemBuilder: (context, index) {
                      return _RankingCard(
                        data: stories[index],
                        rank: index + 1,
                        onLongPress: onLongPress,
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmer() {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.only(left: 16),
      itemCount: 4,
      itemBuilder: (context, index) {
        return SkeletonShim(
          child: Container(
            width: 158,
            margin: const EdgeInsets.only(right: 12),
            child: Row(
              children: [
                const SizedBox(width: 30),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _RankingCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final int rank;
  final Function(BuildContext, String, Map<String, dynamic>)? onLongPress;

  const _RankingCard({
    required this.data,
    required this.rank,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final docId = data['_id'] as String? ?? '';
    final title = (data['title'] ?? '').toString();
    final author = (data['realAuthorName'] ?? data['authorName'] ?? '').toString();
    final coverUrl = data['coverUrl'] ?? FirestoreConstants.placeholderImage;
    final stats = data['stats'] as Map<String, dynamic>? ?? {};

    final Color rankColor = switch (rank) {
      1 => const Color(0xFFFF623D),
      2 => const Color(0xFFFF8E6E),
      3 => const Color(0xFF3FA7B8),
      _ => Colors.white.withValues(alpha: 0.78),
    };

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
      onLongPress: () => onLongPress?.call(context, docId, data),
      child: Container(
        width: 160,
        margin: const EdgeInsets.only(right: 10),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 28,
              top: 0,
              bottom: 0,
              right: 0,
              child: Container(
                decoration: BoxDecoration(
                  color: t.surfaceCard,
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  border: Border.all(
                    color: rank == 1 ? t.signalCoral : t.borderSubtle,
                    width: rank == 1 ? 1.4 : FolioMetrics.hairline,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      CachedNetworkImage(
                        imageUrl: coverUrl,
                        fit: BoxFit.cover,
                        memCacheHeight: 480,
                        errorWidget: (c, u, e) => Container(
                          color: t.surfaceElevated,
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withValues(alpha: 0.88),
                            ],
                            stops: const [0.42, 1.0],
                          ),
                        ),
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2.5,
                          ),
                          decoration: BoxDecoration(
                            color: rank <= 3 ? rankColor : t.contrastBlock,
                            borderRadius: BorderRadius.circular(
                              FolioMetrics.innerRadius,
                            ),
                          ),
                          child: Text(
                            '#${rank.toString().padLeft(2, '0')}',
                            style: FolioTypography.mono(
                              color: Colors.white,
                              fontSize: 9.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 10,
                        left: 10,
                        right: 10,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: FolioTypography.display(
                                color: Colors.white,
                                fontSize: 13.5,
                                letterSpacing: -0.25,
                                height: 1.15,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              author,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: FolioTypography.body(
                                color: Colors.white70,
                                fontSize: 10.5,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                const Icon(
                                  Icons.visibility_rounded,
                                  color: Colors.white60,
                                  size: 10,
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  _formatNumber(stats['views'] ?? 0),
                                  style: FolioTypography.mono(
                                    color: Colors.white70,
                                    fontSize: 9.5,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Icon(
                                  Icons.star_rounded,
                                  color: t.signalCoral,
                                  size: 11,
                                ),
                                const SizedBox(width: 2),
                                Text(
                                  _formatNumber(stats['likes'] ?? 0),
                                  style: FolioTypography.mono(
                                    color: Colors.white70,
                                    fontSize: 9.5,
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
            ),

            // Large Swiss numeral anchor on left gutter
            Positioned(
              left: 0,
              bottom: 8,
              child: Text(
                '$rank',
                style: FolioTypography.display(
                  color: rankColor,
                  fontSize: 64,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -3,
                  height: 0.85,
                ),
              ),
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
