import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:share_plus/share_plus.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../../theme/mobile_folio_theme.dart';
import '../../mobile/folio_bento.dart';
import '../../mobile/folio_buttons.dart';
import '../../../screens/playlist_detail_screen.dart';

class ReadingListsTab extends StatefulWidget {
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
  State<ReadingListsTab> createState() => _ReadingListsTabState();
}

class _ReadingListsTabState extends State<ReadingListsTab> {
  late Stream<QuerySnapshot> _listsStream;

  @override
  void initState() {
    super.initState();
    _listsStream = _buildStream();
  }

  @override
  void didUpdateWidget(covariant ReadingListsTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.userId != widget.userId ||
        oldWidget.currentUserId != widget.currentUserId) {
      _listsStream = _buildStream();
    }
  }

  Stream<QuerySnapshot> _buildStream() {
    final isOwner = widget.userId == widget.currentUserId;
    Query<Map<String, dynamic>> listQuery = FirebaseFirestore.instance
        .collection('reading_lists')
        .where('creatorId', isEqualTo: widget.userId);
    if (!isOwner) {
      listQuery = listQuery.where('isPublic', isEqualTo: true);
    }
    return listQuery
        .orderBy('createdAt', descending: true)
        .limit(30)
        .snapshots();
  }

  String get userId => widget.userId;
  String get currentUserId => widget.currentUserId;
  bool get isDark => widget.isDark;
  Map<String, dynamic> get userData => widget.userData;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isOwner = userId == currentUserId;

    return StreamBuilder<QuerySnapshot>(
      stream: _listsStream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          final t = context.folio;
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: FolioBentoCard(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.collections_bookmark_outlined,
                      size: 54,
                      color: t.inkMuted.withValues(alpha: 0.45),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      l10n.noPlaylists,
                      textAlign: TextAlign.center,
                      style: FolioTypography.body(
                          color: t.inkSecondary, fontSize: 15),
                    ),
                    if (isOwner) ...[
                      const SizedBox(height: 16),
                      FolioTactileButton(
                        label: l10n.yeniListeOlustur,
                        leadingIcon: Icons.add_rounded,
                        height: 42,
                        onPressed: () => _showCreateListDialog(context, l10n),
                      ),
                    ],
                  ],
                ),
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
            return Column(
              children: [
                if (isOwner)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: FolioTactileButton(
                        label: l10n.yeniListeOlustur,
                        leadingIcon: Icons.add_rounded,
                        height: 38,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        onPressed: () => _showCreateListDialog(context, l10n),
                      ),
                    ),
                  ),
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.all(20),
                    shrinkWrap: kIsWeb,
                    physics: kIsWeb
                        ? const NeverScrollableScrollPhysics()
                        : const BouncingScrollPhysics(),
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
                              creatorName: data['creatorName'] ??
                                  userData['name'] ??
                                  l10n.user,
                            ),
                          ),
                        ),
                        onDelete: () => _deleteList(context, doc.id, l10n),
                        onShare: () => _shareList(name, storyIds.length, l10n),
                      );
                    },
                  ),
                ),
              ],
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
    final t = context.folio;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        title: Text(
          l10n.deleteConfirmation,
          style: FolioTypography.display(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: t.inkPrimary,
          ),
        ),
        content: Text(
          l10n.deletePlaylistQuestion,
          style: FolioTypography.body(color: t.inkSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(
              folioUpper(context, l10n.cancel),
              style: FolioTypography.mono(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: t.inkMuted,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: t.statusDanger,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
              ),
            ),
            child: Text(
              folioUpper(context, l10n.delete),
              style: FolioTypography.mono(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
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
    final t = context.folio;
    bool isPublic = true;
    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (dialogCtx, setDialogState) => AlertDialog(
          backgroundColor: t.surfaceCard,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
            side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
          ),
          title: Text(
            l10n.newReadingListTitle,
            style: FolioTypography.display(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: t.inkPrimary,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: controller,
                autofocus: true,
                style: FolioTypography.body(color: t.inkPrimary),
                decoration: InputDecoration(
                  hintText: l10n.enterListNameHint,
                  hintStyle: FolioTypography.body(color: t.inkMuted),
                  filled: true,
                  fillColor: t.surfaceElevated,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    borderSide: BorderSide(color: t.borderSubtle),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(
                    isPublic ? Icons.public_rounded : Icons.lock_outline_rounded,
                    size: 16,
                    color: isPublic ? t.petrolTeal : t.inkMuted,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      isPublic ? l10n.publicList : l10n.privateList,
                      style: FolioTypography.body(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: t.inkPrimary,
                      ),
                    ),
                  ),
                  Switch.adaptive(
                    value: isPublic,
                    activeThumbColor: t.signalCoral,
                    onChanged: (v) => setDialogState(() => isPublic = v),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(
                folioUpper(context, l10n.cancel),
                style: FolioTypography.mono(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: t.inkMuted,
                ),
              ),
            ),
            FolioTactileButton(
              label: l10n.create,
              height: 38,
              onPressed: () => Navigator.pop(ctx, {
                'name': controller.text.trim(),
                'isPublic': isPublic,
              }),
            ),
          ],
        ),
      ),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.dispose();
    });

    final name = (result?['name'] ?? '').toString().trim();
    if (name.isNotEmpty) {
      await FirebaseFirestore.instance.collection('reading_lists').add({
        'name': name,
        'title': name,
        'isPublic': result?['isPublic'] ?? true,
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
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    return FolioBentoCard(
      padding: EdgeInsets.zero,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: t.signalCoral.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                border: Border.all(
                  color: t.signalCoral.withValues(alpha: 0.25),
                  width: FolioMetrics.hairline,
                ),
              ),
              child: Icon(
                Icons.collections_bookmark_rounded,
                color: t.signalCoral,
                size: 24,
              ),
            ),
            const Spacer(),
            Text(
              folioUpper(context, name),
              style: FolioTypography.display(
                fontWeight: FontWeight.w800,
                fontSize: 13.5,
                color: t.inkPrimary,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              l10n.storiesInList(count),
              style: FolioTypography.mono(
                color: t.inkMuted,
                fontSize: 10.5,
              ),
            ),
            if (isOwner) ...[
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  _smallAction(Icons.share_outlined, t.petrolTeal, onShare),
                  const SizedBox(width: 8),
                  _smallAction(
                      Icons.delete_outline_rounded, t.statusDanger, onDelete),
                ],
              ),
            ],
          ],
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
