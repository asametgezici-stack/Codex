import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../utils/firestore_constants.dart';

class PosterCard extends StatelessWidget {
  final String title;
  final String imageUrl;
  final int viewCount;
  final int commentCount;
  final int voteCount;
  final bool isCompleted;
  final int chapterCount;

  final String authorName;
  final bool isOriginal;
  final bool hasAudio;
  final bool isInteractive;
  final bool isCodexLibrary;
  final bool isDuet;
  final List<String>? coAuthorNames;

  const PosterCard({
    super.key,
    required this.title,
    required this.authorName,
    required this.imageUrl,
    this.viewCount = 0,
    this.commentCount = 0,
    this.voteCount = 0,
    this.isCompleted = false,
    this.chapterCount = 0,
    this.isOriginal = false,
    this.hasAudio = false,
    this.isInteractive = false,
    this.isCodexLibrary = false,
    this.isDuet = false,
    this.coAuthorNames,
  });

  String _formatCount(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return count.toString();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    final outsideTitleColor = isDark ? Colors.white : Colors.black87;
    final outsideAuthorColor = isDark ? Colors.white.withValues(alpha: 0.5) : Colors.black54;

    final bool isValidUrl = imageUrl.isNotEmpty && imageUrl.startsWith('http');
    final String safeImageUrl = isValidUrl ? imageUrl : FirestoreConstants.placeholderImage;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image Area
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                  color: Colors.white.withValues(alpha: 0.1), width: 1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Image
                  _buildImage(safeImageUrl),

                  // Subtle Gradient at bottom for stats legibility
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.6),
                        ],
                        stops: const [0.6, 1.0],
                      ),
                    ),
                  ),

                  // Stats Badge (Inside, Bottom Left)
                  Positioned(
                    bottom: 8,
                    left: 8,
                    right: 8,
                    child: Row(
                      children: [
                        _buildGlassBadge(Icons.remove_red_eye_rounded, _formatCount(viewCount)),
                        const SizedBox(width: 4),
                        _buildGlassBadge(Icons.star_rounded, _formatCount(voteCount), color: Colors.amber),
                      ],
                    ),
                  ),

                  // Completion Ribbon
                  if (isCompleted)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.6),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.greenAccent.withValues(alpha: 0.8), width: 1.2),
                          boxShadow: [
                            BoxShadow(color: Colors.black.withValues(alpha: 0.4), blurRadius: 4),
                          ],
                        ),
                        child: const Icon(Icons.task_alt, size: 12, color: Colors.greenAccent),
                      ),
                    ),

                  // Badges (Top Left)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Row(
                      children: [
                        // Codex Originals Branding
                        if (isOriginal)
                          Container(
                            margin: const EdgeInsets.only(right: 4),
                            padding: const EdgeInsets.all(4), // Increased from 3
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.6),
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: (isCodexLibrary ? Colors.cyanAccent : Colors.amber)
                                      .withValues(alpha: 0.8),
                                  width: 1.2),
                              boxShadow: [
                                BoxShadow(color: Colors.black.withValues(alpha: 0.4), blurRadius: 4)
                              ],
                            ),
                            child: Image.asset('assets/images/logo1.png',
                                height: 14, width: 14, fit: BoxFit.contain), // Increased from 12
                          ),
                        // Audio Badge
                        if (hasAudio)
                          Container(
                            margin: const EdgeInsets.only(right: 4),
                            padding: const EdgeInsets.all(4), // Increased from 3
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.6),
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.8),
                                  width: 1.2),
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.3),
                                    blurRadius: 4)
                              ]),
                            child: const Icon(Icons.headphones,
                                color: Colors.white, size: 14),
                          ),
                        // Interactive Badge
                        if (isInteractive)
                          Container(
                            margin: const EdgeInsets.only(right: 4),
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.6),
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: Colors.purpleAccent.withValues(alpha: 0.8),
                                  width: 1.2),
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.3),
                                    blurRadius: 4)
                              ]),
                            child: const Icon(Icons.account_tree_rounded,
                                color: Colors.white, size: 14),
                          ),
                        // Duet Badge
                        if (isDuet)
                          Container(
                            padding: const EdgeInsets.all(2), // Re-added padding
                            width: 24, // Explicit size constraints
                            height: 24,
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.6),
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: Colors.purpleAccent.withValues(alpha: 0.8),
                                  width: 1.2),
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.3),
                                    blurRadius: 4)
                              ],
                            ),
                            child: ClipOval(
                              child: Image.asset('assets/images/duet_badge_new.png',
                                  fit: BoxFit.cover),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        // Info Area (Outside)
        Padding(
          padding: const EdgeInsets.only(top: 8.0, left: 2.0, right: 2.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: outsideTitleColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  height: 1.2,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    authorName,
                    style: TextStyle(
                      color: outsideAuthorColor,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (coAuthorNames != null && coAuthorNames!.isNotEmpty)
                    ...coAuthorNames!.map((name) => Text(
                          name,
                          style: TextStyle(
                            color: outsideAuthorColor.withValues(alpha: 0.8),
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        )),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildImage(String url) {
    if (kIsWeb) {
      return Image.network(
        url,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          color: Colors.grey[900],
          child: const Center(child: Icon(Icons.broken_image, color: Colors.white24)),
        ),
      );
    }
    return CachedNetworkImage(
      imageUrl: url,
      fit: BoxFit.cover,
      memCacheWidth: 300, // Optimize: prevents large images from exhausting MediaCodec
      placeholder: (context, url) => Container(color: Colors.grey[900]),
      errorWidget: (context, url, error) => Container(
        color: Colors.grey[900],
        child: const Center(child: Icon(Icons.broken_image, color: Colors.white24)),
      ),
    );
  }

  Widget _buildGlassBadge(IconData icon, String text, {Color color = Colors.white70}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 10),
          const SizedBox(width: 4),
          Text(text,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
