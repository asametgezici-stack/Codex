import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../skeleton/skeleton_loaders.dart';

/// Admin tab to manage the `featured_playlists` collection (paginated, zero live `.snapshots()` leaks).
class AdminEditorPicksTab extends StatefulWidget {
  const AdminEditorPicksTab({super.key});

  @override
  State<AdminEditorPicksTab> createState() => _AdminEditorPicksTabState();
}

class _AdminEditorPicksTabState extends State<AdminEditorPicksTab> {
  static const int _pageSize = 30;

  final _firestore = FirebaseFirestore.instance;
  final List<QueryDocumentSnapshot<Map<String, dynamic>>> _docs = [];
  DocumentSnapshot<Map<String, dynamic>>? _lastDoc;
  bool _showSection = false;
  bool _loading = true;
  bool _loadingMore = false;
  bool _hasMore = true;

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  Future<void> _loadAll() async {
    if (mounted) {
      setState(() {
        _loading = true;
        _docs.clear();
        _lastDoc = null;
        _hasMore = true;
      });
    }
    try {
      final homeDoc =
          await _firestore.collection('app_config').doc('home').get();
      final show = homeDoc.data()?['showEditorPicks'] == true;
      if (mounted) setState(() => _showSection = show);
    } catch (_) {}
    await _loadPage(reset: true);
  }

  Future<void> _loadPage({bool reset = false}) async {
    if (!reset && (_loadingMore || !_hasMore)) return;
    if (!reset && mounted) setState(() => _loadingMore = true);
    try {
      Query<Map<String, dynamic>> q = _firestore
          .collection('featured_playlists')
          .orderBy('priority', descending: true)
          .orderBy('createdAt', descending: true);
      if (!reset && _lastDoc != null) {
        q = q.startAfterDocument(_lastDoc!);
      }
      final snap = await q.limit(_pageSize).get();
      if (!mounted) return;
      setState(() {
        if (reset) _docs.clear();
        _docs.addAll(snap.docs);
        _lastDoc = snap.docs.isNotEmpty ? snap.docs.last : _lastDoc;
        _hasMore = snap.docs.length == _pageSize;
        _loading = false;
        _loadingMore = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _loadingMore = false;
      });
    }
  }

