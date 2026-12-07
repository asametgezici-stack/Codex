import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import '../../screens/story_detail_screen.dart';
import '../../theme/mobile_folio_theme.dart';
import '../../utils/firestore_constants.dart';
import '../mobile/folio_bento.dart';
import '../skeleton/skeleton_loaders.dart';
import '../../utils/co_author_helper.dart';
import 'cinematic_poster_card.dart';

/// Neo-Swiss horizontal showcase rail using [FolioSectionHeader] and
/// [CinematicPosterCard], preserving adult filtering & long-press preview.
class HomeSection extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Future<List<Map<String, dynamic>>> future;
  final Color headerColor;
  final double dynamicWidth;
  final Function(BuildContext, String, Map<String, dynamic>) onLongPress;
  final bool excludeAdultContent;
  final String? indexTag;
  final String variant; // 'light' | 'dark' | 'petrol'
  final VoidCallback? onSeeAll;
  final bool hideWhenEmpty;

  const HomeSection({
    super.key,
    required this.title,
    this.subtitle,
    required this.future,
    required this.headerColor,
    required this.dynamicWidth,
    required this.onLongPress,
    this.excludeAdultContent = true,
    this.indexTag,
    this.variant = 'light',
    this.onSeeAll,
    this.hideWhenEmpty = false,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;
    final double sectionHeight = (dynamicWidth * 1.5) + 66;
    final bool isDarkStage = variant == 'dark' || variant == 'petrol';

    Color accent = variant == 'petrol' ? const Color(0xFF3FA7B8) : t.signalCoral;
    if (title == l10n.codexOriginals) {
      accent = t.petrolTeal;
    } else if (title == l10n.completedStories) {
      accent = t.statusSuccess;
    }

    return FutureBuilder<List<Map<String, dynamic>>>(
      future: future,
      builder: (context, snapshot) {
        if (hideWhenEmpty &&
            snapshot.connectionState != ConnectionState.waiting &&
            (!snapshot.hasData || snapshot.data!.isEmpty)) {
          return const SizedBox.shrink();
        }

        final content = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isDarkStage)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 5,
                      height: 20,
                      decoration: BoxDecoration(
                        color: accent,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: FolioTypography.display(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.35,
                            ),
                          ),
                          if (subtitle != null && subtitle!.isNotEmpty)
                            Text(
                              subtitle!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: FolioTypography.body(
                                color: Colors.white.withValues(alpha: 0.68),
                                fontSize: 12,
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (onSeeAll != null)
                      GestureDetector(
                        onTap: onSeeAll,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(9),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.16),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                l10n.seeAll,
                                style: FolioTypography.body(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Icon(
                                Icons.arrow_forward_rounded,
                                size: 13,
                                color: accent,
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              )
            else ...[
              FolioSectionHeader(
                indexTag: indexTag,
                title: title,
                accentColor: accent,
                actionLabel: onSeeAll != null ? l10n.seeAll : null,
                onActionTap: onSeeAll,
              ),
              if (subtitle != null && subtitle!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(left: 26, right: 16, top: 3),
                  child: Text(
                    subtitle!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: FolioTypography.body(
                      color: t.inkSecondary,
                      fontSize: 12,
                    ),
                  ),
                ),
            ],
            const SizedBox(height: 12),
            SizedBox(
              height: sectionHeight,
              child: _buildHorizontalList(context, snapshot, t, isDarkStage),
            ),
          ],
        );

        if (!isDarkStage) return content;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 18),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: variant == 'petrol'
                    ? const [
                        Color(0xFF07232E),
                        Color(0xFF0C3647),
                        Color(0xFF091B25),
                      ]
                    : const [
                        Color(0xFF0F1117),
                        Color(0xFF161A24),
                        Color(0xFF101218),
                      ],
              ),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: variant == 'petrol'
                    ? const Color(0xFF3FA7B8).withValues(alpha: 0.28)
                    : Colors.white.withValues(alpha: 0.12),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.22),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: content,
          ),
        );
      },
    );
  }

  Widget _buildHorizontalList(
    BuildContext context,
    AsyncSnapshot<List<Map<String, dynamic>>> snapshot,
    FolioTokens t,
    bool isDarkStage,
  ) {
    final l10n = AppLocalizations.of(context)!;
    if (snapshot.connectionState == ConnectionState.waiting &&
        !snapshot.hasData) {
      return _buildShimmerList(context);
    }

    if (snapshot.hasError) {
      return Container(
        height: 150,
        alignment: Alignment.center,
        child: Text(
          l10n.error(snapshot.error.toString()),
          style: FolioTypography.body(color: t.statusDanger),
        ),
      );
    }

    if (!snapshot.hasData || snapshot.data!.isEmpty) {
      return Container(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.only(left: 16),
        child: Text(
          l10n.noStories,
          style: FolioTypography.body(color: t.inkMuted),
        ),
      );
    }

    final docs = excludeAdultContent
        ? snapshot.data!.where((data) {
            final categories = (data['categories'] as List?)
                    ?.map((e) => e.toString())
                    .toList() ??
                [];
            return !categories.contains('Yetişkin');
          }).toList()
        : snapshot.data!;

    if (docs.isEmpty) {
      return Container(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.only(left: 16),
        child: Text(
          l10n.noStories,
          style: FolioTypography.body(color: t.inkMuted),
        ),
      );
    }

    return ListView.builder(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.only(left: 16, right: 8),
      physics: const BouncingScrollPhysics(),
      itemCount: docs.length,
      itemBuilder: (context, index) {
        final data = docs[index];
        final docId = data['_id'] as String? ?? '';
        final stats = data['stats'] as Map<String, dynamic>? ?? {};

        return Container(
          width: dynamicWidth,
          margin: const EdgeInsets.only(right: 12),
          child: Hero(
            tag: 'hero_section_${title}_$docId',
            child: CinematicPosterCard(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (c) => StoryDetailScreen(
                    storyTitle: data['title'] ?? '',
                    imageUrl: data['coverUrl'] ??
                        FirestoreConstants.placeholderImage,
                    storyId: docId,
                  ),
                ),
              ),
              onLongPress: () => onLongPress(context, docId, data),
              title: data['title'] ?? '',
              authorName: data['realAuthorName'] ??
                  data['authorName'] ??
                  'Anonymous',
              imageUrl:
                  data['coverUrl'] ?? FirestoreConstants.placeholderImage,
              viewCount: stats['views'] ?? 0,
              commentCount: stats['comments'] ?? 0,
              voteCount: stats['likes'] ?? 0,
              isCompleted: data['isCompleted'] ?? false,
              isOriginal: data['isOriginal'] ?? false,
              isCodexLibrary: data['isCodexLibrary'] ??
                  (data['authorId'] == 'codex_library_official'),
              isDuet: CoAuthorHelper.isCoAuthored(data),
              coAuthorNames:
                  CoAuthorHelper.parseCoAuthorNamesList(data['coAuthorNames']),
              hasAudio: data['hasAudio'] == true ||
                  ((data['podcast'] is Map)
                      ? (data['podcast']['isEnabled'] ?? false)
                      : false),
              isInteractive: data['storyFormat'] == 'interactive',
              isDarkSurface: isDarkStage,
              chapterCount:
                  stats['chapters'] ?? data['chapterCount'] ?? data['totalChapters'] ?? 0,
            ),
          ),
        );
      },
    );
  }

  Widget _buildShimmerList(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.only(left: 16),
      itemCount: 4,
      itemBuilder: (context, index) {
        return Container(
          width: dynamicWidth,
          margin: const EdgeInsets.only(right: 12),
          child: const StoryCardSkeleton(),
        );
      },
    );
  }
}
