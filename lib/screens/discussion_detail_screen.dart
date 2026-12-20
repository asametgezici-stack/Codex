import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:share_plus/share_plus.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:any_link_preview/any_link_preview.dart';
import 'package:url_launcher/url_launcher.dart';

import '../widgets/discussion/discussion_actions.dart';
import '../services/discussion_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/user_badge_widget.dart';
import '../widgets/author_avatar.dart';
import '../widgets/common/codex_cached_image.dart';
import '../widgets/skeleton/skeleton_loaders.dart';
import '../utils/author_resolver.dart';
import 'story_detail_screen.dart';
import 'profile_screen.dart';
import 'public_profile_screen.dart';

class DiscussionDetailScreen extends StatefulWidget {
  final String postId;

  const DiscussionDetailScreen({super.key, required this.postId});

  @override
  State<DiscussionDetailScreen> createState() => _DiscussionDetailScreenState();
}

class _DiscussionDetailScreenState extends State<DiscussionDetailScreen> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  final DiscussionService _service = DiscussionService();
  final DiscussionActions _actions = DiscussionActions();
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _commentController = TextEditingController();
  final FocusNode _commentFocusNode = FocusNode();

  String? _replyToCommentId;
  String? _replyToUserName;
  String? _replyToAuthorId;
  String? _postOwnerId;
  bool _isSendingComment = false;
  bool _hasCommentText = false;

  late final Stream<DocumentSnapshot> _postStream;
  late final Stream<QuerySnapshot> _commentsStream;
  final Map<String, Future<QuerySnapshot>> _repliesFutures = {};

  @override
  void initState() {
    super.initState();
    _postStream = FirebaseFirestore.instance
        .collection('discussions')
        .doc(widget.postId)
        .snapshots();
    _commentsStream = _service.getComments(widget.postId);
    _service.incrementViewCount(widget.postId);
    _commentController.addListener(() {
      final hasText = _commentController.text.trim().isNotEmpty;
      if (hasText != _hasCommentText) {
        setState(() => _hasCommentText = hasText);
      }
    });
  }

  Future<QuerySnapshot> _getRepliesFuture(String commentId) {
    return _repliesFutures.putIfAbsent(
      commentId,
      () => _service.getRepliesOnce(widget.postId, commentId),
    );
  }

  void _refreshReplies(String commentId) {
    setState(() {
      _repliesFutures[commentId] =
          _service.getRepliesOnce(widget.postId, commentId);
    });
  }

  Future<void> _repostCommentAsQuote(
    String authorName,
    String commentContent,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final trimmed = commentContent.trim();
    if (trimmed.isEmpty) return;
    final ctrl = TextEditingController();
    final note = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        final t = ctx.folio;
        return Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
          child: Container(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
            decoration: BoxDecoration(
              color: t.surfaceCard,
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(22)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.quote,
                  style: FolioTypography.display(
                    fontSize: 16,
                    color: t.inkPrimary,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: t.surfaceElevated,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: t.borderSubtle),
                  ),
                  child: Text(
                    '“$trimmed” — $authorName',
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: FolioTypography.body(
                      fontSize: 12.5,
                      color: t.inkSecondary,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: ctrl,
                  maxLines: 3,
                  minLines: 1,
                  style: FolioTypography.body(
                    fontSize: 14,
                    color: t.inkPrimary,
                  ),
                  decoration: InputDecoration(
                    hintText: l10n.discussionPlaceholder,
                    hintStyle: FolioTypography.body(
                      fontSize: 13.5,
                      color: t.inkMuted,
                    ),
                    filled: true,
                    fillColor: t.bgCanvas,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: t.borderSubtle),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: FolioTactileButton(
                    label: l10n.repost,
                    height: 44,
                    onPressed: () => Navigator.pop(ctx, ctrl.text.trim()),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
    ctrl.dispose();
    if (note == null) return;
    final quoted = note.isNotEmpty
        ? '$note\n\n“$trimmed” — $authorName'
        : '“$trimmed” — $authorName';
    await _service.createPost(quoted);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.repost)),
      );
    }
  }

  Future<void> _confirmDeleteComment(String commentId) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteConfirmationTitle),
        content: Text(l10n.delete),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              l10n.delete,
              style: TextStyle(color: ctx.folio.statusDanger),
            ),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await _service.deleteComment(widget.postId, commentId);
    _repliesFutures.remove(commentId);
  }

  Future<void> _confirmDeleteReply(String commentId, String replyId) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteConfirmationTitle),
        content: Text(l10n.delete),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              l10n.delete,
              style: TextStyle(color: ctx.folio.statusDanger),
            ),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await _service.deleteReply(widget.postId, commentId, replyId);
    if (mounted) _refreshReplies(commentId);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _commentController.dispose();
    _commentFocusNode.dispose();
    super.dispose();
  }

  void _navigateToProfile(String userId) {
    final currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";
    if (userId == currentUserId) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProfileScreen(
            isDarkMode: Theme.of(context).brightness == Brightness.dark,
            toggleTheme: () {},
          ),
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PublicProfileScreen(userId: userId),
        ),
      );
    }
  }

  Future<void> _handleSendComment() async {
    final content = _commentController.text.trim();
    if (content.isEmpty || _isSendingComment) return;

    setState(() => _isSendingComment = true);
    try {
      final currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";
      final l10n = AppLocalizations.of(context)!;
      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .get();
      final myName = userDoc.data()?['name'] ?? l10n.defaultUserName;

      final repliedParentId = _replyToCommentId;
      if (_replyToCommentId != null) {
        await _service.replyToComment(
          widget.postId,
          _replyToCommentId!,
          _replyToAuthorId ?? "unknown",
          content,
          notificationTitle: l10n.socialCommentNotifTitle,
          notificationBody: l10n.socialCommentNotifBody(myName, content),
        );
      } else if (_postOwnerId != null) {
        await _service.addComment(
          postId: widget.postId,
          postOwnerId: _postOwnerId!,
          commentText: content,
          notificationTitle: l10n.socialCommentNotifTitle,
          notificationBody: l10n.socialCommentNotifBody(myName, content),
        );
      }

      _commentController.clear();
      _commentFocusNode.unfocus();

      if (mounted) {
        setState(() {
          if (repliedParentId != null) {
            _repliesFutures[repliedParentId] =
                _service.getRepliesOnce(widget.postId, repliedParentId);
          }
          _replyToCommentId = null;
          _replyToUserName = null;
          _replyToAuthorId = null;
          _isSendingComment = false;
        });
      }
    } catch (e) {
      if (mounted) {
          final l10n = AppLocalizations.of(context)!;
        setState(() => _isSendingComment = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.yorumGonderilemedi)),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.surfaceCard,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Center(
            child: FolioIconButton(
              icon: Icons.arrow_back_rounded,
              size: 40,
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        title: Row(
          children: [
            Flexible(
              child: FolioMonoBadge(
                label: folioUpper(context, l10n.discussionDetailTitle),
                backgroundColor: t.petrolTeal.withValues(alpha: 0.14),
                textColor: t.petrolTeal,
                borderColor: t.petrolTeal.withValues(alpha: 0.35),
                fontSize: 12,
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 5,
                ),
              ),
            ),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: t.borderSubtle),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<DocumentSnapshot>(
              stream: _postStream,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: CircularProgressIndicator(color: t.signalCoral),
                  );
                }
                if (!snapshot.hasData || !snapshot.data!.exists) {
                  final l10n = AppLocalizations.of(context)!;
                  return Center(
                    child: Text(
                      l10n.discussionDeleted,
                      style: FolioTypography.body(color: t.inkMuted),
                    ),
                  );
                }

                final postDoc = snapshot.data!;
                final postData = postDoc.data() as Map<String, dynamic>?;
                _postOwnerId = postData?['authorId'] as String?;

                final List likes = postData?['likes'] ?? [];
                final List reposts = postData?['reposts'] ?? [];
                final bool isLiked = likes.contains(currentUserId);
                final bool isReposted = reposts.contains(currentUserId);
                final int viewCount = postData?['views'] ?? 0;
                final int commentCount = postData?['commentCount'] ?? 0;
                final bool isQuote = postData?['isQuote'] ?? false;
                final bool isStoryShare = postData?['storyId'] != null;
                final DateTime postDate =
                    (postData?['timestamp'] as Timestamp?)?.toDate() ??
                        DateTime.now();

                return ListView(
                  controller: _scrollController,
                  padding: const EdgeInsets.only(bottom: 24),
                  children: [
                    Container(
                      color: t.surfaceCard,
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          FutureBuilder<Map<String, dynamic>>(
                            initialData: AuthorResolver.getCached(
                                (postData?['authorId'] ?? '').toString()),
                            future: AuthorResolver.resolveAuthor(
                              authorId:
                                  (postData?['authorId'] ?? '').toString(),
                              fallbackName: (postData?['authorName'] ??
                                          postData?['userName'] ??
                                          '')
                                      .toString()
                                      .isNotEmpty
                                  ? (postData?['authorName'] ??
                                          postData?['userName'] ??
                                          '')
                                      .toString()
                                  : null,
                              fallbackUsername:
                                  (postData?['authorUsername'] ?? '')
                                          .toString()
                                          .isNotEmpty
                                      ? (postData?['authorUsername'] ?? '')
                                          .toString()
                                      : null,
                              fallbackImage: (postData?['authorImage'] ??
                                          postData?['authorPic'] ??
                                          postData?['userPic'] ??
                                          '')
                                      .toString()
                                      .isNotEmpty
                                  ? (postData?['authorImage'] ??
                                          postData?['authorPic'] ??
                                          postData?['userPic'] ??
                                          '')
                                      .toString()
                                  : null,
                            ),
                            builder: (context, authorSnap) {
                              final authorId =
                                  (postData?['authorId'] ?? '').toString();
                              final rawAuthorName = (postData?['authorName'] ??
                                      postData?['userName'] ??
                                      '')
                                  .toString();
                              final rawAuthorUsername =
                                  (postData?['authorUsername'] ?? '')
                                      .toString();
                              final rawAuthorImage = (postData?['authorImage'] ??
                                      postData?['authorPic'] ??
                                      postData?['userPic'] ??
                                      '')
                                  .toString();
                              final resolved = authorSnap.data ??
                                  {
                                    'name': (rawAuthorName.isNotEmpty &&
                                            rawAuthorName.toLowerCase() !=
                                                'anonim' &&
                                            rawAuthorName.toLowerCase() !=
                                                'anonymous' &&
                                            rawAuthorName.toLowerCase() !=
                                                'user' &&
                                            rawAuthorName.toLowerCase() !=
                                                'users')
                                        ? rawAuthorName
                                        : l10n.author,
                                    'username': rawAuthorUsername,
                                    'image': rawAuthorImage,
                                  };
                              final String resolvedName =
                                  resolved['name'] ?? l10n.author;
                              final String resolvedUsername =
                                  resolved['username'] ?? '';
                              final String resolvedAvatar =
                                  resolved['image'] ?? '';
                              final String formattedHandle =
                                  resolvedUsername.isNotEmpty
                                      ? (resolvedUsername.startsWith('@')
                                          ? resolvedUsername
                                          : '@$resolvedUsername')
                                      : '';

                              return Row(
                                children: [
                                  GestureDetector(
                                    onTap: () => _navigateToProfile(authorId),
                                    child: AuthorAvatar(
                                      name: resolvedName,
                                      imageUrl: resolvedAvatar,
                                      radius: 23,
                                      showName: false,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Flexible(
                                              child: GestureDetector(
                                                onTap: () =>
                                                    _navigateToProfile(authorId),
                                                child: Text(
                                                  resolvedName,
                                                  style: FolioTypography.display(
                                                    fontSize: 16,
                                                    color: t.inkPrimary,
                                                  ),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ),
                                            UserBadgeWidget(
                                              userData: resolved,
                                            ),
                                          ],
                                        ),
                                        if (formattedHandle.isNotEmpty)
                                          Text(
                                            formattedHandle,
                                            style: FolioTypography.mono(
                                              color: t.inkMuted,
                                              fontSize: 11.5,
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    icon: Icon(Icons.more_horiz,
                                        color: t.inkMuted),
                                    onPressed: () => _actions.showMoreOptions(
                                      context,
                                      postDoc,
                                      onDeleteSuccess: () =>
                                          Navigator.pop(context),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                          const SizedBox(height: 16),
                          Text(
                            postData?['content'] ?? "",
                            style: FolioTypography.body(
                              fontSize: 17,
                              height: 1.55,
                              color: t.inkPrimary,
                            ),
                          ),
                          _buildLinkPreview(
                              context,
                              postData?['linkUrl'] ?? postData?['content'] ?? "",
                              isDark),
                          if (postData != null &&
                              postData['imageUrl'] != null &&
                              postData['imageUrl'].toString().isNotEmpty) ...[
                            const SizedBox(height: 16),
                            ClipRRect(
                              borderRadius:
                                  BorderRadius.circular(FolioMetrics.midRadius),
                              child: CachedNetworkImage(
                                imageUrl: postData['imageUrl'],
                                fit: BoxFit.cover,
                                width: double.infinity,
                                placeholder: (context, url) => Container(
                                  height: 240,
                                  color: t.surfaceElevated,
                                  child: Center(
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2, color: t.signalCoral),
                                  ),
                                ),
                                errorWidget: (context, url, error) =>
                                    const SizedBox.shrink(),
                              ),
                            ),
                          ],
                          if (isStoryShare) ...[
                            const SizedBox(height: 14),
                            _buildStoryPreview(postData!, l10n, isDark),
                          ],
                          if (isQuote) ...[
                            const SizedBox(height: 14),
                            _buildQuotePreview(postData!, l10n, isDark),
                          ],
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Text(
                                _formatFullDate(postDate),
                                style: FolioTypography.mono(
                                  color: t.inkMuted,
                                  fontSize: 11.5,
                                ),
                              ),
                              Container(
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 6),
                                width: 3,
                                height: 3,
                                decoration: BoxDecoration(
                                  color: t.inkMuted,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              Icon(Icons.visibility_outlined,
                                  size: 14, color: t.inkMuted),
                              const SizedBox(width: 4),
                              Text(
                                _formatCount(viewCount),
                                style: FolioTypography.mono(
                                  color: t.inkMuted,
                                  fontSize: 11.5,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              border: Border(
                                top: BorderSide(color: t.borderSubtle),
                                bottom: BorderSide(color: t.borderSubtle),
                              ),
                            ),
                            child: Wrap(
                              spacing: 20,
                              runSpacing: 8,
                              children: [
                                _buildStatItem(reposts.length, l10n.repost),
                                _buildStatItem(likes.length, l10n.likes),
                                _buildStatItem(commentCount, l10n.comments),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _buildDetailAction(
                                  Icons.chat_bubble_outline_rounded,
                                  onTap: () =>
                                      _commentFocusNode.requestFocus(),
                                ),
                                _buildDetailAction(
                                  isReposted
                                      ? Icons.repeat_on_rounded
                                      : Icons.repeat_rounded,
                                  color: isReposted ? t.statusSuccess : null,
                                  onTap: () => _actions.showRepostOptions(
                                      context, postDoc),
                                ),
                                _buildDetailAction(
                                  isLiked
                                      ? Icons.favorite_rounded
                                      : Icons.favorite_outline_rounded,
                                  color: isLiked ? t.signalCoral : null,
                                  onTap: () async {
                                    if (!isLiked) {
                                      final l10n = AppLocalizations.of(context)!;
                                      final userDoc = await FirebaseFirestore
                                          .instance
                                          .collection('users')
                                          .doc(currentUserId)
                                          .get();
                                      final myName = userDoc.data()?['name'] ??
                                          l10n.defaultUserName;
                                      final snippet =
                                          (postData?['content'] ?? "").length >
                                                  30
                                              ? "${(postData?['content'] ?? "").substring(0, 30)}..."
                                              : postData?['content'] ?? "";
                                      await _service.toggleLike(
                                        postId: widget.postId,
                                        postOwnerId: _postOwnerId ?? "",
                                        isLiked: false,
                                        notificationTitle:
                                            l10n.socialLikeNotifTitle,
                                        notificationBody:
                                            l10n.socialLikeNotifBody(
                                                myName, snippet),
                                      );
                                    } else {
                                      await _service.toggleLike(
                                        postId: widget.postId,
                                        postOwnerId: _postOwnerId ?? "",
                                        isLiked: true,
                                      );
                                    }
                                  },
                                ),
                                _buildDetailAction(
                                  Icons.share_outlined,
                                  onTap: () => SharePlus.instance.share(
                                    ShareParams(
                                      text:
                                          '${l10n.shareText(postData?['content'] ?? "")}\nhttps://codexstories.com/discussion/${widget.postId}',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: 8,
                      decoration: BoxDecoration(
                        color: t.bgCanvas,
                        border: Border(
                          top: BorderSide(color: t.borderSubtle),
                          bottom: BorderSide(color: t.borderSubtle),
                        ),
                      ),
                    ),
                    _buildCommentSection(l10n, isDark, currentUserId),
                  ],
                );
              },
            ),
          ),
          _buildReplyBar(l10n, isDark),
        ],
      ),
    );
  }

  Widget _buildCommentSection(
      AppLocalizations l10n, bool isDark, String currentUserId) {
    final t = context.folio;
    return StreamBuilder<QuerySnapshot>(
      stream: _commentsStream,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const CommentListSkeleton(count: 4);
        }
        final comments = snapshot.data!.docs;
        if (comments.isEmpty) {
          return Padding(
            padding: const EdgeInsets.all(32),
            child: Center(
              child: Column(
                children: [
                  Icon(Icons.chat_bubble_outline_rounded,
                      size: 44, color: t.inkMuted),
                  const SizedBox(height: 12),
                  Text(
                    l10n.noComments,
                    style: FolioTypography.body(
                      color: t.inkMuted,
                      fontSize: 14.5,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: comments.length,
          itemBuilder: (context, index) {
            final commentDoc = comments[index];
            final commentData = commentDoc.data() as Map<String, dynamic>;
            final List commentLikes = commentData['likes'] ?? [];
            final bool isCommentLiked = commentLikes.contains(currentUserId);
            final int replyCount = commentData['replyCount'] ?? 0;
            final DateTime commentDate =
                (commentData['timestamp'] as Timestamp?)?.toDate() ??
                    DateTime.now();

            return _buildCommentTile(
              commentDoc: commentDoc,
              commentData: commentData,
              commentLikes: commentLikes,
              isCommentLiked: isCommentLiked,
              replyCount: replyCount,
              commentDate: commentDate,
              isDark: isDark,
              currentUserId: currentUserId,
              l10n: l10n,
              isLast: index == comments.length - 1,
            );
          },
        );
      },
    );
  }

  Widget _buildCommentTile({
    required DocumentSnapshot commentDoc,
    required Map<String, dynamic> commentData,
    required List commentLikes,
    required bool isCommentLiked,
    required int replyCount,
    required DateTime commentDate,
    required bool isDark,
    required String currentUserId,
    required AppLocalizations l10n,
    required bool isLast,
  }) {
    final t = context.folio;
    final cAuthorId = (commentData['authorId'] ?? '').toString();
    final rawCName =
        (commentData['authorName'] ?? commentData['userName'] ?? '').toString();
    final rawCUsername = (commentData['authorUsername'] ?? '').toString();
    final rawCImg = (commentData['authorImage'] ??
            commentData['authorPic'] ??
            commentData['userPic'] ??
            '')
        .toString();

    return FutureBuilder<Map<String, dynamic>>(
      initialData: AuthorResolver.getCached(cAuthorId),
      future: AuthorResolver.resolveAuthor(
        authorId: cAuthorId,
        fallbackName: rawCName.isNotEmpty ? rawCName : null,
        fallbackUsername: rawCUsername.isNotEmpty ? rawCUsername : null,
        fallbackImage: rawCImg.isNotEmpty ? rawCImg : null,
      ),
      builder: (context, authorSnap) {
        final resolved = authorSnap.data ??
            {
              'name': (rawCName.isNotEmpty &&
                      rawCName.toLowerCase() != 'anonim' &&
                      rawCName.toLowerCase() != 'anonymous' &&
                      rawCName.toLowerCase() != 'user' &&
                      rawCName.toLowerCase() != 'users')
                  ? rawCName
                  : l10n.author,
              'username': rawCUsername,
              'image': rawCImg,
            };
        final String resolvedName = resolved['name'] ?? l10n.author;
        final String resolvedAvatar = resolved['image'] ?? '';

        return Container(
          color: t.surfaceCard,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      children: [
                        GestureDetector(
                          onTap: () => _navigateToProfile(cAuthorId),
                          child: AuthorAvatar(
                            name: resolvedName,
                            imageUrl: resolvedAvatar,
                            radius: 18,
                            showName: false,
                          ),
                        ),
                        if (!isLast || replyCount > 0)
                          Container(
                            width: 1.5,
                            height: 20,
                            margin: const EdgeInsets.only(top: 4),
                            color: t.borderSubtle,
                          ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: GestureDetector(
                                  onTap: () => _navigateToProfile(cAuthorId),
                                  child: Text(
                                    resolvedName,
                                    style: FolioTypography.display(
                                      fontSize: 14,
                                      color: t.inkPrimary,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                              UserBadgeWidget(userData: resolved),
                              const SizedBox(width: 6),
                              Text(
                                "· ${timeago.format(commentDate, locale: Localizations.localeOf(context).languageCode)}",
                                style: FolioTypography.mono(
                                  color: t.inkMuted,
                                  fontSize: 10.5,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            commentData['content'] ?? "",
                            style: FolioTypography.body(
                              fontSize: 14.5,
                              height: 1.4,
                              color: t.inkPrimary,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              _buildCommentAction(
                                Icons.chat_bubble_outline_rounded,
                                replyCount > 0 ? replyCount.toString() : '',
                                onTap: () {
                                  setState(() {
                                    final l10n = AppLocalizations.of(context)!;
                                    _replyToCommentId = commentDoc.id;
                                    _replyToUserName =
                                        commentData['authorName'] ??
                                            l10n.anonymous;
                                    _replyToAuthorId =
                                        commentData['authorId'] ?? '';
                                  });
                                  _commentFocusNode.requestFocus();
                                },
                              ),
                              const SizedBox(width: 24),
                              _buildCommentAction(
                                Icons.repeat_rounded,
                                '',
                                onTap: () => _repostCommentAsQuote(
                                  resolvedName,
                                  (commentData['content'] ?? '').toString(),
                                ),
                              ),
                              const SizedBox(width: 24),
                              _buildCommentAction(
                                isCommentLiked
                                    ? Icons.favorite_rounded
                                    : Icons.favorite_outline_rounded,
                                commentLikes.isNotEmpty
                                    ? commentLikes.length.toString()
                                    : '',
                                color: isCommentLiked ? t.signalCoral : null,
                                onTap: () async {
                                  String? notifTitle;
                                  String? notifBody;
                                  if (!isCommentLiked) {
                                    final l10n = AppLocalizations.of(context)!;
                                    final userDoc = await FirebaseFirestore
                                        .instance
                                        .collection('users')
                                        .doc(currentUserId)
                                        .get();
                                    final myName = userDoc.data()?['name'] ??
                                        l10n.defaultUserName;
                                    notifTitle = l10n.socialLikeNotifTitle;
                                    notifBody = l10n.socialLikeNotifBody(
                                        myName, commentData['content'] ?? "");
                                  }
                                  await _service.toggleCommentLike(
                                    widget.postId,
                                    commentDoc.id,
                                    commentData['authorId'] ?? "",
                                    isCommentLiked,
                                    notificationTitle: notifTitle,
                                    notificationBody: notifBody,
                                  );
                                },
                              ),
                              const SizedBox(width: 24),
                              _buildCommentAction(
                                Icons.share_outlined,
                                '',
                                onTap: () => SharePlus.instance.share(
                                  ShareParams(
                                      text: commentData['content'] ?? ""),
                                ),
                              ),
                              if (currentUserId.isNotEmpty &&
                                  (cAuthorId == currentUserId ||
                                      _postOwnerId == currentUserId)) ...[
                                const SizedBox(width: 20),
                                _buildCommentAction(
                                  Icons.delete_outline_rounded,
                                  '',
                                  color: t.statusDanger,
                                  onTap: () =>
                                      _confirmDeleteComment(commentDoc.id),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 8),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              if (replyCount > 0)
                _buildRepliesSection(
                  commentDoc.id,
                  isDark,
                  currentUserId,
                  l10n,
                ),
              Divider(height: 1, color: t.borderSubtle),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRepliesSection(
    String commentId,
    bool isDark,
    String currentUserId,
    AppLocalizations l10n,
  ) {
    final t = context.folio;
    return FutureBuilder<QuerySnapshot>(
      future: _getRepliesFuture(commentId),
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const SizedBox.shrink();
        }
        final replies = snapshot.data!.docs;
        return Container(
          margin: const EdgeInsets.only(left: 46),
          decoration: BoxDecoration(
            border: Border(
              left: BorderSide(color: t.borderSubtle, width: 1.5),
            ),
          ),
          child: Column(
            children: replies.map((replyDoc) {
              final replyData = replyDoc.data() as Map<String, dynamic>;
              final List replyLikes = replyData['likes'] ?? [];
              final bool isReplyLiked = replyLikes.contains(currentUserId);
              final DateTime replyDate =
                  (replyData['timestamp'] as Timestamp?)?.toDate() ??
                      DateTime.now();
              final rAuthorId = (replyData['authorId'] ?? '').toString();
              final rawRName =
                  (replyData['authorName'] ?? replyData['userName'] ?? '')
                      .toString();
              final rawRUsername =
                  (replyData['authorUsername'] ?? '').toString();
              final rawRImg = (replyData['authorImage'] ??
                      replyData['authorPic'] ??
                      replyData['userPic'] ??
                      '')
                  .toString();

              return FutureBuilder<Map<String, dynamic>>(
                initialData: AuthorResolver.getCached(rAuthorId),
                future: AuthorResolver.resolveAuthor(
                  authorId: rAuthorId,
                  fallbackName: rawRName.isNotEmpty ? rawRName : null,
                  fallbackUsername:
                      rawRUsername.isNotEmpty ? rawRUsername : null,
                  fallbackImage: rawRImg.isNotEmpty ? rawRImg : null,
                ),
                builder: (context, authorSnap) {
                  final resolved = authorSnap.data ??
                      {
                        'name': (rawRName.isNotEmpty &&
                                rawRName.toLowerCase() != 'anonim' &&
                                rawRName.toLowerCase() != 'anonymous' &&
                                rawRName.toLowerCase() != 'user' &&
                                rawRName.toLowerCase() != 'users')
                            ? rawRName
                            : l10n.author,
                        'username': rawRUsername,
                        'image': rawRImg,
                      };
                  final String resolvedName = resolved['name'] ?? l10n.author;
                  final String resolvedAvatar = resolved['image'] ?? '';

                  return Padding(
                    padding: const EdgeInsets.fromLTRB(12, 8, 16, 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () => _navigateToProfile(rAuthorId),
                          child: AuthorAvatar(
                            name: resolvedName,
                            imageUrl: resolvedAvatar,
                            radius: 14,
                            showName: false,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                    child: GestureDetector(
                                      onTap: () => _navigateToProfile(rAuthorId),
                                      child: Text(
                                        resolvedName,
                                        style: FolioTypography.display(
                                          fontSize: 13.5,
                                          color: t.inkPrimary,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                  UserBadgeWidget(userData: resolved),
                                  const SizedBox(width: 6),
                                  Text(
                                    "· ${timeago.format(replyDate, locale: Localizations.localeOf(context).languageCode)}",
                                    style: FolioTypography.mono(
                                      color: t.inkMuted,
                                      fontSize: 10,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 3),
                              Text(
                                replyData['content'] ?? "",
                                style: FolioTypography.body(
                                  fontSize: 13.5,
                                  height: 1.4,
                                  color: t.inkPrimary,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  _buildCommentAction(
                                    isReplyLiked
                                        ? Icons.favorite_rounded
                                        : Icons.favorite_outline_rounded,
                                    replyLikes.isNotEmpty
                                        ? replyLikes.length.toString()
                                        : '',
                                    size: 14,
                                    color:
                                        isReplyLiked ? t.signalCoral : null,
                                    onTap: () async {
                                      String? notifTitle;
                                      String? notifBody;
                                      if (!isReplyLiked &&
                                          currentUserId.isNotEmpty) {
                                        final uDoc = await FirebaseFirestore
                                            .instance
                                            .collection('users')
                                            .doc(currentUserId)
                                            .get();
                                        final myName = uDoc.data()?['name'] ??
                                            l10n.defaultUserName;
                                        notifTitle = l10n.socialLikeNotifTitle;
                                        notifBody = l10n.socialLikeNotifBody(
                                          myName,
                                          (replyData['content'] ?? '')
                                              .toString(),
                                        );
                                      }
                                      await _service.toggleReplyLike(
                                        widget.postId,
                                        commentId,
                                        replyDoc.id,
                                        rAuthorId,
                                        isReplyLiked,
                                        notificationTitle: notifTitle,
                                        notificationBody: notifBody,
                                      );
                                      if (mounted) _refreshReplies(commentId);
                                    },
                                  ),
                                  const SizedBox(width: 16),
                                  _buildCommentAction(
                                    Icons.chat_bubble_outline_rounded,
                                    '',
                                    size: 14,
                                    onTap: () {
                                      setState(() {
                                        _replyToCommentId = commentId;
                                        _replyToUserName = resolvedName;
                                        _replyToAuthorId = rAuthorId;
                                      });
                                      _commentFocusNode.requestFocus();
                                    },
                                  ),
                                  if (currentUserId.isNotEmpty &&
                                      (rAuthorId == currentUserId ||
                                          _postOwnerId == currentUserId)) ...[
                                    const SizedBox(width: 16),
                                    _buildCommentAction(
                                      Icons.delete_outline_rounded,
                                      '',
                                      size: 14,
                                      color: t.statusDanger,
                                      onTap: () => _confirmDeleteReply(
                                        commentId,
                                        replyDoc.id,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }

  Widget _buildReplyBar(AppLocalizations l10n, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    final bottomPadding = MediaQuery.of(context).viewInsets.bottom;
    final t = context.folio;

    return Container(
      padding: EdgeInsets.only(bottom: bottomPadding > 0 ? bottomPadding : 0),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        border: Border(top: BorderSide(color: t.borderSubtle)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_replyToUserName != null)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: t.signalCoral.withValues(alpha: 0.08),
                  border: Border(
                    bottom: BorderSide(color: t.borderSubtle),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.reply_rounded, size: 16, color: t.signalCoral),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.replyingTo(_replyToUserName!),
                        style: FolioTypography.mono(
                          color: t.signalCoral,
                          fontSize: 12,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => setState(() {
                        _replyToCommentId = null;
                        _replyToUserName = null;
                        _replyToAuthorId = null;
                      }),
                      child: Icon(Icons.close_rounded,
                          size: 18, color: t.inkMuted),
                    ),
                  ],
                ),
              ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: t.surfaceElevated,
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                        border: Border.all(
                          color: t.borderSubtle,
                          width: FolioMetrics.hairline,
                        ),
                      ),
                      child: TextField(
                        controller: _commentController,
                        focusNode: _commentFocusNode,
                        maxLines: 3,
                        minLines: 1,
                        textCapitalization: TextCapitalization.sentences,
                        style: FolioTypography.body(
                          fontSize: 14,
                          color: t.inkPrimary,
                        ),
                        decoration: InputDecoration(
                          hintText: _replyToUserName != null
                              ? l10n.hintReply
                              : l10n.hintComment,
                          hintStyle: FolioTypography.body(
                            color: t.inkMuted,
                            fontSize: 14,
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: _hasCommentText ? _handleSendComment : null,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: _hasCommentText
                            ? t.signalCoral
                            : t.surfaceElevated,
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius - 2),
                        border: Border.all(
                          color: _hasCommentText
                              ? t.signalCoral
                              : t.borderSubtle,
                          width: FolioMetrics.hairline,
                        ),
                      ),
                      child: _isSendingComment
                          ? const Padding(
                              padding: EdgeInsets.all(10),
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Icon(
                              Icons.send_rounded,
                              color:
                                  _hasCommentText ? Colors.white : t.inkMuted,
                              size: 19,
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStoryPreview(
      Map<String, dynamic> data, AppLocalizations l10n, bool isDark) {
    final t = context.folio;
    return FolioBentoCard(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (c) => StoryDetailScreen(
            storyId: data['storyId'] ?? "",
            storyTitle: data['storyTitle'] ?? "",
            imageUrl: data['storyCover'] ?? "",
          ),
        ),
      ),
      backgroundColor: t.surfaceElevated,
      borderRadius: FolioMetrics.midRadius,
      padding: EdgeInsets.zero,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(
              left: Radius.circular(FolioMetrics.midRadius - 1),
            ),
            child: CachedNetworkImage(
              imageUrl: data['storyCover'] ?? "",
              width: 68,
              height: 98,
              fit: BoxFit.cover,
              errorWidget: (c, u, e) => Container(
                width: 68,
                height: 98,
                color: t.surfaceCard,
                child: Icon(Icons.book, color: t.inkMuted),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data['storyTitle'] ?? l10n.unknown,
                    style: FolioTypography.display(
                      fontSize: 14.5,
                      color: t.inkPrimary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    data['storyAuthor'] ?? l10n.anonymous,
                    style: FolioTypography.mono(
                      fontSize: 11,
                      color: t.inkMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuotePreview(
      Map<String, dynamic> data, AppLocalizations l10n, bool isDark) {
    final t = context.folio;
    return FolioBentoCard(
      onTap: () {
        final originalId = data['originalPostId'];
        if (originalId != null) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (c) => DiscussionDetailScreen(postId: originalId),
            ),
          );
        }
      },
      backgroundColor: t.surfaceElevated,
      borderRadius: FolioMetrics.midRadius,
      padding: const EdgeInsets.all(12),
      child: Builder(builder: (context) {
        final nestedOrig = data['originalPostData'] is Map
            ? Map<String, dynamic>.from(data['originalPostData'] as Map)
            : const <String, dynamic>{};
        final origImg =
            (data['originalAuthorImage'] ?? nestedOrig['authorImage'])
                ?.toString();
        final origName = (data['originalAuthorName'] ??
                nestedOrig['authorName'] ??
                l10n.anonymous)
            .toString();
        final origUsername = (data['originalAuthorUsername'] ??
                nestedOrig['authorUsername'] ??
                '')
            .toString()
            .replaceAll('@', '');
        final origContent =
            (data['originalContent'] ?? nestedOrig['content'] ?? '').toString();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CodexAvatar(
                  imageUrl: origImg,
                  name: origName,
                  radius: 12,
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    origName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: FolioTypography.display(
                      fontSize: 13.5,
                      color: t.inkPrimary,
                    ),
                  ),
                ),
                if (origUsername.isNotEmpty) ...[
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      "@$origUsername",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style:
                          FolioTypography.mono(color: t.inkMuted, fontSize: 11),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 8),
            Text(
              origContent,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: FolioTypography.body(
                fontSize: 13.5,
                height: 1.4,
                color: t.inkSecondary,
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildStatItem(int count, String label) {
    if (count == 0) return const SizedBox.shrink();
    final t = context.folio;
    return Row(
      children: [
        Text(
          _formatCount(count),
          style: FolioTypography.display(fontSize: 14, color: t.inkPrimary),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: FolioTypography.body(color: t.inkMuted, fontSize: 13),
        ),
      ],
    );
  }

  Widget _buildLinkPreview(BuildContext context, String text, bool isDark) {
    if (text.isEmpty) return const SizedBox.shrink();
    final t = context.folio;

    final RegExp urlRegex = RegExp(
      r"(https?:\/\/(?:www\.|(?!www))[a-zA-Z0-9][a-zA-Z0-9-]+[a-zA-Z0-9]\.[^\s]{2,}|www\.[a-zA-Z0-9][a-zA-Z0-9-]+[a-zA-Z0-9]\.[^\s]{2,}|https?:\/\/(?:www\.|(?!www))[a-zA-Z0-9]+\.[^\s]{2,}|www\.[a-zA-Z0-9]+\.[^\s]{2,})",
      caseSensitive: false,
    );

    final match = urlRegex.firstMatch(text);
    if (match != null) {
      final String url = match.group(0)!;
      return Padding(
        padding: const EdgeInsets.only(top: 12),
        child: AnyLinkPreview(
          link: url,
          displayDirection: UIDirection.uiDirectionVertical,
          bodyMaxLines: 3,
          borderRadius: FolioMetrics.midRadius,
          removeElevation: true,
          boxShadow: const [],
          backgroundColor: t.surfaceElevated,
          titleStyle: FolioTypography.display(
            color: t.inkPrimary,
            fontSize: 14,
          ),
          bodyStyle: FolioTypography.body(color: t.inkMuted, fontSize: 12),
          placeholderWidget: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: t.surfaceElevated,
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
            ),
            child: Center(
              child: CircularProgressIndicator(
                  strokeWidth: 2, color: t.signalCoral),
            ),
          ),
          errorWidget: FolioBentoCard(
            onTap: () => launchUrl(
                Uri.parse(url.startsWith('http') ? url : 'https://$url')),
            backgroundColor: t.surfaceElevated,
            borderRadius: FolioMetrics.midRadius,
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: t.surfaceCard,
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.innerRadius + 2),
                  ),
                  child: Icon(Icons.link_rounded, color: t.inkMuted, size: 19),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        Uri.tryParse(url)?.host ?? url,
                        style: FolioTypography.display(
                            fontSize: 13, color: t.inkPrimary),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        url,
                        style: FolioTypography.mono(
                            fontSize: 10.5, color: t.inkMuted),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Icon(Icons.open_in_new, size: 16, color: t.inkMuted),
              ],
            ),
          ),
        ),
      );
    }
    return const SizedBox.shrink();
  }

  Widget _buildDetailAction(IconData icon,
      {Color? color, VoidCallback? onTap}) {
    final t = context.folio;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Icon(
          icon,
          size: 22,
          color: color ?? t.inkSecondary,
        ),
      ),
    );
  }

  Widget _buildCommentAction(IconData icon, String label,
      {Color? color, VoidCallback? onTap, double size = 16}) {
    final t = context.folio;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: size, color: color ?? t.inkMuted),
            if (label.isNotEmpty) ...[
              const SizedBox(width: 4),
              Text(
                label,
                style: FolioTypography.mono(
                  fontSize: size - 4,
                  color: color ?? t.inkMuted,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatFullDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff.inDays == 0) {
      return "${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}";
    }
    return "${date.day}/${date.month}/${date.year} · ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}";
  }

  String _formatCount(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return count.toString();
  }
}
