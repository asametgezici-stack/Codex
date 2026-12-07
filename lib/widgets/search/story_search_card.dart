import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../utils/co_author_helper.dart';
import '../../theme/mobile_folio_theme.dart';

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
    final t = context.folio;
    final stats = data['stats'] as Map<String, dynamic>? ?? {};
    final int viewCount = stats['views'] ?? 0;
    final String authorName = data['realAuthorName'] ??
        data['authorName'] ??
        (l10n?.author ?? 'Author');
    final String coverUrl = data['coverUrl'] ?? '';
    final String title = data['title'] ?? (l10n?.untitledStory ?? 'Untitled');

    final Timestamp? publishedDate = data['publishedDate'] as Timestamp?;
    bool isNew = false;
    if (publishedDate != null) {
      isNew = DateTime.now().difference(publishedDate.toDate()).inHours <= 24;
    }
    final bool isTrending =
        (stats['trendingScore'] ?? 0) > 50 || viewCount >= 1000;
    final bool isDuet = CoAuthorHelper.isCoAuthored(data);
    final bool isInteractive = data['storyFormat'] == 'interactive';
    final bool hasAudio =
        (data['podcast'] is Map) ? (data['podcast']['isEnabled'] ?? false) : false;
    final List<String> coAuthorNames =
        CoAuthorHelper.parseCoAuthorNamesList(data['coAuthorNames']);
    final bestTagRank = data['bestTagRank'] is Map
        ? Map<String, dynamic>.from(data['bestTagRank'] as Map)
        : null;
    final int? topRankNum = (bestTagRank?['rank'] as num?)?.toInt();
    final String topRankLabel = (bestTagRank?['label'] ?? bestTagRank?['tag'] ?? '')
        .toString()
        .trim();
    final bool showTagRank =
        topRankNum != null && topRankNum > 0 && topRankNum <= 25 && topRankLabel.isNotEmpty;

    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: Container(
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius + 2),
          border: Border.all(
            color: t.borderSubtle,
            width: FolioMetrics.hairline,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius + 2),
          child: Stack(
            fit: StackFit.expand,
            children: [
              (coverUrl.startsWith('http') &&
                      !coverUrl.contains('picsum.photos'))
                  ? CachedNetworkImage(
                      imageUrl: coverUrl,
                      fit: BoxFit.cover,
                      memCacheWidth: 300,
                      placeholder: (c, url) =>
                          Container(color: t.surfaceElevated),
                      errorWidget: (c, url, e) =>
                          Container(color: t.surfaceElevated),
                    )
                  : Container(
                      color: t.surfaceElevated,
                      child: Icon(
                        Icons.menu_book_rounded,
                        color: t.inkMuted,
                        size: 32,
                      ),
                    ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.12),
                        Colors.black.withValues(alpha: 0.90),
                      ],
                      stops: const [0.46, 0.68, 1.0],
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 9,
                right: 9,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (isTrending)
                          _techBadge(Icons.local_fire_department_rounded, t.signalCoral),
                        if (isTrending && isNew) const SizedBox(width: 4),
                        if (isNew)
                          _techBadge(Icons.fiber_new_rounded, t.statusSuccess),
                      ],
                    ),
                    if (data['isCompleted'] == true) ...[
                      const SizedBox(height: 4),
                      _techBadge(Icons.check_rounded, t.statusSuccess),
                    ],
                  ],
                ),
              ),
              Positioned(
                top: 9,
                left: 9,
                child: Row(
                  children: [
                    if (data['isOriginal'] == true ||
                        data['isCodexLibrary'] == true)
                      Container(
                        margin: const EdgeInsets.only(right: 4),
                        padding: const EdgeInsets.all(3.5),
                        decoration: BoxDecoration(
                          color: t.contrastBlock.withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(
                            FolioMetrics.innerRadius,
                          ),
                          border: Border.all(
                            color: data['isCodexLibrary'] == true
                                ? t.petrolTeal
                                : t.signalCoral,
                            width: 1.0,
                          ),
                        ),
                        child: Image.asset(
                          'assets/images/logo1.png',
                          height: 12,
                          width: 12,
                          fit: BoxFit.contain,
                        ),
                      ),
                    if (hasAudio) _techBadge(Icons.headphones_rounded, t.petrolTeal),
                    if (isInteractive)
                      _techBadge(Icons.alt_route_rounded, t.signalCoral),
                    if (isDuet)
                      Container(
                        margin: const EdgeInsets.only(left: 4),
                        padding: const EdgeInsets.all(2),
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.72),
                          borderRadius: BorderRadius.circular(
                            FolioMetrics.innerRadius,
                          ),
                          border: Border.all(color: t.petrolTeal, width: 1.0),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: Image.asset(
                            'assets/images/duet_badge_new.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Positioned(
                bottom: 11,
                left: 11,
                right: 11,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (showTagRank) ...[
                      Container(
                        margin: const EdgeInsets.only(bottom: 5),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: t.signalCoral.withValues(alpha: 0.92),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          '#$topRankNum #$topRankLabel',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: FolioTypography.mono(
                            color: Colors.white,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: FolioTypography.display(
                        color: Colors.white,
                        fontSize: 14,
                        letterSpacing: -0.25,
                        height: 1.15,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      authorName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FolioTypography.body(
                        color: Colors.white70,
                        fontSize: 11,
                      ),
                    ),
                    if (coAuthorNames.isNotEmpty)
                      ...coAuthorNames.take(1).map(
                            (name) => Text(
                              name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: FolioTypography.body(
                                color: Colors.white54,
                                fontSize: 10,
                              ),
                            ),
                          ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2.5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.65),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.visibility_rounded,
                            size: 11,
                            color: t.signalCoral,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _formatCount(viewCount),
                            style: FolioTypography.mono(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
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

  Widget _techBadge(IconData icon, Color accent) {
    return Container(
      margin: const EdgeInsets.only(right: 4),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
        border: Border.all(color: accent, width: 1.0),
      ),
      child: Icon(icon, size: 12, color: Colors.white),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return count.toString();
  }
}
