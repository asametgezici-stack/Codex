import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';

/// Upgraded poster card with press/tap scale animation
/// and enhanced visual badges with subtle glow effects.
class CinematicPosterCard extends StatefulWidget {
  final String title;
  final String imageUrl;
  final int viewCount;
  final int commentCount;
  final int voteCount;
  final bool isCompleted;
  final int chapterCount;
  final bool isOriginal;
  final bool hasAudio;
  final bool isInteractive;
  final bool isDuet;
  final List<String>? coAuthorNames;

  final String authorName;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool isCodexLibrary;

  const CinematicPosterCard({
    super.key,
    required this.title,
    required this.authorName,
    required this.imageUrl,
    required this.viewCount,
    required this.commentCount,
    required this.voteCount,
    required this.isCompleted,
    required this.chapterCount,
    this.isOriginal = false,
    this.hasAudio = false,
    this.isInteractive = false,
    this.isDuet = false,
    this.coAuthorNames,
    this.isCodexLibrary = false,
    this.onTap,
    this.onLongPress,
  });

  @override
  State<CinematicPosterCard> createState() => _CinematicPosterCardState();
}

class _CinematicPosterCardState extends State<CinematicPosterCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails _) => _scaleController.forward();
  void _onTapUp(TapUpDetails _) => _scaleController.reverse();
  void _onTapCancel() => _scaleController.reverse();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final outsideTitleColor = isDark ? Colors.white : Colors.black87;
    final outsideAuthorColor =
        isDark ? Colors.white.withValues(alpha: 0.5) : Colors.black54;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.onTap,
      onLongPress: widget.onLongPress,
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: child,
          );
        },
        child: Column(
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
                      // Image (Optimized)
                      CachedNetworkImage(
                        imageUrl: widget.imageUrl,
                        fit: BoxFit.cover,
                        memCacheHeight: 600,
                        placeholder: (context, url) => Container(
                          color: Colors.grey[900],
                        ),
                        errorWidget: (context, url, error) {
                          return Container(
                            color: Colors.grey[900],
                            child: const Center(
                                child: Icon(Icons.broken_image,
                                    color: Colors.white24)),
                          );
                        },
                      ),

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
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Row(
                            children: [
                              _buildGlassBadge(Icons.remove_red_eye_rounded,
                                  _formatNumber(widget.viewCount)),
                              const SizedBox(width: 4),
                              _buildGlassBadge(Icons.star_rounded,
                                  _formatNumber(widget.voteCount),
                                  color: Colors.amber),
                              const SizedBox(width: 4),
                              _buildGlassBadge(Icons.comment_rounded,
                                  _formatNumber(widget.commentCount),
                                  color: Colors.cyanAccent),
                            ],
                          ),
                        ),
                      ),

                      // Completion Ribbon
                      if (widget.isCompleted)
                        Positioned(
                          top: 8,
                          right: 8,
                          child: Container(
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.6),
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color:
                                      Colors.greenAccent.withValues(alpha: 0.8),
                                  width: 1.2),
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.greenAccent
                                        .withValues(alpha: 0.2),
                                    blurRadius: 6),
                                BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.4),
                                    blurRadius: 4),
                              ],
                            ),
                            child: const Icon(Icons.task_alt,
                                size: 14, color: Colors.greenAccent),
                          ),
                        ),

                      // Badges (Top Left)
                      Positioned(
                        top: 8,
                        left: 8,
                        child: Row(
                          children: [
                            // Codex Originals Branding
                            if (widget.isOriginal)
                              Container(
                                margin: const EdgeInsets.only(right: 4),
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.6),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: (widget.isCodexLibrary
                                                ? Colors.cyanAccent
                                                : Colors.amber)
                                            .withValues(alpha: 0.8),
                                        width: 1.2),
                                    boxShadow: [
                                      BoxShadow(
                                          color: (widget.isCodexLibrary
                                                  ? Colors.cyanAccent
                                                  : Colors.amber)
                                              .withValues(alpha: 0.15),
                                          blurRadius: 6),
                                      BoxShadow(
                                          color:
                                              Colors.black.withValues(alpha: 0.4),
                                          blurRadius: 4)
                                    ]),
                                child: Image.asset(
                                    'assets/images/logo1.png',
                                    height: 14,
                                    width: 14,
                                    fit: BoxFit.contain),
                              ),
                            // Audio Badge
                            if (widget.hasAudio)
                              Container(
                                margin: const EdgeInsets.only(right: 4),
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.6),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color:
                                          Colors.white.withValues(alpha: 0.8),
                                      width: 1.2),
                                  boxShadow: [
                                    BoxShadow(
                                        color: Colors.white
                                            .withValues(alpha: 0.1),
                                        blurRadius: 6),
                                    BoxShadow(
                                        color: Colors.black
                                            .withValues(alpha: 0.3),
                                        blurRadius: 4)
                                  ],
                                ),
                                child: const Icon(Icons.headphones,
                                    color: Colors.white, size: 14),
                              ),
                            // Interactive Badge
                            if (widget.isInteractive)
                              Container(
                                margin: const EdgeInsets.only(right: 4),
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.6),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: Colors.purpleAccent
                                          .withValues(alpha: 0.8),
                                      width: 1.2),
                                  boxShadow: [
                                    BoxShadow(
                                        color: Colors.purpleAccent
                                            .withValues(alpha: 0.15),
                                        blurRadius: 6),
                                    BoxShadow(
                                        color: Colors.black
                                            .withValues(alpha: 0.3),
                                        blurRadius: 4)
                                  ],
                                ),
                                child: const Icon(
                                    Icons.account_tree_rounded,
                                    color: Colors.white,
                                    size: 14),
                              ),
                            // Duet Badge
                            if (widget.isDuet)
                              Container(
                                padding: const EdgeInsets.all(2),
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.6),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: Colors.purpleAccent
                                            .withValues(alpha: 0.8),
                                        width: 1.2),
                                    boxShadow: [
                                      BoxShadow(
                                          color: Colors.purpleAccent
                                              .withValues(alpha: 0.15),
                                          blurRadius: 6),
                                      BoxShadow(
                                          color:
                                              Colors.black.withValues(alpha: 0.4),
                                          blurRadius: 4)
                                    ]),
                                child: ClipOval(
                                  child: Image.asset(
                                      'assets/images/duet_badge_new.png',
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
                    widget.title,
                    style: GoogleFonts.outfit(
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
                        widget.authorName,
                        style: GoogleFonts.outfit(
                          color: outsideAuthorColor,
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (widget.coAuthorNames != null &&
                          widget.coAuthorNames!.isNotEmpty)
                        ...widget.coAuthorNames!.map((name) => Text(
                              name,
                              style: GoogleFonts.outfit(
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
        ),
      ),
    );
  }

  Widget _buildGlassBadge(IconData icon, String text,
      {Color color = Colors.white70}) {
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
              style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  String _formatNumber(int number) {
    if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    } else {
      return number.toString();
    }
  }
}
