import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../../theme/mobile_folio_theme.dart';
import '../../mobile/folio_bento.dart';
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
  late Stream<QuerySnapshot> _boardsStream;
  late Stream<QuerySnapshot> _teasersStream;

  @override
  void initState() {
    super.initState();
    _initStreams(widget.userId);
  }

  @override
  void didUpdateWidget(covariant BoardsTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.userId != widget.userId) {
      _initStreams(widget.userId);
    }
  }

  void _initStreams(String uid) {
    _boardsStream = FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('boards')
        .orderBy('uploadedAt', descending: true)
        .limit(40)
        .snapshots();
    _teasersStream = FirebaseFirestore.instance
        .collection('story_teasers')
        .where('authorId', isEqualTo: uid)
        .orderBy('createdAt', descending: true)
        .limit(40)
        .snapshots();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final isOwner = widget.userId == widget.currentUserId;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final content = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_isUploading) ...[
            LinearProgressIndicator(minHeight: 3, color: t.signalCoral),
            const SizedBox(height: 16),
          ],
          // 1. Panolar Section Header
          Text(
            folioUpper(context, l10n.boards),
            style: FolioTypography.mono(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: t.inkMuted,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 20),

          // Photos Grid
          StreamBuilder<QuerySnapshot>(
            stream: _boardsStream,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(
                    child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: CircularProgressIndicator(color: t.signalCoral)));
              }

              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                final l10n = AppLocalizations.of(context)!;
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: FolioBentoCard(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 28),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.dashboard_outlined,
                              size: 48, color: t.signalCoral),
                          const SizedBox(height: 14),
                          Text(
                            l10n.boardEmpty,
                            textAlign: TextAlign.center,
                            style: FolioTypography.body(
                                color: t.inkSecondary, fontSize: 14),
                          ),
                          if (isOwner) ...[
                            const SizedBox(height: 16),
                            FolioTactileButton(
                              label: l10n.addFirstBoardPhoto,
                              leadingIcon: Icons.add_a_photo_rounded,
                              height: 42,
                              onPressed: () => pickAndUploadImage(),
                            ),
                          ],
                        ],
                      ),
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
    final t = context.folio;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          folioUpper(context, l10n.codysTeasersTitle),
          style: FolioTypography.mono(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: t.inkMuted,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 16),
        StreamBuilder<QuerySnapshot>(
          stream: _teasersStream,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return SizedBox(
                height: 120,
                child: Center(
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: t.signalCoral,
                  ),
                ),
              );
            }

            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return FolioBentoCard(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(Icons.video_collection_outlined,
                        size: 32, color: t.inkMuted),
                    const SizedBox(height: 10),
                    Text(
                      l10n.codyEmpty,
                      style: FolioTypography.body(
                          color: t.inkSecondary, fontSize: 13),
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
                child: Text(folioUpper(context, l10n.cancel))),
            ElevatedButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(folioUpper(context, l10n.share))),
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
              child: Text(folioUpper(context, l10n.cancel))),
          ElevatedButton(
              onPressed: () => Navigator.pop(ctx, true),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text(folioUpper(context, l10n.delete),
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
