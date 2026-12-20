import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:any_link_preview/any_link_preview.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../models/story_teaser.dart';
import '../../screens/teaser_detail_screen.dart';
import '../../screens/story_detail_screen.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import 'voice_message_bubble.dart';

class GradientChatBubble extends StatefulWidget {
  final String messageId;
  final Map<String, dynamic> data;
  final bool isMe;
  final bool isSelected;
  final bool isFirstInGroup;
  final bool isLastInGroup;
  final bool isHighlighted;
  final String currentUserId;
  final String otherUserName;
  final Function(String, Map<String, String>) onDoubleTap;
  final Function(String, String, bool) onLongPress;
  final Function(String) onTap;
  final VoidCallback? onReplyTap;
  final Function(String emoji)? onToggleReactionEmoji;
  final VoidCallback? onShowReactionsDetail;
  final VoidCallback? onRetryFailed;
  final Widget Function(String) imageThumbnailBuilder;
  final ValueListenable<double> revealOffset;
  final VoidCallback onSwipeToReply;

  const GradientChatBubble({
    super.key,
    required this.messageId,
    required this.data,
    required this.isMe,
    required this.isSelected,
    this.isFirstInGroup = true,
    this.isLastInGroup = true,
    this.isHighlighted = false,
    required this.currentUserId,
    required this.otherUserName,
    required this.onDoubleTap,
    required this.onLongPress,
    required this.onTap,
    this.onReplyTap,
    this.onToggleReactionEmoji,
    this.onShowReactionsDetail,
    this.onRetryFailed,
    required this.imageThumbnailBuilder,
    required this.revealOffset,
    required this.onSwipeToReply,
  });

  @override
  State<GradientChatBubble> createState() => _GradientChatBubbleState();
}

class _GradientChatBubbleState extends State<GradientChatBubble> {
  static final Map<String, Future<DocumentSnapshot>> _teaserFutureCache = {};
  double _replyDragOffset = 0.0;
  static const double _replyThreshold = 52.0;
  bool _replyTriggered = false;

  Map<String, String> _parseReactionsMap() {
    final map = <String, String>{};
    final rawMap = widget.data['reactionsMap'];
    if (rawMap is Map) {
      rawMap.forEach((k, v) {
        final key = k?.toString() ?? '';
        final val = v?.toString() ?? '';
        if (key.isNotEmpty && val.isNotEmpty) map[key] = val;
      });
    }
    if (map.isEmpty && widget.data['reactions'] is List) {
      for (final uid in (widget.data['reactions'] as List)) {
        final u = uid?.toString() ?? '';
        if (u.isNotEmpty) map[u] = '❤️';
      }
    }
    return map;
  }

