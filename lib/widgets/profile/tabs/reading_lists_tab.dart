import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../../screens/playlist_detail_screen.dart';

class ReadingListsTab extends StatelessWidget {
  final String userId;
  final String currentUserId;
  final bool isDark;
  final Map<String, dynamic> userData;

  const ReadingListsTab({
    super.key,
    required this.userId,
    required this.currentUserId,
    required this.isDark,
    required this.userData,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isOwner = userId == currentUserId;

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('reading_lists')
          .where('creatorId', isEqualTo: userId)
          .orderBy('createdAt', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.collections_bookmark_outlined,
                    size: 64,
                    color: isDark ? Colors.white.withValues(alpha: 0.12) : Colors.black.withValues(alpha: 0.12),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.noPlaylists,
                    style: GoogleFonts.outfit(color: Colors.grey, fontSize: 16),
                  ),
                  if (isOwner) ...[
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () => _showCreateListDialog(context, l10n),
                      icon: const Icon(Icons.add_rounded, size: 16),
                      label: Text(
                        l10n.yeniListeOlustur,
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

        final lists = snapshot.data!.docs;

        return LayoutBuilder(
          builder: (context, constraints) {
            final int crossAxisCount = constraints.maxWidth > 900
                ? 4
                : (constraints.maxWidth > 550 ? 3 : 2);
            return GridView.builder(
              padding: const EdgeInsets.all(20),
              shrinkWrap: true,
              physics: kIsWeb ? const NeverScrollableScrollPhysics() : const BouncingScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                childAspectRatio: 0.85,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: lists.length,
              itemBuilder: (context, index) {
                final doc = lists[index];
                final data = doc.data() as Map<String, dynamic>;
                final storyIds = (data['storyIds'] as List?) ?? [];
                final name = data['name'] ?? l10n.untitledCollection;

                return _ReadingListCard(
                  id: doc.id,
                  name: name,
                  count: storyIds.length,
                  isDark: isDark,
                  isOwner: isOwner,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (c) => PlaylistDetailScreen(
                        listId: doc.id,
                        listName: name,
                        creatorName: data['creatorName'] ?? userData['name'] ?? l10n.user,
                      ),
                    ),
                  ),
                  onDelete: () => _deleteList(context, doc.id, l10n),
                  onShare: () => _shareList(name, storyIds.length, l10n),
                );
              },
            );
          },
        );
      },
    );
  }

  void _shareList(String name, int count, AppLocalizations l10n) {
    SharePlus.instance.share(
      ShareParams(text: l10n.readingListShareMessage(name, count)),
    );
  }

  Future<void> _deleteList(BuildContext context, String id, AppLocalizations l10n) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteConfirmation),
        content: Text(l10n.deletePlaylistQuestion),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.cancel.toUpperCase())),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text(l10n.delete.toUpperCase(), style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
    if (confirm == true) {
      await FirebaseFirestore.instance.collection('reading_lists').doc(id).delete();
    }
  }

  Future<void> _showCreateListDialog(BuildContext context, AppLocalizations l10n) async {
    final controller = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.newReadingListTitle),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(
            hintText: l10n.enterListNameHint,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel.toUpperCase()),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
            child: Text(l10n.create, style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (name != null && name.isNotEmpty) {
      await FirebaseFirestore.instance.collection('reading_lists').add({
        'name': name,
        'creatorId': userId,
        'creatorName': userData['name'] ?? l10n.user,
        'storyIds': [],
        'createdAt': FieldValue.serverTimestamp(),
      });
    }
  }
}

class _ReadingListCard extends StatelessWidget {
  final String id, name;
  final int count;
  final bool isDark, isOwner;
  final VoidCallback onTap, onDelete, onShare;

  const _ReadingListCard({
    required this.id,
    required this.name,
    required this.count,
    required this.isDark,
    required this.isOwner,
    required this.onTap,
    required this.onDelete,
    required this.onShare,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.02),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.05)),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.collections_bookmark_rounded, color: Colors.orange, size: 28),
              ),
              const Spacer(),
              Text(
                name.toUpperCase(),
                style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 13, letterSpacing: 0.5),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                "$count Kitap",
                style: GoogleFonts.outfit(color: Colors.grey, fontSize: 11),
              ),
              if (isOwner) ...[
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    _smallAction(Icons.share_outlined, Colors.blue, onShare),
                    const SizedBox(width: 8),
                    _smallAction(Icons.delete_outline_rounded, Colors.red, onDelete),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _smallAction(IconData icon, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 16, color: color),
      ),
    );
  }
}
