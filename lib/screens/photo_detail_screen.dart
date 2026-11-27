import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:share_plus/share_plus.dart';
import 'chat/new_message_search_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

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

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _toggleLike() async {
    if (currentUserId == null) return;
    final docRef = FirebaseFirestore.instance
        .collection('users')
        .doc(widget.ownerId)
        .collection('boards')
        .doc(widget.boardId);
    final doc = await docRef.get();
    if (doc.exists) {
      List likes = doc.data()?['likes'] ?? [];
      if (likes.contains(currentUserId)) {
        docRef.update({
          'likes': FieldValue.arrayRemove([currentUserId]),
        });
      } else {
        docRef.update({
          'likes': FieldValue.arrayUnion([currentUserId]),
        });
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
        'userPic': userData['profilePic'] ?? "",
        'createdAt': FieldValue.serverTimestamp(),
      });

      _commentController.clear();
      if (mounted) FocusScope.of(context).unfocus();
    } catch (e) {
      debugPrint("Yorum hatası: $e");
    } finally {
      if (mounted) setState(() => _isSendingComment = false);
    }
  }

  void _showCommentsSheet() {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF14131E) : Colors.white;
    final surfaceColor = isDark ? const Color(0xFF1E1D2A) : Colors.grey[100]!;
    final textColor = isDark ? Colors.white : Colors.black87;
    final subtleTextColor = isDark ? Colors.white54 : Colors.black54;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: bgColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.65,
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 12, bottom: 12),
                  width: 44,
                  height: 4,
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white24 : Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Text(
                  l10n.comments,
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: textColor,
                  ),
                ),
                Divider(color: isDark ? Colors.white12 : Colors.black12),
                Expanded(
                  child: StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection('users')
                        .doc(widget.ownerId)
                        .collection('boards')
                        .doc(widget.boardId)
                        .collection('comments')
                        .orderBy('createdAt', descending: true)
                        .snapshots(),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      final comments = snapshot.data!.docs;
                      if (comments.isEmpty) {
                        return Center(
                          child: Text(
                            l10n.beFirstToComment,
                            style: GoogleFonts.outfit(color: subtleTextColor),
                          ),
                        );
                      }

                      return ListView.builder(
                        itemCount: comments.length,
                        itemBuilder: (context, index) {
                          final comment =
                              comments[index].data() as Map<String, dynamic>;
                          return ListTile(
                            leading: CircleAvatar(
                              backgroundImage: NetworkImage(
                                comment['userPic'] ??
                                    "https://picsum.photos/150",
                              ),
                              radius: 16,
                            ),
                            title: RichText(
                              text: TextSpan(
                                style: GoogleFonts.outfit(color: textColor, fontSize: 13),
                                children: [
                                  TextSpan(
                                    text: "${comment['userName']} ",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  TextSpan(text: comment['text']),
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
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: surfaceColor,
                    border: Border(
                      top: BorderSide(color: isDark ? Colors.white10 : Colors.grey.shade300),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _commentController,
                          style: GoogleFonts.outfit(color: textColor, fontSize: 14),
                          decoration: InputDecoration(
                            hintText: l10n.writeYourOpinion,
                            hintStyle: GoogleFonts.outfit(color: subtleTextColor, fontSize: 14),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        icon: _isSendingComment
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.send_rounded, color: Colors.orange),
                        onPressed: _isSendingComment
                            ? null
                            : () async {
                                await _addComment();
                                if (mounted) Navigator.pop(context);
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
    Share.share(l10n.shareImageText(widget.imageUrl));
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

    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
            shadows: [Shadow(color: Colors.black, blurRadius: 10)],
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          InteractiveViewer(
            child: Image.network(
              widget.imageUrl,
              fit: BoxFit.contain,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return const Center(
                  child: CircularProgressIndicator(color: Colors.orange),
                );
              },
            ),
          ),
          Positioned(
            right: 10,
            bottom: 100,
            child: Column(
              children: [
                StreamBuilder<DocumentSnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('users')
                      .doc(widget.ownerId)
                      .collection('boards')
                      .doc(widget.boardId)
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) return const SizedBox();
                    final data = snapshot.data!.data() as Map<String, dynamic>;
                    final likes = (data['likes'] as List?) ?? [];
                    final isLiked = currentUserId != null && likes.contains(currentUserId);
                    return _buildRightButton(
                      icon: isLiked ? Icons.favorite : Icons.favorite_border,
                      color: isLiked ? Colors.red : Colors.white,
                      label: "${likes.length}",
                      onTap: _toggleLike,
                    );
                  },
                ),
                const SizedBox(height: 20),
                StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('users')
                      .doc(widget.ownerId)
                      .collection('boards')
                      .doc(widget.boardId)
                      .collection('comments')
                      .snapshots(),
                  builder: (context, snapshot) {
                    final l10n = AppLocalizations.of(context)!;
                    final count =
                        snapshot.hasData ? snapshot.data!.docs.length : 0;
                    return _buildRightButton(
                      icon: Icons.chat_bubble_outline,
                      label: "$count",
                      onTap: _showCommentsSheet,
                    );
                  },
                ),
                const SizedBox(height: 20),
                _buildRightButton(
                  icon: Icons.send,
                  label: l10n.send,
                  onTap: _sendToChat,
                ),
                const SizedBox(height: 20),
                _buildRightButton(
                  icon: Icons.share,
                  label: l10n.share,
                  onTap: _shareExternal,
                ),
              ],
            ),
          ),
          Positioned(
            left: 16,
            bottom: 40,
            right: 80,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (widget.description.isNotEmpty)
                  Text(
                    widget.description,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      shadows: [
                        Shadow(
                          color: Colors.black,
                          blurRadius: 5,
                          offset: Offset(1, 1),
                        ),
                      ],
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRightButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color color = Colors.white,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(
            icon,
            color: color,
            size: 32,
            shadows: const [Shadow(color: Colors.black54, blurRadius: 10)],
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              shadows: const [Shadow(color: Colors.black54, blurRadius: 5)],
            ),
          ),
        ],
      ),
    );
  }
}
