import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:share_plus/share_plus.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:any_link_preview/any_link_preview.dart';
import 'package:url_launcher/url_launcher.dart';

import '../widgets/discussion/discussion_actions.dart';
import '../services/discussion_service.dart';
import '../services/app_config_service.dart';
import '../theme/app_theme.dart';
import '../widgets/user_badge_widget.dart';
import '../widgets/author_avatar.dart';
import '../utils/author_resolver.dart';
import '../utils/web_url_helper.dart';
import 'story_detail_screen.dart';
import 'profile_screen.dart';
import 'public_profile_screen.dart';
import 'web/discussion/web_discussion_detail_screen.dart';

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

  @override
  void initState() {
    super.initState();
    _service.incrementViewCount(widget.postId);
    _commentController.addListener(() {
      final hasText = _commentController.text.trim().isNotEmpty;
      if (hasText != _hasCommentText) {
        setState(() => _hasCommentText = hasText);
      }
    });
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

      if (_replyToCommentId != null) {
          final l10n = AppLocalizations.of(context)!;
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
    if (kIsWeb) {
      return WebDiscussionDetailScreen(postId: widget.postId);
    }
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

    return Scaffold(
      backgroundColor: isDark ? AppTheme.darkBackground : Colors.grey[50],
      appBar: AppBar(
        backgroundColor: isDark ? AppTheme.darkBackground : Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            size: 20,
            color: isDark ? Colors.white : Colors.black87,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          l10n.discussionDetailTitle,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 17,
            color: isDark ? Colors.white : Colors.black87,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: isDark
                ? Colors.white.withValues(alpha: 0.06)
                : Colors.grey.withValues(alpha: 0.15),
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<DocumentSnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('discussions')
                  .doc(widget.postId)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData || !snapshot.data!.exists) {
                    final l10n = AppLocalizations.of(context)!;
                  return Center(child: Text(l10n.discussionDeleted));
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

                if (kIsWeb) {
                  final content = (postData?['content'] ?? '') as String;
                  final authorName = (postData?['authorName'] ?? l10n.codexUyesi) as String;
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    WebUrlHelper.setDiscussionSeo(
                      title: content.isNotEmpty ? (content.length > 60 ? "${content.substring(0, 57)}..." : content) : l10n.tartisma,
                      content: content,
                      author: authorName,
                      postId: widget.postId,
                    );
                  });
                }

                return ListView(
                  controller: _scrollController,
                  padding: const EdgeInsets.only(bottom: 20),
                  children: [
                    // ── Main Post (X-style expanded view) ──
                    Container(
                      color: isDark ? AppTheme.darkSurface : Colors.white,
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Author row
                          FutureBuilder<Map<String, dynamic>>(
                            initialData: AuthorResolver.getCached((postData?['authorId'] ?? '').toString()),
                            future: AuthorResolver.resolveAuthor(
                              authorId: (postData?['authorId'] ?? '').toString(),
                              fallbackName: (postData?['authorName'] ?? postData?['userName'] ?? '').toString().isNotEmpty ? (postData?['authorName'] ?? postData?['userName'] ?? '').toString() : null,
                              fallbackUsername: (postData?['authorUsername'] ?? '').toString().isNotEmpty ? (postData?['authorUsername'] ?? '').toString() : null,
                              fallbackImage: (postData?['authorImage'] ?? postData?['authorPic'] ?? postData?['userPic'] ?? '').toString().isNotEmpty ? (postData?['authorImage'] ?? postData?['authorPic'] ?? postData?['userPic'] ?? '').toString() : null,
                            ),
                            builder: (context, authorSnap) {
                              final authorId = (postData?['authorId'] ?? '').toString();
                              final rawAuthorName = (postData?['authorName'] ?? postData?['userName'] ?? '').toString();
                              final rawAuthorUsername = (postData?['authorUsername'] ?? '').toString();
                              final rawAuthorImage = (postData?['authorImage'] ?? postData?['authorPic'] ?? postData?['userPic'] ?? '').toString();
                              final resolved = authorSnap.data ?? {
                                'name': (rawAuthorName.isNotEmpty &&
                                        rawAuthorName.toLowerCase() != 'anonim' &&
                                        rawAuthorName.toLowerCase() != 'anonymous' &&
                                        rawAuthorName.toLowerCase() != 'user' &&
                                        rawAuthorName.toLowerCase() != 'users')
                                    ? rawAuthorName
                                    : l10n.author,
                                'username': rawAuthorUsername,
                                'image': rawAuthorImage,
                              };
                              final String resolvedName = resolved['name'] ?? l10n.author;
                              final String resolvedUsername = resolved['username'] ?? '';
                              final String resolvedAvatar = resolved['image'] ?? '';
                              final String formattedHandle = resolvedUsername.isNotEmpty
                                  ? (resolvedUsername.startsWith('@') ? resolvedUsername : '@$resolvedUsername')
                                  : '';

                              return Row(
                                children: [
                                  GestureDetector(
                                    onTap: () => _navigateToProfile(authorId),
                                    child: AuthorAvatar(
                                      name: resolvedName,
                                      imageUrl: resolvedAvatar,
                                      radius: 24,
                                      showName: false,
                                    ),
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
                                                onTap: () => _navigateToProfile(authorId),
                                                child: Text(
                                                  resolvedName,
                                                  style: GoogleFonts.poppins(
                                                    fontWeight: FontWeight.w700,
                                                    fontSize: 16,
                                                    color: isDark
                                                        ? Colors.white
                                                        : Colors.black87,
                                                  ),
                                                  overflow: TextOverflow.ellipsis,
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
                                            style: GoogleFonts.poppins(
                                              color: Colors.grey[500],
                                              fontSize: 13,
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    icon: Icon(Icons.more_horiz,
                                        color: Colors.grey[500]),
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
                          // Content (larger text in detail view)
                          Text(
                            postData?['content'] ?? "",
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              height: 1.6,
                              color: isDark
                                  ? Colors.white.withValues(alpha: 0.95)
                                  : Colors.black87,
                            ),
                          ),
                          _buildLinkPreview(context, postData?['linkUrl'] ?? postData?['content'] ?? "", isDark),
                          // Image Display
                          if (postData != null && postData['imageUrl'] != null && postData['imageUrl'].toString().isNotEmpty) ...[
                            const SizedBox(height: 16),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: CachedNetworkImage(
                                imageUrl: postData?['imageUrl'],
                                fit: BoxFit.cover,
                                width: double.infinity,
                                placeholder: (context, url) => Container(
                                  height: 250,
                                  color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey[100],
                                  child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
                                ),
                                errorWidget: (context, url, error) => const SizedBox.shrink(),
                              ),
                            ),
                          ],
                          // Story Preview
                          if (isStoryShare) ...[
                            const SizedBox(height: 14),
                            _buildStoryPreview(postData!, l10n, isDark),
                          ],
                          // Quote Preview
                          if (isQuote) ...[
                            const SizedBox(height: 14),
                            _buildQuotePreview(postData!, l10n, isDark),
                          ],
                          const SizedBox(height: 16),
                          // Timestamp + Views row
                          Row(
                            children: [
                              Text(
                                _formatFullDate(postDate),
                                style: GoogleFonts.poppins(
                                  color: Colors.grey[500],
                                  fontSize: 13,
                                ),
                              ),
                              Container(
                                margin: const EdgeInsets.symmetric(horizontal: 6),
                                width: 3,
                                height: 3,
                                decoration: BoxDecoration(
                                  color: Colors.grey[500],
                                  shape: BoxShape.circle,
                                ),
                              ),
                              Icon(Icons.visibility_outlined,
                                  size: 14, color: Colors.grey[500]),
                              const SizedBox(width: 4),
                              Text(
                                _formatCount(viewCount),
                                style: GoogleFonts.poppins(
                                  color: Colors.grey[500],
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          // Stats bar (likes, reposts, comments counts)
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              border: Border(
                                top: BorderSide(
                                  color: isDark
                                      ? Colors.white.withValues(alpha: 0.08)
                                      : Colors.grey.withValues(alpha: 0.15),
                                ),
                                bottom: BorderSide(
                                  color: isDark
                                      ? Colors.white.withValues(alpha: 0.08)
                                      : Colors.grey.withValues(alpha: 0.15),
                                ),
                              ),
                            ),
                            child: Row(
                              children: [
                                _buildStatItem(
                                    reposts.length, l10n.repost, isDark),
                                const SizedBox(width: 20),
                                _buildStatItem(
                                    likes.length, l10n.socialLikeNotifTitle, isDark),
                                const SizedBox(width: 20),
                                _buildStatItem(
                                    commentCount, l10n.discussionDetailTitle, isDark),
                              ],
                            ),
                          ),
                          // Action bar
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _buildDetailAction(
                                  Icons.chat_bubble_outline_rounded,
                                  isDark,
                                  onTap: () =>
                                      _commentFocusNode.requestFocus(),
                                ),
                                _buildDetailAction(
                                  isReposted
                                      ? Icons.repeat_on_rounded
                                      : Icons.repeat_rounded,
                                  isDark,
                                  color: isReposted
                                      ? const Color(0xFF00B894)
                                      : null,
                                  onTap: () => _actions.showRepostOptions(
                                      context, postDoc),
                                ),
                                _buildDetailAction(
                                  isLiked
                                      ? Icons.favorite_rounded
                                      : Icons.favorite_outline_rounded,
                                  isDark,
                                  color: isLiked
                                      ? const Color(0xFFFF6B6B)
                                      : null,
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
                                          (postData?['content'] ?? "")
                                                      .length >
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
                                  isDark,
                                  onTap: () => Share.share(
                                      l10n.shareText(
                                          postData?['content'] ?? "")),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Divider
                    Container(
                      height: 8,
                      color: isDark
                          ? AppTheme.darkBackground
                          : Colors.grey[100],
                    ),
                    // ── Comments Section (X-style thread) ──
                    _buildCommentSection(l10n, isDark, currentUserId),
                  ],
                );
              },
            ),
          ),
          // ── Bottom Reply Bar ──
          _buildReplyBar(l10n, isDark),
        ],
      ),
    );
  }

  Widget _buildCommentSection(
      AppLocalizations l10n, bool isDark, String currentUserId) {
    return StreamBuilder<QuerySnapshot>(
      stream: _service.getComments(widget.postId),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const SizedBox(
            height: 100,
            child: Center(child: CircularProgressIndicator()),
          );
        }
        final comments = snapshot.data!.docs;
        if (comments.isEmpty) {
            final l10n = AppLocalizations.of(context)!;
          return Padding(
            padding: const EdgeInsets.all(32),
            child: Center(
              child: Column(
                children: [
                  Icon(
                    Icons.chat_bubble_outline_rounded,
                    size: 48,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.noComments,
                    style: GoogleFonts.poppins(
                      color: Colors.grey[500],
                      fontSize: 15,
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
            final bool isCommentLiked =
                commentLikes.contains(currentUserId);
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
    final cAuthorId = (commentData['authorId'] ?? '').toString();
    final rawCName = (commentData['authorName'] ?? commentData['userName'] ?? '').toString();
    final rawCUsername = (commentData['authorUsername'] ?? '').toString();
    final rawCImg = (commentData['authorImage'] ?? commentData['authorPic'] ?? commentData['userPic'] ?? '').toString();

    return FutureBuilder<Map<String, dynamic>>(
      initialData: AuthorResolver.getCached(cAuthorId),
      future: AuthorResolver.resolveAuthor(
        authorId: cAuthorId,
        fallbackName: rawCName.isNotEmpty ? rawCName : null,
        fallbackUsername: rawCUsername.isNotEmpty ? rawCUsername : null,
        fallbackImage: rawCImg.isNotEmpty ? rawCImg : null,
      ),
      builder: (context, authorSnap) {
        final resolved = authorSnap.data ?? {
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
          color: isDark ? AppTheme.darkSurface : Colors.white,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Thread line + avatar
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
                            width: 2,
                            height: 20,
                            margin: const EdgeInsets.only(top: 4),
                            color: isDark
                                ? Colors.white.withValues(alpha: 0.1)
                                : Colors.grey.withValues(alpha: 0.2),
                          ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    // Content
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Name + time
                          Row(
                            children: [
                              Flexible(
                                child: GestureDetector(
                                  onTap: () => _navigateToProfile(cAuthorId),
                                  child: Text(
                                    resolvedName,
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                      color: isDark ? Colors.white : Colors.black87,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                              UserBadgeWidget(
                                userData: resolved,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                "· ${timeago.format(commentDate, locale: Localizations.localeOf(context).languageCode)}",
                                style: GoogleFonts.poppins(
                                  color: Colors.grey[500],
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                      const SizedBox(height: 4),
                      // Comment text
                      Text(
                        commentData['content'] ?? "",
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          height: 1.4,
                          color: isDark
                              ? Colors.white.withValues(alpha: 0.9)
                              : Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 10),
                      // Comment actions
                      Row(
                        children: [
                          _buildCommentAction(
                            Icons.chat_bubble_outline_rounded,
                            replyCount > 0 ? replyCount.toString() : '',
                            isDark,
                            onTap: () {
                              setState(() {
                                  final l10n = AppLocalizations.of(context)!;
                                _replyToCommentId = commentDoc.id;
                                _replyToUserName =
                                    commentData['authorName'] ?? l10n.anonymous;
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
                            isDark,
                          ),
                          const SizedBox(width: 24),
                          _buildCommentAction(
                            isCommentLiked
                                ? Icons.favorite_rounded
                                : Icons.favorite_outline_rounded,
                            commentLikes.isNotEmpty
                                ? commentLikes.length.toString()
                                : '',
                            isDark,
                            color: isCommentLiked
                                ? const Color(0xFFFF6B6B)
                                : null,
                            onTap: () async {
                              String? notifTitle;
                              String? notifBody;
                              if (!isCommentLiked) {
                                  final l10n = AppLocalizations.of(context)!;
                                final userDoc = await FirebaseFirestore.instance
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
                            isDark,
                            onTap: () => Share.share(commentData['content'] ?? ""),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Replies section
          if (replyCount > 0)
            _buildRepliesSection(
              commentDoc.id,
              isDark,
              currentUserId,
              l10n,
            ),
          // Bottom divider
          Divider(
            height: 1,
            color: isDark
                ? Colors.white.withValues(alpha: 0.06)
                : Colors.grey.withValues(alpha: 0.12),
          ),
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
    return StreamBuilder<QuerySnapshot>(
      stream: _service.getReplies(widget.postId, commentId),
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const SizedBox.shrink();
        }
        final replies = snapshot.data!.docs;
        return Container(
          margin: const EdgeInsets.only(left: 50),
          decoration: BoxDecoration(
            border: Border(
              left: BorderSide(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.1)
                    : Colors.grey.withValues(alpha: 0.2),
                width: 2,
              ),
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
              final rawRName = (replyData['authorName'] ?? replyData['userName'] ?? '').toString();
              final rawRUsername = (replyData['authorUsername'] ?? '').toString();
              final rawRImg = (replyData['authorImage'] ?? replyData['authorPic'] ?? replyData['userPic'] ?? '').toString();

              return FutureBuilder<Map<String, dynamic>>(
                initialData: AuthorResolver.getCached(rAuthorId),
                future: AuthorResolver.resolveAuthor(
                  authorId: rAuthorId,
                  fallbackName: rawRName.isNotEmpty ? rawRName : null,
                  fallbackUsername: rawRUsername.isNotEmpty ? rawRUsername : null,
                  fallbackImage: rawRImg.isNotEmpty ? rawRImg : null,
                ),
                builder: (context, authorSnap) {
                  final resolved = authorSnap.data ?? {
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
                                        style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 13,
                                          color: isDark ? Colors.white : Colors.black87,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                  UserBadgeWidget(
                                    userData: resolved,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    "· ${timeago.format(replyDate, locale: Localizations.localeOf(context).languageCode)}",
                                    style: GoogleFonts.poppins(
                                      color: Colors.grey[500],
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 3),
                              Text(
                                replyData['content'] ?? "",
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  height: 1.4,
                                  color: isDark
                                      ? Colors.white.withValues(alpha: 0.85)
                                      : Colors.black87,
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
                                    isDark,
                                    size: 14,
                                    color: isReplyLiked
                                        ? const Color(0xFFFF6B6B)
                                        : null,
                                  ),
                                  const SizedBox(width: 16),
                                  _buildCommentAction(
                                    Icons.chat_bubble_outline_rounded,
                                    '',
                                    isDark,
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

    return Container(
      padding: EdgeInsets.only(bottom: bottomPadding > 0 ? bottomPadding : 0),
      decoration: BoxDecoration(
        color: isDark
            ? AppTheme.darkSurface.withValues(alpha: 0.98)
            : Colors.white.withValues(alpha: 0.98),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            offset: const Offset(0, -2),
            blurRadius: 12,
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Reply to indicator
            if (_replyToUserName != null)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isDark
                      ? AppConfig.primaryColor.withValues(alpha: 0.08)
                      : AppConfig.primaryColor.withValues(alpha: 0.05),
                  border: Border(
                    bottom: BorderSide(
                      color: isDark
                          ? Colors.white.withValues(alpha: 0.06)
                          : Colors.grey.withValues(alpha: 0.12),
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.reply_rounded,
                        size: 16, color: AppConfig.primaryColor),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.replyingTo(_replyToUserName!),
                        style: GoogleFonts.poppins(
                          color: AppConfig.primaryColor,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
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
                          size: 18, color: Colors.grey[500]),
                    ),
                  ],
                ),
              ),
            // Input row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: isDark
                            ? Colors.white.withValues(alpha: 0.08)
                            : Colors.grey.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: isDark
                              ? Colors.white.withValues(alpha: 0.1)
                              : Colors.grey.withValues(alpha: 0.2),
                        ),
                      ),
                      child: TextField(
                        controller: _commentController,
                        focusNode: _commentFocusNode,
                        maxLines: 3,
                        minLines: 1,
                        textCapitalization: TextCapitalization.sentences,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                        decoration: InputDecoration(
                          hintText: _replyToUserName != null
                              ? l10n.hintReply
                              : l10n.hintComment,
                          hintStyle: GoogleFonts.poppins(
                            color: Colors.grey[500],
                            fontSize: 14,
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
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
                        gradient: _hasCommentText
                            ? const LinearGradient(
                                colors: [
                                  Color(0xFFFF6B6B),
                                  Color(0xFFFF8E53)
                                ],
                              )
                            : null,
                        color: _hasCommentText
                            ? null
                            : (isDark ? Colors.grey[700] : Colors.grey[300]),
                        borderRadius: BorderRadius.circular(21),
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
                              color: _hasCommentText
                                  ? Colors.white
                                  : Colors.grey[500],
                              size: 20,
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

  // ── Helper Widgets ──

  Widget _buildStoryPreview(
      Map<String, dynamic> data, AppLocalizations l10n, bool isDark) {
    return GestureDetector(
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
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isDark
                ? Colors.white.withValues(alpha: 0.1)
                : Colors.grey.withValues(alpha: 0.2),
          ),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius:
                  const BorderRadius.horizontal(left: Radius.circular(13)),
              child: CachedNetworkImage(
                imageUrl: data['storyCover'] ?? "",
                width: 70,
                height: 100,
                fit: BoxFit.cover,
                errorWidget: (c, u, e) => Container(
                  width: 70,
                  height: 100,
                  color: Colors.grey[300],
                  child: const Icon(Icons.book, color: Colors.grey),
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
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      data['storyAuthor'] ?? l10n.anonymous,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuotePreview(
      Map<String, dynamic> data, AppLocalizations l10n, bool isDark) {
    return GestureDetector(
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
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDark
                ? Colors.white.withValues(alpha: 0.12)
                : Colors.grey.withValues(alpha: 0.2),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 12,
                  backgroundImage: CachedNetworkImageProvider(
                    data['originalAuthorImage'] ??
                        "https://picsum.photos/50",
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  data['originalAuthorName'] ?? l10n.anonymous,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  "@${data['originalAuthorUsername']?.replaceAll('@', '') ?? ''}",
                  style: GoogleFonts.poppins(
                    color: Colors.grey[500],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              data['originalContent'] ?? "",
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.poppins(
                fontSize: 14,
                height: 1.4,
                color:
                    isDark ? Colors.white.withValues(alpha: 0.8) : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(int count, String label, bool isDark) {
    if (count == 0) return const SizedBox.shrink();
    return Row(
      children: [
        Text(
          _formatCount(count),
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w700,
            fontSize: 14,
            color: isDark ? Colors.white : Colors.black87,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: GoogleFonts.poppins(
            color: Colors.grey[500],
            fontSize: 13,
          ),
        ),
      ],
    );
  }

  Widget _buildLinkPreview(BuildContext context, String text, bool isDark) {
    if (text.isEmpty) return const SizedBox.shrink();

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
          borderRadius: 14,
          removeElevation: true,
          boxShadow: const [],
          backgroundColor: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey.withValues(alpha: 0.05),
          titleStyle: GoogleFonts.poppins(
            color: isDark ? Colors.white : Colors.black87,
            fontSize: 14,
            fontWeight: FontWeight.w600
          ),
          bodyStyle: GoogleFonts.poppins(color: Colors.grey[500], fontSize: 12),
          placeholderWidget: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
          ),
          errorWidget: GestureDetector(
          onTap: () => launchUrl(Uri.parse(url.startsWith('http') ? url : 'https://$url')),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: isDark ? Colors.white12 : Colors.grey.withValues(alpha: 0.2)),
            ),
            child: Row(
              children: [
                Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white.withValues(alpha: 0.1) : Colors.grey.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(Icons.link_rounded, color: isDark ? Colors.white54 : Colors.grey, size: 20),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(Uri.tryParse(url)?.host ?? url,
                          style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 13,
                              color: isDark ? Colors.white : Colors.black87),
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                      Text(url, style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey[500]),
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
                Icon(Icons.open_in_new, size: 16, color: Colors.grey[400]),
              ],
            ),
          ),
        ),
        ),
      );
    }
    return const SizedBox.shrink();
  }

  Widget _buildDetailAction(IconData icon, bool isDark,
      {Color? color, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Icon(
          icon,
          size: 22,
          color: color ?? (isDark ? Colors.grey[400] : Colors.grey[600]),
        ),
      ),
    );
  }

  Widget _buildCommentAction(IconData icon, String label, bool isDark,
      {Color? color, VoidCallback? onTap, double size = 16}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon,
                size: size,
                color:
                    color ?? (isDark ? Colors.grey[500] : Colors.grey[600])),
            if (label.isNotEmpty) ...[
              const SizedBox(width: 4),
              Text(
                label,
                style: GoogleFonts.poppins(
                  fontSize: size - 3,
                  color: color ??
                      (isDark ? Colors.grey[500] : Colors.grey[600]),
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
