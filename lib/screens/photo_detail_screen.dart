import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/common/codex_cached_image.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';
import 'chat/new_message_search_screen.dart';

class PhotoDetailScreen extends StatefulWidget {
  final String imageUrl;
  final String description;
  final String ownerId;
  final String boardId;

  const PhotoDetailScreen({
    super.key,
    required this.imageUrl,
    required this.description,
    required this.ownerId,
    required this.boardId,
  });

  @override
  State<PhotoDetailScreen> createState() => _PhotoDetailScreenState();
}

class _PhotoDetailScreenState extends State<PhotoDetailScreen> {
  String? get currentUserId => FirebaseAuth.instance.currentUser?.uid;
  final TextEditingController _commentController = TextEditingController();
  bool _isSendingComment = false;
  late final Stream<DocumentSnapshot> _boardStream;
  late Future<AggregateQuerySnapshot> _commentCountFuture;

  @override
  void initState() {
    super.initState();
    _boardStream = FirebaseFirestore.instance
        .collection('users')
        .doc(widget.ownerId)
        .collection('boards')
        .doc(widget.boardId)
        .snapshots();
    _commentCountFuture = _fetchCommentCount();
  }

  Future<AggregateQuerySnapshot> _fetchCommentCount() {
    return FirebaseFirestore.instance
        .collection('users')
        .doc(widget.ownerId)
        .collection('boards')
        .doc(widget.boardId)
        .collection('comments')
        .count()
        .get();
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _toggleLike() async {
    if (currentUserId == null) return;
    HapticFeedback.lightImpact();
    final docRef = FirebaseFirestore.instance
        .collection('users')
        .doc(widget.ownerId)
        .collection('boards')
        .doc(widget.boardId);
    final doc = await docRef.get();
    if (doc.exists) {
      final List likes = doc.data()?['likes'] ?? [];
      if (likes.contains(currentUserId)) {
        docRef.update({'likes': FieldValue.arrayRemove([currentUserId])});
      } else {
        docRef.update({'likes': FieldValue.arrayUnion([currentUserId])});
      }
    }
  }

  Future<void> _addComment() async {
    if (_commentController.text.isEmpty || currentUserId == null) return;
    setState(() => _isSendingComment = true);

    try {
      final l10n = AppLocalizations.of(context)!;
      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .get();
      final userData = userDoc.data() as Map<String, dynamic>;

      await FirebaseFirestore.instance
          .collection('users')
          .doc(widget.ownerId)
          .collection('boards')
          .doc(widget.boardId)
          .collection('comments')
          .add({
        'text': _commentController.text,
        'userId': currentUserId,
        'userName': userData['name'] ?? l10n.userColumn,
        'userPic': userData['profilePic'] ?? '',
        'createdAt': FieldValue.serverTimestamp(),
      });

      _commentController.clear();
      if (mounted) {
        setState(() => _commentCountFuture = _fetchCommentCount());
        FocusScope.of(context).unfocus();
      }
    } catch (e) {
      debugPrint('Yorum hatası: $e');
    } finally {
      if (mounted) setState(() => _isSendingComment = false);
    }
  }

  void _showCommentsSheet() {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 12,
            right: 12,
            bottom: MediaQuery.of(context).viewInsets.bottom + 12,
          ),
          child: Container(
            height: MediaQuery.of(context).size.height * 0.65,
            decoration: BoxDecoration(
              color: t.surfaceCard,
              borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
              border: Border.all(
                color: t.borderSubtle,
                width: FolioMetrics.hairline,
              ),
            ),
            child: Column(
              children: [
                const SizedBox(height: 12),
                Container(
                  width: 34,
                  height: 4,
                  decoration: BoxDecoration(
                    color: t.borderSubtle,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.comments,
                  style: FolioTypography.display(
                    color: t.inkPrimary,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 10),
                Divider(color: t.borderSubtle, height: 1),
                Expanded(
                  child: StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection('users')
                        .doc(widget.ownerId)
                        .collection('boards')
                        .doc(widget.boardId)
                        .collection('comments')
                        .orderBy('createdAt', descending: true)
                        .limit(50)
                        .snapshots(),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return const CommentListSkeleton(count: 4);
                      }
                      final comments = snapshot.data!.docs;
                      if (comments.isEmpty) {
                        return Center(
                          child: Text(
                            l10n.beFirstToComment,
                            style: FolioTypography.body(color: t.inkMuted),
                          ),
                        );
                      }

                      return ListView.builder(
                        itemCount: comments.length,
                        itemBuilder: (context, index) {
                          final comment =
                              comments[index].data() as Map<String, dynamic>;
                          return ListTile(
                            leading: CodexAvatar(
                              imageUrl: comment['userPic']?.toString(),
                              name: (comment['userName'] ?? '').toString(),
                              radius: 16,
                            ),
                            title: RichText(
                              text: TextSpan(
                                style: FolioTypography.body(
                                  color: t.inkPrimary,
                                  fontSize: 13,
                                ),
                                children: [
                                  TextSpan(
                                    text: '${comment['userName']} ',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  TextSpan(text: '${comment['text']}'),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.fromLTRB(12, 8, 8, 10),
                  decoration: BoxDecoration(
                    color: t.surfaceElevated,
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(FolioMetrics.outerRadius),
                    ),
                    border: Border(top: BorderSide(color: t.borderSubtle)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _commentController,
                          style: FolioTypography.body(
                            color: t.inkPrimary,
                            fontSize: 14,
                          ),
                          decoration: InputDecoration(
                            hintText: l10n.writeYourOpinion,
                            hintStyle: FolioTypography.body(
                              color: t.inkMuted,
                              fontSize: 14,
                            ),
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            fillColor: Colors.transparent,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                          ),
                        ),
                      ),
                      FolioIconButton(
                        icon: Icons.send_rounded,
                        size: 38,
                        borderRadius: 10,
                        backgroundColor: t.signalCoral,
                        iconColor: Colors.white,
                        borderColor: t.signalCoral,
                        onPressed: _isSendingComment
                            ? null
                            : () async {
                                await _addComment();
                                if (context.mounted) Navigator.pop(context);
                              },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _shareExternal() {
    final l10n = AppLocalizations.of(context)!;
    SharePlus.instance.share(
      ShareParams(text: l10n.shareImageText(widget.imageUrl)),
    );
  }

  void _sendToChat() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            NewMessageSearchScreen(imageToSend: widget.imageUrl),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    const tDark = FolioTokens.dark;

    return Scaffold(
      backgroundColor: tDark.bgCanvas,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(6),
          child: FolioIconButton(
            icon: Icons.arrow_back_rounded,
            size: 38,
            borderRadius: 10,
            backgroundColor: tDark.surfaceCard.withValues(alpha: 0.85),
            iconColor: tDark.inkPrimary,
            borderColor: tDark.borderSubtle,
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          InteractiveViewer(
            minScale: 0.8,
            maxScale: 4.0,
            child: Center(
              child: CodexCachedImage(
                imageUrl: widget.imageUrl,
                fit: BoxFit.contain,
              ),
            ),
          ),
          Positioned(
            right: 12,
            bottom: 92 + MediaQuery.of(context).padding.bottom,
            child: Column(
              children: [
                StreamBuilder<DocumentSnapshot>(
                  stream: _boardStream,
                  builder: (context, snapshot) {
                    if (!snapshot.hasData || snapshot.data?.data() == null) {
                      return const SizedBox.shrink();
                    }
                    final data = snapshot.data!.data() as Map<String, dynamic>;
                    final likes = (data['likes'] as List?) ?? [];
                    final isLiked =
                        currentUserId != null && likes.contains(currentUserId);
                    return _buildRailAction(
                      tDark: tDark,
                      icon: isLiked
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      color: isLiked ? tDark.signalCoral : tDark.inkPrimary,
                      label: '${likes.length}',
                      onTap: _toggleLike,
                    );
                  },
                ),
                const SizedBox(height: 14),
                FutureBuilder<AggregateQuerySnapshot>(
                  future: _commentCountFuture,
                  builder: (context, snapshot) {
                    final count =
                        snapshot.hasData ? (snapshot.data!.count ?? 0) : 0;
                    return _buildRailAction(
                      tDark: tDark,
                      icon: Icons.chat_bubble_outline_rounded,
                      color: tDark.inkPrimary,
                      label: '$count',
                      onTap: _showCommentsSheet,
                    );
                  },
                ),
                const SizedBox(height: 14),
                _buildRailAction(
                  tDark: tDark,
                  icon: Icons.send_rounded,
                  color: tDark.inkPrimary,
                  label: l10n.send,
                  onTap: _sendToChat,
                ),
                const SizedBox(height: 14),
                _buildRailAction(
                  tDark: tDark,
                  icon: Icons.share_rounded,
                  color: tDark.inkPrimary,
                  label: l10n.share,
                  onTap: _shareExternal,
                ),
              ],
            ),
          ),
          if (widget.description.isNotEmpty)
            Positioned(
              left: 16,
              bottom: 24 + MediaQuery.of(context).padding.bottom,
              right: 84,
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: tDark.surfaceCard.withValues(alpha: 0.92),
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  border: Border.all(color: tDark.borderSubtle),
                ),
                child: Text(
                  widget.description,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: FolioTypography.body(
                    color: tDark.inkPrimary,
                    fontSize: 13.5,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildRailAction({
    required FolioTokens tDark,
    required IconData icon,
    required Color color,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: tDark.surfaceCard.withValues(alpha: 0.90),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: tDark.borderSubtle,
                width: FolioMetrics.hairline,
              ),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: FolioTypography.mono(
              color: tDark.inkPrimary,
              fontSize: 10,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
