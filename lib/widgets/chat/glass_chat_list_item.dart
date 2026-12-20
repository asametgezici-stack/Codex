import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/models/chat_summary.dart';
import '../../screens/chat/chat_detail_screen.dart';
import '../../services/chat_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../common/codex_cached_image.dart';
import '../mobile/folio_bento.dart';
import '../user_badge_widget.dart';

class GlassChatListItem extends StatefulWidget {
  final ChatSummary summary;
  final String currentUserId;
  final String searchFilter;
  final Map<String, dynamic>? participantInfo;

  const GlassChatListItem({
    super.key,
    required this.summary,
    required this.currentUserId,
    this.searchFilter = '',
    this.participantInfo,
  });

  @override
  State<GlassChatListItem> createState() => _GlassChatListItemState();
}

class _GlassChatListItemState extends State<GlassChatListItem> {
  Map<String, dynamic>? _fallbackProfile;
  bool _requestedFallback = false;

  String get _otherUserId =>
      widget.summary.otherParticipantId(widget.currentUserId);

  bool _hasDenormalizedName() {
    final pName = widget.participantInfo?['name']?.toString().trim() ?? '';
    if (pName.isNotEmpty) return true;
    final metaName =
        widget.summary.otherMeta(widget.currentUserId)['name']?.trim() ?? '';
    return metaName.isNotEmpty;
  }

  @override
  void initState() {
    super.initState();
    _fallbackProfile = ChatService.peekCachedUserProfile(_otherUserId);
    _maybeHydrateMissingProfile();
  }

  @override
  void didUpdateWidget(covariant GlassChatListItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    final oldOther =
        oldWidget.summary.otherParticipantId(oldWidget.currentUserId);
    if (oldOther != _otherUserId) {
      _requestedFallback = false;
      _fallbackProfile = ChatService.peekCachedUserProfile(_otherUserId);
      _maybeHydrateMissingProfile();
    } else if (_fallbackProfile == null && !_requestedFallback) {
      _maybeHydrateMissingProfile();
    }
  }

  /// Only triggers a single deduplicated cached `.get()` if denormalized
  /// `participantInfo` AND `participantsMeta` are both missing a name.
  /// Never opens a live `.snapshots()` stream per row.
  Future<void> _maybeHydrateMissingProfile() async {
    if (_requestedFallback || _hasDenormalizedName() || _otherUserId.isEmpty) {
      return;
    }
    _requestedFallback = true;
    final profile = await ChatService.getCachedUserProfile(_otherUserId);
    if (mounted && profile != null) {
      setState(() => _fallbackProfile = profile);
    }
  }

  String _formatListTime(BuildContext context, DateTime dt) {
    final l10n = AppLocalizations.of(context)!;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final itemDay = DateTime(dt.year, dt.month, dt.day);

    if (itemDay == today) {
      return DateFormat('HH:mm').format(dt);
    }
    if (itemDay == yesterday) {
      return l10n.yesterday;
    }
    if (now.difference(dt).inDays < 7) {
      return DateFormat('EEE', Localizations.localeOf(context).toString())
          .format(dt);
    }
    return DateFormat('d MMM', Localizations.localeOf(context).toString())
        .format(dt);
  }

  IconData? _typePrefixIcon(String type) {
    switch (type) {
      case 'image':
        return Icons.photo_camera_outlined;
      case 'audio':
        return Icons.mic_none_rounded;
      case 'video':
        return Icons.videocam_outlined;
      case 'story':
      case 'teaser':
        return Icons.auto_stories_outlined;
      case 'quote':
        return Icons.format_quote_rounded;
      default:
        return null;
    }
  }

