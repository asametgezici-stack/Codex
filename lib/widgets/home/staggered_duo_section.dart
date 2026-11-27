import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../screens/story_detail_screen.dart';
import '../../utils/firestore_constants.dart';
import '../skeleton/skeleton_loaders.dart';

/// Masonry 1+2 grid layout: solda 1 büyük kart, sağda dikeyde 2 küçük kart.
/// Pinterest/masonry tarzı asimetrik görünüm sağlar.
class StaggeredDuoSection extends StatelessWidget {
  final String title;
  final Future<List<Map<String, dynamic>>> future;
  final Color headerColor;
  final Function(BuildContext, String, Map<String, dynamic>)? onLongPress;

  const StaggeredDuoSection({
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
        // Section header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Container(
                width: 4,
                height: 20,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.orange, Colors.deepOrange],
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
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
              const SizedBox(width: 8),
              Icon(Icons.explore_rounded,
                  color: Colors.orange.withOpacity(0.6), size: 18),
            ],
          ),
        ),
        const SizedBox(height: 8),

        // Content
        SizedBox(
          height: 300,
          child: FutureBuilder<List<Map<String, dynamic>>>(
            future: future,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting &&
                  !snapshot.hasData) {
                return _buildShimmer(context);
              }
              if (!snapshot.hasData || snapshot.data!.length < 3) {
                return const SizedBox.shrink();
              }

              final stories = snapshot.data!;
              return ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                physics: const BouncingScrollPhysics(),
                itemCount: (stories.length / 3).ceil(),
                itemBuilder: (context, groupIndex) {
                  final startIdx = groupIndex * 3;
                  if (startIdx >= stories.length) {
                    return const SizedBox.shrink();
                  }

                  final bigStory = stories[startIdx];
                  final smallStory1 =
                      startIdx + 1 < stories.length ? stories[startIdx + 1] : null;
                  final smallStory2 =
                      startIdx + 2 < stories.length ? stories[startIdx + 2] : null;

                  return _DuoGroup(
                    bigStory: bigStory,
                    smallStory1: smallStory1,
                    smallStory2: smallStory2,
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

  Widget _buildShimmer(BuildContext context) {
    return SkeletonShim(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Expanded(
              flex: 55,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 42,
              child: Column(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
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
          ],
        ),
      ),
    );
  }
}

class _DuoGroup extends StatelessWidget {
  final Map<String, dynamic> bigStory;
  final Map<String, dynamic>? smallStory1;
  final Map<String, dynamic>? smallStory2;
  final Function(BuildContext, String, Map<String, dynamic>)? onLongPress;

  const _DuoGroup({
    required this.bigStory,
    this.smallStory1,
    this.smallStory2,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final groupWidth = screenWidth - 32; // 16px padding each side

    return Container(
      width: groupWidth,
      margin: const EdgeInsets.only(right: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Big card (left, ~55%)
          Expanded(
            flex: 55,
            child: _StaggeredCard(
              data: bigStory,
              isBig: true,
              onLongPress: onLongPress,
            ),
          ),
          const SizedBox(width: 10),

          // Two small cards (right, ~42%)
          Expanded(
            flex: 42,
            child: Column(
              children: [
                Expanded(
                  child: smallStory1 != null
                      ? _StaggeredCard(
                          data: smallStory1!,
                          isBig: false,
                          onLongPress: onLongPress,
                        )
                      : const SizedBox.shrink(),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: smallStory2 != null
                      ? _StaggeredCard(
                          data: smallStory2!,
                          isBig: false,
                          onLongPress: onLongPress,
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StaggeredCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final bool isBig;
  final Function(BuildContext, String, Map<String, dynamic>)? onLongPress;

  const _StaggeredCard({
    required this.data,
    required this.isBig,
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
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(isBig ? 20 : 16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.4 : 0.15),
              blurRadius: isBig ? 16 : 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(isBig ? 20 : 16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Cover image
              CachedNetworkImage(
                imageUrl: coverUrl,
                fit: BoxFit.cover,
                memCacheHeight: isBig ? 600 : 400,
                errorWidget: (c, u, e) => Container(color: Colors.grey[900]),
              ),

              // Gradient overlay
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.8),
                    ],
                    stops: const [0.4, 1.0],
                  ),
                ),
              ),

              // Content
              Positioned(
                bottom: isBig ? 16 : 10,
                left: isBig ? 16 : 10,
                right: isBig ? 16 : 10,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: isBig ? 16 : 13,
                        fontWeight: FontWeight.w700,
                        height: 1.2,
                      ),
                      maxLines: isBig ? 3 : 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      author,
                      style: GoogleFonts.outfit(
                        color: Colors.white60,
                        fontSize: isBig ? 12 : 10,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (isBig) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          _miniStat(Icons.remove_red_eye_rounded,
                              _formatNumber(stats['views'] ?? 0)),
                          const SizedBox(width: 10),
                          _miniStat(Icons.star_rounded,
                              _formatNumber(stats['likes'] ?? 0),
                              color: Colors.amber),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _miniStat(IconData icon, String text, {Color color = Colors.white54}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 12),
        const SizedBox(width: 3),
        Text(
          text,
          style: const TextStyle(
              color: Colors.white54, fontSize: 11, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  String _formatNumber(dynamic number) {
    final n = (number is num) ? number.toInt() : 0;
    if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return n.toString();
  }
}
