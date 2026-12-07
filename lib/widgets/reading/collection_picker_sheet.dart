import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../mobile/folio_buttons.dart';

/// Collection Picker Bottom Sheet
/// Allows users to add stories to their collections
class CollectionPickerSheet extends StatefulWidget {
  final String storyId;
  final String storyTitle;
  final String? storyCoverUrl;

  const CollectionPickerSheet({
    super.key,
    required this.storyId,
    required this.storyTitle,
    this.storyCoverUrl,
  });

  @override
  State<CollectionPickerSheet> createState() => _CollectionPickerSheetState();
}

class _CollectionPickerSheetState extends State<CollectionPickerSheet> {
  final _firestore = FirebaseFirestore.instance;
  final _userId = FirebaseAuth.instance.currentUser?.uid;
  final TextEditingController _newCollectionController = TextEditingController();
  
  bool _isCreating = false;
  final Set<String> _selectedCollections = {};

  @override
  void dispose() {
    _newCollectionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;
    if (_userId == null) {
      return Center(
        child: Text(
          l10n.girisYapmanizGerekiyor,
          style: FolioTypography.body(color: t.inkSecondary),
        ),
      );
    }

    return Container(
      height: MediaQuery.of(context).size.height * 0.72,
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
            margin: const EdgeInsets.only(top: 12),
            width: 38,
            height: 4,
            decoration: BoxDecoration(
              color: t.borderSubtle,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 68,
                  decoration: BoxDecoration(
                    color: t.surfaceElevated,
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.innerRadius),
                    border: Border.all(color: t.borderSubtle),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: widget.storyCoverUrl != null
                      ? CachedNetworkImage(
                          imageUrl: widget.storyCoverUrl!,
                          fit: BoxFit.cover,
                        )
                      : Icon(Icons.menu_book_rounded, color: t.inkMuted),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FolioMonoBadge(
                        label: folioUpper(context, l10n.addToCollection),
                        backgroundColor: t.petrolTeal.withValues(alpha: 0.14),
                        textColor: t.petrolTeal,
                        fontSize: 12,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 5,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        widget.storyTitle,
                        style: FolioTypography.body(
                          color: t.inkSecondary,
                          fontSize: 13,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                FolioIconButton(
                  icon: Icons.close_rounded,
                  size: 36,
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),

          Divider(height: 1, color: t.borderSubtle),

          // Create new collection
          _buildCreateNewSection(t),

          Divider(height: 1, color: t.borderSubtle),

          // Collections list
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: _firestore
                  .collection('users')
                  .doc(_userId)
                  .collection('collections')
                  .orderBy('createdAt', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: CircularProgressIndicator(color: t.signalCoral),
                  );
                }

                final collections = snapshot.data?.docs ?? [];

                if (collections.isEmpty) {
                  return _buildEmptyState(t);
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(14),
                  itemCount: collections.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final doc = collections[index];
                    final data = doc.data() as Map<String, dynamic>;
                    final storyIds = List<String>.from(data['storyIds'] ?? []);
                    final isInCollection = storyIds.contains(widget.storyId);

                    return _buildCollectionTile(
                      t: t,
                      id: doc.id,
                      name: data['name'] ?? AppLocalizations.of(context)!.collections,
                      coverUrl: data['coverUrl'],
                      storyCount: storyIds.length,
                      isInCollection: isInCollection,
                    );
                  },
                );
              },
            ),
          ),

