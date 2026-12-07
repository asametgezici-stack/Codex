import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../skeleton/skeleton_loaders.dart';

/// Admin tab to manage the `featured_playlists` collection.
/// Allows creating new curated playlists, promoting existing reading_lists,
/// reordering priority, and toggling active state.
class AdminEditorPicksTab extends StatefulWidget {
  const AdminEditorPicksTab({super.key});

  @override
  State<AdminEditorPicksTab> createState() => _AdminEditorPicksTabState();
}

class _AdminEditorPicksTabState extends State<AdminEditorPicksTab> {
  final _firestore = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Column(
      children: [
        // Header bar
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          color: Colors.purple.withValues(alpha: 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.auto_awesome, color: Colors.purple, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    loc.editorPicksManagement,
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: _showAddFromReadingListsDialog,
                      icon: const Icon(Icons.add, size: 18),
                      label: Text(loc.editorPicksAddList),
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.purple,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _showCreatePlaylistDialog,
                      icon: const Icon(Icons.create, size: 18),
                      label: Text(loc.editorPicksCreateNew),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.purple,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              StreamBuilder<DocumentSnapshot>(
                stream: _firestore.collection('app_config').doc('home').snapshots(),
                builder: (context, snapshot) {
                  final data = snapshot.data?.data() as Map<String, dynamic>?;
                  final showSection = data?['showEditorPicks'] ?? false;
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.purple.shade100),
                    ),
                    child: SwitchListTile(
                      title: Text(loc.editorPicksShowOnHome, style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text(loc.editorPicksShowOnHomeSubtitle, style: const TextStyle(fontSize: 12)),
                      value: showSection,
                      activeThumbColor: Colors.purple,
                      onChanged: (val) {
                        _firestore.collection('app_config').doc('home').set(
                          {'showEditorPicks': val},
                          SetOptions(merge: true),
                        );
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),

        // Active playlists
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: _firestore
                .collection('featured_playlists')
                .orderBy('priority', descending: true)
                .orderBy('createdAt', descending: true)
                .snapshots(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const SearchResultSkeleton();
              }
              final docs = snapshot.data!.docs;
              if (docs.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.playlist_add,
                          size: 64, color: Colors.grey.shade400),
                      const SizedBox(height: 12),
                      Text(
                        loc.editorPicksNoneYet,
                        style: GoogleFonts.outfit(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        loc.editorPicksGetStarted,
                        style: GoogleFonts.outfit(
                          fontSize: 13,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                );
              }

              return ReorderableListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: docs.length,
                onReorder: (old, newIdx) => _reorderPlaylist(docs, old, newIdx),
                itemBuilder: (context, index) {
                  final doc = docs[index];
                  final data = doc.data() as Map<String, dynamic>;
                  return _buildPlaylistTile(doc.id, data, index, key: ValueKey(doc.id));
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPlaylistTile(String id, Map<String, dynamic> data, int index,
      {required Key key}) {
    final loc = AppLocalizations.of(context)!;
    final title = data['title'] ?? loc.editorPicksUntitled;
    final curator = data['curator'] ?? loc.editorPicksUnknown;
    final storyIds = List<String>.from(data['storyIds'] ?? []);
    final isActive = data['isActive'] ?? true;
    final coverUrl = data['coverUrl'] as String?;
    final priority = data['priority'] ?? 0;

    return Card(
      key: key,
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isActive ? Colors.purple.withValues(alpha: 0.3) : Colors.grey.shade300,
          width: isActive ? 2 : 1,
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: SizedBox(
            width: 56,
            height: 56,
            child: coverUrl != null && coverUrl.isNotEmpty
                ? CachedNetworkImage(
                    imageUrl: coverUrl,
                    fit: BoxFit.cover,
                    errorWidget: (_, __, ___) => _colorFallback(title),
                  )
                : _colorFallback(title),
          ),
        ),
        title: Text(
          title,
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w700,
            color: isActive ? null : Colors.grey,
          ),
        ),
        subtitle: Row(
          children: [
            Icon(Icons.person_outline, size: 13, color: Colors.grey.shade600),
            const SizedBox(width: 3),
            Text(curator, style: const TextStyle(fontSize: 12)),
            const SizedBox(width: 12),
            Icon(Icons.library_books, size: 13, color: Colors.grey.shade600),
            const SizedBox(width: 3),
            Text(loc.editorPicksStoryCount(storyIds.length),
                style: const TextStyle(fontSize: 12)),
            const SizedBox(width: 12),
            Icon(Icons.arrow_upward, size: 13, color: Colors.orange),
            Text(' $priority',
                style: const TextStyle(fontSize: 12, color: Colors.orange)),
          ],
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (val) => _onMenuAction(val, id, data),
          itemBuilder: (_) => [
            PopupMenuItem(
              value: isActive ? 'deactivate' : 'activate',
              child: Row(
                children: [
                  Icon(
                    isActive ? Icons.visibility_off : Icons.visibility,
                    size: 18,
                    color: isActive ? Colors.grey : Colors.green,
                  ),
                  const SizedBox(width: 8),
                  Text(isActive ? loc.editorPicksDeactivate : loc.editorPicksActivate),
                ],
              ),
            ),
            PopupMenuItem(
              value: 'priority',
              child: Row(
                children: [
                  const Icon(Icons.low_priority, size: 18, color: Colors.orange),
                  const SizedBox(width: 8),
                  Text(loc.editorPicksChangePriority),
                ],
              ),
            ),
            PopupMenuItem(
              value: 'edit',
              child: Row(
                children: [
                  const Icon(Icons.edit, size: 18, color: Colors.blue),
                  const SizedBox(width: 8),
                  Text(loc.editorPicksEdit),
                ],
              ),
            ),
            PopupMenuItem(
              value: 'delete',
              child: Row(
                children: [
                  const Icon(Icons.delete, size: 18, color: Colors.red),
                  const SizedBox(width: 8),
                  Text(loc.editorPicksDeleteLabel),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onMenuAction(String action, String id, Map<String, dynamic> data) {
    switch (action) {
      case 'activate':
      case 'deactivate':
        _firestore
            .collection('featured_playlists')
            .doc(id)
            .update({'isActive': action == 'activate'});
        break;
      case 'priority':
        _showPriorityDialog(id, data['priority'] ?? 0);
        break;
      case 'edit':
        _showEditDialog(id, data);
        break;
      case 'delete':
        _showDeleteConfirm(id, data['title'] ?? '');
        break;
    }
  }

  void _showPriorityDialog(String id, int currentPriority) {
    final loc = AppLocalizations.of(context)!;
    final controller =
        TextEditingController(text: currentPriority.toString());
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(loc.editorPicksChangePriority),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: loc.editorPicksPriorityHint,
            border: const OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(loc.editorPicksCancel),
          ),
          ElevatedButton(
            onPressed: () {
              final val = int.tryParse(controller.text) ?? 0;
              _firestore
                  .collection('featured_playlists')
                  .doc(id)
                  .update({'priority': val});
              Navigator.pop(ctx);
            },
            child: Text(loc.editorPicksSave),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirm(String id, String title) {
    final loc = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(loc.editorPicksDeleteTitle),
        content: Text(loc.editorPicksDeleteConfirm(title)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(loc.editorPicksCancel),
          ),
          ElevatedButton(
            onPressed: () {
              _firestore.collection('featured_playlists').doc(id).delete();
              Navigator.pop(ctx);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text(loc.editorPicksDeleteButton, style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  /// Import a user's public reading list as a featured playlist
  void _showAddFromReadingListsDialog() {
    final loc = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          width: double.maxFinite,
          height: 500,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.playlist_add, color: Colors.purple),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(loc.editorPicksImportPublicLists,
                        style: GoogleFonts.outfit(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        )),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Divider(),
              Expanded(
                child: StreamBuilder<QuerySnapshot>(
                  stream: _firestore
                      .collection('reading_lists')
                      .where('isPublic', isEqualTo: true)
                      .orderBy('createdAt', descending: true)
                      .limit(50)
                      .snapshots(),
                  builder: (context, snap) {
                    if (!snap.hasData) {
                      return const SearchResultSkeleton(count: 4);
                    }
                    final lists = snap.data!.docs;
                    if (lists.isEmpty) {
                      return Center(
                          child: Text(loc.editorPicksNoPublicLists));
                    }
                    return ListView.builder(
                      itemCount: lists.length,
                      itemBuilder: (_, i) {
                        final data =
                            lists[i].data() as Map<String, dynamic>;
                        final title = data['name'] ?? data['title'] ?? loc.editorPicksUnnamed;
                        final storyIds =
                            List<String>.from(data['storyIds'] ?? []);
                        final creator = data['creatorName'] ?? loc.editorPicksUnknown;
                        return ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Colors.purple.shade100,
                            child: Text(
                              '${storyIds.length}',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.purple),
                            ),
                          ),
                          title: Text(title,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w600)),
                          subtitle: Text(loc.editorPicksCreatorSubtitle(creator, storyIds.length)),
                          trailing: IconButton(
                            icon: const Icon(Icons.add_circle,
                                color: Colors.purple),
                            onPressed: () =>
                                _importReadingList(lists[i].id, data, ctx),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _importReadingList(
      String sourceId, Map<String, dynamic> data, BuildContext ctx) async {
    final loc = AppLocalizations.of(context)!;
    final title = data['name'] ?? data['title'] ?? loc.editorPicksUnnamed;
    final storyIds = List<String>.from(data['storyIds'] ?? []);
    final creator = data['creatorName'] ?? loc.editorPicksUnknown;
    final coverUrl = data['coverUrl'] ?? '';

    await _firestore.collection('featured_playlists').add({
      'title': title,
      'subtitle': null,
      'description': data['description'] ?? '',
      'coverUrl': coverUrl,
      'curator': creator,
      'curatorId': data['creatorId'] ?? '',
      'storyIds': storyIds,
      'tags': List<String>.from(data['tags'] ?? []),
      'priority': 0,
      'isActive': true,
      'sourceReadingListId': sourceId,
      'createdAt': FieldValue.serverTimestamp(),
      'addedBy': FirebaseAuth.instance.currentUser?.uid ?? '',
    });

    if (ctx.mounted) {
      Navigator.pop(ctx);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(loc.editorPicksAddedSuccess(title)),
            backgroundColor: Colors.purple,
          ),
        );
      }
    }
  }

  /// Create a brand new featured playlist from scratch
  void _showCreatePlaylistDialog() {
    final loc = AppLocalizations.of(context)!;
    final titleController = TextEditingController();
    final curatorController =
        TextEditingController(text: loc.editorPicksDefaultCurator);
    final coverUrlController = TextEditingController();
    final tagsController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.create, color: Colors.purple),
            const SizedBox(width: 8),
            Expanded(child: Text(loc.editorPicksNewPickTitle)),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  labelText: loc.editorPicksTitleLabel,
                  hintText: loc.editorPicksTitleHint,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: curatorController,
                decoration: InputDecoration(
                  labelText: loc.editorPicksCuratorLabel,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: coverUrlController,
                decoration: InputDecoration(
                  labelText: loc.editorPicksCoverUrlLabel,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: tagsController,
                decoration: InputDecoration(
                  labelText: loc.editorPicksTagsLabel,
                  hintText: loc.editorPicksTagsHint,
                  border: const OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(loc.editorPicksCancel),
          ),
          ElevatedButton(
            onPressed: () async {
              if (titleController.text.trim().isEmpty) return;
              final tags = tagsController.text
                  .split(',')
                  .map((t) => t.trim())
                  .where((t) => t.isNotEmpty)
                  .toList();

              await _firestore.collection('featured_playlists').add({
                'title': titleController.text.trim(),
                'subtitle': null,
                'description': '',
                'coverUrl': coverUrlController.text.trim(),
                'curator': curatorController.text.trim(),
                'curatorId': FirebaseAuth.instance.currentUser?.uid ?? '',
                'storyIds': <String>[],
                'tags': tags,
                'priority': 0,
                'isActive': true,
                'createdAt': FieldValue.serverTimestamp(),
                'addedBy': FirebaseAuth.instance.currentUser?.uid ?? '',
              });

              if (ctx.mounted) Navigator.pop(ctx);
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(loc.editorPicksCreatedSuccess),
                    backgroundColor: Colors.purple,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
            child:
                Text(loc.editorPicksCreateButton, style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showEditDialog(String id, Map<String, dynamic> data) {
    final loc = AppLocalizations.of(context)!;
    final titleController =
        TextEditingController(text: data['title'] ?? '');
    final curatorController =
        TextEditingController(text: data['curator'] ?? '');
    final coverUrlController =
        TextEditingController(text: data['coverUrl'] ?? '');
    final tagsController = TextEditingController(
        text: (data['tags'] as List?)?.join(', ') ?? '');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(loc.editorPicksEditTitle),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                    labelText: loc.editorPicksTitleLabel, border: const OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: curatorController,
                decoration: InputDecoration(
                    labelText: loc.editorPicksCuratorLabel, border: const OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: coverUrlController,
                decoration: InputDecoration(
                    labelText: loc.editorPicksCoverUrlShort, border: const OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: tagsController,
                decoration: InputDecoration(
                    labelText: loc.editorPicksTagsShortLabel,
                    border: const OutlineInputBorder()),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(loc.editorPicksCancel),
          ),
          ElevatedButton(
            onPressed: () async {
              final tags = tagsController.text
                  .split(',')
                  .map((t) => t.trim())
                  .where((t) => t.isNotEmpty)
                  .toList();
              await _firestore
                  .collection('featured_playlists')
                  .doc(id)
                  .update({
                'title': titleController.text.trim(),
                'curator': curatorController.text.trim(),
                'coverUrl': coverUrlController.text.trim(),
                'tags': tags,
              });
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: Text(loc.editorPicksUpdateButton),
          ),
        ],
      ),
    );
  }

  Future<void> _reorderPlaylist(
      List<DocumentSnapshot> docs, int oldIndex, int newIndex) async {
    if (newIndex > oldIndex) newIndex--;
    if (oldIndex == newIndex ||
        oldIndex < 0 ||
        oldIndex >= docs.length ||
        newIndex < 0 ||
        newIndex >= docs.length) {
      return;
    }

    final reordered = List<DocumentSnapshot>.from(docs);
    final moved = reordered.removeAt(oldIndex);
    reordered.insert(newIndex, moved);

    final batch = _firestore.batch();
    final total = reordered.length;
    for (int i = 0; i < total; i++) {
      batch.update(
        _firestore.collection('featured_playlists').doc(reordered[i].id),
        {'priority': total - i},
      );
    }
    try {
      await batch.commit();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(context)!.adminOrderUpdateFailed(e.toString()),
            ),
          ),
        );
      }
    }
  }

  Widget _colorFallback(String title) {
    final hash = title.hashCode;
    final colors = [Colors.purple, Colors.indigo, Colors.teal, Colors.pink];
    return Container(
      color: colors[hash.abs() % colors.length].shade200,
      child: const Icon(Icons.playlist_play, color: Colors.white, size: 28),
    );
  }
}
