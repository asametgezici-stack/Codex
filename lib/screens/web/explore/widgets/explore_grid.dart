import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../theme/app_theme.dart';
import '../../../../widgets/poster_card.dart';
import '../../story_detail/web_story_detail_screen.dart';
import '../../../../utils/web_url_helper.dart';

class ExploreGrid extends StatelessWidget {
  final List<DocumentSnapshot> stories;
  final bool shrinkWrap;

  const ExploreGrid({super.key, required this.stories, this.shrinkWrap = false});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = CodexTokens.of(context);
    if (stories.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off_rounded, size: 64, color: t.textMuted),
            const SizedBox(height: 16),
            Text(l10n.noResultsFound, style: GoogleFonts.outfit(color: t.textSecondary, fontSize: 18)),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      shrinkWrap: shrinkWrap,
      physics: shrinkWrap ? const NeverScrollableScrollPhysics() : const BouncingScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 220,
        childAspectRatio: 0.65,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
      ),
      itemCount: stories.length,
      itemBuilder: (context, index) {
        final doc = stories[index];
        final data = doc.data() as Map<String, dynamic>;
        final stats = data['stats'] as Map<String, dynamic>? ?? {};

        return GestureDetector(
          onTap: () {
            final title = data['title'] ?? "";
            WebUrlHelper.setUrl('/story?id=${doc.id}&title=${Uri.encodeComponent(title)}');
            WebUrlHelper.setTitle(title.isNotEmpty ? '$title - Codex' : 'Codex');
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (c) => WebStoryDetailScreen(
                  storyTitle: title,
                  imageUrl: data['coverUrl'] ?? "",
                  storyId: doc.id,
                ),
              ),
            ).then((_) {
              WebUrlHelper.setUrl('/explore');
              WebUrlHelper.setTitle("${l10n.kesfetCodex}");
            });
          },
          child: PosterCard(
            title: data['title'] ?? "",
            authorName: data['authorName'] ?? "",
            imageUrl: data['coverUrl'] ?? "",
            viewCount: stats['views'] ?? 0,
            voteCount: stats['likes'] ?? 0,
            isCompleted: data['isCompleted'] ?? false,
            isOriginal: data['isOriginal'] ?? false,
            isCodexLibrary: data['isCodexLibrary'] ?? (data['authorId'] == 'codex_library_official'),
            isDuet: data['coAuthorIds'] != null && 
                    data['coAuthorIds'] is List &&
                    (data['coAuthorIds'] as List).isNotEmpty,
            coAuthorNames: List<String>.from(data['coAuthorNames'] ?? []),
            hasAudio: (data['podcast'] is Map) ? (data['podcast']['isEnabled'] ?? false) : false,
            isInteractive: data['storyFormat'] == 'interactive',
          ),
        );
      },
    );
  }
}
