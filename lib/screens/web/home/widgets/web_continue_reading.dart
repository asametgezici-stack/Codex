import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../../../widgets/poster_card.dart';
import '../../story_detail/web_reading_screen.dart';

class WebContinueReadingRow extends StatelessWidget {
  const WebContinueReadingRow({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return const SizedBox.shrink();

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final headerColor = isDark ? Colors.white : Colors.black87;

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('library')
          .orderBy('lastReadAt', descending: true)
          .limit(10)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
              child: Text(
                l10n.continueReading,
                style: GoogleFonts.outfit(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: headerColor,
                ),
              ),
            ),
            SizedBox(
              height: 320,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 40),
                itemCount: snapshot.data!.docs.length,
                itemBuilder: (context, index) {
                  final progressData = snapshot.data!.docs[index].data() as Map<String, dynamic>;
                  final storyId = progressData['storyId'] ?? snapshot.data!.docs[index].id;

                  return Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: _ContinueReadingCard(storyId: storyId, progressData: progressData),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ContinueReadingCard extends StatelessWidget {
  final String storyId;
  final Map<String, dynamic> progressData;

  const _ContinueReadingCard({required this.storyId, required this.progressData});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<DocumentSnapshot>(
      future: FirebaseFirestore.instance.collection('stories').doc(storyId).get(),
      builder: (context, snapshot) {
         if (!snapshot.hasData || !snapshot.data!.exists) return const SizedBox.shrink();
         
         final storyData = snapshot.data!.data() as Map<String, dynamic>;
         
         return GestureDetector(
            onTap: () {
               Navigator.push(
               context,
               MaterialPageRoute(
                 builder: (c) => WebReadingScreen(
                   storyId: storyId,
                   chapterId: progressData['lastChapterId'] ?? "",
                   storyTitle: storyData['title'],
                   imageUrl: storyData['coverUrl'],
                 ),
               ),
             );
            },
            child: SizedBox(
              width: 180,
              child: PosterCard(
                title: storyData['title'] ?? "",
                imageUrl: storyData['coverUrl'] ?? "",
                authorName: storyData['authorName'] ?? "",
                viewCount: storyData['stats']?['views'] ?? 0,
                voteCount: storyData['stats']?['likes'] ?? 0,
                isCompleted: storyData['isCompleted'] ?? false,
                isOriginal: storyData['isOriginal'] ?? false,
                isInteractive: storyData['storyFormat'] == 'interactive',
                isCodexLibrary: storyData['isCodexLibrary'] ??
                    (storyData['authorId'] == 'codex_library_official'),
              ),
            ),
         );
      },
    );
  }
}
