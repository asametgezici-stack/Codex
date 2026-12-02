import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import '../../screens/story_detail_screen.dart';
import '../../theme/mobile_folio_theme.dart';
import '../../utils/firestore_constants.dart';
import '../mobile/folio_bento.dart';
import '../skeleton/skeleton_loaders.dart';
import 'cinematic_poster_card.dart';

/// Neo-Swiss horizontal showcase rail using [FolioSectionHeader] and
/// [CinematicPosterCard], preserving adult filtering & long-press preview.
class HomeSection extends StatelessWidget {
  final String title;
  final Future<List<Map<String, dynamic>>> future;
  final Color headerColor;
  final double dynamicWidth;
  final Function(BuildContext, String, Map<String, dynamic>) onLongPress;
  final bool excludeAdultContent;
  final String? indexTag;

  const HomeSection({
    super.key,
    required this.title,
    required this.future,
    required this.headerColor,
    required this.dynamicWidth,
    required this.onLongPress,
    this.excludeAdultContent = true,
    this.indexTag,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;
    final double sectionHeight = (dynamicWidth * 1.5) + 66;

    Color accent = t.signalCoral;
    if (title == l10n.codexOriginals) {
      accent = t.petrolTeal;
    } else if (title == l10n.completedStories) {
      accent = t.statusSuccess;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FolioSectionHeader(
          indexTag: indexTag,
          title: title,
          accentColor: accent,
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: sectionHeight,
          child: FutureBuilder<List<Map<String, dynamic>>>(
            future: future,
            builder: (context, snapshot) =>
                _buildHorizontalList(context, snapshot, t),
          ),
        ),
      ],
    );
  }

  Widget _buildHorizontalList(
    BuildContext context,
    AsyncSnapshot<List<Map<String, dynamic>>> snapshot,
    FolioTokens t,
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
              isDuet: data['coAuthorIds'] != null &&
                  data['coAuthorIds'] is List &&
                  (data['coAuthorIds'] as List).isNotEmpty,
              coAuthorNames: List<String>.from(data['coAuthorNames'] ?? []),
              hasAudio: (data['podcast'] is Map)
                  ? (data['podcast']['isEnabled'] ?? false)
                  : false,
              isInteractive: data['storyFormat'] == 'interactive',
              chapterCount:
                  data['chapterCount'] ?? data['totalChapters'] ?? 0,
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
