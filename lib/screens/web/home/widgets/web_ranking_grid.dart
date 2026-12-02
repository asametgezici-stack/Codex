import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../theme/app_theme.dart';
import '../../../../widgets/skeleton/skeleton_loaders.dart';
import '../../story_detail/web_story_detail_screen.dart';
import '../../../../utils/web_url_helper.dart';
import '../../../../utils/category_helper.dart';

class WebRankingGrid extends StatelessWidget {
  final Future<List<Map<String, dynamic>>> future;
  final String? title;

  const WebRankingGrid({
    super.key,
    required this.future,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final headerColor = CodexTokens.of(context).textPrimary;

    return FutureBuilder<List<Map<String, dynamic>>>(
      future: future,
      builder: (context, snapshot) {
        if (!snapshot.hasData && snapshot.connectionState == ConnectionState.waiting) {
          return const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: SearchResultSkeleton(count: 4),
          );
        }

        final stories = (snapshot.data ?? []).take(10).toList();
        if (stories.isEmpty) return const SizedBox.shrink();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [Colors.orange, Colors.deepOrange]),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.leaderboard_rounded, color: Colors.white, size: 16),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    title ?? l10n.enCokOkunan10Hikaye,
                    style: GoogleFonts.outfit(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: headerColor,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.orange.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.orange.withValues(alpha: 0.3)),
                    ),
                    child: Text(l10n.haftaninEnIyileri, style: GoogleFonts.outfit(
                        color: Colors.orange,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // 2-Column Responsive Grid on Desktop
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth > 700;
                  final leftCol = <Map<String, dynamic>>[];
                  final rightCol = <Map<String, dynamic>>[];

                  for (int i = 0; i < stories.length; i++) {
                    if (i % 2 == 0) {
                      leftCol.add(stories[i]);
                    } else {
                      rightCol.add(stories[i]);
                    }
                  }

                  if (!isWide) {
                    return Column(
                      children: List.generate(stories.length, (index) {
                        return _RankingItem(
                          rank: index + 1,
                          story: stories[index],
                          isDark: isDark,
                        );
                      }),
                    );
                  }

                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          children: List.generate(leftCol.length, (i) {
                            return _RankingItem(
                              rank: (i * 2) + 1,
                              story: leftCol[i],
                              isDark: isDark,
                            );
                          }),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          children: List.generate(rightCol.length, (i) {
                            return _RankingItem(
                              rank: (i * 2) + 2,
                              story: rightCol[i],
                              isDark: isDark,
                            );
                          }),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
          ],
        );
      },
    );
  }
}

class _RankingItem extends StatefulWidget {
  final int rank;
  final Map<String, dynamic> story;
  final bool isDark;

  const _RankingItem({
    required this.rank,
    required this.story,
    required this.isDark,
  });

  @override
  State<_RankingItem> createState() => _RankingItemState();
}

class _RankingItemState extends State<_RankingItem> {
  bool _isHovered = false;

