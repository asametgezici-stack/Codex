import 'package:flutter/material.dart';
import '../../models/story_teaser.dart';
import '../../screens/teaser_detail_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:any_link_preview/any_link_preview.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../screens/story_detail_screen.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';

class GradientChatBubble extends StatefulWidget {
  final String messageId;
  final Map<String, dynamic> data;
  final bool isMe;
  final bool isSelected;
  final String currentUserId;
  final String otherUserName;
  final Function(String, List<dynamic>) onDoubleTap;
  final Function(String, String, bool) onLongPress;
  final Function(String) onTap;
  final Widget Function(String) imageThumbnailBuilder;
  final ValueListenable<double> revealOffset;
  final VoidCallback onSwipeToReply;

  const GradientChatBubble({
    super.key,
    required this.messageId,
    required this.data,
    required this.isMe,
    required this.isSelected,
    required this.currentUserId,
    required this.otherUserName,
    required this.onDoubleTap,
    required this.onLongPress,
    required this.onTap,
    required this.imageThumbnailBuilder,
    required this.revealOffset,
    required this.onSwipeToReply,
  });

  @override
  State<GradientChatBubble> createState() => _GradientChatBubbleState();
}

class _GradientChatBubbleState extends State<GradientChatBubble> {
  double _replyDragOffset = 0.0;
  static const double _replyThreshold = 50.0;
  bool _replyTriggered = false;

