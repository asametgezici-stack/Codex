import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../screens/story_detail_screen.dart';
import '../../utils/firestore_constants.dart';

/// Tam genişlik spotlight kartı — öne çıkan tek bir hikayeyi
/// sinematik bir şekilde sergiler. Glassmorphic overlay,
/// bulanık arka plan, ve animasyonlu gradient border ile.
class SpotlightStoryCard extends StatefulWidget {
  final Map<String, dynamic> storyData;
  final String storyId;

  const SpotlightStoryCard({
    super.key,
    required this.storyData,
    required this.storyId,
  });

  @override
  State<SpotlightStoryCard> createState() => _SpotlightStoryCardState();
}

class _SpotlightStoryCardState extends State<SpotlightStoryCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _shimmerController;

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final data = widget.storyData;

    final title = data['title'] ?? '';
    final author = data['realAuthorName'] ?? data['authorName'] ?? '';
    final coverUrl = data['coverUrl'] ?? FirestoreConstants.placeholderImage;
    final summary = data['summary'] ?? data['synopsis'] ?? '';
    final stats = data['stats'] as Map<String, dynamic>? ?? {};
    final categories = (data['categories'] as List?)
            ?.map((e) => e.toString())
            .take(2)
            .toList() ??
        [];

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (c) => StoryDetailScreen(
            storyTitle: title,
            imageUrl: coverUrl,
            storyId: widget.storyId,
          ),
        ),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        height: 220,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.5 : 0.2),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // 1. Blurred background image
              CachedNetworkImage(
                imageUrl: coverUrl,
                fit: BoxFit.cover,
                memCacheHeight: 400,
                errorWidget: (c, u, e) => Container(color: Colors.grey[900]),
              ),
              BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                child: Container(
                  color: Colors.black.withOpacity(0.5),
                ),
              ),

              // 2. Animated gradient shimmer border
              AnimatedBuilder(
                animation: _shimmerController,
                builder: (context, child) {
                  final l10n = AppLocalizations.of(context)!;
                  return Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: Color.lerp(
                          Colors.orange.withOpacity(0.3),
                          Colors.purple.withOpacity(0.3),
                          _shimmerController.value,
                        )!,
                        width: 1.5,
                      ),
                    ),
                  );
                },
              ),

              // 3. Content
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Row(
                  children: [
                    // Cover image
                    Hero(
                      tag: 'spotlight_${widget.storyId}',
                      child: Container(
                        width: 120,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.5),
                              blurRadius: 12,
                              offset: const Offset(4, 4),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: CachedNetworkImage(
                            imageUrl: coverUrl,
                            fit: BoxFit.cover,
                            memCacheHeight: 500,
                            errorWidget: (c, u, e) =>
                                Container(color: Colors.grey[800]),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),

                    // Text info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Category tags
                          if (categories.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Wrap(
                                spacing: 6,
                                children: categories.map((cat) {
                                  return Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: Colors.orange.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                          color:
                                              Colors.orange.withOpacity(0.3)),
                                    ),
                                    child: Text(
                                      cat,
                                      style: GoogleFonts.outfit(
                                        color: Colors.orange.shade200,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),

                          // Title
                          Text(
                            title,
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              height: 1.2,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),

                          // Author
                          Text(
                            author,
                            style: GoogleFonts.outfit(
                              color: Colors.white60,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 8),

                          // Summary
                          if (summary.isNotEmpty)
                            Text(
                              summary,
                              style: GoogleFonts.outfit(
                                color: Colors.white38,
                                fontSize: 11,
                                height: 1.3,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          const SizedBox(height: 12),

                          // CTA + Stats Row
                          Row(
                            children: [
                              // Read button
                              Flexible(
                                child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 6),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFFFF6B35),
                                      Color(0xFFFF8E53),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.orange.withOpacity(0.3),
                                      blurRadius: 8,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.auto_stories,
                                        color: Colors.white, size: 14),
                                    const SizedBox(width: 6),
                                    Flexible(
                                      child: Text(
                                        l10n.startReading,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        softWrap: false,
                                        style: GoogleFonts.outfit(
                                          color: Colors.white,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                ),
                              ),
                              const SizedBox(width: 10),

                              // Stats
                              Icon(Icons.remove_red_eye_rounded,
                                  color: Colors.white38, size: 12),
                              const SizedBox(width: 4),
                              Text(
                                _formatNumber(stats['views'] ?? 0),
                                style: const TextStyle(
                                    color: Colors.white38, fontSize: 11),
                              ),
                              const SizedBox(width: 8),
                              Icon(Icons.star_rounded,
                                  color: Colors.amber.withOpacity(0.5),
                                  size: 12),
                              const SizedBox(width: 4),
                              Text(
                                _formatNumber(stats['likes'] ?? 0),
                                style: const TextStyle(
                                    color: Colors.white38, fontSize: 11),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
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
