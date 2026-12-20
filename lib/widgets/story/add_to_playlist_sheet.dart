import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../mobile/folio_buttons.dart';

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

    if (!kIsWeb) {
      final t = context.folio;
      return Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
        height: MediaQuery.of(context).size.height * 0.56,
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(FolioMetrics.outerRadius),
          ),
          border: Border(
            top: BorderSide(color: t.borderSubtle),
            left: BorderSide(color: t.borderSubtle),
            right: BorderSide(color: t.borderSubtle),
          ),
        ),
        child: Column(
          children: [
            Container(
              width: 38,
              height: 4,
              decoration: BoxDecoration(
                color: t.borderSubtle,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: FolioMonoBadge(
                      label: folioUpper(context, l10n.addToList),
                      backgroundColor: t.petrolTeal.withValues(alpha: 0.14),
                      textColor: t.petrolTeal,
                      fontSize: 12.5,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                    ),
                  ),
                ),
                FolioIconButton(
                  icon: Icons.close_rounded,
                  size: 36,
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 12),
            FolioBentoCard(
              onTap: () {
                Navigator.pop(context);
                _showCreatePlaylistDialog(context, l10n);
              },
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              borderRadius: FolioMetrics.midRadius,
              backgroundColor: t.signalCoral.withValues(alpha: 0.10),
              borderColor: t.signalCoral.withValues(alpha: 0.35),
              child: Row(
                children: [
                  Icon(Icons.add_rounded, color: t.signalCoral, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      l10n.createNewList,
                      style: FolioTypography.body(
                        fontWeight: FontWeight.w700,
                        color: t.signalCoral,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios_rounded,
                      size: 14, color: t.signalCoral),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Divider(height: 1, color: t.borderSubtle),
            const SizedBox(height: 8),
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
                    return Center(
                      child: CircularProgressIndicator(color: t.signalCoral),
                    );
                  }
                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    final l10n = AppLocalizations.of(context)!;
                    return Center(
                      child: Text(
                        l10n.noListsYet,
                        style: FolioTypography.body(color: t.inkSecondary),
                      ),
                    );
                  }

                  final lists = snapshot.data!.docs;

                  return ListView.separated(
                    padding: const EdgeInsets.only(top: 6, bottom: 12),
                    itemCount: lists.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final listData =
                          lists[index].data() as Map<String, dynamic>;
                      final listId = lists[index].id;
                      final List<dynamic> storyIds = listData['storyIds'] ?? [];
                      final bool isAdded = storyIds.contains(storyId);

                      Future<void> toggleList() async {
                        await FirebaseFirestore.instance
                            .collection('reading_lists')
                            .doc(listId)
                            .update({
                          'storyIds': isAdded
                              ? FieldValue.arrayRemove([storyId])
                              : FieldValue.arrayUnion([storyId]),
                        });
                      }

                      return FolioBentoCard(
                        onTap: toggleList,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                        borderRadius: FolioMetrics.midRadius,
                        backgroundColor: isAdded
                            ? t.signalCoral.withValues(alpha: 0.08)
                            : t.surfaceElevated,
                        borderColor: isAdded ? t.signalCoral : t.borderSubtle,
                        child: Row(
                          children: [
                            Icon(
                              Icons.playlist_play_rounded,
                              color: isAdded ? t.signalCoral : t.inkSecondary,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    listData['name'] ?? l10n.untitledList,
                                    style: FolioTypography.body(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14,
                                      color: t.inkPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    l10n.storiesInList(storyIds.length),
                                    style: FolioTypography.mono(
                                      fontSize: 11,
                                      color: t.inkSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Checkbox(
                              value: isAdded,
                              activeColor: t.signalCoral,
                              onChanged: (_) => toggleList(),
                            ),
                          ],
                        ),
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
                  color: context.folio.signalCoral.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8)),
              child: Icon(Icons.add, color: context.folio.signalCoral),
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
                      activeColor: context.folio.signalCoral,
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
      builder: (ctx) {
        if (!kIsWeb) {
          final t = ctx.folio;
          return AlertDialog(
            backgroundColor: t.surfaceCard,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
              side: BorderSide(color: t.borderSubtle),
            ),
            title: Align(
              alignment: Alignment.centerLeft,
              child: FolioMonoBadge(
                label: folioUpper(ctx, l10n.createNewList),
                backgroundColor: t.signalCoral.withValues(alpha: 0.14),
                textColor: t.signalCoral,
                fontSize: 12,
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 5,
                ),
              ),
            ),
            content: TextField(
              controller: nameController,
              style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
              decoration: InputDecoration(
                hintText: l10n.listNameHint,
                hintStyle: FolioTypography.body(color: t.inkMuted),
                filled: true,
                fillColor: t.surfaceElevated,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  borderSide: BorderSide(color: t.borderSubtle),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  borderSide: BorderSide(color: t.signalCoral),
                ),
              ),
            ),
            actions: [
              FolioTactileButton(
                label: l10n.cancel,
                variant: FolioButtonVariant.outlineHairline,
                height: 40,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                onPressed: () => Navigator.pop(ctx),
              ),
              FolioTactileButton(
                label: l10n.create,
                variant: FolioButtonVariant.primaryCoral,
                height: 40,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                onPressed: () async {
                  if (nameController.text.trim().isNotEmpty) {
                    if (currentUserId.isEmpty) return;
                    await FirebaseFirestore.instance
                        .collection('reading_lists')
                        .add({
                      'name': nameController.text.trim(),
                      'creatorId': currentUserId,
                      'createdAt': FieldValue.serverTimestamp(),
                      'storyIds': [storyId],
                      'isPublic': true,
                    });
                    if (ctx.mounted) Navigator.pop(ctx);
                  }
                },
              ),
            ],
          );
        }

        return AlertDialog(
          title: Text(l10n.createNewList),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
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
                    'storyIds': [storyId],
                    'isPublic': true,
                  });
                  if (ctx.mounted) Navigator.pop(ctx);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: ctx.folio.signalCoral,
                foregroundColor: Colors.white,
              ),
              child:
                  Text(l10n.create, style: const TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) => nameController.dispose());
    });
  }
}