  /// Renders neutral preview tokens (`📷`, `🎤`, `🎬`, `📖`, `✨`, `❝`) cleanly
  /// in the user's locale without hardcoded English strings.
  String _resolveLastMessagePreview(AppLocalizations l10n) {
    final raw = widget.summary.lastMessage.trim();
    final type = widget.summary.lastMessageType;
    if (raw.isEmpty) {
      if (type == 'image') return l10n.photoMessage;
      if (type == 'audio') return l10n.audioMessage;
      if (type == 'story') return l10n.chatBubbleStory;
      if (type == 'teaser') return l10n.codyTitle;
      return l10n.startChatConversation;
    }
    if (raw == '📷') return l10n.photoMessage;
    if (raw == '🎤') return l10n.audioMessage;
    if (raw == '🎬') return l10n.shareVideo;
    if (raw == '📖') return l10n.chatBubbleStory;
    if (raw == '✨') return l10n.codyTitle;
    if (raw == '❝') return l10n.chatV2ShareQuote;
    return raw;
  }

  Future<void> _confirmAndDeleteChat(
    BuildContext context,
    String displayName,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        title: Text(
          l10n.deleteChatTitle,
          style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
        ),
        content: Text(
          l10n.deleteChatConfirm,
          style: FolioTypography.body(color: t.inkSecondary, fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(
              l10n.cancel,
              style: FolioTypography.body(
                color: t.inkSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              l10n.delete,
              style: FolioTypography.body(
                color: t.statusDanger,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ChatService().deleteChatForMe(
        widget.summary.chatId,
        userId: widget.currentUserId,
      );
    }
  }

  void _showQuickSwipeSheet({
    required BuildContext context,
    required String displayName,
    required bool isPinned,
    required bool isMuted,
    required bool isArchived,
    required int unreadCount,
    required bool isRightSwipe,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final chatService = ChatService();
    HapticFeedback.mediumImpact();

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(FolioMetrics.outerRadius),
          ),
          border: Border.all(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: t.borderSubtle,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      displayName,
                      style: FolioTypography.display(
                        color: t.inkPrimary,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                if (isRightSwipe) ...[
                  ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                    leading: Icon(
                      isPinned
                          ? Icons.push_pin_outlined
                          : Icons.push_pin_rounded,
                      color: t.signalCoral,
                    ),
                    title: Text(
                      isPinned ? l10n.chatV2UnpinChat : l10n.chatV2PinChat,
                      style: FolioTypography.body(
                        color: t.inkPrimary,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    onTap: () {
                      Navigator.pop(ctx);
                      chatService.togglePinChat(
                        widget.summary.chatId,
                        widget.currentUserId,
                        !isPinned,
                      );
                    },
                  ),
                  ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                    leading: Icon(
                      isMuted
                          ? Icons.notifications_active_outlined
                          : Icons.notifications_off_outlined,
                      color: t.inkSecondary,
                    ),
                    title: Text(
                      isMuted ? l10n.chatV2UnmuteChat : l10n.chatV2MuteChat,
                      style: FolioTypography.body(
                        color: t.inkPrimary,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    onTap: () {
                      Navigator.pop(ctx);
                      chatService.toggleMuteChat(
                        widget.summary.chatId,
                        widget.currentUserId,
                        !isMuted,
                      );
                    },
                  ),
                  if (unreadCount > 0)
                    ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                      ),
                      leading:
                          Icon(Icons.done_all_rounded, color: t.petrolTeal),
                      title: Text(
                        l10n.chatV2MarkRead,
                        style: FolioTypography.body(
                          color: t.inkPrimary,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onTap: () {
                        Navigator.pop(ctx);
                        chatService.markMessagesAsRead(
                          widget.summary.chatId,
                          widget.currentUserId,
                        );
                      },
                    ),
                ] else ...[
                  ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                    leading: Icon(
                      isArchived
                          ? Icons.unarchive_outlined
                          : Icons.archive_outlined,
                      color: t.inkSecondary,
                    ),
                    title: Text(
                      isArchived
                          ? l10n.chatV2UnarchiveChat
                          : l10n.chatV2ArchiveChat,
                      style: FolioTypography.body(
                        color: t.inkPrimary,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    onTap: () {
                      Navigator.pop(ctx);
                      chatService.toggleArchiveChat(
                        widget.summary.chatId,
                        widget.currentUserId,
                        !isArchived,
                      );
                    },
                  ),
                  ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                    leading: Icon(
                      Icons.delete_outline_rounded,
                      color: t.statusDanger,
                    ),
                    title: Text(
                      l10n.deleteChatTitle,
                      style: FolioTypography.body(
                        color: t.statusDanger,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    onTap: () {
                      Navigator.pop(ctx);
                      _confirmAndDeleteChat(context, displayName);
                    },
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showChatActions(
    BuildContext context,
    String displayName,
    bool isPinned,
    bool isMuted,
    bool isArchived,
    int unreadCount,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final chatService = ChatService();
    HapticFeedback.mediumImpact();

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(FolioMetrics.outerRadius),
          ),
          border: Border.all(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: t.borderSubtle,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      displayName,
                      style: FolioTypography.display(
                        color: t.inkPrimary,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  ),
                  leading: Icon(
                    isPinned ? Icons.push_pin_outlined : Icons.push_pin_rounded,
                    color: t.signalCoral,
                  ),
                  title: Text(
                    isPinned ? l10n.chatV2UnpinChat : l10n.chatV2PinChat,
                    style: FolioTypography.body(
                      color: t.inkPrimary,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    chatService.togglePinChat(
                      widget.summary.chatId,
                      widget.currentUserId,
                      !isPinned,
                    );
                  },
                ),
                ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  ),
                  leading: Icon(
                    isMuted
                        ? Icons.notifications_active_outlined
                        : Icons.notifications_off_outlined,
                    color: t.inkSecondary,
                  ),
                  title: Text(
                    isMuted ? l10n.chatV2UnmuteChat : l10n.chatV2MuteChat,
                    style: FolioTypography.body(
                      color: t.inkPrimary,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    chatService.toggleMuteChat(
                      widget.summary.chatId,
                      widget.currentUserId,
                      !isMuted,
                    );
                  },
                ),
                if (unreadCount > 0)
                  ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                    leading: Icon(Icons.done_all_rounded, color: t.petrolTeal),
                    title: Text(
                      l10n.chatV2MarkRead,
                      style: FolioTypography.body(
                        color: t.inkPrimary,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    onTap: () {
                      Navigator.pop(ctx);
                      chatService.markMessagesAsRead(
                        widget.summary.chatId,
                        widget.currentUserId,
                      );
                    },
                  ),
                ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  ),
                  leading: Icon(
                    isArchived
                        ? Icons.unarchive_outlined
                        : Icons.archive_outlined,
                    color: t.inkSecondary,
                  ),
                  title: Text(
                    isArchived
                        ? l10n.chatV2UnarchiveChat
                        : l10n.chatV2ArchiveChat,
                    style: FolioTypography.body(
                      color: t.inkPrimary,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    chatService.toggleArchiveChat(
                      widget.summary.chatId,
                      widget.currentUserId,
                      !isArchived,
                    );
                  },
                ),
                ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  ),
                  leading: Icon(
                    Icons.delete_outline_rounded,
                    color: t.statusDanger,
                  ),
                  title: Text(
                    l10n.deleteChatTitle,
                    style: FolioTypography.body(
                      color: t.statusDanger,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    _confirmAndDeleteChat(context, displayName);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    final otherUserId = _otherUserId;
    final pInfo = widget.participantInfo;
    final cachedMeta = widget.summary.otherMeta(widget.currentUserId);
    final profileFallback = _fallbackProfile;

    final pInfoName = pInfo?['name']?.toString().trim() ?? '';
    final metaName = cachedMeta['name']?.trim() ?? '';
    final fallbackName = (profileFallback?['name']?.toString().trim() ??
        profileFallback?['username']?.toString().trim() ??
        '');

    final displayName = pInfoName.isNotEmpty
        ? pInfoName
        : (metaName.isNotEmpty
            ? metaName
            : (fallbackName.isNotEmpty ? fallbackName : l10n.userColumn));

    final previewText = _resolveLastMessagePreview(l10n);

    if (widget.searchFilter.isNotEmpty) {
      final needle = widget.searchFilter.toLowerCase();
      final hayName = displayName.toLowerCase();
      final hayMsg = previewText.toLowerCase();
      if (!hayName.contains(needle) && !hayMsg.contains(needle)) {
        return const SizedBox.shrink();
      }
    }

    final pInfoPic = (pInfo?['profilePic'] ?? pInfo?['pic'])?.toString().trim() ?? '';
    final metaPic = (cachedMeta['pic'] ?? '').trim();
    final fallbackPic = profileFallback?['profilePic']?.toString().trim() ?? '';

    final displayImg = pInfoPic.isNotEmpty
        ? pInfoPic
        : (metaPic.isNotEmpty ? metaPic : fallbackPic);
    final bool hasDisplayImg = displayImg.startsWith('http') &&
        !displayImg.contains('picsum.photos');

    final Timestamp? lastSeen =
        (pInfo?['lastSeen'] ?? profileFallback?['lastSeen']) as Timestamp?;
    final bool isOnline = lastSeen != null &&
        DateTime.now().difference(lastSeen.toDate()).inMinutes < 10;

    final Map<String, dynamic>? badgeUserData = profileFallback ??
        (pInfo != null && pInfo['isVerified'] == true
            ? {'isVerified': true}
            : null);

    final int unreadCount = widget.summary.unreadFor(widget.currentUserId);
    final bool isPinned = widget.summary.isPinnedBy(widget.currentUserId);
    final bool isMuted = widget.summary.isMutedBy(widget.currentUserId);
    final bool isArchived = widget.summary.isArchivedBy(widget.currentUserId);
    final bool isTyping = widget.summary.isOtherTyping(widget.currentUserId);
    final bool lastSenderIsMe =
        widget.summary.lastSenderId == widget.currentUserId;
    final IconData? typeIcon = _typePrefixIcon(widget.summary.lastMessageType);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4.5),
      child: Dismissible(
        key: ValueKey('dismiss_${widget.summary.chatId}'),
        direction: DismissDirection.horizontal,
        background: Container(
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          decoration: BoxDecoration(
            color: t.petrolTeal.withValues(alpha: 0.16),
            borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
            border: Border.all(
              color: t.petrolTeal.withValues(alpha: 0.45),
              width: FolioMetrics.hairline,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                isPinned ? Icons.push_pin_outlined : Icons.push_pin_rounded,
                color: t.petrolTeal,
                size: 18,
              ),
              const SizedBox(width: 6),
              Icon(
                isMuted
                    ? Icons.notifications_active_outlined
                    : Icons.notifications_off_outlined,
                color: t.petrolTeal,
                size: 18,
              ),
              const SizedBox(width: 8),
              Text(
                isPinned ? l10n.chatV2UnpinChat : l10n.chatV2PinChat,
                style: FolioTypography.mono(
                  color: t.petrolTeal,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        secondaryBackground: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          decoration: BoxDecoration(
            color: t.statusDanger.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
            border: Border.all(
              color: t.statusDanger.withValues(alpha: 0.45),
              width: FolioMetrics.hairline,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${isArchived ? l10n.chatV2UnarchiveChat : l10n.chatV2ArchiveChat} · ${l10n.delete}',
                style: FolioTypography.mono(
                  color: t.statusDanger,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.archive_outlined,
                color: t.statusDanger,
                size: 18,
              ),
              const SizedBox(width: 6),
              Icon(
                Icons.delete_outline_rounded,
                color: t.statusDanger,
                size: 18,
              ),
            ],
          ),
        ),
        confirmDismiss: (direction) async {
          _showQuickSwipeSheet(
            context: context,
            displayName: displayName,
            isPinned: isPinned,
            isMuted: isMuted,
            isArchived: isArchived,
            unreadCount: unreadCount,
            isRightSwipe: direction == DismissDirection.startToEnd,
          );
          return false;
        },
        child: GestureDetector(
          onLongPress: () => _showChatActions(
            context,
            displayName,
            isPinned,
            isMuted,
            isArchived,
            unreadCount,
          ),
          child: FolioBentoCard(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11.5),
            borderRadius: FolioMetrics.outerRadius,
            borderColor: unreadCount > 0
                ? t.signalCoral.withValues(alpha: 0.55)
                : (isPinned
                    ? t.signalCoral.withValues(alpha: 0.28)
                    : t.borderSubtle),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ChatDetailScreen(
                    chatId: widget.summary.chatId,
                    otherUserId: otherUserId,
                    otherUserName: displayName,
                    otherUserImg: hasDisplayImg ? displayImg : null,
                  ),
                ),
              );
            },
            child: Row(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isOnline
                              ? t.statusSuccess
                              : (unreadCount > 0
                                  ? t.signalCoral
                                  : t.borderSubtle),
                          width: isOnline || unreadCount > 0 ? 2 : 1,
                        ),
                      ),
                      child: CodexAvatar(
                        imageUrl: hasDisplayImg ? displayImg : null,
                        name: displayName,
                        radius: 25,
                      ),
                    ),
                    if (isOnline)
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: 13,
                          height: 13,
                          decoration: BoxDecoration(
                            color: t.statusSuccess,
                            shape: BoxShape.circle,
                            border: Border.all(color: t.surfaceCard, width: 2),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    displayName,
                                    style: FolioTypography.body(
                                      color: t.inkPrimary,
                                      fontSize: 15,
                                      fontWeight: unreadCount > 0
                                          ? FontWeight.w800
                                          : FontWeight.w700,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                if (badgeUserData != null)
                                  UserBadgeWidget(
                                    userData: badgeUserData,
                                    userId: otherUserId,
                                    iconSize: 15,
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 6),
                          if (isPinned) ...[
                            Icon(
                              Icons.push_pin_rounded,
                              size: 13,
                              color: t.signalCoral,
                            ),
                            const SizedBox(width: 4),
                          ],
                          if (isMuted) ...[
                            Icon(
                              Icons.notifications_off_rounded,
                              size: 13,
                              color: t.inkMuted,
                            ),
                            const SizedBox(width: 4),
                          ],
                          Text(
                            _formatListTime(
                                context, widget.summary.lastMessageTimestamp),
                            style: FolioTypography.mono(
                              color:
                                  unreadCount > 0 ? t.signalCoral : t.inkMuted,
                              fontSize: 11,
                              fontWeight: unreadCount > 0
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          if (isTyping)
                            Expanded(
                              child: Text(
                                l10n.typing,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: FolioTypography.body(
                                  color: t.signalCoral,
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            )
                          else
                            Expanded(
                              child: Row(
                                children: [
                                  if (lastSenderIsMe) ...[
                                    Text(
                                      '${l10n.you}: ',
                                      style: FolioTypography.body(
                                        color: t.inkMuted,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                  if (typeIcon != null) ...[
                                    Icon(
                                      typeIcon,
                                      size: 14,
                                      color: unreadCount > 0
                                          ? t.signalCoral
                                          : t.inkMuted,
                                    ),
                                    const SizedBox(width: 4),
                                  ],
                                  Expanded(
                                    child: Text(
                                      previewText,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: FolioTypography.body(
                                        color: unreadCount > 0
                                            ? t.inkPrimary
                                            : t.inkSecondary,
                                        fontWeight: unreadCount > 0
                                            ? FontWeight.w600
                                            : FontWeight.w400,
                                        fontSize: 13.5,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          if (unreadCount > 0)
                            Container(
                              margin: const EdgeInsets.only(left: 8),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 7.5, vertical: 3),
                              decoration: BoxDecoration(
                                color: isMuted ? t.inkMuted : t.signalCoral,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                unreadCount > 99 ? '99+' : '$unreadCount',
                                style: FolioTypography.mono(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
