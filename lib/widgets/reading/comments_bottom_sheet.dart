import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../user_badge_widget.dart';

class CommentsBottomSheet extends StatefulWidget {
  final String storyId;
  final String chapterId;
  final TextEditingController controller;
  final VoidCallback onSubmit;

  const CommentsBottomSheet({
    super.key,
    required this.storyId,
    required this.chapterId,
    required this.controller,
    required this.onSubmit,
  });

  @override
  State<CommentsBottomSheet> createState() => _CommentsBottomSheetState();
}

class _CommentsBottomSheetState extends State<CommentsBottomSheet>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  bool get _isDark => Theme.of(context).brightness == Brightness.dark;
  Color get _surfaceColor => _isDark ? const Color(0xFF1A1A2E) : Colors.white;
  Color get _cardColor => _isDark ? Colors.white.withValues(alpha: 0.06) : Colors.grey.shade50;
  Color get _borderColor => _isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.06);
  Color get _textPrimary => _isDark ? Colors.white : const Color(0xFF1A1A2E);
  Color get _textSecondary => _isDark ? Colors.white60 : Colors.black54;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          height: MediaQuery.of(context).size.height * 0.78,
          decoration: BoxDecoration(
            color: _isDark
                ? const Color(0xFF0F0E14).withValues(alpha: 0.95)
                : Colors.white.withValues(alpha: 0.97),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
            border: Border.all(color: _borderColor, width: 0.5),
          ),
          child: Column(
            children: [
              // — Drag Handle & Header —
              _buildHeader(l10n),

              // — Tab Bar —
              _buildTabBar(l10n),

              // — Tab Content —
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildChapterCommentsList(),
                    _buildInlineCommentsList(),
                  ],
                ),
              ),

              // — Input Bar —
              _buildCommentInput(l10n),
            ],
          ),
        ),
      ),
    );
  }

  // ═══════════════════════════════════════
  //  HEADER
  // ═══════════════════════════════════════
  Widget _buildHeader(AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 4),
      child: Column(
        children: [
          // Drag handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: _isDark ? Colors.white24 : Colors.grey.shade300,
              borderRadius: BorderRadius.circular(100),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.chat_bubble_rounded, color: Colors.orange, size: 20),
              const SizedBox(width: 8),
              Text(
                l10n.comments,
                style: GoogleFonts.outfit(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: _textPrimary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════
  //  TAB BAR
  // ═══════════════════════════════════════
  Widget _buildTabBar(AppLocalizations l10n) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: _isDark ? Colors.white.withValues(alpha: 0.06) : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(14),
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          color: _isDark ? Colors.white.withValues(alpha: 0.12) : Colors.white,
          borderRadius: BorderRadius.circular(11),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        labelColor: Colors.orange,
        unselectedLabelColor: _textSecondary,
        labelStyle: GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 13),
        unselectedLabelStyle: GoogleFonts.outfit(fontWeight: FontWeight.w500, fontSize: 13),
        tabs: [
          Tab(text: l10n.chapterComments),
          Tab(text: l10n.inlineComments),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════
  //  CHAPTER COMMENTS LIST
  // ═══════════════════════════════════════
  Widget _buildChapterCommentsList() {
    final l10n = AppLocalizations.of(context)!;
    final currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('chapters')
          .doc(widget.chapterId)
          .collection('comments')
          .orderBy('createdAt', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return _buildEmptyState(l10n.beFirstToComment, Icons.chat_bubble_outline_rounded);
        }
        final comments = snapshot.data!.docs;
        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          itemCount: comments.length,
          itemBuilder: (context, index) {
            final commentDoc = comments[index];
            final comment = commentDoc.data() as Map<String, dynamic>;
            final bool isOwner = comment['userId'] == currentUserId;

            return _CommentBubbleCard(
              userName: comment['userName'] ?? l10n.userColumn,
              userPic: comment['userPic'] ?? "https://picsum.photos/150",
              userId: comment['userId'],
              text: comment['text'] ?? "",
              timestamp: comment['createdAt'],
              isEdited: comment['isEdited'] == true,
              isOwner: isOwner,
              isDark: _isDark,
              cardColor: _cardColor,
              borderColor: _borderColor,
              textPrimary: _textPrimary,
              textSecondary: _textSecondary,
              onLongPress: isOwner
                  ? () => _showCommentOptionsDialog(commentDoc.id, comment['text'] ?? "", false)
                  : null,
            );
          },
        );
      },
    );
  }

  // ═══════════════════════════════════════
  //  INLINE COMMENTS LIST
  // ═══════════════════════════════════════
  Widget _buildInlineCommentsList() {
    final l10n = AppLocalizations.of(context)!;
    final currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('chapters')
          .doc(widget.chapterId)
          .collection('inline_comments')
          .orderBy('timestamp', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return _buildEmptyState(l10n.noInlineComments, Icons.format_quote_rounded);
        }
        final comments = snapshot.data!.docs;
        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          itemCount: comments.length,
          itemBuilder: (context, index) {
            final commentDoc = comments[index];
            final comment = commentDoc.data() as Map<String, dynamic>;
            final bool isOwner = comment['userId'] == currentUserId;

            return _InlineCommentCard(
              userName: comment['userName'] ?? l10n.userColumn,
              userPic: comment['userPic'] ?? "https://picsum.photos/150",
              userId: comment['userId'],
              selection: comment['selection'] ?? "",
              commentText: comment['comment'] ?? "",
              timestamp: comment['timestamp'],
              isEdited: comment['isEdited'] == true,
              isOwner: isOwner,
              isDark: _isDark,
              cardColor: _cardColor,
              borderColor: _borderColor,
              textPrimary: _textPrimary,
              textSecondary: _textSecondary,
              onLongPress: isOwner
                  ? () => _showCommentOptionsDialog(commentDoc.id, comment['comment'] ?? "", true)
                  : null,
            );
          },
        );
      },
    );
  }

  // ═══════════════════════════════════════
  //  EMPTY STATE
  // ═══════════════════════════════════════
  Widget _buildEmptyState(String message, IconData icon) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.orange.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 40, color: Colors.orange.withValues(alpha: 0.6)),
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: GoogleFonts.outfit(
              fontSize: 15,
              color: _textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════
  //  INPUT BAR (Floating Capsule)
  // ═══════════════════════════════════════
  Widget _buildCommentInput(AppLocalizations l10n) {
    return Container(
      padding: EdgeInsets.fromLTRB(16, 10, 10, MediaQuery.of(context).viewInsets.bottom + MediaQuery.of(context).padding.bottom + 12),
      decoration: BoxDecoration(
        color: _surfaceColor,
        border: Border(top: BorderSide(color: _borderColor, width: 0.5)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: _cardColor,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: _borderColor, width: 0.8),
              ),
              child: TextField(
                controller: widget.controller,
                style: GoogleFonts.outfit(fontSize: 14, color: _textPrimary),
                decoration: InputDecoration(
                  hintText: l10n.writeChapterComment,
                  hintStyle: GoogleFonts.outfit(fontSize: 14, color: _textSecondary),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                  isDense: true,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFF8C00), Color(0xFFFF6B00)],
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.orange.withValues(alpha: 0.35),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: IconButton(
              onPressed: widget.onSubmit,
              icon: const Icon(Icons.arrow_upward_rounded, color: Colors.white, size: 22),
              padding: const EdgeInsets.all(10),
              constraints: const BoxConstraints(),
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════
  //  OPTIONS DIALOG (Edit / Delete)
  // ═══════════════════════════════════════
  void _showCommentOptionsDialog(String commentId, String currentText, bool isInline) {
    final l10n = AppLocalizations.of(context)!;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _surfaceColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: _borderColor),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: _isDark ? Colors.white24 : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(100),
              ),
            ),
            const SizedBox(height: 12),
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.edit_rounded, color: Colors.blue, size: 20),
              ),
              title: Text(l10n.edit, style: GoogleFonts.outfit(fontWeight: FontWeight.w600, color: _textPrimary)),
              onTap: () {
                Navigator.pop(ctx);
                _showEditCommentDialog(commentId, currentText, isInline, l10n);
              },
            ),
            Divider(height: 1, indent: 16, endIndent: 16, color: _borderColor),
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.delete_rounded, color: Colors.red, size: 20),
              ),
              title: Text(l10n.delete, style: GoogleFonts.outfit(fontWeight: FontWeight.w600, color: Colors.red)),
              onTap: () async {
                Navigator.pop(ctx);
                await _deleteComment(commentId, isInline);
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.commentDeleted)));
                }
              },
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  void _showEditCommentDialog(String commentId, String currentText, bool isInline, AppLocalizations l10n) {
    final controller = TextEditingController(text: currentText);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: _surfaceColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(l10n.editComment, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: _textPrimary)),
        content: Container(
          decoration: BoxDecoration(
            color: _cardColor,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _borderColor),
          ),
          child: TextField(
            controller: controller,
            maxLines: 4,
            style: GoogleFonts.outfit(color: _textPrimary, fontSize: 14),
            decoration: InputDecoration(
              hintText: l10n.writeChapterComment,
              hintStyle: GoogleFonts.outfit(color: _textSecondary, fontSize: 14),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.all(12),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel, style: GoogleFonts.outfit(color: _textSecondary)),
          ),
          ElevatedButton(
            onPressed: () async {
              final text = controller.text.trim();
              if (text.isNotEmpty) {
                await _updateComment(commentId, text, isInline);
                if (ctx.mounted) {
                  Navigator.pop(ctx);
                }
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.commentUpdated)));
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text(l10n.save, style: GoogleFonts.outfit(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    ).then((_) => controller.dispose());
  }

  // ═══════════════════════════════════════
  //  FIRESTORE OPS (Preserved)
  // ═══════════════════════════════════════
  Future<void> _deleteComment(String commentId, bool isInline) async {
    final collection = isInline ? 'inline_comments' : 'comments';
    final storyRef = FirebaseFirestore.instance.collection('stories').doc(widget.storyId);
    final chapterRef = storyRef.collection('chapters').doc(widget.chapterId);

    await chapterRef.collection(collection).doc(commentId).delete();

    if (!isInline) {
      await storyRef.collection('comments').doc(commentId).delete();
      await chapterRef.update({'comments': FieldValue.increment(-1)});
      await storyRef.update({'stats.comments': FieldValue.increment(-1)});
    }
  }

  Future<void> _updateComment(String commentId, String newText, bool isInline) async {
    final collection = isInline ? 'inline_comments' : 'comments';
    final fieldName = isInline ? 'comment' : 'text';
    final storyRef = FirebaseFirestore.instance.collection('stories').doc(widget.storyId);
    final chapterRef = storyRef.collection('chapters').doc(widget.chapterId);

    await chapterRef.collection(collection).doc(commentId).update({fieldName: newText, 'isEdited': true});

    if (!isInline) {
      await storyRef.collection('comments').doc(commentId).update({fieldName: newText, 'isEdited': true});
    }
  }
}

