import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../screens/story_detail_screen.dart';
import '../../utils/firestore_constants.dart';
import '../skeleton/skeleton_loaders.dart';

/// Spotify track listesi tarzı yoğun dikey format.
/// 3 hikayeyi kompakt kartlarla alt alta gösterir.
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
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
              Icon(titleIcon, color: titleIconColor, size: 18),
            ],
          ),
        ),
        const SizedBox(height: 4),

        // Content
        FutureBuilder<List<Map<String, dynamic>>>(
          future: future,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting &&
                !snapshot.hasData) {
              return _buildShimmer(context);
            }
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const SizedBox.shrink();
            }

            // Filter out adult content
            final stories = snapshot.data!.where((data) {
              final categories = (data['categories'] as List?)
                      ?.map((e) => e.toString())
                      .toList() ??
                  [];
              return !categories.contains('Yetişkin');
            }).take(3).toList();

            if (stories.isEmpty) return const SizedBox.shrink();

            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white.withOpacity(0.04)
                    : Colors.black.withOpacity(0.03),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white.withOpacity(0.06)
                      : Colors.black.withOpacity(0.06),
                ),
              ),
              child: Column(
                children: List.generate(stories.length, (index) {
                  return Column(
                    children: [
                      _CompactStoryTile(
                        data: stories[index],
                        index: index,
                      ),
                      if (index < stories.length - 1)
                        Divider(
                          height: 1,
                          indent: 84,
                          endIndent: 16,
                          color:
                              Theme.of(context).brightness == Brightness.dark
                                  ? Colors.white.withOpacity(0.06)
                                  : Colors.black.withOpacity(0.06),
                        ),
                    ],
                  );
                }),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildShimmer(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: SkeletonShim(
        child: Column(
          children: List.generate(
            3,
            (i) => Container(
              height: 72,
              margin: const EdgeInsets.only(bottom: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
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
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          children: [
            // Index number
            SizedBox(
              width: 22,
              child: Text(
                '${index + 1}',
                style: GoogleFonts.outfit(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white24 : Colors.black26,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(width: 12),

            // Thumbnail
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: CachedNetworkImage(
                imageUrl: coverUrl,
                width: 48,
                height: 64,
                fit: BoxFit.cover,
                memCacheHeight: 200,
                errorWidget: (c, u, e) => Container(
                  width: 48,
                  height: 64,
                  color: Colors.grey[800],
                ),
              ),
            ),
            const SizedBox(width: 12),

            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.outfit(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : Colors.black87,
                      height: 1.2,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    author,
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      color: isDark ? Colors.white38 : Colors.black45,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.remove_red_eye_rounded,
                          size: 11,
                          color: isDark ? Colors.white24 : Colors.black26),
                      const SizedBox(width: 3),
                      Text(
                        _formatNumber(stats['views'] ?? 0),
                        style: TextStyle(
                          fontSize: 10,
                          color: isDark ? Colors.white24 : Colors.black26,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Icon(Icons.star_rounded,
                          size: 11,
                          color: Colors.amber.withOpacity(0.4)),
                      const SizedBox(width: 3),
                      Text(
                        _formatNumber(stats['likes'] ?? 0),
                        style: TextStyle(
                          fontSize: 10,
                          color: isDark ? Colors.white24 : Colors.black26,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Arrow
            Icon(
              Icons.chevron_right_rounded,
              size: 20,
              color: isDark ? Colors.white12 : Colors.black12,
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
