import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../../../theme/app_theme.dart';
import '../../../../widgets/common/codex_cached_image.dart';
import '../../story_detail/web_story_detail_screen.dart';
import '../../../../utils/web_url_helper.dart';

class WebStoryCard extends StatefulWidget {
  final String storyId;
  final Map<String, dynamic> data;
  final double width;
  final double height;
  final String? badgeText;
  final Color? badgeColor;

  const WebStoryCard({
    super.key,
    required this.storyId,
    required this.data,
    this.width = 190.0,
    this.height = 285.0,
    this.badgeText,
    this.badgeColor,
  });

  @override
  State<WebStoryCard> createState() => _WebStoryCardState();
}

class _WebStoryCardState extends State<WebStoryCard> {
  bool _isHovered = false;

  String get resolvedStoryId {
    if (widget.storyId.isNotEmpty) return widget.storyId;
    return widget.data['_id'] ?? widget.data['id'] ?? widget.data['storyId'] ?? widget.data['docId'] ?? '';
  }

  void _navigateToDetail() {
    final sId = resolvedStoryId;
    if (sId.isEmpty) return;
    final title = widget.data['title'] ?? '';
    final cover = widget.data['coverUrl'] ?? '';
    WebUrlHelper.setUrl('/story?id=$sId&title=${Uri.encodeComponent(title)}');
    WebUrlHelper.setTitle(title.isNotEmpty ? '$title - Codex' : 'Codex');

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (c) => WebStoryDetailScreen(
          storyId: sId,
          storyTitle: title,
          imageUrl: cover,
        ),
      ),
    ).then((_) {
      WebUrlHelper.setUrl('/');
      WebUrlHelper.setTitle('Codex');
    });
  }

  String _formatCount(dynamic number) {
    if (number == null) return "0";
    final num n = (number is num) ? number : num.tryParse(number.toString()) ?? 0;
    if (n >= 1000000) return "${(n / 1000000).toStringAsFixed(1)}M";
    if (n >= 1000) return "${(n / 1000).toStringAsFixed(1)}K";
    return n.toString();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final rawCover = widget.data['coverUrl'] ?? widget.data['img'] ?? widget.data['coverImage'] ?? widget.data['imageUrl'] ?? '';
    final coverUrl = (rawCover is String &&
            rawCover.trim().isNotEmpty &&
            rawCover.startsWith('http') &&
            !rawCover.contains('picsum.photos'))
        ? rawCover.trim()
        : '';
    final title = widget.data['title'] ?? l10n.untitledStory;
    final author = widget.data['authorName'] ?? '';
    final authorId = widget.data['authorId'] ?? '';
    final stats = widget.data['stats'] as Map<String, dynamic>? ?? {};
    final views = stats['views'] ?? 0;
    final likes = stats['likes'] ?? 0;

    // Badges extraction matching mobile app
    final isOriginal = widget.data['isOriginal'] == true || authorId == 'codex_library_official';
    final isDuet = widget.data['coAuthorIds'] != null && (widget.data['coAuthorIds'] as List).isNotEmpty;
    final isInteractive = widget.data['storyFormat'] == 'interactive';
    final isAudio = widget.data['hasAudio'] == true || widget.data['isAudio'] == true || widget.data['audioUrl'] != null;
    final isCompleted = widget.data['status'] == 'completed' || widget.data['isCompleted'] == true;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: _navigateToDetail,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          width: widget.width,
          height: widget.height,
          transform: Matrix4.identity()
            ..translateByDouble(0.0, _isHovered ? -5.0 : 0.0, 0.0, 1.0)
            ..scaleByDouble(
              _isHovered ? 1.02 : 1.0,
              _isHovered ? 1.02 : 1.0,
              1.0,
              1.0,
            ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: _isHovered
                  ? const Color(0xFFFF9800).withValues(alpha: 0.6)
                  : Colors.white.withValues(alpha: 0.08),
              width: _isHovered ? 1.5 : 1.0,
            ),
            boxShadow: [
              BoxShadow(
                color: _isHovered
                    ? const Color(0xFFFF9800).withValues(alpha: 0.28)
                    : Colors.black.withValues(alpha: 0.25),
                blurRadius: _isHovered ? 22 : 10,
                spreadRadius: _isHovered ? 1.0 : 0.0,
                offset: Offset(0, _isHovered ? 8 : 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Stack(
              fit: StackFit.expand,
              children: [
                // 1. Cover Image
                if (coverUrl.isNotEmpty)
                  CodexCachedImage(
                    imageUrl: coverUrl,
                    fit: BoxFit.cover,
                    errorWidget: Container(
                      color: CodexTokens.of(context).surfaceElevated,
                      child: Icon(
                        Icons.book,
                        size: 40,
                        color: CodexTokens.of(context).textMuted,
                      ),
                    ),
                  )
                else
                  Container(
                    color: CodexTokens.of(context).surfaceElevated,
                    child: Icon(
                      Icons.book,
                      size: 40,
                      color: CodexTokens.of(context).textMuted,
                    ),
                  ),

                // 2. Multi-Stop Gradient Scrim
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.15),
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.35),
                        Colors.black.withValues(alpha: 0.88),
                        Colors.black.withValues(alpha: 0.96),
                      ],
                      stops: const [0.0, 0.25, 0.55, 0.82, 1.0],
                    ),
                  ),
                ),

                // 3. Top Badges Row (Left: Originals, Duet, Interactive, Audio | Right: Completed, Custom)
                Positioned(
                  top: 8,
                  left: 8,
                  right: 8,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Left Badges Group
                      Wrap(
                        spacing: 4,
                        children: [
                          // A. Codex Originals Badge
                          if (isOriginal)
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.7),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.amber.withValues(alpha: 0.85),
                                  width: 1.2,
                                ),
                              ),
                              child: Image.asset(
                                'assets/images/logo1.png',
                                height: 13,
                                width: 13,
                                fit: BoxFit.contain,
                              ),
                            ),

                          // B. Duet Badge (Düet)
                          if (isDuet)
                            Container(
                              padding: const EdgeInsets.all(2),
                              width: 23,
                              height: 23,
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.7),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.orangeAccent.withValues(alpha: 0.85),
                                  width: 1.2,
                                ),
                              ),
                              child: ClipOval(
                                child: Image.asset(
                                  'assets/images/duet_badge_new.png',
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => const Icon(
                                    Icons.people_alt_rounded,
                                    size: 13,
                                    color: Colors.orangeAccent,
                                  ),
                                ),
                              ),
                            ),

                          // C. Interactive Badge
                          if (isInteractive)
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.7),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.orangeAccent.withValues(alpha: 0.85),
                                  width: 1.2,
                                ),
                              ),
                              child: const Icon(
                                Icons.account_tree_rounded,
                                color: Colors.white,
                                size: 12,
                              ),
                            ),

                          // D. Audio Badge
                          if (isAudio)
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.7),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.tealAccent.withValues(alpha: 0.85),
                                  width: 1.2,
                                ),
                              ),
                              child: const Icon(
                                Icons.headphones,
                                color: Colors.tealAccent,
                                size: 12,
                              ),
                            ),
                        ],
                      ),

                      // Right Badge (Completion)
                      if (isCompleted)
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.7),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.greenAccent.withValues(alpha: 0.85),
                              width: 1.2,
                            ),
                          ),
                          child: const Icon(
                            Icons.task_alt,
                            size: 12,
                            color: Colors.greenAccent,
                          ),
                        ),
                    ],
                  ),
                ),

                // 4. Center Hover Play/View Button
                AnimatedOpacity(
                  opacity: _isHovered ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 200),
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.orange.withValues(alpha: 0.9),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.auto_stories, color: Colors.white, size: 22),
                    ),
                  ),
                ),

                // 5. Bottom Info (Title, Author, Stats)
                Positioned(
                  bottom: 12,
                  left: 12,
                  right: 12,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 4),
                      if (author.isNotEmpty)
                        Text(
                          author,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.outfit(
                            color: Colors.white70,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.visibility_outlined, size: 12, color: Colors.orangeAccent),
                          const SizedBox(width: 4),
                          Text(
                            _formatCount(views),
                            style: const TextStyle(color: Colors.white70, fontSize: 10.5, fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(width: 10),
                          const Icon(Icons.favorite, size: 12, color: Colors.pinkAccent),
                          const SizedBox(width: 4),
                          Text(
                            _formatCount(likes),
                            style: const TextStyle(color: Colors.white70, fontSize: 10.5, fontWeight: FontWeight.w600),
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
    );
  }
}
