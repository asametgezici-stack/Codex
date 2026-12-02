import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../mobile/folio_buttons.dart';
import '../../../screens/photo_detail_screen.dart';
import '../../../screens/teaser_detail_screen.dart';
import '../../../models/story_teaser.dart';
import '../../../utils/image_operation_helper.dart';

class BoardsTab extends StatefulWidget {
  final String userId;
  final String currentUserId;

  const BoardsTab(
      {super.key, required this.userId, required this.currentUserId});

  @override
  State<BoardsTab> createState() => BoardsTabState();
}

class BoardsTabState extends State<BoardsTab> {
  final ImageOperationHelper _imageHelper = ImageOperationHelper();
  bool _isUploading = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isOwner = widget.userId == widget.currentUserId;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final content = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_isUploading) ...[
            const LinearProgressIndicator(minHeight: 3),
            const SizedBox(height: 16),
          ],
          // 1. Panolar Section Header
          Text(
            l10n.boards.toUpperCase(),
            style: GoogleFonts.outfit(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 20),

          // Photos Grid
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('users')
                .doc(widget.userId)
                .collection('boards')
                .orderBy('uploadedAt', descending: true)
                .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                    child: Padding(
                        padding: EdgeInsets.all(20),
                        child: CircularProgressIndicator()));
              }

              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                final l10n = AppLocalizations.of(context)!;
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      children: [
                        const SizedBox(height: 40),
                        Icon(Icons.dashboard_outlined,
                            size: 64,
                            color: isDark
                                ? Colors.white.withValues(alpha: 0.12)
                                : Colors.black.withValues(alpha: 0.12)),
                        const SizedBox(height: 16),
                        Text(l10n.boardEmpty,
                            style: GoogleFonts.outfit(color: Colors.grey)),
                        if (isOwner) ...[
                          const SizedBox(height: 16),
                          if (!kIsWeb)
                            FolioTactileButton(
                              label: l10n.addFirstBoardPhoto,
                              leadingIcon: Icons.add_a_photo_rounded,
                              height: 42,
                              onPressed: () => pickAndUploadImage(),
                            )
                          else
                            ElevatedButton.icon(
                              onPressed: () => pickAndUploadImage(),
                              icon: const Icon(Icons.add_a_photo_rounded, size: 16),
                              label: Text(
                                l10n.addFirstBoardPhoto,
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

              final photos = snapshot.data!.docs;
              return LayoutBuilder(
                builder: (context, constraints) {
                  final int crossAxisCount = constraints.maxWidth > 900
                      ? 4
                      : (constraints.maxWidth > 550 ? 3 : 2);
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      childAspectRatio: 1,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    itemCount: photos.length,
                    itemBuilder: (context, index) {
                      final doc = photos[index];
                      final data = doc.data() as Map<String, dynamic>;
                      return _BoardPhotoCard(
                        id: doc.id,
                        imageUrl: data['imageUrl'] ?? '',
                        description: data['description'] ?? '',
                        isOwner: isOwner,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (c) => PhotoDetailScreen(
                              imageUrl: data['imageUrl'],
                              description: data['description'] ?? "",
                              ownerId: widget.userId,
                              boardId: doc.id,
                            ),
                          ),
                        ),
                        onDelete: () =>
                            _deletePhoto(context, doc.id, data['imageUrl'], l10n),
                      );
                    },
                  );
                },
              );
            },
          ),
          const SizedBox(height: 40),

          // 2. Codys Tanıtımları Section
          _buildCodysSection(context, l10n, isDark),
          const SizedBox(height: 40),
        ],
      ),
    );

    return kIsWeb
        ? content
        : SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: content,
          );
  }

  Widget _buildCodysSection(
      BuildContext context, AppLocalizations l10n, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.codysTeasersTitle,
          style: GoogleFonts.outfit(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.grey,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 20),
        StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('story_teasers')
              .where('authorId', isEqualTo: widget.userId)
              .orderBy('createdAt', descending: true)
              .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const SizedBox(
                height: 120,
                child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
              );
            }

            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                final l10n = AppLocalizations.of(context)!;
              return Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.03)
                      : Colors.black.withValues(alpha: 0.02),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isDark ? Colors.white10 : Colors.black12,
                  ),
                ),
                child: Column(
                  children: [
                    Icon(Icons.video_collection_outlined,
                        size: 32, color: Colors.grey.withValues(alpha: 0.5)),
                    const SizedBox(height: 12),
                    Text(
                      l10n.codyEmpty,
                      style:
                          GoogleFonts.outfit(color: Colors.grey, fontSize: 13),
                    ),
                  ],
                ),
              );
            }

            final teasersList = snapshot.data!.docs
                .map((doc) => StoryTeaser.fromFirestore(doc))
                .toList();
            return SizedBox(
              height: 160,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: teasersList.length,
                itemBuilder: (context, index) {
                  return _buildTeaserCard(context, teasersList, index, isDark);
                },
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildTeaserCard(BuildContext context, List<StoryTeaser> allTeasers,
      int initialIndex, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    final teaser = allTeasers[initialIndex];
    // Utility for hex color
    Color hexToColor(String hexString) {
      if (hexString.isEmpty) return Colors.black;
      final buffer = StringBuffer();
      if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
      buffer.write(hexString.replaceFirst('#', ''));
      return Color(int.parse(buffer.toString(), radix: 16));
    }

    final colors = teaser.gradientColors.map((c) => hexToColor(c)).toList();
    if (colors.length < 2) {
      colors.add(colors.isEmpty ? Colors.grey : colors.first);
    }

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
            builder: (c) => TeaserDetailScreen(
                initialTeasers: allTeasers, initialIndex: initialIndex)),
      ),
      child: Container(
        width: 110,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Background
              if (teaser.backgroundImageUrl != null &&
                  teaser.backgroundImageUrl!.isNotEmpty)
                Image.network(teaser.backgroundImageUrl!, fit: BoxFit.cover)
              else
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: colors,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),

              // Dark Overlay - More intense at bottom for title readability
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withValues(alpha: 0.2),
                      Colors.transparent,
                      Colors.black54,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),

              // Teaser Text Snippet (Quote)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(
                    teaser.teaserText,
                    textAlign: TextAlign.center,
                    maxLines: 8,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.merriweather(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 6,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ),

              // Play Icon - Top Right
              Positioned(
                top: 8,
                right: 8,
                child: Icon(
                  Icons.play_circle_outline_rounded,
                  color: Colors.white.withValues(alpha: 0.5),
                  size: 20,
                ),
              ),

              // Title
              Positioned(
                bottom: 8,
                left: 8,
                right: 8,
                child: Text(
                  teaser.storyTitle ?? l10n.independentPost,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> pickAndUploadImage() async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final dynamic img = await _imageHelper.pickAndCropImage(
          context: context, isProfile: false);
      if (img == null) return;
      if (!mounted) return;

      String desc = "";
      final confirm = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(l10n.sharePhoto),
          content: TextField(
            decoration: InputDecoration(hintText: l10n.writeDescription),
            onChanged: (v) => desc = v,
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(l10n.cancel.toUpperCase())),
            ElevatedButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(l10n.share.toUpperCase())),
          ],
        ),
      );

      if (confirm != true) return;
      setState(() => _isUploading = true);

      final url = await _imageHelper.uploadImage(
          imageFile: img, folderName: 'user_boards/${widget.userId}');
      if (url == null) return;

      await FirebaseFirestore.instance
          .collection('users')
          .doc(widget.userId)
          .collection('boards')
          .add({
        'imageUrl': url,
        'description': desc,
        'uploadedAt': FieldValue.serverTimestamp(),
        'likes': [],
      });
    } finally {
      if (mounted) setState(() => _isUploading = false);
    }
  }

  Future<void> _deletePhoto(BuildContext context, String id, String url,
      AppLocalizations l10n) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteConfirmation),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.cancel.toUpperCase())),
          ElevatedButton(
              onPressed: () => Navigator.pop(ctx, true),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text(l10n.delete.toUpperCase(),
                  style: const TextStyle(color: Colors.white))),
        ],
      ),
    );
    if (confirm == true) {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(widget.userId)
          .collection('boards')
          .doc(id)
          .delete();
      try {
        await FirebaseStorage.instance.refFromURL(url).delete();
      } catch (_) {}
    }
  }
}

class _BoardPhotoCard extends StatelessWidget {
  final String id, imageUrl, description;
  final bool isOwner;
  final VoidCallback onTap, onDelete;

  const _BoardPhotoCard(
      {required this.id,
      required this.imageUrl,
      required this.description,
      required this.isOwner,
      required this.onTap,
      required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 4))
        ],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          GestureDetector(
            onTap: onTap,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: Colors.grey.shade900,
                  child: const Center(
                    child: Icon(Icons.broken_image_outlined, color: Colors.white38, size: 32),
                  ),
                ),
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    color: Colors.grey.shade900,
                    child: const Center(
                      child: SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          if (isOwner)
            Positioned(
              top: 8,
              right: 8,
              child: InkWell(
                onTap: onDelete,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                      color: Colors.black54, shape: BoxShape.circle),
                  child: const Icon(Icons.delete_outline_rounded,
                      color: Colors.white, size: 18),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
