import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:ui' as ui;
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class StorySearchCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final String storyId;
  final VoidCallback onTap;

  const StorySearchCard({
    super.key,
    required this.data,
    required this.storyId,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final stats = data['stats'] as Map<String, dynamic>? ?? {};
    final int viewCount = stats['views'] ?? 0;
    final String authorName = data['realAuthorName'] ??
        data['authorName'] ??
        (l10n?.author ?? "Author");
    final String coverUrl =
        data['coverUrl'] ?? "https://picsum.photos/150";
    final String title = data['title'] ?? (l10n?.untitledStory ?? "Untitled");

    final Timestamp? publishedDate = data['publishedDate'] as Timestamp?;
    bool isNew = false;
    if (publishedDate != null) {
      isNew = DateTime.now().difference(publishedDate.toDate()).inHours <= 24;
    }
    bool isTrending = (stats['trendingScore'] ?? 0) > 50 || viewCount >= 1000;
    bool isDuet = data['coAuthorIds'] != null &&
        data['coAuthorIds'] is List &&
        (data['coAuthorIds'] as List).isNotEmpty;
    bool isInteractive = data['storyFormat'] == 'interactive';
    final List<String> coAuthorNames =
        List<String>.from(data['coAuthorNames'] ?? []);
  Widget _buildCircularBadge(IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(5), // Increased from 4
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.6),
        shape: BoxShape.circle,
        border: Border.all(color: color.withOpacity(0.8), width: 1.2),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.4), blurRadius: 4),
        ],
      ),
      child: Icon(icon, size: 14, color: color), // Increased from 12
    );
  }
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 12,
              offset: const Offset(0, 6),
            )
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              CachedNetworkImage(
                imageUrl: coverUrl,
                fit: BoxFit.cover,
                memCacheWidth: 300, // Optimize: prevents large images from exhausting MediaCodec
                placeholder: (c, url) => Container(color: Colors.grey[900]),
                errorWidget: (c, url, e) => Container(color: Colors.grey[900]),
              ),
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.1),
                        Colors.black.withOpacity(0.9),
                      ],
                      stops: const [0.5, 0.7, 1.0],
                    ),
                  ),
                ),
              ),
              // Badges container (Trending, New)
              Positioned(
                top: 10,
                right: 10,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (isTrending)
                      _buildCircularBadge(Icons.whatshot, Colors.orangeAccent),
                    if (isTrending && isNew) const SizedBox(width: 4),
                    if (isNew)
                      _buildCircularBadge(Icons.new_releases, Colors.greenAccent),
                  ],
                ),
              ),

              // Badges (Top Left)
              Positioned(
                top: 10,
                left: 10,
                child: Row(
                  children: [
                    // Codex Originals Branding
                    if (data['isOriginal'] == true || data['isCodexLibrary'] == true)
                      Container(
                        margin: const EdgeInsets.only(right: 4),
                        padding: const EdgeInsets.all(4), // Increased from 3
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: (data['isCodexLibrary'] == true ? Colors.cyanAccent : Colors.amber)
                                  .withOpacity(0.8),
                              width: 1.2),
                          boxShadow: [
                            BoxShadow(color: Colors.black.withOpacity(0.4), blurRadius: 4)
                          ],
                        ),
                        child: Image.asset('assets/images/logo1.png',
                            height: 14, width: 14, fit: BoxFit.contain), // Increased from 12
                      ),
                    // Audio Badge
                    if ((data['podcast'] is Map) ? (data['podcast']['isEnabled'] ?? false) : false)
                      Container(
                        margin: const EdgeInsets.only(right: 4),
                        padding: const EdgeInsets.all(4), // Increased from 3
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: Colors.white.withOpacity(0.8),
                              width: 1.2),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black.withOpacity(0.3),
                                blurRadius: 4)
                          ]),
                        child: const Icon(Icons.headphones,
                            color: Colors.white, size: 14),
                      ),
                    // Interactive Badge
                    if (isInteractive)
                      Container(
                        margin: const EdgeInsets.only(right: 6),
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.purpleAccent.withOpacity(0.8), width: 1.2),
                          boxShadow: [
                            BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 4)
                          ],
                        ),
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
                          color: Colors.black.withOpacity(0.6),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.purpleAccent.withOpacity(0.8), width: 1.2),
                          boxShadow: [
                            BoxShadow(color: Colors.black.withOpacity(0.4), blurRadius: 4)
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

              // Completion Ribbon (Top Right - below new/trending if present)
              if (data['isCompleted'] == true)
                Positioned(
                  top: (isTrending || isNew) ? 32 : 10,
                  right: 10,
                  child: _buildCircularBadge(Icons.task_alt, Colors.greenAccent),
                ),

              Positioned(
                bottom: 12,
                left: 12,
                right: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          authorName,
                          maxLines: 1,
                          style: GoogleFonts.poppins(
                            color: Colors.white70,
                            fontSize: 11,
                          ),
                        ),
                        if (coAuthorNames.isNotEmpty)
                          ...coAuthorNames.map((name) => Text(
                                name,
                                maxLines: 1,
                                style: GoogleFonts.poppins(
                                  color: Colors.white60,
                                  fontSize: 10,
                                ),
                              )),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.remove_red_eye_rounded,
                            size: 14, color: Colors.orange),
                        const SizedBox(width: 4),
                        Text(
                          _formatCount(viewCount),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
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
    );
  }

  Widget _buildBadge(BuildContext context, String text, Color color) {
    // If there is an original/library branding, move the "trending/new" badge down slightly or to the right
    return Positioned(
      top: 38, // Shifted down a bit to not cover the branding icons
      left: 10,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: color.withOpacity(0.8),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.white.withOpacity(0.2)),
            ),
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 9,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.0,
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return count.toString();
  }
}