  @override
  Widget build(BuildContext context) {
    final bool isDeleted = widget.data['isDeleted'] ?? false;
    final bool isEdited = widget.data['isEdited'] ?? false;
    final bool isRead = widget.data['isRead'] ?? false;
    final Map<String, dynamic>? replyTo = widget.data['replyTo'];
    final List<dynamic> reactions = widget.data['reactions'] ?? [];
    final int likeCount = reactions.length;

    String content = widget.data['content']?.toString() ?? "";
    String type = widget.data['type'] ?? 'text';

    DateTime? time;
    if (widget.data['timestamp'] != null) {
      if (widget.data['timestamp'] is Timestamp) {
        time = (widget.data['timestamp'] as Timestamp).toDate();
      } else if (widget.data['timestamp'] is int) {
        time = DateTime.fromMillisecondsSinceEpoch(widget.data['timestamp']);
      }
    }
    final String fullTimeStr = time != null
        ? DateFormat('d MMM, HH:mm', Localizations.localeOf(context).toString()).format(time)
        : "";

    return GestureDetector(
      onTap: () => widget.onTap(widget.messageId),
      onDoubleTap: () {
        if (!isDeleted) widget.onDoubleTap(widget.messageId, reactions);
      },
      onLongPress: () {
        if (!isDeleted)
          widget.onLongPress(widget.messageId, content, widget.isMe);
      },
      onHorizontalDragUpdate: (details) {
        if (details.primaryDelta! > 0 && !isDeleted) {
          setState(() {
            _replyDragOffset = (_replyDragOffset + details.primaryDelta!)
                .clamp(0.0, _replyThreshold + 20);
            if (_replyDragOffset >= _replyThreshold && !_replyTriggered) {
              _replyTriggered = true;
            }
          });
        }
      },
      onHorizontalDragEnd: (details) {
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
    return Stack(
      clipBehavior: Clip.none,
      children: [
        if (_replyDragOffset > 0)
          Positioned(
            left: 10,
            top: 0,
            bottom: 0,
            child: Center(
              child: Opacity(
                opacity: (_replyDragOffset / _replyThreshold).clamp(0.0, 1.0),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: _replyTriggered
                        ? t.signalCoral.withValues(alpha: 0.16)
                        : t.surfaceElevated,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _replyTriggered ? t.signalCoral : t.borderSubtle,
                    ),
                  ),
                  child: Icon(
                    Icons.reply_rounded,
                    color: _replyTriggered ? t.signalCoral : t.inkMuted,
                    size: 20,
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
                style: FolioTypography.mono(color: t.inkMuted, fontSize: 10.5),
              ),
            ),
          ),
        ),

        AnimatedContainer(
          duration: Duration(milliseconds: _replyDragOffset == 0 ? 280 : 0),
          curve: Curves.easeOutCubic,
          transform: Matrix4.translationValues(_replyDragOffset - revealValue, 0, 0),
          child: Align(
            alignment: widget.isMe ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 10),
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.76,
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: widget.isSelected
                          ? t.signalCoral.withValues(alpha: 0.16)
                          : (widget.isMe ? t.contrastBlock : t.surfaceCard),
                      borderRadius: BorderRadius.circular(18).copyWith(
                        bottomRight: widget.isMe ? const Radius.circular(4) : const Radius.circular(18),
                        bottomLeft: widget.isMe ? const Radius.circular(18) : const Radius.circular(4),
                      ),
                      border: Border.all(
                        color: widget.isSelected
                            ? t.signalCoral
                            : (widget.isMe ? t.contrastBlock : t.borderSubtle),
                        width: widget.isSelected ? 1.5 : FolioMetrics.hairline,
                      ),
                    ),
                    child: _buildBubbleContent(
                      context,
                      content,
                      type,
                      isDeleted,
                      isEdited,
                      isRead,
                      replyTo,
                      l10n,
                    ),
                  ),
                  if (likeCount > 0)
                    Positioned(
                      bottom: -8,
                      right: widget.isMe ? null : -8,
                      left: widget.isMe ? -8 : null,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                        decoration: BoxDecoration(
                          color: t.surfaceCard,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: t.borderSubtle, width: FolioMetrics.hairline),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.favorite_rounded, size: 13, color: t.signalCoral),
                            if (likeCount > 1)
                              Text(
                                " $likeCount",
                                style: FolioTypography.mono(
                                  color: t.inkPrimary,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
          },
        ),
      ),
    );
  }

  Widget _buildBubbleContent(
    BuildContext context,
    String content,
    String type,
    bool isDeleted,
    bool isEdited,
    bool isRead,
    Map<String, dynamic>? replyTo,
    AppLocalizations l10n,
  ) {
    final t = context.folio;
    final bool useContrastInk = widget.isMe && !widget.isSelected;
    final Color primaryText = useContrastInk ? t.contrastInk : t.inkPrimary;
    final Color mutedText = useContrastInk
        ? t.contrastInk.withValues(alpha: 0.72)
        : t.inkSecondary;

    return Padding(
      padding: (type == 'image' || type == 'teaser' || type == 'story')
          ? EdgeInsets.zero
          : const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (replyTo != null)
            Container(
              margin: const EdgeInsets.only(bottom: 6),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: useContrastInk
                    ? t.contrastInk.withValues(alpha: 0.08)
                    : t.surfaceElevated,
                borderRadius: BorderRadius.circular(8),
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
                        : widget.otherUserName,
                    style: FolioTypography.body(
                      color: primaryText,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    replyTo['type'] == 'image'
                        ? l10n.photoMessage
                        : (replyTo['content'] ?? ''),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: FolioTypography.body(color: mutedText, fontSize: 10.5),
                  ),
                ],
              ),
            ),
          if (isDeleted)
            Text(
              l10n.messageDeleted,
              style: FolioTypography.body(
                color: mutedText,
                fontSize: 13.5,
              ).copyWith(fontStyle: FontStyle.italic),
            )
          else if (type == 'image')
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: widget.imageThumbnailBuilder(content),
            )
          else if (type == 'teaser')
            _buildTeaserCard(widget.data, context)
          else if (type == 'story')
            _buildStoryCard(widget.data, context)
          else
            Text(
              content,
              style: FolioTypography.body(
                color: primaryText,
                fontSize: 14.5,
                height: 1.45,
              ),
            ),
          _buildLinkPreview(context, content),
          const SizedBox(height: 5),
          Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (isEdited && !isDeleted)
                Text(
                  l10n.messageEdited,
                  style: FolioTypography.mono(color: mutedText, fontSize: 10),
                ),
              if (widget.isMe && !isDeleted) ...[
                const SizedBox(width: 5),
                Icon(
                  Icons.done_all_rounded,
                  size: 14,
                  color: isRead ? t.signalCoral : mutedText,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTeaserCard(Map<String, dynamic> data, BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final String teaserId = data['teaserId'] ?? '';
    if (teaserId.isEmpty) {
      return Text(
        data['content'] ?? l10n.chatBubblePost,
        style: FolioTypography.body(color: context.folio.inkSecondary)
            .copyWith(fontStyle: FontStyle.italic),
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
          debugPrint("Failed to load teaser: $e");
        }
      },
      child: FutureBuilder<DocumentSnapshot>(
        future: FirebaseFirestore.instance
            .collection('story_teasers')
            .doc(teaserId)
            .get(),
        builder: (context, snapshot) {
          if (!snapshot.hasData)
            SizedBox(
              height: 100,
              width: 200,
              child: Center(
                child: CircularProgressIndicator(color: context.folio.signalCoral),
              ),
            );

          final teaserData = snapshot.data!.data() as Map<String, dynamic>?;
          if (teaserData == null)
            return Text(
              data['content'] ?? l10n.chatBubblePostNotFound,
              style: FolioTypography.body(color: context.folio.inkSecondary)
                  .copyWith(fontStyle: FontStyle.italic),
            );

          final String text = teaserData['teaserText'] ?? '';
          final String imageUrl = teaserData['backgroundImageUrl'] ?? '';
          final String author = teaserData['authorName'] ?? l10n.chatBubbleAnonymous;
          final t = context.folio;

          List<Color> colors = [t.contrastBlock, t.surfaceElevated];
          if (teaserData['gradientColors'] != null) {
            colors = (teaserData['gradientColors'] as List).map((c) {
              final buffer = StringBuffer();
              if (c.length == 6 || c.length == 7) buffer.write('ff');
              buffer.write(c.replaceFirst('#', ''));
              return Color(int.parse(buffer.toString(), radix: 16));
            }).toList();
            if (colors.length == 1) colors.add(colors.first);
          }

          return Container(
            width: 240,
            height: 310,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: t.borderSubtle, width: FolioMetrics.hairline),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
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
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        text,
                        textAlign: TextAlign.center,
                        maxLines: 5,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.body(
                          color: Colors.white,
                          fontSize: 16,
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
                            "@$author",
                            style: FolioTypography.mono(
                              color: Colors.white70,
                              fontSize: 11.5,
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
    final String storyId = data['storyId'] ?? '';
    if (storyId.isEmpty) {
      return Text(
        data['content'] ?? l10n.chatBubbleStory,
        style: FolioTypography.body(color: t.inkSecondary)
            .copyWith(fontStyle: FontStyle.italic),
      );
    }

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (c) => StoryDetailScreen(
              storyId: storyId,
              storyTitle: data['storyTitle'] ?? '',
              imageUrl: data['storyCover'] ?? '',
            ),
          ),
        );
      },
      child: Container(
        width: 240,
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 156,
                width: double.infinity,
                child: data['storyCover'] != null &&
                        (data['storyCover'] as String).isNotEmpty
                    ? Image.network(
                        data['storyCover'],
                        fit: BoxFit.cover,
                        errorBuilder: (c, e, s) => Container(
                          color: t.surfaceElevated,
                          child: Center(
                            child: Icon(Icons.auto_stories_rounded,
                                color: t.inkMuted, size: 42),
                          ),
                        ),
                      )
                    : Container(
                        color: t.surfaceElevated,
                        child: Center(
                          child: Icon(Icons.auto_stories_rounded,
                              color: t.inkMuted, size: 42),
                        ),
                      ),
              ),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: t.surfaceCard,
                  border: Border(
                    top: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data['storyTitle'] ?? l10n.chatBubbleStory,
                      style: FolioTypography.display(
                        color: t.inkPrimary,
                        fontSize: 14.5,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            data['storyAuthor'] ?? '',
                            style: FolioTypography.mono(
                              color: t.inkSecondary,
                              fontSize: 11,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                          decoration: BoxDecoration(
                            color: t.signalCoral,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.menu_book_rounded, color: Colors.white, size: 11),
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
    if (match != null) {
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
          bodyMaxLines: 3,
          borderRadius: 10,
          removeElevation: true,
          boxShadow: const [],
          backgroundColor: bgColor,
          titleStyle: FolioTypography.body(
            color: textColor,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
          bodyStyle: FolioTypography.body(color: subtitleColor, fontSize: 11),
          placeholderWidget: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: CircularProgressIndicator(strokeWidth: 2, color: t.signalCoral),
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
                  Icon(Icons.link_rounded, color: subtitleColor, size: 18),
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
                          style: FolioTypography.mono(color: subtitleColor, fontSize: 10),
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
    return const SizedBox.shrink();
  }
}