  BorderRadius _resolveBubbleRadius() {
    const double outer = 20.0;
    const double grouped = 6.0;
    const double tail = 4.0;

    if (widget.isMe) {
      return BorderRadius.only(
        topLeft: const Radius.circular(outer),
        bottomLeft: const Radius.circular(outer),
        topRight: Radius.circular(widget.isFirstInGroup ? outer : grouped),
        bottomRight: Radius.circular(widget.isLastInGroup ? tail : grouped),
      );
    }
    return BorderRadius.only(
      topRight: const Radius.circular(outer),
      bottomRight: const Radius.circular(outer),
      topLeft: Radius.circular(widget.isFirstInGroup ? outer : grouped),
      bottomLeft: Radius.circular(widget.isLastInGroup ? tail : grouped),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isDeleted = widget.data['isDeleted'] == true;
    final bool isEdited = widget.data['isEdited'] == true;
    final bool isRead = widget.data['isRead'] == true;
    final String localStatus = widget.data['localStatus']?.toString() ?? 'sent';
    final Map<String, dynamic>? replyTo = widget.data['replyTo'] is Map
        ? Map<String, dynamic>.from(widget.data['replyTo'] as Map)
        : null;
    final Map<String, String> reactionsMap = _parseReactionsMap();

    final String content = widget.data['content']?.toString() ?? '';
    final String type = widget.data['type']?.toString() ?? 'text';
    final String caption = widget.data['caption']?.toString() ?? '';

    DateTime? time;
    final rawTs = widget.data['timestamp'];
    if (rawTs is Timestamp) {
      time = rawTs.toDate();
    } else if (rawTs is int) {
      time = DateTime.fromMillisecondsSinceEpoch(rawTs);
    } else if (rawTs is DateTime) {
      time = rawTs;
    }

    final String shortTimeStr = time != null ? DateFormat('HH:mm').format(time) : '';
    final String fullTimeStr = time != null
        ? DateFormat('d MMM, HH:mm', Localizations.localeOf(context).toString())
            .format(time)
        : '';

    // Group emojis: emoji -> count
    final emojiCounts = <String, int>{};
    for (final emoji in reactionsMap.values) {
      emojiCounts[emoji] = (emojiCounts[emoji] ?? 0) + 1;
    }
    final myReaction = reactionsMap[widget.currentUserId];

    return GestureDetector(
      onTap: () => widget.onTap(widget.messageId),
      onDoubleTap: () {
        if (!isDeleted) {
          HapticFeedback.lightImpact();
          widget.onDoubleTap(widget.messageId, reactionsMap);
        }
      },
      onLongPress: () {
        if (!isDeleted) {
          HapticFeedback.mediumImpact();
          widget.onLongPress(widget.messageId, content, widget.isMe);
        }
      },
      onHorizontalDragUpdate: (details) {
        if ((details.primaryDelta ?? 0) > 0 && !isDeleted) {
          setState(() {
            _replyDragOffset = (_replyDragOffset + details.primaryDelta!)
                .clamp(0.0, _replyThreshold + 20);
            if (_replyDragOffset >= _replyThreshold && !_replyTriggered) {
              _replyTriggered = true;
              HapticFeedback.lightImpact();
            }
          });
        }
      },
      onHorizontalDragEnd: (_) {
        if (_replyTriggered) {
          widget.onSwipeToReply();
        }
        setState(() {
          _replyDragOffset = 0.0;
          _replyTriggered = false;
        });
      },
      child: RepaintBoundary(
        child: ValueListenableBuilder<double>(
          valueListenable: widget.revealOffset,
          builder: (context, revealValue, child) {
            final l10n = AppLocalizations.of(context)!;
            final t = context.folio;
            final bubbleRadius = _resolveBubbleRadius();
            final bool hasReactions = emojiCounts.isNotEmpty && !isDeleted;

            return AnimatedContainer(
              duration: const Duration(milliseconds: 280),
              color: widget.isHighlighted
                  ? t.signalCoral.withValues(alpha: 0.16)
                  : Colors.transparent,
              padding: EdgeInsets.only(
                top: widget.isFirstInGroup ? 5 : 1.5,
                bottom: hasReactions ? 14 : (widget.isLastInGroup ? 5 : 1.5),
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  if (_replyDragOffset > 0)
                    Positioned(
                      left: 10,
                      top: 0,
                      bottom: 0,
                      child: Center(
                        child: Opacity(
                          opacity:
                              (_replyDragOffset / _replyThreshold).clamp(0.0, 1.0),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: _replyTriggered
                                  ? t.signalCoral.withValues(alpha: 0.18)
                                  : t.surfaceElevated,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: _replyTriggered
                                    ? t.signalCoral
                                    : t.borderSubtle,
                              ),
                            ),
                            child: Icon(
                              Icons.reply_rounded,
                              color:
                                  _replyTriggered ? t.signalCoral : t.inkMuted,
                              size: 19,
                            ),
                          ),
                        ),
                      ),
                    ),
                  Positioned(
                    right: 10 - (90 - revealValue),
                    top: 0,
                    bottom: 0,
                    child: Center(
                      child: Opacity(
                        opacity: (revealValue / 90).clamp(0.0, 1.0),
                        child: Text(
                          fullTimeStr,
                          style: FolioTypography.mono(
                            color: t.inkMuted,
                            fontSize: 10.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                  AnimatedContainer(
                    duration:
                        Duration(milliseconds: _replyDragOffset == 0 ? 240 : 0),
                    curve: Curves.easeOutCubic,
                    transform: Matrix4.translationValues(
                        _replyDragOffset - revealValue, 0, 0),
                    child: Align(
                      alignment: widget.isMe
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 12),
                        constraints: BoxConstraints(
                          maxWidth: MediaQuery.of(context).size.width * 0.78,
                        ),
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: widget.isSelected
                                    ? t.signalCoral.withValues(alpha: 0.18)
                                    : (widget.isMe
                                        ? t.contrastBlock
                                        : t.surfaceCard),
                                borderRadius: bubbleRadius,
                                border: Border.all(
                                  color: widget.isSelected
                                      ? t.signalCoral
                                      : (widget.isMe
                                          ? t.contrastBlock
                                          : t.borderSubtle),
                                  width: widget.isSelected
                                      ? 1.5
                                      : FolioMetrics.hairline,
                                ),
                              ),
                              child: _buildBubbleContent(
                                context: context,
                                content: content,
                                caption: caption,
                                type: type,
                                isDeleted: isDeleted,
                                isEdited: isEdited,
                                isRead: isRead,
                                localStatus: localStatus,
                                shortTimeStr: shortTimeStr,
                                replyTo: replyTo,
                                l10n: l10n,
                              ),
                            ),
                            if (hasReactions)
                              Positioned(
                                bottom: -12,
                                right: widget.isMe ? 8 : null,
                                left: widget.isMe ? null : 8,
                                child: Wrap(
                                  spacing: 4,
                                  children: emojiCounts.entries.map((entry) {
                                    final isMine = myReaction == entry.key;
                                    return GestureDetector(
                                      onTap: () {
                                        HapticFeedback.selectionClick();
                                        if (widget.onShowReactionsDetail !=
                                            null) {
                                          widget.onShowReactionsDetail!();
                                        } else if (widget
                                                .onToggleReactionEmoji !=
                                            null) {
                                          widget.onToggleReactionEmoji!(
                                              entry.key);
                                        }
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 7, vertical: 2.5),
                                        decoration: BoxDecoration(
                                          color: isMine
                                              ? t.signalCoral
                                                  .withValues(alpha: 0.16)
                                              : t.surfaceCard,
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          border: Border.all(
                                            color: isMine
                                                ? t.signalCoral
                                                : t.borderSubtle,
                                            width: isMine
                                                ? 1.2
                                                : FolioMetrics.hairline,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black
                                                  .withValues(alpha: 0.08),
                                              blurRadius: 4,
                                              offset: const Offset(0, 1),
                                            ),
                                          ],
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              entry.key,
                                              style:
                                                  const TextStyle(fontSize: 12),
                                            ),
                                            if (entry.value > 1) ...[
                                              const SizedBox(width: 3),
                                              Text(
                                                '${entry.value}',
                                                style: FolioTypography.mono(
                                                  color: isMine
                                                      ? t.signalCoral
                                                      : t.inkPrimary,
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                            ],
                                          ],
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildBubbleContent({
    required BuildContext context,
    required String content,
    required String caption,
    required String type,
    required bool isDeleted,
    required bool isEdited,
    required bool isRead,
    required String localStatus,
    required String shortTimeStr,
    required Map<String, dynamic>? replyTo,
    required AppLocalizations l10n,
  }) {
    final t = context.folio;
    final bool useContrastInk = widget.isMe && !widget.isSelected;
    final Color primaryText = useContrastInk ? t.contrastInk : t.inkPrimary;
    final Color mutedText = useContrastInk
        ? t.contrastInk.withValues(alpha: 0.68)
        : t.inkSecondary;

    final bool isEdgeToEdgeMedia =
        !isDeleted && (type == 'image' || type == 'teaser' || type == 'story');

    return Padding(
      padding: isEdgeToEdgeMedia
          ? const EdgeInsets.all(5)
          : const EdgeInsets.fromLTRB(13, 9.5, 13, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (replyTo != null && !isDeleted)
            GestureDetector(
              onTap: widget.onReplyTap,
              child: Container(
                margin: EdgeInsets.only(
                  bottom: 6,
                  left: isEdgeToEdgeMedia ? 4 : 0,
                  right: isEdgeToEdgeMedia ? 4 : 0,
                  top: isEdgeToEdgeMedia ? 2 : 0,
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 9, vertical: 6.5),
                decoration: BoxDecoration(
                  color: useContrastInk
                      ? t.contrastInk.withValues(alpha: 0.1)
                      : t.surfaceElevated,
                  borderRadius: BorderRadius.circular(10),
                  border: Border(
                    left: BorderSide(color: t.signalCoral, width: 3),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      replyTo['senderId'] == widget.currentUserId
                          ? l10n.you
                          : (replyTo['senderName']?.toString().isNotEmpty ==
                                  true
                              ? replyTo['senderName'].toString()
                              : widget.otherUserName),
                      style: FolioTypography.body(
                        color: t.signalCoral,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 1.5),
                    Text(
                      _replyPreviewText(replyTo, l10n),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FolioTypography.body(
                        color: mutedText,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (isDeleted)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.block_rounded, size: 14, color: mutedText),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    l10n.messageDeleted,
                    style: FolioTypography.body(
                      color: mutedText,
                      fontSize: 13.5,
                    ).copyWith(fontStyle: FontStyle.italic),
                  ),
                ),
              ],
            )
          else if (type == 'image') ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: widget.imageThumbnailBuilder(content),
            ),
            if (caption.isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(7, 7, 7, 2),
                child: Text(
                  caption,
                  style: FolioTypography.body(
                    color: primaryText,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ),
          ] else if (type == 'audio')
            VoiceMessageBubble(
              audioUrl: widget.data['audioUrl']?.toString().isNotEmpty == true
                  ? widget.data['audioUrl'].toString()
                  : content,
              durationMs: (widget.data['audioDurationMs'] is num)
                  ? (widget.data['audioDurationMs'] as num).toInt()
                  : null,
              waveform: (widget.data['waveform'] as List?)
                      ?.map((e) => (e is num) ? e.toDouble() : 0.35)
                      .toList() ??
                  const [],
              isMe: widget.isMe,
              useContrastInk: useContrastInk,
            )
          else if (type == 'quote')
            _buildQuoteCard(
              context: context,
              quoteText: widget.data['quoteText']?.toString().isNotEmpty == true
                  ? widget.data['quoteText'].toString()
                  : content,
              storyTitle: widget.data['storyTitle']?.toString() ?? '',
              storyAuthor: widget.data['storyAuthor']?.toString() ?? '',
              storyId: widget.data['storyId']?.toString() ?? '',
              useContrastInk: useContrastInk,
            )
          else if (type == 'teaser')
            _buildTeaserCard(widget.data, context)
          else if (type == 'story')
            _buildStoryCard(widget.data, context)
          else ...[
            Text(
              content,
              style: FolioTypography.body(
                color: primaryText,
                fontSize: 14.5,
                height: 1.42,
              ),
            ),
            _buildLinkPreview(context, content),
          ],
          const SizedBox(height: 4),
          Padding(
            padding: isEdgeToEdgeMedia
                ? const EdgeInsets.symmetric(horizontal: 6, vertical: 1)
                : EdgeInsets.zero,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (isEdited && !isDeleted) ...[
                  Text(
                    l10n.messageEdited,
                    style: FolioTypography.mono(color: mutedText, fontSize: 9.5),
                  ),
                  const SizedBox(width: 5),
                ],
                if (shortTimeStr.isNotEmpty)
                  Text(
                    shortTimeStr,
                    style: FolioTypography.mono(
                      color: mutedText,
                      fontSize: 10,
                    ),
                  ),
                if (widget.isMe && !isDeleted) ...[
                  const SizedBox(width: 4),
                  _buildStatusTick(t, l10n, localStatus, isRead, mutedText),
                ],
              ],
            ),
          ),
          if (widget.isMe && !isDeleted && localStatus == 'failed')
            Padding(
              padding: const EdgeInsets.only(top: 5),
              child: GestureDetector(
                onTap: widget.onRetryFailed,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3.5),
                  decoration: BoxDecoration(
                    color: t.statusDanger.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: t.statusDanger.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.refresh_rounded,
                          size: 13, color: t.statusDanger),
                      const SizedBox(width: 4),
                      Text(
                        l10n.webTryAgainBtn,
                        style: FolioTypography.mono(
                          color: t.statusDanger,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  String _replyPreviewText(Map<String, dynamic> replyTo, AppLocalizations l10n) {
    final rType = replyTo['type']?.toString() ?? 'text';
    if (rType == 'image') return '📷 ${l10n.photoMessage}';
    if (rType == 'audio') return '🎤 ${l10n.audioMessage}';
    if (rType == 'story') {
      return '📖 ${replyTo['storyTitle'] ?? replyTo['content'] ?? ''}';
    }
    if (rType == 'quote') {
      return '❝ ${replyTo['quoteText'] ?? replyTo['content'] ?? ''}';
    }
    if (rType == 'teaser') return '✨ ${l10n.codyTitle}';
    return replyTo['content']?.toString() ?? '';
  }

  Widget _buildStatusTick(
    FolioTokens t,
    AppLocalizations l10n,
    String localStatus,
    bool isRead,
    Color mutedText,
  ) {
    if (localStatus == 'failed') {
      return GestureDetector(
        onTap: widget.onRetryFailed,
        child: Icon(Icons.error_outline_rounded,
            size: 14, color: t.statusDanger),
      );
    }
    if (localStatus == 'sending' || localStatus == 'pending') {
      // Single muted tick while sending/pending server confirmation
      return Icon(Icons.done_rounded, size: 14, color: mutedText);
    }
    if (isRead) {
      // Coral double-tick when read by recipient
      return Icon(Icons.done_all_rounded, size: 15, color: t.signalCoral);
    }
    final rawDeliveredTo = widget.data['deliveredTo'];
    final bool hasDeliveredTo =
        rawDeliveredTo is List && rawDeliveredTo.isNotEmpty;
    final bool hasServerTimestamp = widget.data['timestamp'] != null;
    if (localStatus == 'delivered' || hasDeliveredTo || hasServerTimestamp) {
      // Grey/muted double-tick when delivered to server
      return Icon(Icons.done_all_rounded, size: 15, color: mutedText);
    }
    return Icon(Icons.done_rounded, size: 14, color: mutedText);
  }

  Widget _buildQuoteCard({
    required BuildContext context,
    required String quoteText,
    required String storyTitle,
    required String storyAuthor,
    required String storyId,
    required bool useContrastInk,
  }) {
    final t = context.folio;
    final fg = useContrastInk ? t.contrastInk : t.inkPrimary;
    final sub = useContrastInk
        ? t.contrastInk.withValues(alpha: 0.72)
        : t.inkSecondary;

    return GestureDetector(
      onTap: storyId.isEmpty
          ? null
          : () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => StoryDetailScreen(
                    storyId: storyId,
                    storyTitle: storyTitle,
                    imageUrl: widget.data['storyCover']?.toString() ?? '',
                  ),
                ),
              );
            },
      child: Container(
        width: 245,
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
        decoration: BoxDecoration(
          color: useContrastInk
              ? t.contrastInk.withValues(alpha: 0.08)
              : t.surfaceElevated,
          borderRadius: BorderRadius.circular(12),
          border: Border(
            left: BorderSide(color: t.signalCoral, width: 3.5),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.format_quote_rounded, size: 20, color: t.signalCoral),
            const SizedBox(height: 4),
            Text(
              quoteText,
              style: FolioTypography.display(
                color: fg,
                fontSize: 14.5,
                height: 1.45,
              ).copyWith(fontStyle: FontStyle.italic),
            ),
            if (storyTitle.isNotEmpty || storyAuthor.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                [storyTitle, storyAuthor]
                    .where((s) => s.trim().isNotEmpty)
                    .join(' · '),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: FolioTypography.mono(
                  color: sub,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTeaserCard(Map<String, dynamic> data, BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final String teaserId = data['teaserId']?.toString() ?? '';
    if (teaserId.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(8),
        child: Text(
          data['content']?.toString() ?? l10n.chatBubblePost,
          style: FolioTypography.body(color: context.folio.inkSecondary)
              .copyWith(fontStyle: FontStyle.italic),
        ),
      );
    }

    return GestureDetector(
      onTap: () async {
        try {
          final doc = await FirebaseFirestore.instance
              .collection('story_teasers')
              .doc(teaserId)
              .get();
          if (doc.exists && context.mounted) {
            final teaser = StoryTeaser.fromFirestore(doc);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (c) => TeaserDetailScreen(
                  initialTeasers: [teaser],
                  initialIndex: 0,
                ),
              ),
            );
          }
        } catch (e) {
          debugPrint('Failed to load teaser: $e');
        }
      },
      child: FutureBuilder<DocumentSnapshot>(
        future: _teaserFutureCache.putIfAbsent(
          teaserId,
          () => FirebaseFirestore.instance
              .collection('story_teasers')
              .doc(teaserId)
              .get(),
        ),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return SizedBox(
              height: 110,
              width: 220,
              child: Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: context.folio.signalCoral,
                ),
              ),
            );
          }

          final teaserData = snapshot.data?.data() as Map<String, dynamic>?;
          if (teaserData == null) {
            return Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                data['content']?.toString() ?? l10n.chatBubblePostNotFound,
                style: FolioTypography.body(color: context.folio.inkSecondary)
                    .copyWith(fontStyle: FontStyle.italic),
              ),
            );
          }

          final String text = teaserData['teaserText']?.toString() ?? '';
          final String imageUrl =
              teaserData['backgroundImageUrl']?.toString() ?? '';
          final String author =
              teaserData['authorName']?.toString() ?? l10n.chatBubbleAnonymous;
          final t = context.folio;

          List<Color> colors = [t.contrastBlock, t.surfaceElevated];
          if (teaserData['gradientColors'] is List) {
            colors = (teaserData['gradientColors'] as List).map((c) {
              final raw = c.toString();
              final buffer = StringBuffer();
              if (raw.length == 6 || raw.length == 7) buffer.write('ff');
              buffer.write(raw.replaceFirst('#', ''));
              return Color(int.tryParse(buffer.toString(), radix: 16) ?? 0xFF0E1017);
            }).toList();
            if (colors.length == 1) colors.add(colors.first);
          }

          return Container(
            width: 236,
            height: 290,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                  color: t.borderSubtle, width: FolioMetrics.hairline),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (imageUrl.isNotEmpty)
                    Image.network(
                      imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (c, e, s) => Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: colors,
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                      ),
                    )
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
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withValues(alpha: 0.0),
                          Colors.black.withValues(alpha: 0.4),
                          Colors.black.withValues(alpha: 0.8),
                        ],
                        stops: const [0.0, 0.6, 1.0],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        text,
                        textAlign: TextAlign.center,
                        maxLines: 5,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.body(
                          color: Colors.white,
                          fontSize: 15.5,
                          fontWeight: FontWeight.w600,
                        ).copyWith(fontStyle: FontStyle.italic),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 12,
                    left: 12,
                    right: 12,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            '@$author',
                            style: FolioTypography.mono(
                              color: Colors.white70,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        FolioMonoBadge(
                          label: l10n.codyTitle,
                          backgroundColor: Colors.black54,
                          textColor: Colors.white,
                          borderColor: Colors.white24,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildStoryCard(Map<String, dynamic> data, BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final String storyId = data['storyId']?.toString() ?? '';
    if (storyId.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(8),
        child: Text(
          data['content']?.toString() ?? l10n.chatBubbleStory,
          style: FolioTypography.body(color: t.inkSecondary)
              .copyWith(fontStyle: FontStyle.italic),
        ),
      );
    }

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (c) => StoryDetailScreen(
              storyId: storyId,
              storyTitle: data['storyTitle']?.toString() ?? '',
              imageUrl: data['storyCover']?.toString() ?? '',
            ),
          ),
        );
      },
      child: Container(
        width: 236,
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: BorderRadius.circular(14),
          border:
              Border.all(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 148,
                width: double.infinity,
                child: data['storyCover'] != null &&
                        data['storyCover'].toString().isNotEmpty
                    ? Image.network(
                        data['storyCover'].toString(),
                        fit: BoxFit.cover,
                        errorBuilder: (c, e, s) => Container(
                          color: t.surfaceElevated,
                          child: Center(
                            child: Icon(Icons.auto_stories_rounded,
                                color: t.inkMuted, size: 40),
                          ),
                        ),
                      )
                    : Container(
                        color: t.surfaceElevated,
                        child: Center(
                          child: Icon(Icons.auto_stories_rounded,
                              color: t.inkMuted, size: 40),
                        ),
                      ),
              ),
              Container(
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: t.surfaceCard,
                  border: Border(
                    top: BorderSide(
                        color: t.borderSubtle, width: FolioMetrics.hairline),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data['storyTitle']?.toString() ?? l10n.chatBubbleStory,
                      style: FolioTypography.display(
                        color: t.inkPrimary,
                        fontSize: 14,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            data['storyAuthor']?.toString() ?? '',
                            style: FolioTypography.mono(
                              color: t.inkSecondary,
                              fontSize: 10.5,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 9, vertical: 4),
                          decoration: BoxDecoration(
                            color: t.signalCoral,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.menu_book_rounded,
                                  color: Colors.white, size: 11),
                              const SizedBox(width: 4),
                              Text(
                                l10n.chatBubbleRead,
                                style: FolioTypography.mono(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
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
    );
  }

  Widget _buildLinkPreview(BuildContext context, String text) {
    if (text.isEmpty) return const SizedBox.shrink();

    final RegExp urlRegex = RegExp(
      r"(https?:\/\/(?:www\.|(?!www))[a-zA-Z0-9][a-zA-Z0-9-]+[a-zA-Z0-9]\.[^\s]{2,}|www\.[a-zA-Z0-9][a-zA-Z0-9-]+[a-zA-Z0-9]\.[^\s]{2,}|https?:\/\/(?:www\.|(?!www))[a-zA-Z0-9]+\.[^\s]{2,}|www\.[a-zA-Z0-9]+\.[^\s]{2,})",
      caseSensitive: false,
    );

    final match = urlRegex.firstMatch(text);
    if (match == null) return const SizedBox.shrink();

    final String url = match.group(0)!;
    final bool useContrastInk = widget.isMe && !widget.isSelected;
    final t = context.folio;
    final Color bgColor = useContrastInk
        ? t.contrastInk.withValues(alpha: 0.08)
        : t.surfaceElevated;
    final Color textColor = useContrastInk ? t.contrastInk : t.inkPrimary;
    final Color subtitleColor = useContrastInk
        ? t.contrastInk.withValues(alpha: 0.72)
        : t.inkSecondary;

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: AnyLinkPreview(
        link: url,
        displayDirection: UIDirection.uiDirectionVertical,
        bodyMaxLines: 2,
        borderRadius: 10,
        removeElevation: true,
        boxShadow: const [],
        backgroundColor: bgColor,
        titleStyle: FolioTypography.body(
          color: textColor,
          fontSize: 12.5,
          fontWeight: FontWeight.w700,
        ),
        bodyStyle: FolioTypography.body(color: subtitleColor, fontSize: 11),
        placeholderWidget: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: t.signalCoral,
            ),
          ),
        ),
        errorWidget: GestureDetector(
          onTap: () async {
            final uri = Uri.parse(url.startsWith('http') ? url : 'https://$url');
            if (await canLaunchUrl(uri)) launchUrl(uri);
          },
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: useContrastInk
                    ? t.contrastInk.withValues(alpha: 0.2)
                    : t.borderSubtle,
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.link_rounded, color: subtitleColor, size: 17),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        Uri.tryParse(url)?.host ?? url,
                        style: FolioTypography.body(
                          color: textColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        url,
                        style: FolioTypography.mono(
                          color: subtitleColor,
                          fontSize: 10,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Icon(Icons.open_in_new_rounded, size: 14, color: subtitleColor),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