  Future<void> _toggleShowOnHome(bool val) async {
    final prev = _showSection;
    setState(() => _showSection = val);
    try {
      await _firestore
          .collection('app_config')
          .doc('home')
          .set({'showEditorPicks': val}, SetOptions(merge: true));
    } catch (e) {
      if (mounted) {
        setState(() => _showSection = prev);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString()), backgroundColor: Colors.red),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          color: Colors.purple.withValues(alpha: 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.auto_awesome,
                      color: Colors.purple, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      loc.editorPicksManagement,
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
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
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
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
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF1A1B26) : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.purple.withValues(alpha: 0.25),
                  ),
                ),
                child: SwitchListTile(
                  title: Text(
                    loc.editorPicksShowOnHome,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    loc.editorPicksShowOnHomeSubtitle,
                    style: const TextStyle(fontSize: 12),
                  ),
                  value: _showSection,
                  activeThumbColor: Colors.purple,
                  onChanged: _toggleShowOnHome,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: _loading
              ? const SearchResultSkeleton()
              : RefreshIndicator(
                  onRefresh: _loadAll,
                  child: _docs.isEmpty
                      ? ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          children: [
                            const SizedBox(height: 60),
                            Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.playlist_add,
                                      size: 64, color: Colors.grey.shade400),
                                  const SizedBox(height: 12),
                                  Text(
                                    loc.editorPicksNoneYet,
                                    style: GoogleFonts.outfit(
                                        fontSize: 16, color: Colors.grey),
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
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            Expanded(
                              child: ReorderableListView.builder(
                                padding: const EdgeInsets.all(12),
                                itemCount: _docs.length,
                                onReorder: (oldIdx, newIdx) =>
                                    _reorderPlaylist(oldIdx, newIdx),
                                itemBuilder: (context, index) {
                                  final doc = _docs[index];
                                  return _buildPlaylistTile(
                                    doc.id,
                                    doc.data(),
                                    index,
                                    key: ValueKey(doc.id),
                                  );
                                },
                              ),
                            ),
                            if (_hasMore)
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8),
                                child: OutlinedButton.icon(
                                  onPressed: _loadingMore
                                      ? null
                                      : () => _loadPage(),
                                  icon: _loadingMore
                                      ? const SizedBox(
                                          width: 14,
                                          height: 14,
                                          child: CircularProgressIndicator(
                                              strokeWidth: 2),
                                        )
                                      : const Icon(Icons.expand_more_rounded),
                                  label: Text(loc.loadMore),
                                ),
                              ),
                          ],
                        ),
                ),
        ),
      ],
    );
  }

  Widget _buildPlaylistTile(
    String id,
    Map<String, dynamic> data,
    int index, {
    required Key key,
  }) {
    final loc = AppLocalizations.of(context)!;
    final title = (data['title'] ?? loc.editorPicksUntitled).toString();
    final curator = (data['curator'] ?? loc.editorPicksUnknown).toString();
    final storyIds = List<String>.from(data['storyIds'] ?? const []);
    final isActive = data['isActive'] ?? true;
    final coverUrl = data['coverUrl'] as String?;
    final priority = data['priority'] ?? 0;

    return Card(
      key: key,
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isActive
              ? Colors.purple.withValues(alpha: 0.3)
              : Colors.grey.shade300,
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
        subtitle: Wrap(
          spacing: 10,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.person_outline,
                    size: 13, color: Colors.grey.shade600),
                const SizedBox(width: 3),
                Text(curator, style: const TextStyle(fontSize: 12)),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.library_books,
                    size: 13, color: Colors.grey.shade600),
                const SizedBox(width: 3),
                Text(
                  loc.editorPicksStoryCount(storyIds.length),
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.arrow_upward, size: 13, color: Colors.orange),
                Text(
                  ' $priority',
                  style: const TextStyle(fontSize: 12, color: Colors.orange),
                ),
              ],
            ),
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
                  Text(isActive
                      ? loc.editorPicksDeactivate
                      : loc.editorPicksActivate),
                ],
              ),
            ),
            PopupMenuItem(
              value: 'priority',
              child: Row(
                children: [
                  const Icon(Icons.low_priority,
                      size: 18, color: Colors.orange),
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

  Future<void> _onMenuAction(
      String action, String id, Map<String, dynamic> data) async {
    switch (action) {
      case 'activate':
      case 'deactivate':
        await _firestore
            .collection('featured_playlists')
            .doc(id)
            .update({'isActive': action == 'activate'});
        await _loadPage(reset: true);
        break;
      case 'priority':
        _showPriorityDialog(id, (data['priority'] as num?)?.toInt() ?? 0);
        break;
      case 'edit':
        _showEditDialog(id, data);
        break;
      case 'delete':
        _showDeleteConfirm(id, (data['title'] ?? '').toString());
        break;
    }
  }

  void _showPriorityDialog(String id, int currentPriority) {
    final loc = AppLocalizations.of(context)!;
    final controller = TextEditingController(text: currentPriority.toString());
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
            onPressed: () async {
              final val = int.tryParse(controller.text) ?? 0;
              await _firestore
                  .collection('featured_playlists')
                  .doc(id)
                  .update({'priority': val});
              if (ctx.mounted) Navigator.pop(ctx);
              await _loadPage(reset: true);
            },
            child: Text(loc.editorPicksSave),
          ),
        ],
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        controller.dispose();
      });
    });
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
            onPressed: () async {
              await _firestore
                  .collection('featured_playlists')
                  .doc(id)
                  .delete();
              if (ctx.mounted) Navigator.pop(ctx);
              await _loadPage(reset: true);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text(
              loc.editorPicksDeleteButton,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  /// Import a user's public reading list via paginated `.get(limit: 30)` (zero live stream).
  void _showAddFromReadingListsDialog() {
    final loc = AppLocalizations.of(context)!;
    final List<QueryDocumentSnapshot<Map<String, dynamic>>> lists = [];
    DocumentSnapshot<Map<String, dynamic>>? lastListDoc;
    bool loading = true;
    bool loadingMore = false;
    bool hasMore = true;
    bool initialized = false;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) {
          Future<void> loadLists({bool reset = false}) async {
            if (!reset && (loadingMore || !hasMore)) return;
            setDialogState(() {
              if (reset) {
                loading = true;
                lists.clear();
                lastListDoc = null;
                hasMore = true;
              } else {
                loadingMore = true;
              }
            });
            try {
              Query<Map<String, dynamic>> q = _firestore
                  .collection('reading_lists')
                  .where('isPublic', isEqualTo: true)
                  .orderBy('createdAt', descending: true);
              if (!reset && lastListDoc != null) {
                q = q.startAfterDocument(lastListDoc!);
              }
              final snap = await q.limit(_pageSize).get();
              if (!ctx.mounted) return;
              setDialogState(() {
                if (reset) lists.clear();
                lists.addAll(snap.docs);
                lastListDoc = snap.docs.isNotEmpty ? snap.docs.last : lastListDoc;
                hasMore = snap.docs.length == _pageSize;
                loading = false;
                loadingMore = false;
              });
            } catch (_) {
              if (!ctx.mounted) return;
              setDialogState(() {
                loading = false;
                loadingMore = false;
              });
            }
          }

          if (!initialized) {
            initialized = true;
            Future.microtask(() => loadLists(reset: true));
          }

          return Dialog(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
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
                        child: Text(
                          loc.editorPicksImportPublicLists,
                          style: GoogleFonts.outfit(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () => Navigator.pop(ctx),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Divider(),
                  Expanded(
                    child: loading
                        ? const SearchResultSkeleton(count: 4)
                        : lists.isEmpty
                            ? Center(child: Text(loc.editorPicksNoPublicLists))
                            : ListView.builder(
                                itemCount: lists.length + (hasMore ? 1 : 0),
                                itemBuilder: (_, i) {
                                  if (i >= lists.length) {
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 8),
                                      child: Center(
                                        child: OutlinedButton(
                                          onPressed: loadingMore
                                              ? null
                                              : () => loadLists(),
                                          child: Text(loc.loadMore),
                                        ),
                                      ),
                                    );
                                  }
                                  final data = lists[i].data();
                                  final title = (data['name'] ??
                                          data['title'] ??
                                          loc.editorPicksUnnamed)
                                      .toString();
                                  final storyIds = List<String>.from(
                                      data['storyIds'] ?? const []);
                                  final creator = (data['creatorName'] ??
                                          loc.editorPicksUnknown)
                                      .toString();
                                  return ListTile(
                                    leading: CircleAvatar(
                                      backgroundColor: Colors.purple.shade100,
                                      child: Text(
                                        '${storyIds.length}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.purple,
                                        ),
                                      ),
                                    ),
                                    title: Text(
                                      title,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w600),
                                    ),
                                    subtitle: Text(
                                      loc.editorPicksCreatorSubtitle(
                                        creator,
                                        storyIds.length,
                                      ),
                                    ),
                                    trailing: IconButton(
                                      icon: const Icon(Icons.add_circle,
                                          color: Colors.purple),
                                      onPressed: () => _importReadingList(
                                          lists[i].id, data, ctx),
                                    ),
                                  );
                                },
                              ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _importReadingList(
      String sourceId, Map<String, dynamic> data, BuildContext ctx) async {
    final loc = AppLocalizations.of(context)!;
    final title =
        (data['name'] ?? data['title'] ?? loc.editorPicksUnnamed).toString();
    final storyIds = List<String>.from(data['storyIds'] ?? const []);
    final creator = (data['creatorName'] ?? loc.editorPicksUnknown).toString();
    final coverUrl = (data['coverUrl'] ?? '').toString();

    await _firestore.collection('featured_playlists').add({
      'title': title,
      'subtitle': null,
      'description': data['description'] ?? '',
      'coverUrl': coverUrl,
      'curator': creator,
      'curatorId': data['creatorId'] ?? '',
      'storyIds': storyIds,
      'tags': List<String>.from(data['tags'] ?? const []),
      'priority': 0,
      'isActive': true,
      'sourceReadingListId': sourceId,
      'createdAt': FieldValue.serverTimestamp(),
      'addedBy': FirebaseAuth.instance.currentUser?.uid ?? '',
    });

    if (ctx.mounted) Navigator.pop(ctx);
    await _loadPage(reset: true);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loc.editorPicksAddedSuccess(title)),
          backgroundColor: Colors.purple,
        ),
      );
    }
  }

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
              await _loadPage(reset: true);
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
            child: Text(
              loc.editorPicksCreateButton,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        titleController.dispose();
        curatorController.dispose();
        coverUrlController.dispose();
        tagsController.dispose();
      });
    });
  }

  void _showEditDialog(String id, Map<String, dynamic> data) {
    final loc = AppLocalizations.of(context)!;
    final titleController =
        TextEditingController(text: (data['title'] ?? '').toString());
    final curatorController =
        TextEditingController(text: (data['curator'] ?? '').toString());
    final coverUrlController =
        TextEditingController(text: (data['coverUrl'] ?? '').toString());
    final tagsController =
        TextEditingController(text: (data['tags'] as List?)?.join(', ') ?? '');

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
                  labelText: loc.editorPicksTitleLabel,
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
                  labelText: loc.editorPicksCoverUrlShort,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: tagsController,
                decoration: InputDecoration(
                  labelText: loc.editorPicksTagsShortLabel,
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
              final tags = tagsController.text
                  .split(',')
                  .map((t) => t.trim())
                  .where((t) => t.isNotEmpty)
                  .toList();
              await _firestore.collection('featured_playlists').doc(id).update({
                'title': titleController.text.trim(),
                'curator': curatorController.text.trim(),
                'coverUrl': coverUrlController.text.trim(),
                'tags': tags,
              });
              if (ctx.mounted) Navigator.pop(ctx);
              await _loadPage(reset: true);
            },
            child: Text(loc.editorPicksUpdateButton),
          ),
        ],
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        titleController.dispose();
        curatorController.dispose();
        coverUrlController.dispose();
        tagsController.dispose();
      });
    });
  }

  Future<void> _reorderPlaylist(int oldIndex, int newIndex) async {
    if (newIndex > oldIndex) newIndex--;
    if (oldIndex == newIndex ||
        oldIndex < 0 ||
        oldIndex >= _docs.length ||
        newIndex < 0 ||
        newIndex >= _docs.length) {
      return;
    }

    setState(() {
      final moved = _docs.removeAt(oldIndex);
      _docs.insert(newIndex, moved);
    });

    final batch = _firestore.batch();
    final total = _docs.length;
    for (int i = 0; i < total; i++) {
      batch.update(
        _firestore.collection('featured_playlists').doc(_docs[i].id),
        {'priority': total - i},
      );
    }
    try {
      await batch.commit();
      await _loadPage(reset: true);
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
