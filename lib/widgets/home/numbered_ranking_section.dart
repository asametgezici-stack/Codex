import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../screens/story_detail_screen.dart';
import '../../utils/firestore_constants.dart';
import '../skeleton/skeleton_loaders.dart';

/// Netflix/Spotify Top 10 tarzı sıralama bölümü.
/// Her kart, soldan taşan büyük bir sıra numarası ile gösterilir.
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header with crown icon
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.amber.withOpacity(0.2),
                      Colors.orange.withOpacity(0.15),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.emoji_events_rounded,
                    size: 18, color: Colors.amber),
              ),
              const SizedBox(width: 10),
              Text(
                title,
                style: GoogleFonts.outfit(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                  color: headerColor,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),

        // Ranking cards
        SizedBox(
          height: 200,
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
                padding: const EdgeInsets.only(left: 16),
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
            width: 155,
            margin: const EdgeInsets.only(right: 12),
            child: Row(
              children: [
                Container(width: 35, color: Colors.transparent),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final docId = data['_id'] as String? ?? '';
    final title = data['title'] ?? '';
    final author = data['realAuthorName'] ?? data['authorName'] ?? '';
    final coverUrl = data['coverUrl'] ?? FirestoreConstants.placeholderImage;
    final stats = data['stats'] as Map<String, dynamic>? ?? {};

    // Rank-based accent colors
    final Color rankColor;
    switch (rank) {
      case 1:
        rankColor = const Color(0xFFFFD700); // Gold
        break;
      case 2:
        rankColor = const Color(0xFFC0C0C0); // Silver
        break;
      case 3:
        rankColor = const Color(0xFFCD7F32); // Bronze
        break;
      default:
        rankColor = isDark ? Colors.white24 : Colors.black26;
    }

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (c) => StoryDetailScreen(
            storyTitle: title,
            imageUrl: coverUrl,
            storyId: docId,
          ),
        ),
      ),
      onLongPress: () => onLongPress?.call(context, docId, data),
      child: Container(
        width: 155,
        margin: const EdgeInsets.only(right: 8),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Cover card (offset right to make room for number)
            Positioned(
              left: 30,
              top: 0,
              bottom: 0,
              right: 0,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: rank <= 3
                          ? rankColor.withOpacity(0.2)
                          : Colors.black.withOpacity(isDark ? 0.3 : 0.1),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      CachedNetworkImage(
                        imageUrl: coverUrl,
                        fit: BoxFit.cover,
                        memCacheHeight: 500,
                        errorWidget: (c, u, e) =>
                            Container(color: Colors.grey[900]),
                      ),
                      // Bottom gradient
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withOpacity(0.85),
                            ],
                            stops: const [0.45, 1.0],
                          ),
                        ),
                      ),
                      // Info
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
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                height: 1.2,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 3),
                            Text(
                              author,
                              style: GoogleFonts.outfit(
                                color: Colors.white54,
                                fontSize: 10,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                const Icon(Icons.remove_red_eye_rounded,
                                    color: Colors.white38, size: 10),
                                const SizedBox(width: 3),
                                Text(
                                  _formatNumber(stats['views'] ?? 0),
                                  style: const TextStyle(
                                    color: Colors.white38,
                                    fontSize: 10,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Icon(Icons.star_rounded,
                                    color: Colors.amber.withOpacity(0.5),
                                    size: 10),
                                const SizedBox(width: 3),
                                Text(
                                  _formatNumber(stats['likes'] ?? 0),
                                  style: const TextStyle(
                                    color: Colors.white38,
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
            ),

            // Rank number (overlaps left edge)
            Positioned(
              left: 0,
              bottom: 10,
              child: Text(
                '$rank',
                style: GoogleFonts.outfit(
                  fontSize: 72,
                  fontWeight: FontWeight.w900,
                  height: 0.85,
                  color: rankColor,
                  shadows: [
                    Shadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 8,
                      offset: const Offset(2, 2),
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

  String _formatNumber(dynamic number) {
    final n = (number is num) ? number.toInt() : 0;
    if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return n.toString();
  }
}
