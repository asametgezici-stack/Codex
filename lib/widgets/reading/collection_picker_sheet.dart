import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';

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
  Set<String> _selectedCollections = {};

  @override
  void dispose() {
    _newCollectionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (_userId == null) {
        final l10n = AppLocalizations.of(context)!;
      return Center(child: Text(l10n.girisYapmanizGerekiyor));
    }

    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Handle
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[400],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          
          // Header
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                // Story thumbnail
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: widget.storyCoverUrl != null
                      ? CachedNetworkImage(
                          imageUrl: widget.storyCoverUrl!,
                          width: 50,
                          height: 70,
                          fit: BoxFit.cover,
                        )
                      : Container(
                          width: 50,
                          height: 70,
                          color: Colors.grey[300],
                          child: const Icon(Icons.book, color: Colors.grey),
                        ),
                ),
                const SizedBox(width: 16),
                
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.addToCollection, style: GoogleFonts.montserrat(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.storyTitle,
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 13,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
          
          const Divider(height: 1),
          
          // Create new collection
          _buildCreateNewSection(),
          
          const Divider(height: 1),
          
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
                  return const Center(child: CircularProgressIndicator());
                }

                final collections = snapshot.data?.docs ?? [];

                if (collections.isEmpty) {
                  return _buildEmptyState();
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: collections.length,
                  itemBuilder: (context, index) {
                    final doc = collections[index];
                    final data = doc.data() as Map<String, dynamic>;
                    final storyIds = List<String>.from(data['storyIds'] ?? []);
                    final isInCollection = storyIds.contains(widget.storyId);

                    return _buildCollectionTile(
                      id: doc.id,
                      name: data['name'] ?? 'Koleksiyon',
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
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveChanges,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text('${_selectedCollections.length} Koleksiyona Ekle'),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCreateNewSection() {
      final l10n = AppLocalizations.of(context)!;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.all(16),
      child: _isCreating
          ? Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _newCollectionController,
                    autofocus: true,
                    decoration: InputDecoration(
                      hintText: l10n.koleksiyonAdi,
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.check, color: Colors.green),
                  onPressed: _createCollection,
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.red),
                  onPressed: () => setState(() {
                    _isCreating = false;
                    _newCollectionController.clear();
                  }),
                ),
              ],
            )
          : GestureDetector(
              onTap: () => setState(() => _isCreating = true),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.orange.withOpacity(0.3)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_circle_outline, color: Colors.orange.shade700),
                    const SizedBox(width: 8),
                    Text(l10n.yeniKoleksiyonOlustur, style: TextStyle(
                        color: Colors.orange.shade700,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildCollectionTile({
    required String id,
    required String name,
    String? coverUrl,
    required int storyCount,
    required bool isInCollection,
  }) {
    final isSelected = _selectedCollections.contains(id) || isInCollection;

    return ListTile(
      onTap: () {
        setState(() {
          if (isInCollection) {
            // Already in collection, remove
            _removeFromCollection(id);
          } else if (_selectedCollections.contains(id)) {
            _selectedCollections.remove(id);
          } else {
            _selectedCollections.add(id);
          }
        });
      },
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: coverUrl != null
            ? CachedNetworkImage(
                imageUrl: coverUrl,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              )
            : Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.purple.shade200, Colors.blue.shade200],
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.collections_bookmark, color: Colors.white),
              ),
      ),
      title: Text(
        name,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        '$storyCount hikaye',
        style: TextStyle(color: Colors.grey[600], fontSize: 12),
      ),
      trailing: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected ? Colors.orange : Colors.transparent,
          border: Border.all(
            color: isSelected ? Colors.orange : Colors.grey[400]!,
            width: 2,
          ),
        ),
        child: isSelected
            ? const Icon(Icons.check, size: 18, color: Colors.white)
            : null,
      ),
    );
  }

  Widget _buildEmptyState() {
      final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.collections_bookmark_outlined,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(l10n.noCollectionsYet, style: TextStyle(
              color: Colors.grey[600],
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(l10n.createFirstCollection, style: TextStyle(color: Colors.grey[500], fontSize: 13),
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
      'createdAt': FieldValue.serverTimestamp(),
    });

    _newCollectionController.clear();
    setState(() => _isCreating = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.white),
              const SizedBox(width: 8),
              Text('"$name" oluşturuldu ve hikaye eklendi!'),
            ],
          ),
          backgroundColor: Colors.green,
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
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.collections_bookmark, color: Colors.white),
              const SizedBox(width: 8),
              Text('${_selectedCollections.length} koleksiyona eklendi'),
            ],
          ),
          backgroundColor: Colors.orange,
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
