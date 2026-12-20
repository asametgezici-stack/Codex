import 'dart:ui';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/home_extended_providers.dart';
import '../../screens/story_detail_screen.dart';
import '../../theme/mobile_folio_theme.dart';
import '../../utils/category_helper.dart';
import '../../utils/firestore_constants.dart';
import '../common/codex_cached_image.dart';
import '../mobile/folio_bento.dart';

/// Full-width dark editorial Book of the Week magazine spotlight matching Web.
class BookOfTheWeekCard extends ConsumerWidget {
  final Function(BuildContext, String, Map<String, dynamic>)? onLongPress;

  const BookOfTheWeekCard({super.key, this.onLongPress});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final asyncBow = ref.watch(homeBookOfTheWeekProvider);

    return asyncBow.when(
      data: (story) {
        if (story == null) return const SizedBox.shrink();
        final storyId = (story['_id'] ?? story['id'] ?? '').toString();
        if (storyId.isEmpty) return const SizedBox.shrink();

        final title = (story['title'] ?? '').toString();
        final author =
            (story['realAuthorName'] ?? story['authorName'] ?? '').toString();
        final coverUrl =
            (story['coverUrl'] ?? FirestoreConstants.placeholderImage).toString();
        final summary = (story['summary'] ?? story['synopsis'] ?? '').toString();
        final cats =
            (story['categories'] as List?)?.map((e) => e.toString()).toList() ?? [];
        final primaryCat = cats.isNotEmpty ? cats.first : '';
        final stats = story['stats'] as Map<String, dynamic>? ?? {};
        final views = (stats['views'] as num?)?.toInt() ?? 0;
        final likes = (stats['likes'] as num?)?.toInt() ?? 0;
        final chapters = (stats['chapters'] as num?)?.toInt() ??
            (story['chapterCount'] as num?)?.toInt() ??
            0;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: GestureDetector(
            onTap: () {
              HapticFeedback.selectionClick();
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => StoryDetailScreen(
                    storyId: storyId,
                    storyTitle: title,
                    imageUrl: coverUrl,
                  ),
                ),
              );
            },
            onLongPress: () => onLongPress?.call(context, storyId, story),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF0E1016),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: const Color(0xFFFF623D).withValues(alpha: 0.3),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.26),
                    blurRadius: 22,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Stack(
                  children: [
                    if (coverUrl.isNotEmpty)
                      Positioned.fill(
                        child: Opacity(
                          opacity: 0.3,
                          child: ImageFiltered(
                            imageFilter: ImageFilter.blur(sigmaX: 26, sigmaY: 26),
                            child: CodexCachedImage(
                              imageUrl: coverUrl,
                              fit: BoxFit.cover,
                              memCacheWidth: 160,
                              memCacheHeight: 240,
                            ),
                          ),
                        ),
                      ),
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              const Color(0xFF0B0D12).withValues(alpha: 0.92),
                              const Color(0xFF141824).withValues(alpha: 0.85),
                              const Color(0xFF1C1214).withValues(alpha: 0.94),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Top Spotlight Pill Row
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFFFBBF24),
                                      Color(0xFFFF623D),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(7),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.workspace_premium_rounded,
                                      size: 13,
                                      color: Color(0xFF111110),
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      folioUpper(context, l10n.homeBookOfTheWeek),
                                      style: FolioTypography.mono(
                                        color: const Color(0xFF111110),
                                        fontSize: 9.5,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (primaryCat.isNotEmpty)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF3FA7B8)
                                        .withValues(alpha: 0.22),
                                    borderRadius: BorderRadius.circular(7),
                                    border: Border.all(
                                      color: const Color(0xFF3FA7B8)
                                          .withValues(alpha: 0.4),
                                    ),
                                  ),
                                  child: Text(
                                    CategoryHelper.getTranslatedCategory(
                                      context,
                                      primaryCat,
                                    ),
                                    style: FolioTypography.mono(
                                      color: const Color(0xFF8FE6F4),
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // 3D Bookplate Cover
                              Container(
                                width: 112,
                                height: 168,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(13),
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.22),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(alpha: 0.5),
                                      blurRadius: 14,
                                      offset: const Offset(-4, 8),
                                    ),
                                  ],
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(13),
                                  child: CodexCachedImage(
                                    imageUrl: coverUrl,
                                    fit: BoxFit.cover,
                                    memCacheWidth: 260,
                                    memCacheHeight: 390,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      title,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: FolioTypography.display(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w800,
                                        height: 1.15,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      author,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: FolioTypography.body(
                                        color: Colors.white.withValues(alpha: 0.72),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Wrap(
                                      spacing: 10,
                                      runSpacing: 4,
                                      children: [
                                        _statPill(
                                          Icons.visibility_rounded,
                                          _fmt(views),
                                          Colors.white70,
                                        ),
                                        _statPill(
                                          Icons.favorite_rounded,
                                          _fmt(likes),
                                          const Color(0xFFFF623D),
                                        ),
                                        if (chapters > 0)
                                          _statPill(
                                            Icons.menu_book_rounded,
                                            l10n.homeChaptersShort(chapters),
                                            const Color(0xFF3FA7B8),
                                          ),
                                      ],
                                    ),
                                    if (summary.isNotEmpty) ...[
                                      const SizedBox(height: 8),
                                      Text(
                                        summary,
                                        maxLines: 3,
                                        overflow: TextOverflow.ellipsis,
                                        style: FolioTypography.body(
                                          color: Colors.white.withValues(alpha: 0.78),
                                          fontSize: 11.5,
                                          height: 1.38,
                                        ),
                                      ),
                                    ],
                                    const SizedBox(height: 12),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 13,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFFF623D),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            l10n.startReading,
                                            style: FolioTypography.display(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          const SizedBox(width: 5),
                                          const Icon(
                                            Icons.arrow_forward_rounded,
                                            color: Colors.white,
                                            size: 14,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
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
          ),
        );
      },
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
    );
  }

  Widget _statPill(IconData icon, String text, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 11, color: color),
        const SizedBox(width: 3),
        Text(
          text,
          style: FolioTypography.mono(
            color: Colors.white.withValues(alpha: 0.85),
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  String _fmt(int n) {
    if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return '$n';
  }
}
