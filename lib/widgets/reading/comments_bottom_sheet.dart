import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../../theme/mobile_folio_theme.dart';
import '../common/codex_cached_image.dart';
import '../mobile/folio_bento.dart';
import '../mobile/folio_buttons.dart';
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    return Container(
      height: MediaQuery.of(context).size.height * 0.78,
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
          _buildHeader(t, l10n),
          _buildTabBar(t, l10n),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildChapterCommentsList(t),
                _buildInlineCommentsList(t),
              ],
            ),
          ),
          _buildCommentInput(t, l10n),
        ],
      ),
    );
  }

  Widget _buildHeader(FolioTokens t, AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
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
                    label: folioUpper(context, l10n.comments),
                    backgroundColor: t.signalCoral.withValues(alpha: 0.14),
                    textColor: t.signalCoral,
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
        ],
      ),
    );
  }

  Widget _buildTabBar(FolioTokens t, AppLocalizations l10n) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: t.surfaceElevated,
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        border: Border.all(color: t.borderSubtle),
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          color: t.contrastBlock,
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius - 3),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        labelColor: t.contrastInk,
        unselectedLabelColor: t.inkSecondary,
        labelStyle: FolioTypography.body(
          color: t.contrastInk,
          fontWeight: FontWeight.w700,
          fontSize: 13,
        ),
        unselectedLabelStyle: FolioTypography.body(
          color: t.inkSecondary,
          fontWeight: FontWeight.w500,
          fontSize: 13,
        ),
        tabs: [
          Tab(text: l10n.chapterComments),
          Tab(text: l10n.inlineComments),
        ],
      ),
    );
  }

  Widget _buildChapterCommentsList(FolioTokens t) {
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
          return _buildEmptyState(
              t, l10n.beFirstToComment, Icons.chat_bubble_outline_rounded);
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
              t: t,
              userName: comment['userName'] ?? l10n.userColumn,
              userPic: comment['userPic'] ?? "",
              userId: comment['userId'],
              text: comment['text'] ?? "",
              timestamp: comment['createdAt'],
              isEdited: comment['isEdited'] == true,
              isOwner: isOwner,
              onLongPress: isOwner
                  ? () => _showCommentOptionsDialog(
                      commentDoc.id, comment['text'] ?? "", false)
                  : null,
            );
          },
        );
      },
    );
  }

  Widget _buildInlineCommentsList(FolioTokens t) {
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
          return _buildEmptyState(
              t, l10n.noInlineComments, Icons.format_quote_rounded);
        }
        final comments = snapshot.data!.docs;
        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          itemCount: comments.length,
          itemBuilder: (context, index) {
            final commentDoc = comments[index];
            final comment = commentDoc.data() as Map<String, dynamic>;
            final bool isOwner = comment['userId'] == currentUserId;
            final String selectionText =
                (comment['selection'] ?? comment['quote'] ?? '').toString();
            final String commentBody =
                (comment['comment'] ?? comment['text'] ?? '').toString();

            return _InlineCommentCard(
              t: t,
              userName: comment['userName'] ?? l10n.userColumn,
              userPic: comment['userPic'] ?? "",
              userId: comment['userId'],
              selection: selectionText,
              commentText: commentBody,
              timestamp: comment['timestamp'],
              isEdited: comment['isEdited'] == true,
              isOwner: isOwner,
              onLongPress: isOwner
                  ? () => _showCommentOptionsDialog(
                      commentDoc.id, commentBody, true)
                  : null,
            );
          },
        );
      },
    );
  }

  Widget _buildEmptyState(FolioTokens t, String message, IconData icon) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: t.signalCoral.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 36, color: t.signalCoral),
          ),
          const SizedBox(height: 14),
          Text(
            message,
            style: FolioTypography.body(
              fontSize: 14.5,
              color: t.inkSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCommentInput(FolioTokens t, AppLocalizations l10n) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        14,
        10,
        14,
        MediaQuery.of(context).viewInsets.bottom +
            MediaQuery.of(context).padding.bottom +
            12,
      ),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        border: Border(top: BorderSide(color: t.borderSubtle)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: t.surfaceElevated,
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                border: Border.all(color: t.borderSubtle),
              ),
              child: TextField(
                controller: widget.controller,
                style: FolioTypography.body(fontSize: 14, color: t.inkPrimary),
                decoration: InputDecoration(
                  hintText: l10n.writeChapterComment,
                  hintStyle:
                      FolioTypography.body(fontSize: 14, color: t.inkMuted),
                  border: InputBorder.none,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  isDense: true,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          FolioIconButton(
            icon: Icons.arrow_upward_rounded,
            size: 44,
            backgroundColor: t.signalCoral,
            borderColor: t.signalCoral,
            iconColor: Colors.white,
            onPressed: widget.onSubmit,
          ),
        ],
      ),
    );
  }

  void _showCommentOptionsDialog(
      String commentId, String currentText, bool isInline) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          border: Border.all(color: t.borderSubtle),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: t.borderSubtle,
                borderRadius: BorderRadius.circular(100),
              ),
            ),
            const SizedBox(height: 12),
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: t.petrolTeal.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius - 2),
                ),
                child:
                    Icon(Icons.edit_rounded, color: t.petrolTeal, size: 20),
              ),
              title: Text(
                l10n.edit,
                style: FolioTypography.body(
                  fontWeight: FontWeight.w700,
                  color: t.inkPrimary,
                ),
              ),
              onTap: () {
                Navigator.pop(ctx);
                _showEditCommentDialog(commentId, currentText, isInline, l10n);
              },
            ),
            Divider(height: 1, indent: 16, endIndent: 16, color: t.borderSubtle),
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: t.statusDanger.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius - 2),
                ),
                child: Icon(Icons.delete_rounded,
                    color: t.statusDanger, size: 20),
              ),
              title: Text(
                l10n.delete,
                style: FolioTypography.body(
                  fontWeight: FontWeight.w700,
                  color: t.statusDanger,
                ),
              ),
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

  void _showEditCommentDialog(String commentId, String currentText,
      bool isInline, AppLocalizations l10n) {
    final t = context.folio;
    final controller = TextEditingController(text: currentText);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle),
        ),
        title: Text(
          l10n.editComment,
          style: FolioTypography.display(
            fontWeight: FontWeight.w800,
            fontSize: 18,
            color: t.inkPrimary,
          ),
        ),
        content: Container(
          decoration: BoxDecoration(
            color: t.surfaceElevated,
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
            border: Border.all(color: t.borderSubtle),
          ),
          child: TextField(
            controller: controller,
            maxLines: 4,
            style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
            decoration: InputDecoration(
              hintText: l10n.writeChapterComment,
              hintStyle:
                  FolioTypography.body(color: t.inkMuted, fontSize: 14),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.all(12),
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
            label: l10n.save,
            variant: FolioButtonVariant.primaryCoral,
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 16),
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
          ),
        ],
      ),
    ).then((_) {
      WidgetsBinding.instance.addPostFrameCallback((_) => controller.dispose());
    });
  }

  Future<void> _deleteComment(String commentId, bool isInline) async {
    final collection = isInline ? 'inline_comments' : 'comments';
    final storyRef =
        FirebaseFirestore.instance.collection('stories').doc(widget.storyId);
    final chapterRef = storyRef.collection('chapters').doc(widget.chapterId);

    await chapterRef.collection(collection).doc(commentId).delete();

    if (!isInline) {
      await storyRef.collection('comments').doc(commentId).delete();
      await chapterRef.update({'comments': FieldValue.increment(-1)});
      await storyRef.update({'stats.comments': FieldValue.increment(-1)});
    }
  }

  Future<void> _updateComment(
      String commentId, String newText, bool isInline) async {
    final collection = isInline ? 'inline_comments' : 'comments';
    final storyRef =
        FirebaseFirestore.instance.collection('stories').doc(widget.storyId);
    final chapterRef = storyRef.collection('chapters').doc(widget.chapterId);
    final Map<String, dynamic> updates = isInline
        ? {'comment': newText, 'text': newText, 'isEdited': true}
        : {'text': newText, 'isEdited': true};

    await chapterRef.collection(collection).doc(commentId).update(updates);

    if (!isInline) {
      await storyRef.collection('comments').doc(commentId).update(updates);
    }
  }
}

