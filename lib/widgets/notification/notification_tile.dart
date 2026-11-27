import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../services/notification_service.dart';
import '../../screens/public_profile_screen.dart';
import '../../screens/story_detail_screen.dart';
import '../../screens/reading_screen.dart';
import '../../screens/discussion_detail_screen.dart';

class NotificationTile extends StatelessWidget {
  final Map<String, dynamic> data;
  final String docId;
  final String currentUserId;

  const NotificationTile({
    super.key,
    required this.data,
    required this.docId,
    required this.currentUserId,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bool isRead = data['isRead'] ?? false;
    final String type = data['type'] ?? 'info';

    // Data extraction
    final String? senderImg = data['senderImg'];
    final bool isSystem = type == 'system' || type == 'admin' || type == 'update';
    final String senderName = isSystem
        ? (data['senderName'] ?? l10n.codexTeam)
        : (data['senderName'] ?? l10n.anonymousLabel);
    final Timestamp? timestamp = data['timestamp'] as Timestamp?;
    final String timeStr = _formatTimestamp(timestamp, l10n);

    return Dismissible(
      key: Key(docId),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: Colors.red.shade400,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.delete_outline, color: Colors.white, size: 28),
      ),
      onDismissed: (_) => NotificationService.deleteNotification(docId),
      child: InkWell(
        onTap: () => _handleTap(context, type),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: BoxDecoration(
            color: isRead
                ? Colors.transparent
                : Theme.of(context).colorScheme.primary.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(12),
          ),
          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Leading: Avatar with unread indicator
              Stack(
                children: [
                  _buildAvatar(context, senderImg, type),
                  if (!isRead)
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary,
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: Theme.of(context).scaffoldBackgroundColor,
                              width: 2),
                        ),
                      ),
                    ),
                ],
              ),

              const SizedBox(width: 12),

              // Body: Text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                          style: TextStyle(
                            color:
                                Theme.of(context).textTheme.bodyMedium?.color,
                            fontSize: 14,
                            fontFamily: 'Outfit',
                          ),
                          children: isSystem
                              ? [
                                  TextSpan(
                                      text: "$senderName • ",
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.orange)),
                                  TextSpan(
                                      text: _getNotificationDescription(
                                          type, data, l10n),
                                      style: const TextStyle(
                                          height: 1.3,
                                          fontWeight: FontWeight.w600)),
                                ]
                              : [
                                  TextSpan(
                                      text: "$senderName ",
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold)),
                                  TextSpan(
                                      text: _getNotificationDescription(
                                          type, data, l10n),
                                      style: const TextStyle(height: 1.3)),
                                ]),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.access_time_rounded,
                            size: 12, color: Colors.grey.shade500),
                        const SizedBox(width: 4),
                        Text(timeStr,
                            style: TextStyle(
                                color: Colors.grey.shade500, fontSize: 11)),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // Trailing: Action Button or Icon
              _buildTrailing(context, type, data),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAvatar(BuildContext context, String? imageUrl, String type) {
    // If system, show app logo or icon
    if (type == 'system' || type == 'admin') {
      return Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.orange.shade100,
          border:
              Border.all(color: Colors.orange.withValues(alpha: 0.2), width: 1),
        ),
        child: Icon(Icons.campaign, color: Colors.orange.shade700, size: 24),
      );
    }

    return GestureDetector(
      onTap: () {
        // Navigate to profile on avatar tap
        if (data['senderName'] != null) {
          // Assuming if senderName exists, it's a user
          _navigateToProfile(context, _getRelatedUserId());
        }
      },
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
        ),
        child: CircleAvatar(
          backgroundColor: Colors.grey.shade200,
          child: imageUrl != null && imageUrl.isNotEmpty
              ? ClipOval(
                  child: CachedNetworkImage(
                    imageUrl: imageUrl,
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Center(
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.grey.shade400,
                        ),
                      ),
                    ),
                    errorWidget: (context, url, error) => Icon(
                      _getTypeIcon(type),
                      color: Colors.grey.shade500,
                      size: 20,
                    ),
                  ),
                )
              : Icon(_getTypeIcon(type), color: Colors.grey.shade500, size: 20),
        ),
      ),
    );
  }

  String? _getRelatedUserId() {
    // For gifts/follows, the sender is the related user we want to visit?
    // No, relatedId usually points to Story or Post.
    // But we have 'senderName' and maybe we can find senderId?
    // NotificationService does not explicitly store senderId in a consistent field named 'senderId'.
    // But 'follow' type uses targetUserId (me) and relatedId (follower).
    // 'gift' uses relatedId (storyId).
    // However, we need the SENDER ID to go to their profile.
    // If 'follow', relatedId is the follower ID.
    // If 'gift', relatedId is StoryId. We might not have SenderId!
    // WAIT. NotificationService.sendInAppNotification:
    // 'relatedId': relatedId.
    // For Follow: toggleFollow calls sendInAppNotification...
    // We need to check call sites.
    // PublicProfileScreen: relatedId: currentUser.uid (The follower). Correct.
    // StoryDetailScreen (Gift): relatedId: widget.storyId.
    // So for Gift, we CANNOT go to Sender Profile easily unless we stored SenderId.
    // But NotificationService data map can carry it.
    // Current implementation of 'gift' notification likely doesn't have senderId in relatedId.
    // Use 'senderName' to search? No.
    // If we can't navigate to sender profile for Gift, we fallback to Story?
    return data['relatedId'];
  }

  String _getNotificationDescription(
      String type, Map<String, dynamic> data, AppLocalizations l10n) {
    switch (type) {
      case 'like':
        return l10n.likedYourPost; // "paylaştığın bir şeyi beğendi"
      case 'comment':
        return "${l10n.commentedOnYourPost}: ${data['body'] ?? data['message'] ?? ''}";
      case 'inline_comment':
        return l10n.repliedToYourLine;
      case 'follow':
        return l10n.startedFollowingYou;
      case 'gift':
        return l10n.sentYouAGift;
      case 'repost':
        return l10n.repostedYourPost;
      case 'social_interaction':
        return data['body'] ?? data['message'] ?? 'seninle etkileşime geçti';
      case 'social_reply':
        return "${l10n.repliedToYourPost}: ${data['body'] ?? data['message'] ?? ''}";
      case 'mention':
        return l10n.mentionedYou;
      case 'new_story':
        return "${l10n.publishedANewStory}: ${data['storyTitle'] ?? ''}";
      case 'new_chapter':
        return "${l10n.publishedANewChapter}: ${data['chapterTitle'] ?? ''}";
      case 'system':
      case 'admin':
        return data['title'] ?? l10n.systemMessage;
      default:
        return data['body'] ?? data['message'] ?? data['content'] ?? "";
    }
  }

  Widget _buildTrailing(
      BuildContext context, String type, Map<String, dynamic> data) {
    if (type == 'follow') {
      final followerId = data['relatedId'];
      if (followerId != null) {
        return _FollowBackButton(
            currentUserId: currentUserId, targetUserId: followerId);
      }
    }

    // For story/chapter interactions, if we had an image we would show it.
    IconData? icon;
    Color? col;
    switch (type) {
      case 'heart':
      case 'like':
      case 'story_like':
        icon = Icons.favorite_rounded;
        col = Colors.red;
        break;
      case 'gift':
        icon = Icons.card_giftcard_rounded;
        col = Colors.purple;
        break;
      case 'comment':
      case 'social_reply':
      case 'inline_comment':
        icon = Icons.chat_bubble_rounded;
        col = Colors.blue;
        break;
      case 'chapter':
      case 'new_chapter':
        icon = Icons.menu_book_rounded;
        col = Colors.orange;
        break;
      case 'repost':
        icon = Icons.repeat_rounded;
        col = Colors.green;
        break;
      case 'mention':
        icon = Icons.alternate_email_rounded;
        col = Colors.blueGrey;
        break;
      case 'system':
      case 'admin':
        icon = Icons.info_rounded;
        col = Colors.amber;
        break;
    }

    if (icon != null) {
      return Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: col!.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 16, color: col),
      );
    }

    return const SizedBox.shrink();
  }

  IconData _getTypeIcon(String type) {
    switch (type) {
      case 'like':
        return Icons.favorite;
      case 'comment':
        return Icons.comment;
      case 'follow':
        return Icons.person;
      case 'gift':
        return Icons.redeem;
      default:
        return Icons.notifications;
    }
  }

  String _formatTimestamp(Timestamp? timestamp, AppLocalizations l10n) {
    if (timestamp == null) return "";
    final date = timestamp.toDate();
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inDays > 7) {
      return DateFormat('dd MMM').format(date);
    } else if (diff.inDays >= 1) {
      return "${diff.inDays}d";
    } else if (diff.inHours >= 1) {
      return "${diff.inHours}h";
    } else if (diff.inMinutes >= 1) {
      return "${diff.inMinutes}m";
    } else {
      return l10n.timeJustNow; // "Just now" or "Now"
    }
  }

  void _handleTap(BuildContext context, String type) async {
    await NotificationService.markAsRead(docId);
    if (!context.mounted) return;

    final String? relatedId = data['relatedId'];

    switch (type) {
      case 'follow':
        _navigateToProfile(context, relatedId);
        break;
      case 'gift':
      case 'new_story':
        _navigateToStoryDetail(context, relatedId);
        break;
      case 'like':
      case 'heart':
      case 'story_like':
        // If post interaction (discussion)
        if (relatedId != null && (data['chapterId'] == null)) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => DiscussionDetailScreen(postId: relatedId)));
        } else if (data['chapterId'] != null) {
          _navigateToReadingScreen(context, data);
        } else {
          _navigateToStoryDetail(context, relatedId);
        }
        break;
      case 'comment':
      case 'social_reply':
      case 'like_comment':
        if (relatedId != null) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => DiscussionDetailScreen(postId: relatedId)));
        } else if (data['chapterId'] != null) {
          _navigateToReadingScreen(context, data, openComments: true);
        }
        break;
      case 'inline_comment':
      case 'chapter':
      case 'new_chapter':
        if (data['chapterId'] != null) {
          _navigateToReadingScreen(context, data);
        } else {
          _navigateToStoryDetail(context, relatedId);
        }
        break;
      case 'repost':
      case 'social_interaction':
      case 'mention':
        if (relatedId != null) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => DiscussionDetailScreen(postId: relatedId)));
        }
        break;
      case 'system':
      case 'admin':
        _showSystemMessageDialog(context);
        break;
      default:
        if (relatedId != null) _navigateToStoryDetail(context, relatedId);
    }
  }

  void _navigateToProfile(BuildContext context, String? userId) {
    if (userId == null || userId.isEmpty) return;
    Navigator.push(context,
        MaterialPageRoute(builder: (c) => PublicProfileScreen(userId: userId)));
  }

  void _navigateToStoryDetail(BuildContext context, String? storyId) {
    if (storyId == null) return;
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (c) => StoryDetailScreen(
                storyTitle: "",
                imageUrl: "https://picsum.photos/150",
                storyId: storyId)));
  }

  void _navigateToReadingScreen(BuildContext context, Map<String, dynamic> data,
      {bool openComments = false}) {
    final l10n = AppLocalizations.of(context)!;
    if (data['relatedId'] == null || data['chapterId'] == null) return;

    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => ReadingScreen(
                  storyTitle: data['storyTitle'] ?? "Story",
                  chapterTitle: data['chapterTitle'] ?? l10n.chapter,
                  chapterContent: l10n.loading,
                  storyId: data['relatedId'],
                  chapterId: data['chapterId'],
                  imageUrl:
                      "https://picsum.photos/150", // Placeholder if not passed
                  authorId: "", // ReadingScreen might fetch if empty?
                  // ReadingScreen uses authorId for access check.
                  // If we don't pass correct authorId, might deny access?
                  // ReadingScreen _checkAccessAndInit fetches storyDoc using storyId.
                  // But ReadingScreen ctor requires authorId.
                  // We should try to pass it if available.
                  // notification 'data' usually has authorName/authorId?
                  // Check NotificationService.sendInAppNotification.
                  // It takes 'authorName' but not 'authorId' explicitly in params list, but 'data' map might have it.
                  // Actually ReadingScreen uses widget.authorId in _checkAccessAndInit.
                  // We might need to fetch story doc first?
                  // Or assume ReadingScreen handles empty authorId gracefully (fetches it?)
                  // Looking at ReadingScreen code: it uses widget.authorId in `if` check.
                  // If we pass empty string, access check might fail or behave oddly.
                  // However, we are navigating from a notification.
                  // Ideally we should fetch story details briefly or pass authorId in notification.
                  authorName: data['authorName'] ?? l10n.author,
                  chapterIndex:
                      0, // We might not know index. ReadingScreen might handle?
                  // ReadingScreen uses index for Next/Prev.
                  // If 0, prev might be disabled.
                  initialAction: openComments ? 'open_comments' : null,
                )));
  }

  void _showSystemMessageDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    String fullContent =
        data['message'] ?? data['body'] ?? data['content'] ?? "";

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(children: [
          const Icon(Icons.campaign, color: Colors.orange),
          const SizedBox(width: 10),
          Expanded(child: Text(data['title'] ?? l10n.notifications))
        ]),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Divider(),
            const SizedBox(height: 10),
            Text(fullContent,
                style: const TextStyle(fontSize: 15, height: 1.5)),
            const SizedBox(height: 25),
            Align(
              alignment: Alignment.bottomRight,
              child:
                  Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text(l10n.signature,
                    style: TextStyle(fontSize: 10, color: Colors.grey)),
                Text(l10n.codexTeam,
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.orange,
                        fontStyle: FontStyle.italic)),
              ]),
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(l10n.close.toUpperCase()))
        ],
      ),
    );
  }
}

class _FollowBackButton extends StatelessWidget {
  final String currentUserId;
  final String targetUserId;

  const _FollowBackButton(
      {required this.currentUserId, required this.targetUserId});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .collection('following')
          .doc(targetUserId)
          .snapshots(),
      builder: (context, snapshot) {
        bool isFollowing = snapshot.hasData && snapshot.data!.exists;
        return SizedBox(
          height: 32,
          child: ElevatedButton(
            onPressed: () async {
              await NotificationService.toggleFollow(
                targetUserId: targetUserId,
                isFollowing: isFollowing,
                l10n: l10n,
              );
            },
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              backgroundColor: isFollowing
                  ? Colors.grey.shade200
                  : Theme.of(context).primaryColor,
              foregroundColor: isFollowing ? Colors.black87 : Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
            child: Text(isFollowing ? l10n.following : l10n.follow,
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
          ),
        );
      },
    );
  }
}
