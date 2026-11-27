import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class PosterCard extends StatelessWidget {
  final String title;
  final String imageUrl;
  final int viewCount;
  final int commentCount;
  final int voteCount;
  final String authorName;
  final bool isOriginal;
  final bool hasAudio;
  final bool isInteractive;
  final bool isCodexLibrary;

  const PosterCard({
    super.key,
    required this.title,
    required this.authorName,
    required this.imageUrl,
    this.viewCount = 0,
    this.commentCount = 0,
    this.voteCount = 0,
    this.isOriginal = false,
    this.hasAudio = false,
    this.isInteractive = false,
    this.isCodexLibrary = false,
  });

  String _formatCount(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return count.toString();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: 130,
      margin: const EdgeInsets.only(right: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Area
          SizedBox(
            height: 180, // Fixed height for this version's image
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CachedNetworkImage(
                      imageUrl: imageUrl,
                      memCacheHeight: 400,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        color: Colors.grey[200],
                      ),
                      errorWidget: (context, url, error) => Container(
                        color: Colors.grey[200],
                        child: const Icon(Icons.book, color: Colors.grey),
                      ),
                    ),

                    // Stats Glass Badge (Bottom Left)
                    Positioned(
                      bottom: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.7),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          children: [
                            _buildMiniStat(Icons.remove_red_eye, viewCount),
                            const SizedBox(width: 8),
                            _buildMiniStat(Icons.star, voteCount,
                                color: Colors.amber),
                            const SizedBox(width: 8),
                            _buildMiniStat(Icons.comment, commentCount,
                                color: Colors.cyanAccent),
                          ],
                        ),
                      ),
                    ),

                    if (isOriginal)
                      Positioned(
                        top: 6,
                        left: 6,
                        child: Container(
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.6),
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: (isCodexLibrary
                                          ? Colors.cyanAccent
                                          : Colors.amber)
                                      .withOpacity(0.6),
                                  width: 1),
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.black.withOpacity(0.3),
                                    blurRadius: 4)
                              ]),
                          child: Image.asset('assets/images/logo1.png',
                              height: 11, width: 11, fit: BoxFit.contain),
                        ),
                      ),
                    if (hasAudio)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                              color: Colors.redAccent.withOpacity(0.9),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.black.withOpacity(0.3),
                                    blurRadius: 4)
                              ]),
                          child: const Icon(Icons.headphones,
                              color: Colors.white, size: 14),
                        ),
                      ),
                    if (isInteractive)
                      Positioned(
                        top: 8,
                        right: hasAudio ? 36 : 8, // Shift left if audio badge is present
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.6),
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: Colors.purpleAccent.withOpacity(0.8),
                                  width: 1.2),
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.black.withOpacity(0.3),
                                    blurRadius: 4)
                              ]),
                          child: const Icon(Icons.account_tree_rounded,
                              color: Colors.white, size: 14),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          // Info Area (Outside)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black87,
                    fontSize: 13, // Reduced from 14
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  authorName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    color: isDark ? Colors.white70 : Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMiniStat(IconData icon, int count,
      {Color color = Colors.white}) {
    return Row(
      children: [
        Icon(icon, size: 10, color: color), // Reduced from 12
        const SizedBox(width: 4),
        Text(
          _formatCount(count),
          style: const TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w600), // Reduced from 11
        ),
      ],
    );
  }
}