          // Save button
          if (_selectedCollections.isNotEmpty)
            Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              decoration: BoxDecoration(
                color: t.surfaceCard,
                border: Border(top: BorderSide(color: t.borderSubtle)),
              ),
              child: FolioTactileButton(
                label: AppLocalizations.of(context)!.addToCollectionsCount(_selectedCollections.length),
                leadingIcon: Icons.bookmark_added_rounded,
                variant: FolioButtonVariant.primaryCoral,
                expanded: true,
                height: 50,
                onPressed: _saveChanges,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCreateNewSection(FolioTokens t) {
    final l10n = AppLocalizations.of(context)!;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.all(14),
      child: _isCreating
          ? Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: t.surfaceElevated,
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.midRadius),
                      border: Border.all(color: t.borderSubtle),
                    ),
                    child: TextField(
                      controller: _newCollectionController,
                      autofocus: true,
                      style: FolioTypography.body(
                        color: t.inkPrimary,
                        fontSize: 14,
                      ),
                      decoration: InputDecoration(
                        hintText: l10n.koleksiyonAdi,
                        hintStyle: FolioTypography.body(color: t.inkMuted),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FolioIconButton(
                  icon: Icons.check_rounded,
                  size: 42,
                  backgroundColor: t.statusSuccess,
                  borderColor: t.statusSuccess,
                  iconColor: Colors.white,
                  onPressed: _createCollection,
                ),
                const SizedBox(width: 6),
                FolioIconButton(
                  icon: Icons.close_rounded,
                  size: 42,
                  onPressed: () => setState(() {
                    _isCreating = false;
                    _newCollectionController.clear();
                  }),
                ),
              ],
            )
          : FolioBentoCard(
              onTap: () => setState(() => _isCreating = true),
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
              borderRadius: FolioMetrics.midRadius,
              backgroundColor: t.signalCoral.withValues(alpha: 0.10),
              borderColor: t.signalCoral.withValues(alpha: 0.35),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_circle_outline_rounded,
                      color: t.signalCoral, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    l10n.yeniKoleksiyonOlustur,
                    style: FolioTypography.body(
                      color: t.signalCoral,
                      fontWeight: FontWeight.w700,
                      fontSize: 13.5,
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildCollectionTile({
    required FolioTokens t,
    required String id,
    required String name,
    String? coverUrl,
    required int storyCount,
    required bool isInCollection,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final isSelected = _selectedCollections.contains(id) || isInCollection;

    return FolioBentoCard(
      onTap: () {
        setState(() {
          if (isInCollection) {
            _removeFromCollection(id);
          } else if (_selectedCollections.contains(id)) {
            _selectedCollections.remove(id);
          } else {
            _selectedCollections.add(id);
          }
        });
      },
      padding: const EdgeInsets.all(10),
      borderRadius: FolioMetrics.midRadius,
      backgroundColor: isSelected
          ? t.signalCoral.withValues(alpha: 0.08)
          : t.surfaceElevated,
      borderColor: isSelected ? t.signalCoral : t.borderSubtle,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
            child: coverUrl != null
                ? CachedNetworkImage(
                    imageUrl: coverUrl,
                    width: 48,
                    height: 48,
                    fit: BoxFit.cover,
                  )
                : Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: t.contrastBlock,
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.innerRadius),
                    ),
                    child: Icon(Icons.collections_bookmark_rounded,
                        color: t.contrastInk, size: 20),
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: FolioTypography.body(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: t.inkPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.storiesInList(storyCount),
                  style: FolioTypography.mono(
                    color: t.inkSecondary,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected ? t.signalCoral : Colors.transparent,
              border: Border.all(
                color: isSelected ? t.signalCoral : t.borderSubtle,
                width: 1.5,
              ),
            ),
            child: isSelected
                ? const Icon(Icons.check_rounded, size: 16, color: Colors.white)
                : null,
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(FolioTokens t) {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.collections_bookmark_outlined,
            size: 52,
            color: t.inkMuted,
          ),
          const SizedBox(height: 12),
          Text(
            l10n.noCollectionsYet,
            style: FolioTypography.body(
              color: t.inkSecondary,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.createFirstCollection,
            style: FolioTypography.body(color: t.inkMuted, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Future<void> _createCollection() async {
    final name = _newCollectionController.text.trim();
    if (name.isEmpty) return;

    await _firestore
        .collection('users')
        .doc(_userId)
        .collection('collections')
        .add({
      'name': name,
      'storyIds': [widget.storyId],
      'isPublic': true,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });

    _newCollectionController.clear();
    setState(() => _isCreating = false);

    if (mounted) {
      final t = context.folio;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.white),
              const SizedBox(width: 8),
              Text(AppLocalizations.of(context)!.collectionCreatedStoryAdded(name)),
            ],
          ),
          backgroundColor: t.statusSuccess,
          behavior: SnackBarBehavior.floating,
        ),
      );
      Navigator.pop(context);
    }
  }

  Future<void> _saveChanges() async {
    for (final collectionId in _selectedCollections) {
      await _firestore
          .collection('users')
          .doc(_userId)
          .collection('collections')
          .doc(collectionId)
          .update({
        'storyIds': FieldValue.arrayUnion([widget.storyId]),
      });
    }

    if (mounted) {
      final t = context.folio;
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.collections_bookmark, color: Colors.white),
              const SizedBox(width: 8),
              Text(l10n.addedToCollection),
            ],
          ),
          backgroundColor: t.signalCoral,
          behavior: SnackBarBehavior.floating,
        ),
      );
      Navigator.pop(context);
    }
  }

  Future<void> _removeFromCollection(String collectionId) async {
      final l10n = AppLocalizations.of(context)!;
    await _firestore
        .collection('users')
        .doc(_userId)
        .collection('collections')
        .doc(collectionId)
        .update({
      'storyIds': FieldValue.arrayRemove([widget.storyId]),
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.removedFromCollection),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }
}