  void _openStory(BuildContext context) {
    final storyId = widget.story['_id'] ?? widget.story['id'] ?? widget.story['storyId'] ?? widget.story['docId'] ?? '';
    if (storyId.isEmpty) return;
    final title = widget.story['title'] ?? '';
    final cover = widget.story['coverUrl'] ?? '';

    WebUrlHelper.setUrl('/story?id=$storyId&title=${Uri.encodeComponent(title)}');
    WebUrlHelper.setTitle(title.isNotEmpty ? '$title - Codex' : 'Codex');

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (c) => WebStoryDetailScreen(
          storyId: storyId,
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
    final rawCover = widget.story['coverUrl'] ?? widget.story['img'] ?? widget.story['coverImage'] ?? widget.story['imageUrl'] ?? '';
    final coverUrl = (rawCover is String &&
            rawCover.trim().isNotEmpty &&
            rawCover.startsWith('http') &&
            !rawCover.contains('picsum.photos'))
        ? rawCover.trim()
        : '';
    final title = widget.story['title'] ?? l10n.untitledStory;
    final author = widget.story['authorName'] ?? '';
    final stats = widget.story['stats'] as Map<String, dynamic>? ?? {};
    final views = stats['views'] ?? 0;
    final categories = (widget.story['categories'] as List<dynamic>?)?.cast<String>() ?? [];
    final category = categories.isNotEmpty ? categories.first : "";
    final authorId = widget.story['authorId'] ?? '';

    final isOriginal = widget.story['isOriginal'] == true || authorId == 'codex_library_official';
    final isDuet = widget.story['coAuthorIds'] != null && (widget.story['coAuthorIds'] as List).isNotEmpty;
    final isInteractive = widget.story['storyFormat'] == 'interactive';
    final isAudio = widget.story['hasAudio'] == true || widget.story['isAudio'] == true || widget.story['audioUrl'] != null;

    final t = CodexTokens.of(context);
    final isTop3 = widget.rank <= 3;
    final rankColor = widget.rank == 1
        ? const Color(0xFFFFB800)
        : widget.rank == 2
            ? const Color(0xFFE0E0E0)
            : widget.rank == 3
                ? const Color(0xFFCD7F32)
                : t.textMuted;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _openStory(context),
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: _isHovered ? t.surfaceElevated : t.surfaceCard,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: _isHovered ? t.accentPrimary.withValues(alpha: 0.45) : t.borderSubtle,
            ),
          ),
          child: Row(
            children: [
              // Stylized Rank Number
              SizedBox(
                width: 44,
                child: Text(
                  widget.rank < 10 ? "0${widget.rank}" : "${widget.rank}",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: rankColor,
                    shadows: isTop3
                        ? [
                            Shadow(
                              color: rankColor.withValues(alpha: 0.5),
                              blurRadius: 10,
                            ),
                          ]
                        : null,
                  ),
                ),
              ),
              const SizedBox(width: 8),

              // Thumbnail Cover with Badges
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: coverUrl.isNotEmpty
                        ? Image.network(
                            coverUrl,
                            width: 54,
                            height: 76,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              width: 54,
                              height: 76,
                              color: Colors.grey[800],
                              child: const Icon(Icons.book, size: 22, color: Colors.white38),
                            ),
                          )
                        : Container(
                            width: 54,
                            height: 76,
                            color: Colors.grey[800],
                            child: const Icon(Icons.book, size: 22, color: Colors.white38),
                          ),
                  ),
                  if (isOriginal || isDuet || isInteractive || isAudio)
                    Positioned(
                      top: 3,
                      left: 3,
                      child: Row(
                        children: [
                          if (isOriginal)
                            Container(
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.7),
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.amber, width: 1),
                              ),
                              child: Image.asset('assets/images/logo1.png', height: 10, width: 10),
                            ),
                          if (isDuet)
                            Container(
                              margin: const EdgeInsets.only(left: 2),
                              padding: const EdgeInsets.all(1),
                              width: 16,
                              height: 16,
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.7),
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.orangeAccent, width: 1),
                              ),
                              child: ClipOval(
                                child: Image.asset(
                                  'assets/images/duet_badge_new.png',
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => const Icon(Icons.people, size: 9, color: Colors.orangeAccent),
                                ),
                              ),
                            ),
                          if (isInteractive)
                            Container(
                              margin: const EdgeInsets.only(left: 2),
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.7),
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.cyanAccent, width: 1),
                              ),
                              child: const Icon(Icons.alt_route_rounded, size: 8, color: Colors.cyanAccent),
                            ),
                        ],
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 14),

              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        if (category.isNotEmpty)
                          Text(
                            CategoryHelper.getTranslatedCategoryWithL10n(l10n, category).toUpperCase(),
                            style: GoogleFonts.outfit(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Colors.orange,
                            ),
                          ),
                        if (isDuet) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                            decoration: BoxDecoration(
                              color: Colors.orange.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(color: Colors.orangeAccent.withValues(alpha: 0.4)),
                            ),
                            child: Text(l10n.badgeDuet, style: GoogleFonts.outfit(
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                                color: Colors.orangeAccent,
                              ),
                            ),
                          ),
                        ],
                        if (isOriginal) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                            decoration: BoxDecoration(
                              color: Colors.amber.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(color: Colors.amber.withValues(alpha: 0.4)),
                            ),
                            child: Text(
                              l10n.badgeOriginal,
                              style: GoogleFonts.outfit(
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                                color: Colors.amber,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.outfit(
                        fontSize: 14.5,
                        fontWeight: FontWeight.bold,
                        color: widget.isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      author,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        color: widget.isDark ? Colors.white60 : Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.visibility_outlined, size: 12, color: Colors.orange.shade300),
                        const SizedBox(width: 4),
                        Text(
                          "${_formatCount(views)} ${l10n.readsCountSuffix}",
                          style: TextStyle(
                            fontSize: 11,
                            color: widget.isDark ? Colors.white54 : Colors.black45,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Chevron / Play on Hover
              Icon(
                Icons.chevron_right_rounded,
                color: _isHovered ? Colors.orange : (widget.isDark ? Colors.white24 : Colors.black26),
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
