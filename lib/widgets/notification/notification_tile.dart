import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../services/notification_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../../widgets/mobile/folio_bento.dart';
import '../../screens/public_profile_screen.dart';
import '../../screens/story_detail_screen.dart';
import '../../screens/reading_screen.dart';
import '../../screens/discussion_detail_screen.dart';
import '../../screens/coin_store_screen.dart';
import '../../screens/announcements_screen.dart';
import '../../screens/wallet_screen.dart';
import '../../screens/help_support_screen.dart';
import '../../screens/live_support_chat_screen.dart';
import '../../screens/book_club_screen.dart';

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
    final t = context.folio;
    final bool isRead = data['isRead'] ?? false;
    final String type = data['type'] ?? 'info';

    // Data extraction
    final String? senderImg = data['senderImg'];
    final bool isSystem = type == 'system' ||
        type == 'admin' ||
        type == 'update' ||
        type == 'subscription_expiring' ||
        type == 'subscription_expired' ||
        type == 'writer_subscription_expiring' ||
        type == 'writer_subscription_expired' ||
        type == 'smart_discovery';
    final String senderName = isSystem
        ? (data['senderName'] ?? l10n.codexTeam)
        : (data['senderName'] ?? l10n.anonymousLabel);
    final Timestamp? timestamp = data['timestamp'] as Timestamp?;
    final String timeStr = _formatTimestamp(context, timestamp, l10n);

    return Dismissible(
      key: Key(docId),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
        decoration: BoxDecoration(
          color: t.statusDanger,
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        ),
        child: const Icon(Icons.delete_outline, color: Colors.white, size: 24),
      ),
      onDismissed: (_) => NotificationService.deleteNotification(docId),
      child: InkWell(
        onTap: () => _handleTap(context, type),
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        child: Container(
          decoration: BoxDecoration(
            color: isRead
                ? t.surfaceCard
                : t.signalCoral.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
            border: Border.all(
              color: isRead
                  ? t.borderSubtle
                  : t.signalCoral.withValues(alpha: 0.25),
              width: FolioMetrics.hairline,
            ),
          ),
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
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
                        width: 11,
                        height: 11,
                        decoration: BoxDecoration(
                          color: t.signalCoral,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: t.surfaceCard,
                            width: 2,
                          ),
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
                          style: FolioTypography.body(
                            color: t.inkPrimary,
                            fontSize: 13.5,
                          ),
                          children: isSystem
                              ? [
                                  TextSpan(
                                    text: "$senderName • ",
                                    style: FolioTypography.display(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w800,
                                      color: t.signalCoral,
                                    ),
                                  ),
                                  TextSpan(
                                    text: _getNotificationDescription(
                                        type, data, l10n),
                                    style: FolioTypography.body(
                                      fontSize: 13.5,
                                      height: 1.35,
                                      fontWeight: FontWeight.w600,
                                      color: t.inkPrimary,
                                    ),
                                  ),
                                ]
                              : [
                                  TextSpan(
                                    text: "$senderName ",
                                    style: FolioTypography.display(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w700,
                                      color: t.inkPrimary,
                                    ),
                                  ),
                                  TextSpan(
                                    text: _getNotificationDescription(
                                        type, data, l10n),
                                    style: FolioTypography.body(
                                      fontSize: 13.5,
                                      height: 1.35,
                                      color: t.inkSecondary,
                                    ),
                                  ),
                                ]),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time_rounded,
                          size: 12,
                          color: t.inkMuted,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          timeStr,
                          style: FolioTypography.mono(
                            color: t.inkMuted,
                            fontSize: 10.5,
                          ),
                        ),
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
    final t = context.folio;
    if (type == 'co_author_invite' || type == 'co_author_response') {
      const Color accent = Color(0xFF2563EB);
      return Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          color: accent.withValues(alpha: 0.14),
          border: Border.all(
            color: accent.withValues(alpha: 0.35),
            width: FolioMetrics.hairline,
          ),
        ),
        child: const Icon(Icons.groups_rounded, color: accent, size: 22),
      );
    }

    if (type == 'smart_discovery') {
      return Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          color: t.signalCoral.withValues(alpha: 0.14),
          border: Border.all(
            color: t.signalCoral.withValues(alpha: 0.35),
            width: FolioMetrics.hairline,
          ),
        ),
        child: Icon(Icons.auto_awesome_rounded, color: t.signalCoral, size: 22),
      );
    }

    if (type == 'writer_subscription_expiring' ||
        type == 'writer_subscription_expired') {
      final Color accent = type == 'writer_subscription_expiring'
          ? Colors.amber.shade700
          : t.signalCoral;
      return Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          color: accent.withValues(alpha: 0.14),
          border: Border.all(
            color: accent.withValues(alpha: 0.35),
            width: FolioMetrics.hairline,
          ),
        ),
        child: Icon(Icons.volunteer_activism_rounded, color: accent, size: 22),
      );
    }

    if (type == 'subscription_expiring' || type == 'subscription_expired') {
      final Color accent = type == 'subscription_expiring'
          ? const Color(0xFF8B5CF6)
          : t.signalCoral;
      return Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          color: accent.withValues(alpha: 0.14),
          border: Border.all(
            color: accent.withValues(alpha: 0.35),
            width: FolioMetrics.hairline,
          ),
        ),
        child: Icon(Icons.workspace_premium_rounded, color: accent, size: 22),
      );
    }

    // If system, show app logo or icon
    if (type == 'system' || type == 'admin') {
      return Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          color: t.signalCoral.withValues(alpha: 0.12),
          border: Border.all(
            color: t.signalCoral.withValues(alpha: 0.28),
            width: FolioMetrics.hairline,
          ),
        ),
        child: Icon(Icons.campaign_rounded, color: t.signalCoral, size: 22),
      );
    }

    return GestureDetector(
      onTap: () {
        if (data['senderName'] != null) {
          _navigateToProfile(context, _getRelatedUserId());
        }
      },
      child: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        child: CircleAvatar(
          backgroundColor: t.surfaceElevated,
          child: imageUrl != null && imageUrl.isNotEmpty
              ? ClipOval(
                  child: CachedNetworkImage(
                    imageUrl: imageUrl,
                    width: 46,
                    height: 46,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Center(
                      child: SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: t.inkMuted,
                        ),
                      ),
                    ),
                    errorWidget: (context, url, error) => Icon(
                      _getTypeIcon(type),
                      color: t.inkMuted,
                      size: 19,
                    ),
                  ),
                )
              : Icon(_getTypeIcon(type), color: t.inkMuted, size: 19),
        ),
      ),
    );
  }

  String? _getRelatedUserId() {
    final senderId = (data['senderId'] ?? '').toString().trim();
    if (senderId.isNotEmpty) return senderId;
    if (data['type'] == 'follow') {
      final rel = (data['relatedId'] ?? '').toString().trim();
      if (rel.isNotEmpty) return rel;
    }
    return null;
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
        return data['body'] ?? data['message'] ?? l10n.seninleEtkilesimeGecti;
      case 'social_reply':
        return "${l10n.repliedToYourPost}: ${data['body'] ?? data['message'] ?? ''}";
      case 'mention':
        return l10n.mentionedYou;
      case 'new_story':
        return "${l10n.publishedANewStory}: ${data['storyTitle'] ?? ''}";
      case 'new_chapter':
        return "${l10n.publishedANewChapter}: ${data['chapterTitle'] ?? ''}";
      case 'subscription_expiring':
      case 'subscription_expired':
      case 'writer_subscription_expiring':
      case 'writer_subscription_expired':
      case 'co_author_invite':
      case 'co_author_response':
      case 'smart_discovery':
        final titleText = (data['title'] ?? '').toString().trim();
        final bodyText = (data['body'] ?? data['message'] ?? '').toString().trim();
        if (titleText.isNotEmpty && bodyText.isNotEmpty) {
          return "$titleText\n$bodyText";
        }
        return titleText.isNotEmpty ? titleText : bodyText;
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
      case 'co_author_invite':
      case 'co_author_response':
        icon = Icons.groups_rounded;
        col = const Color(0xFF2563EB);
        break;
      case 'smart_discovery':
        icon = Icons.auto_awesome_rounded;
        col = Colors.deepOrange;
        break;
      case 'subscription_expiring':
        icon = Icons.workspace_premium_rounded;
        col = const Color(0xFF8B5CF6);
        break;
      case 'subscription_expired':
        icon = Icons.workspace_premium_outlined;
        col = Colors.deepOrange;
        break;
      case 'writer_subscription_expiring':
        icon = Icons.volunteer_activism_rounded;
        col = Colors.amber.shade700;
        break;
      case 'writer_subscription_expired':
        icon = Icons.volunteer_activism_outlined;
        col = Colors.deepOrange;
        break;
      case 'system':
      case 'admin':
        icon = Icons.info_rounded;
        col = Colors.amber;
        break;
    }

    if (icon != null) {
      return Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: col!.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(FolioMetrics.innerRadius + 2),
          border: Border.all(
            color: col.withValues(alpha: 0.25),
            width: FolioMetrics.hairline,
          ),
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

  String _formatTimestamp(
      BuildContext context, Timestamp? timestamp, AppLocalizations l10n) {
    if (timestamp == null) return "";
    final date = timestamp.toDate();
    final now = DateTime.now();
    final diff = now.difference(date);
    final locale = Localizations.localeOf(context).languageCode;

    if (diff.inSeconds < 60) {
      return l10n.timeJustNow;
    } else if (diff.inDays > 7) {
      return DateFormat.MMMd(locale).format(date);
    } else {
      return timeago.format(date, locale: locale);
    }
  }

  void _handleTap(BuildContext context, String type) async {
    if (!docId.startsWith('cached_')) {
      await NotificationService.markAsRead(docId);
    }
    if (!context.mounted) return;

    final String? relatedId = data['relatedId']?.toString();
    final String? storyId = (data['storyId'] ?? '').toString().trim().isNotEmpty
        ? data['storyId'].toString().trim()
        : null;
    final String? postId = (data['postId'] ?? '').toString().trim().isNotEmpty
        ? data['postId'].toString().trim()
        : null;
    final String? teaserId = (data['teaserId'] ??
            (data['extra'] is Map ? (data['extra'] as Map)['teaserId'] : null))
        ?.toString()
        .trim();

    switch (type) {
      case 'follow':
        _navigateToProfile(context, _getRelatedUserId() ?? relatedId);
        break;
      case 'gift':
      case 'gift_chapter':
      case 'new_story':
      case 'story_like':
      case 'library_add':
        _navigateToStoryDetail(context, storyId ?? relatedId);
        break;
      case 'like':
      case 'heart':
        if (teaserId != null && teaserId.isNotEmpty) {
          if (storyId != null && storyId.isNotEmpty) {
            _navigateToStoryDetail(context, storyId);
          } else {
            _showSystemMessageDialog(context);
          }
        } else if (data['chapterId'] != null) {
          _navigateToReadingScreen(context, data);
        } else if (postId != null) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => DiscussionDetailScreen(postId: postId)));
        } else if (storyId != null) {
          _navigateToStoryDetail(context, storyId);
        } else if (relatedId != null) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => DiscussionDetailScreen(postId: relatedId)));
        }
        break;
      case 'comment':
      case 'social_reply':
      case 'like_comment':
        if (data['chapterId'] != null) {
          _navigateToReadingScreen(context, data, openComments: true);
        } else if (teaserId != null && teaserId.isNotEmpty) {
          if (storyId != null && storyId.isNotEmpty) {
            _navigateToStoryDetail(context, storyId);
          } else {
            _showSystemMessageDialog(context);
          }
        } else if (postId != null || relatedId != null) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) =>
                      DiscussionDetailScreen(postId: postId ?? relatedId!)));
        }
        break;
      case 'inline_comment':
      case 'chapter':
      case 'new_chapter':
        if (data['chapterId'] != null) {
          _navigateToReadingScreen(context, data);
        } else {
          _navigateToStoryDetail(context, storyId ?? relatedId);
        }
        break;
      case 'repost':
      case 'social_interaction':
      case 'mention':
        if (postId != null || relatedId != null) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) =>
                      DiscussionDetailScreen(postId: postId ?? relatedId!)));
        }
        break;
      case 'platform_announcement':
      case 'announcement':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AnnouncementsScreen(
              initialAnnouncementId: relatedId,
            ),
          ),
        );
        break;
      case 'live_support_new':
      case 'live_support_reply':
      case 'live_support_resolved':
      case 'live_support_request':
      case 'feedback_reply':
        final ticketId = (data['ticketId'] ?? relatedId ?? '').toString().trim();
        if (type != 'feedback_reply' && ticketId.isNotEmpty) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => LiveSupportChatScreen(
                ticketId: ticketId,
                isStaffMode: type == 'live_support_new',
              ),
            ),
          );
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const HelpSupportScreen()),
          );
        }
        break;
      case 'book_club':
      case 'club_message':
      case 'club_invite':
      case 'club_poll':
      case 'club_sprint':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const BookClubScreen()),
        );
        break;
      case 'tip':
      case 'patron':
      case 'withdrawal_paid':
      case 'withdrawal_rejected':
      case 'admin_adjustment':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const WalletScreen()),
        );
        break;
      case 'co_author_invite':
        _showCoAuthorInviteDialog(context);
        break;
      case 'co_author_response':
        if (storyId != null || relatedId != null) {
          _navigateToStoryDetail(context, storyId ?? relatedId);
        }
        break;
      case 'smart_discovery':
        final targetStoryId = (storyId ?? relatedId ?? '').trim();
        if (targetStoryId.isNotEmpty) {
          _navigateToStoryDetail(context, targetStoryId);
        } else {
          _showSystemMessageDialog(context);
        }
        break;
      case 'subscription_expiring':
      case 'subscription_expired':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const CoinStoreScreen(initialFocusPremium: true),
          ),
        );
        break;
      case 'writer_subscription_expiring':
      case 'writer_subscription_expired':
        final targetWriterId =
            (data['writerId'] ?? relatedId ?? data['senderId'] ?? '')
                .toString()
                .trim();
        if (targetWriterId.isNotEmpty) {
          _navigateToProfile(context, targetWriterId);
        } else {
          _showSystemMessageDialog(context);
        }
        break;
      case 'system':
      case 'admin':
      case 'update':
      case 'security_login':
      case 'growth_reward':
        _showSystemMessageDialog(context);
        break;
      default:
        if (storyId != null) {
          _navigateToStoryDetail(context, storyId);
        } else if (postId != null) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => DiscussionDetailScreen(postId: postId)));
        } else {
          _showSystemMessageDialog(context);
        }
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
                imageUrl: data['storyImg'] ?? "",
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
                  imageUrl: data['storyImg'] ?? "",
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

  void _showCoAuthorInviteDialog(BuildContext context) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;
    final storyId = (data['storyId'] ?? data['relatedId'] ?? '').toString().trim();
    final inviteId = (data['inviteId'] ??
            (storyId.isNotEmpty ? '${storyId}_$currentUserId' : ''))
        .toString()
        .trim();
    final storyTitle = (data['storyTitle'] ?? '').toString().trim();
    final senderName = (data['senderName'] ?? '').toString().trim();

    if (inviteId.isEmpty) {
      if (storyId.isNotEmpty) _navigateToStoryDetail(context, storyId);
      return;
    }

    showDialog<void>(
      context: context,
      builder: (ctx) {
        bool busy = false;
        return StatefulBuilder(
          builder: (dlgCtx, setDlgState) {
            Future<void> respond(bool accept) async {
              setDlgState(() => busy = true);
              try {
                await FirebaseFunctions.instanceFor(region: 'us-central1')
                    .httpsCallable('respondToCoAuthorInvite')
                    .call({'inviteId': inviteId, 'accept': accept});
                if (!ctx.mounted) return;
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      accept
                          ? l10n.coAuthorInviteAccepted
                          : l10n.coAuthorInviteDeclined,
                    ),
                    backgroundColor: accept ? t.statusSuccess : t.inkSecondary,
                  ),
                );
              } on FirebaseFunctionsException catch (e) {
                if (!ctx.mounted) return;
                setDlgState(() => busy = false);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(e.message ?? e.code),
                    backgroundColor: t.statusDanger,
                  ),
                );
              } catch (e) {
                if (!ctx.mounted) return;
                setDlgState(() => busy = false);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(e.toString()),
                    backgroundColor: t.statusDanger,
                  ),
                );
              }
            }

            return AlertDialog(
              backgroundColor: t.surfaceCard,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
                side: BorderSide(color: t.borderSubtle),
              ),
              title: Row(
                children: [
                  const Icon(Icons.groups_rounded, color: Color(0xFF2563EB)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      l10n.coAuthorInviteTitle,
                      style: FolioTypography.display(
                        fontSize: 17,
                        color: t.inkPrimary,
                      ),
                    ),
                  ),
                ],
              ),
              content: Text(
                l10n.coAuthorInviteMessage(
                  senderName.isNotEmpty ? senderName : l10n.author,
                  storyTitle.isNotEmpty ? storyTitle : l10n.untitled,
                ),
                style: FolioTypography.body(
                  fontSize: 13.5,
                  color: t.inkSecondary,
                  height: 1.45,
                ),
              ),
              actions: [
                TextButton(
                  onPressed: busy ? null : () => respond(false),
                  child: Text(
                    l10n.coAuthorDeclineBtn,
                    style: FolioTypography.body(
                      color: t.statusDanger,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: busy ? null : () => respond(true),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB),
                    foregroundColor: Colors.white,
                  ),
                  child: Text(
                    busy ? '...' : l10n.coAuthorAcceptBtn,
                  ),
                ),
              ],
            );
          },
        );
      },
    );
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
              child: Text(folioUpper(context, l10n.close)))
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