class _CommentBubbleCard extends StatelessWidget {
  final FolioTokens t;
  final String userName;
  final String userPic;
  final String? userId;
  final String text;
  final dynamic timestamp;
  final bool isEdited;
  final bool isOwner;
  final VoidCallback? onLongPress;

  const _CommentBubbleCard({
    required this.t,
    required this.userName,
    required this.userPic,
    this.userId,
    required this.text,
    this.timestamp,
    this.isEdited = false,
    required this.isOwner,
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
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: FolioBentoCard(
        onLongPress: onLongPress,
        padding: const EdgeInsets.all(14),
        borderRadius: FolioMetrics.midRadius,
        backgroundColor: t.surfaceElevated,
        borderColor: isOwner
            ? t.signalCoral.withValues(alpha: 0.35)
            : t.borderSubtle,
        enableHaptics: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CodexAvatar(
                  imageUrl: userPic,
                  name: userName,
                  radius: 16,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Row(
                    children: [
                      Flexible(
                        child: Text(
                          userName,
                          style: FolioTypography.body(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: t.inkPrimary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (userId != null)
                        FutureBuilder<DocumentSnapshot>(
                          future: FirebaseFirestore.instance
                              .collection('users')
                              .doc(userId)
                              .get(),
                          builder: (context, snap) {
                            if (snap.hasData && snap.data?.data() != null) {
                              return Padding(
                                padding: const EdgeInsets.only(left: 4),
                                child: UserBadgeWidget(
                                  userData:
                                      snap.data!.data() as Map<String, dynamic>,
                                  userId: userId,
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
                  style: FolioTypography.mono(fontSize: 10.5, color: t.inkMuted),
                ),
                if (isOwner)
                  Padding(
                    padding: const EdgeInsets.only(left: 6),
                    child: Icon(Icons.more_horiz_rounded,
                        size: 18, color: t.inkSecondary),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              text,
              style: FolioTypography.body(
                fontSize: 14,
                color: t.inkPrimary,
                height: 1.5,
              ),
            ),
            if (isEdited)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  l10n.messageEdited,
                  style: FolioTypography.mono(
                    fontSize: 10,
                    color: t.inkMuted,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _InlineCommentCard extends StatelessWidget {
  final FolioTokens t;
  final String userName;
  final String userPic;
  final String? userId;
  final String selection;
  final String commentText;
  final dynamic timestamp;
  final bool isEdited;
  final bool isOwner;
  final VoidCallback? onLongPress;

  const _InlineCommentCard({
    required this.t,
    required this.userName,
    required this.userPic,
    this.userId,
    required this.selection,
    required this.commentText,
    this.timestamp,
    this.isEdited = false,
    required this.isOwner,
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
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: FolioBentoCard(
        onLongPress: onLongPress,
        padding: const EdgeInsets.all(14),
        borderRadius: FolioMetrics.midRadius,
        backgroundColor: t.surfaceElevated,
        borderColor: isOwner
            ? t.signalCoral.withValues(alpha: 0.35)
            : t.borderSubtle,
        enableHaptics: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CodexAvatar(
                  imageUrl: userPic,
                  name: userName,
                  radius: 16,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Row(
                    children: [
                      Flexible(
                        child: Text(
                          userName,
                          style: FolioTypography.body(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: t.signalCoral,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (userId != null)
                        FutureBuilder<DocumentSnapshot>(
                          future: FirebaseFirestore.instance
                              .collection('users')
                              .doc(userId)
                              .get(),
                          builder: (context, snap) {
                            if (snap.hasData && snap.data?.data() != null) {
                              return Padding(
                                padding: const EdgeInsets.only(left: 4),
                                child: UserBadgeWidget(
                                  userData:
                                      snap.data!.data() as Map<String, dynamic>,
                                  userId: userId,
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
                  style: FolioTypography.mono(fontSize: 10.5, color: t.inkMuted),
                ),
                if (isOwner)
                  Padding(
                    padding: const EdgeInsets.only(left: 6),
                    child: Icon(Icons.more_horiz_rounded,
                        size: 18, color: t.inkSecondary),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            if (selection.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: t.signalCoral.withValues(alpha: 0.08),
                  borderRadius:
                      BorderRadius.circular(FolioMetrics.innerRadius),
                  border: Border(
                    left: BorderSide(color: t.signalCoral, width: 3),
                  ),
                ),
                child: Text(
                  "\"$selection\"",
                  style: FolioTypography.body(
                    fontSize: 12.5,
                    color: t.inkSecondary,
                    height: 1.4,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            const SizedBox(height: 8),
            Text(
              commentText,
              style: FolioTypography.body(
                fontSize: 14,
                color: t.inkPrimary,
                height: 1.5,
              ),
            ),
            if (isEdited)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  l10n.messageEdited,
                  style: FolioTypography.mono(
                    fontSize: 10,
                    color: t.inkMuted,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
