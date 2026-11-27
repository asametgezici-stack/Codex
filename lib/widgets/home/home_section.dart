import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'cinematic_poster_card.dart';
import '../../screens/story_detail_screen.dart';
import '../skeleton/skeleton_loaders.dart';
import '../../utils/firestore_constants.dart';

class HomeSection extends StatelessWidget {
  final String title;
  final Future<List<Map<String, dynamic>>> future;
  final Color headerColor;
  final double dynamicWidth;
  final Function(BuildContext, String, Map<String, dynamic>) onLongPress;
  final bool excludeAdultContent;

  const HomeSection({
    super.key,
    required this.title,
    required this.future,
    required this.headerColor,
    required this.dynamicWidth,
    required this.onLongPress,
    this.excludeAdultContent = true, // Default: exclude adult content
  });

  @override
  Widget build(BuildContext context) {
    double sectionHeight =
        (dynamicWidth * 1.5) + 65; // Height for 2:3 poster + Title/Author space
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Row(children: [
              Text(title,
                  style: GoogleFonts.outfit(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                      color: headerColor)),
              const SizedBox(width: 8),
              if (title == AppLocalizations.of(context)!.codexOriginals ||
                  title == AppLocalizations.of(context)!.completedStories ||
                  title == AppLocalizations.of(context)!.fromYourVoice)
                Icon(
                    title == AppLocalizations.of(context)!.codexOriginals
                        ? Icons.verified_rounded
                        : (title ==
                                AppLocalizations.of(context)!.completedStories
                            ? Icons.check_circle_rounded
                            : Icons.headset_rounded),
                    color: title == AppLocalizations.of(context)!.codexOriginals
                        ? Colors.blueAccent
                        : (title ==
                                AppLocalizations.of(context)!.completedStories
                            ? Colors.greenAccent
                            : Colors.orangeAccent),
                    size: 18),
            ])),
        // Gradient accent line
        Container(
          height: 2,
          margin: const EdgeInsets.only(left: 16, right: 80, bottom: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(1),
            gradient: LinearGradient(
              colors: [
                Colors.orange.withValues(alpha: 0.5),
                Colors.transparent,
              ],
            ),
          ),
        ),
        SizedBox(
            height: sectionHeight,
            child: FutureBuilder<List<Map<String, dynamic>>>(
                future: future,
                builder: (context, snapshot) =>
                    _buildHorizontalList(context, snapshot))),
      ],
    );
  }

  Widget _buildHorizontalList(
      BuildContext context, AsyncSnapshot<List<Map<String, dynamic>>> snapshot) {
    final l10n = AppLocalizations.of(context)!;
    if (snapshot.connectionState == ConnectionState.waiting &&
        !snapshot.hasData) {
      return _buildShimmerList(context);
    }
    
    if (snapshot.hasError) {
      debugPrint("🔴 HomeSection Error: ${snapshot.error}");
      return Container(
        height: 150,
        alignment: Alignment.center,
        child: Text(l10n.hataSnapshoterror, style: const TextStyle(color: Colors.red)),
      );
    }

    if (!snapshot.hasData || snapshot.data!.isEmpty) {
      return Container(
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.only(left: 16),
          child:
              Text(l10n.noStories, style: const TextStyle(color: Colors.grey)));
    }

    // Filter out adult content if excludeAdultContent is true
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
          child:
              Text(l10n.noStories, style: const TextStyle(color: Colors.grey)));
    }

    return ListView.builder(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.only(left: 16),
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
                          storyId: docId))),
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
