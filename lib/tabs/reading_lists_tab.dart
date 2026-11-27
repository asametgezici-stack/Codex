import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:share_plus/share_plus.dart';
import '../screens/playlist_detail_screen.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class ReadingListsTab extends StatelessWidget {
  final String userId;
  final bool isCurrentUser;

  const ReadingListsTab({
    super.key,
    required this.userId,
    required this.isCurrentUser,
  });

  void _shareList(BuildContext context, String listName, int storyCount) {
    final l10n = AppLocalizations.of(context)!;
    Share.share(
      l10n.readingListShareMessage(listName, storyCount),
      subject: l10n.readingListShareSubject(listName),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('reading_lists')
          .where('creatorId', isEqualTo: userId)
          .where('isPublic', isEqualTo: true)
          .orderBy('createdAt', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            final l10n = AppLocalizations.of(context)!;
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.playlist_play, size: 60, color: Colors.grey[300]),
                const SizedBox(height: 10),
                Text(
                  isCurrentUser
                      ? l10n.noReadingListsCreated
                      : l10n.noPublicReadingLists,
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          );
        }

        final lists = snapshot.data!.docs;

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: lists.length,
          itemBuilder: (context, index) {
            final listData = lists[index].data() as Map<String, dynamic>;
            final listId = lists[index].id;
            final storyIds = listData['storyIds'] as List<dynamic>? ?? [];
            final String listName = listData['name'] ?? l10n.untitledList;

            return Card(
              elevation: 2,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PlaylistDetailScreen(
                        listId: listId,
                        listName: listName,
                        creatorName: listData['creatorName'] ?? l10n.user,
                      ),
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    children: [
                      Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          color: Colors.orange.shade100,
                          borderRadius: BorderRadius.circular(8),
                          gradient: LinearGradient(
                            colors: [
                              Colors.orange.shade300,
                              Colors.orange.shade800
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: const Icon(Icons.queue_music,
                            color: Colors.white, size: 30),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              listName,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              l10n.storiesInList(storyIds.length),
                              style: TextStyle(
                                  color: Colors.grey[600], fontSize: 13),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.share_outlined,
                            color: Colors.blueGrey),
                        onPressed: () =>
                            _shareList(context, listName, storyIds.length),
                        tooltip: l10n.shareList,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
