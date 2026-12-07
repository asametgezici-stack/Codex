import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../mobile/folio_buttons.dart';
import '../../../utils/co_author_helper.dart';
import '../../poster_card.dart';
import '../../../screens/story_detail_screen.dart';
import '../../../screens/create_story_screen.dart';

class MyStoriesTab extends StatelessWidget {
  final String userId;

  const MyStoriesTab({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;
    final bool isOwner = currentUserId == userId;

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('stories')
          .where(Filter.or(
            Filter('authorId', isEqualTo: userId),
            Filter('coAuthorIds', arrayContains: userId),
          ))
          .orderBy('publishedDate', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final docs = (snapshot.data?.docs ?? []).where((doc) {
          final data = doc.data() as Map<String, dynamic>?;
          return data != null && data['isPublished'] == true;
        }).toList();

        if (docs.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.auto_stories_outlined,
                      size: 64,
                      color: isDark
                          ? Colors.white.withValues(alpha: 0.12)
                          : Colors.black.withValues(alpha: 0.12)),
                  const SizedBox(height: 16),
                  Text(
                    l10n.noStoriesYet,
                    style: GoogleFonts.outfit(color: Colors.grey, fontSize: 16),
                  ),
                  if (isOwner) ...[
                    const SizedBox(height: 16),
                    if (!kIsWeb)
                      FolioTactileButton(
                        label: l10n.createNewStory,
                        leadingIcon: Icons.add_rounded,
                        height: 42,
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const CreateStoryScreen()),
                        ),
                      )
                    else
                      ElevatedButton.icon(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const CreateStoryScreen()),
                        ),
                        icon: const Icon(Icons.add_rounded, size: 16),
                        label: Text(
                          l10n.createNewStory,
                          style: GoogleFonts.outfit(
                              fontWeight: FontWeight.bold, fontSize: 12),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14)),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 10),
                        ),
                      ),
                  ],
                ],
              ),
            ),
          );
        }

        final grid = LayoutBuilder(
          builder: (context, constraints) {
            int crossAxisCount = constraints.maxWidth > 900
                ? 5
                : (constraints.maxWidth > 600 ? 3 : 2);

            // Official account: Force 3 columns on mobile/small screens
            if (userId == "codex_library_official" &&
                constraints.maxWidth <= 600) {
              crossAxisCount = 3;
            }

            final spacing = 20.0;

            return GridView.builder(
              padding: const EdgeInsets.all(20),
              shrinkWrap: kIsWeb,
              physics: kIsWeb ? const NeverScrollableScrollPhysics() : const BouncingScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                childAspectRatio: 0.65,
                crossAxisSpacing: spacing,
                mainAxisSpacing: spacing,
              ),
              itemCount: docs.length,
              itemBuilder: (context, index) {
                final doc = docs[index];
                final data = doc.data() as Map<String, dynamic>;
                final sStats = data['stats'] as Map<String, dynamic>? ?? {};

                return GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => StoryDetailScreen(
                        storyTitle: data['title'] ?? '',
                        imageUrl: data['coverUrl'] ?? data['imageUrl'] ?? "",
                        storyId: doc.id,
                      ),
                    ),
                  ),
                  child: Hero(
                    tag: 'story_${doc.id}',
                    child: PosterCard(
                      title: data['title'] ?? l10n.untitled,
                      authorName: data['realAuthorName'] ??
                          data['authorName'] ??
                          'Anonymous',
                      imageUrl: data['coverUrl'] ?? data['imageUrl'] ?? "",
                      viewCount: sStats['views'] ?? 0,
                      commentCount: sStats['comments'] ?? 0,
                      voteCount: sStats['likes'] ?? 0,
                      isCompleted: data['isCompleted'] ?? false,
                      isOriginal: data['isOriginal'] ?? false,
                      isCodexLibrary: data['isCodexLibrary'] ??
                          (data['authorId'] == 'codex_library_official'),
                      isDuet: CoAuthorHelper.isCoAuthored(data),
                      coAuthorNames: CoAuthorHelper.parseCoAuthorNamesList(
                          data['coAuthorNames']),
                      hasAudio: (data['podcast'] is Map)
                          ? (data['podcast']['isEnabled'] ?? false)
                          : false,
                      isInteractive: data['storyFormat'] == 'interactive',
                    ),
                  ),
                );
              },
            );
          },
        );

        return grid;
      },
    );
  }
}