// ═══════════════════════════════════════════
//  COMMENT BUBBLE CARD (Chapter Comments)
// ═══════════════════════════════════════════
class _CommentBubbleCard extends StatelessWidget {
  final String userName;
  final String userPic;
  final String? userId;
  final String text;
  final dynamic timestamp;
  final bool isEdited;
  final bool isOwner;
  final bool isDark;
  final Color cardColor;
  final Color borderColor;
  final Color textPrimary;
  final Color textSecondary;
  final VoidCallback? onLongPress;

  const _CommentBubbleCard({
    required this.userName,
    required this.userPic,
    this.userId,
    required this.text,
    this.timestamp,
    this.isEdited = false,
    required this.isOwner,
    required this.isDark,
    required this.cardColor,
    required this.borderColor,
    required this.textPrimary,
    required this.textSecondary,
    this.onLongPress,
  });

  String _formatTime(dynamic ts) {
    if (ts == null) return "";
    try {
      final date = (ts as Timestamp).toDate();
      return timeago.format(date);
    } catch (_) {
      return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return GestureDetector(
      onLongPress: onLongPress,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isOwner ? Colors.orange.withValues(alpha: 0.25) : borderColor,
            width: 0.8,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User row
            Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundImage: NetworkImage(userPic),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Row(
                    children: [
                      Text(
                        userName,
                        style: GoogleFonts.outfit(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: textPrimary,
                        ),
                      ),
                      if (userId != null)
                        FutureBuilder<DocumentSnapshot>(
                          future: FirebaseFirestore.instance.collection('users').doc(userId).get(),
                          builder: (context, snap) {
                            final l10n = AppLocalizations.of(context)!;
                            if (snap.hasData && snap.data?.data() != null) {
                              return Padding(
                                padding: const EdgeInsets.only(left: 4),
                                child: UserBadgeWidget(
                                  userData: snap.data!.data() as Map<String, dynamic>,
                                  iconSize: 14,
                                ),
                              );
                            }
                            return const SizedBox.shrink();
                          },
                        ),
                    ],
                  ),
                ),
                Text(
                  _formatTime(timestamp),
                  style: GoogleFonts.outfit(fontSize: 11, color: textSecondary),
                ),
                if (isOwner)
                  Padding(
                    padding: const EdgeInsets.only(left: 6),
                    child: Icon(Icons.more_horiz_rounded, size: 18, color: textSecondary),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            // Comment text
            Text(
              text,
              style: GoogleFonts.outfit(
                fontSize: 14,
                color: textPrimary.withValues(alpha: 0.9),
                height: 1.5,
              ),
            ),
            if (isEdited)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(l10n.messageEdited, style: GoogleFonts.outfit(fontSize: 11, color: textSecondary, fontStyle: FontStyle.italic),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════
//  INLINE COMMENT CARD
// ═══════════════════════════════════════════
class _InlineCommentCard extends StatelessWidget {
  final String userName;
  final String userPic;
  final String? userId;
  final String selection;
  final String commentText;
  final dynamic timestamp;
  final bool isEdited;
  final bool isOwner;
  final bool isDark;
  final Color cardColor;
  final Color borderColor;
  final Color textPrimary;
  final Color textSecondary;
  final VoidCallback? onLongPress;

  const _InlineCommentCard({
    required this.userName,
    required this.userPic,
    this.userId,
    required this.selection,
    required this.commentText,
    this.timestamp,
    this.isEdited = false,
    required this.isOwner,
    required this.isDark,
    required this.cardColor,
    required this.borderColor,
    required this.textPrimary,
    required this.textSecondary,
    this.onLongPress,
  });

  String _formatTime(dynamic ts) {
    if (ts == null) return "";
    try {
      final date = (ts as Timestamp).toDate();
      return timeago.format(date);
    } catch (_) {
      return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return GestureDetector(
      onLongPress: onLongPress,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor, width: 0.8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User row
            Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundImage: NetworkImage(userPic),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Row(
                    children: [
                      Text(
                        userName,
                        style: GoogleFonts.outfit(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Colors.orange,
                        ),
                      ),
                      if (userId != null)
                        FutureBuilder<DocumentSnapshot>(
                          future: FirebaseFirestore.instance.collection('users').doc(userId).get(),
                          builder: (context, snap) {
                            final l10n = AppLocalizations.of(context)!;
                            if (snap.hasData && snap.data?.data() != null) {
                              return Padding(
                                padding: const EdgeInsets.only(left: 4),
                                child: UserBadgeWidget(
                                  userData: snap.data!.data() as Map<String, dynamic>,
                                  iconSize: 14,
                                ),
                              );
                            }
                            return const SizedBox.shrink();
                          },
                        ),
                    ],
                  ),
                ),
                Text(
                  _formatTime(timestamp),
                  style: GoogleFonts.outfit(fontSize: 11, color: textSecondary),
                ),
                if (isOwner)
                  Padding(
                    padding: const EdgeInsets.only(left: 6),
                    child: Icon(Icons.more_horiz_rounded, size: 18, color: textSecondary),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            // Quoted selection
            if (selection.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.orange.withValues(alpha: 0.08)
                      : Colors.orange.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(10),
                  border: Border(
                    left: BorderSide(color: Colors.orange.withValues(alpha: 0.5), width: 3),
                  ),
                ),
                child: Text(
                  "\"$selection\"",
                  style: GoogleFonts.outfit(
                    fontSize: 12.5,
                    fontStyle: FontStyle.italic,
                    color: textSecondary,
                    height: 1.4,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            const SizedBox(height: 8),
            // Comment text
            Text(
              commentText,
              style: GoogleFonts.outfit(
                fontSize: 14,
                color: textPrimary.withValues(alpha: 0.9),
                height: 1.5,
              ),
            ),
            if (isEdited)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(l10n.messageEdited, style: GoogleFonts.outfit(fontSize: 11, color: textSecondary, fontStyle: FontStyle.italic),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
