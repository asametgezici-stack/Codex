import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/home_extended_providers.dart';
import '../../screens/discover_feed_screen.dart';
import '../../screens/story_detail_screen.dart';
import '../../theme/mobile_folio_theme.dart';
import '../common/codex_cached_image.dart';
import '../mobile/folio_bento.dart';

/// Live Cody's 9:16 visual quote mini-reels strip matching Web's CodysReelsStrip.
class CodysMiniReelsStrip extends ConsumerWidget {
  const CodysMiniReelsStrip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final teasersAsync = ref.watch(homeTeasersProvider);

    return teasersAsync.when(
      data: (teasers) {
        if (teasers.isEmpty) return const SizedBox.shrink();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FolioSectionHeader(
              title: l10n.homeCodysReelsTitle,
              accentColor: t.signalCoral,
              actionLabel: l10n.explore,
              onActionTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const DiscoverFeedScreen()),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, top: 3, bottom: 12),
              child: Text(
                l10n.homeCodysReelsSub,
                style: FolioTypography.body(color: t.inkSecondary, fontSize: 12),
              ),
            ),
            SizedBox(
              height: 242,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                physics: const BouncingScrollPhysics(),
                itemCount: teasers.length + 1,
                separatorBuilder: (_, __) => const SizedBox(width: 11),
                itemBuilder: (context, index) {
                  if (index == teasers.length) {
                    return _buildEndCtaCard(context, l10n);
                  }
                  final item = teasers[index];
                  final storyId = (item['storyId'] ?? '').toString();
                  final storyTitle = (item['storyTitle'] ?? '').toString();
                  final authorName = (item['authorName'] ?? '').toString();
                  final coverUrl =
                      (item['backgroundImageUrl'] ?? item['coverUrl'] ?? '')
                          .toString();
                  final quote = (item['teaserText'] ??
                          item['quoteText'] ??
                          item['text'] ??
                          '')
                      .toString()
                      .trim();
                  final likes = (item['likesCount'] as num?)?.toInt() ?? 0;

                  return GestureDetector(
                    onTap: () {
                      HapticFeedback.selectionClick();
                      if (storyId.isNotEmpty) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => StoryDetailScreen(
                              storyId: storyId,
                              storyTitle: storyTitle,
                              imageUrl: coverUrl,
                            ),
                          ),
                        );
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const DiscoverFeedScreen(),
                          ),
                        );
                      }
                    },
                    child: Container(
                      width: 164,
                      decoration: BoxDecoration(
                        color: const Color(0xFF101218),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.14),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.22),
                            blurRadius: 14,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            if (coverUrl.isNotEmpty)
                              Opacity(
                                opacity: 0.44,
                                child: CodexCachedImage(
                                  imageUrl: coverUrl,
                                  fit: BoxFit.cover,
                                  memCacheWidth: 260,
                                  memCacheHeight: 400,
                                ),
                              ),
                            DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.black.withValues(alpha: 0.62),
                                    Colors.black.withValues(alpha: 0.54),
                                    Colors.black.withValues(alpha: 0.92),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 6,
                                          vertical: 2.5,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFFF623D),
                                          borderRadius:
                                              BorderRadius.circular(5),
                                        ),
                                        child: Text(
                                          folioUpper(context, l10n.codyTitle),
                                          style: FolioTypography.mono(
                                            color: Colors.white,
                                            fontSize: 8.5,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ),
                                      if (likes > 0)
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(
                                              Icons.favorite_rounded,
                                              size: 11,
                                              color: Color(0xFFFF623D),
                                            ),
                                            const SizedBox(width: 2),
                                            Text(
                                              '$likes',
                                              style: FolioTypography.mono(
                                                color: Colors.white,
                                                fontSize: 9.5,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                          ],
                                        ),
                                    ],
                                  ),
                                  Expanded(
                                    child: Center(
                                      child: Text(
                                        '"$quote"',
                                        maxLines: 5,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12.5,
                                          fontStyle: FontStyle.italic,
                                          height: 1.38,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.only(top: 8),
                                    decoration: BoxDecoration(
                                      border: Border(
                                        top: BorderSide(
                                          color:
                                              Colors.white.withValues(alpha: 0.16),
                                        ),
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          storyTitle.isNotEmpty
                                              ? storyTitle
                                              : l10n.codyTitle,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: FolioTypography.display(
                                            color: Colors.white,
                                            fontSize: 11.5,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        if (authorName.isNotEmpty)
                                          Text(
                                            authorName,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: FolioTypography.body(
                                              color: Colors.white
                                                  .withValues(alpha: 0.65),
                                              fontSize: 10,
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
                },
              ),
            ),
          ],
        );
      },
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
    );
  }

  Widget _buildEndCtaCard(BuildContext context, AppLocalizations l10n) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const DiscoverFeedScreen()),
        );
      },
      child: Container(
        width: 148,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFFF623D), Color(0xFFB83214)],
          ),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 44,
              width: 44,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.local_fire_department_rounded,
                color: Colors.white,
                size: 24,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              l10n.codyTitle,
              style: FolioTypography.display(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.25),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.seeAll,
                    style: FolioTypography.body(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.arrow_forward_rounded,
                    color: Colors.white,
                    size: 13,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
