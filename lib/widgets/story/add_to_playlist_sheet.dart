import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class AddToPlaylistSheet extends StatelessWidget {
  final String storyId;
  final String currentUserId;

  const AddToPlaylistSheet({
    super.key,
    required this.storyId,
    required this.currentUserId,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      height: MediaQuery.of(context).size.height * 0.5,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Text(
              l10n.addToList,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ),
          const SizedBox(height: 10),
          ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8)),
              child: const Icon(Icons.add, color: Colors.orange),
            ),
            title: Text(l10n.createNewList),
            onTap: () {
              Navigator.pop(context);
              _showCreatePlaylistDialog(context, l10n);
            },
          ),
          const Divider(),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: currentUserId.isEmpty
                  ? const Stream.empty()
                  : FirebaseFirestore.instance
                      .collection('reading_lists')
                      .where('creatorId', isEqualTo: currentUserId)
                      .orderBy('createdAt', descending: true)
                      .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    final l10n = AppLocalizations.of(context)!;
                  return Center(child: Text(l10n.noListsYet));
                }

                final lists = snapshot.data!.docs;

                return ListView.builder(
                  itemCount: lists.length,
                  itemBuilder: (context, index) {
                    final listData = lists[index].data() as Map<String, dynamic>;
                    final listId = lists[index].id;
                    final List<dynamic> storyIds = listData['storyIds'] ?? [];
                    final bool isAdded = storyIds.contains(storyId);

                    return CheckboxListTile(
                      activeColor: Colors.orange,
                      title: Text(listData['name'] ?? l10n.untitledList),
                      subtitle: Text(l10n.storiesInList(storyIds.length)),
                      value: isAdded,
                      secondary: const Icon(Icons.playlist_play),
                      onChanged: (bool? value) async {
                        if (value == true) {
                          await FirebaseFirestore.instance
                              .collection('reading_lists')
                              .doc(listId)
                              .update({
                            'storyIds': FieldValue.arrayUnion([storyId])
                          });
                        } else {
                          await FirebaseFirestore.instance
                              .collection('reading_lists')
                              .doc(listId)
                              .update({
                            'storyIds': FieldValue.arrayRemove([storyId])
                          });
                        }
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showCreatePlaylistDialog(BuildContext context, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    final TextEditingController nameController = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.createNewList),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        content: TextField(
          controller: nameController,
          decoration: InputDecoration(
            hintText: l10n.listNameHint,
            border: const OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () async {
              if (nameController.text.trim().isNotEmpty) {
                if (currentUserId.isEmpty) return;
                await FirebaseFirestore.instance
                    .collection('reading_lists')
                    .add({
                  'name': nameController.text.trim(),
                  'creatorId': currentUserId,
                  'createdAt': FieldValue.serverTimestamp(),
                  'storyIds': [],
                  'isPublic': true,
                });
                if (context.mounted) Navigator.pop(ctx);
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
            child: Text(l10n.create, style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
