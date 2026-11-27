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
import 'package:google_fonts/google_fonts.dart';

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
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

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
            return Stack(
              clipBehavior: Clip.none,
              children: [
                // Reply Icon Background (appears on right swipe)
                if (_replyDragOffset > 0)
                  Positioned(
                    left: 10,
                    top: 0,
                    bottom: 0,
                    child: Center(
                      child: Opacity(
                        opacity: (_replyDragOffset / _replyThreshold)
                            .clamp(0.0, 1.0),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(
                            color: Colors.white10,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.reply,
                            color: _replyTriggered
                                ? Colors.orange
                                : Colors.white70,
                            size: 24,
                          ),
                        ),
                      ),
                    ),
                  ),

                // Hidden Timestamp on the far right (revealed on left swipe)
                Positioned(
                  right: 10 - (90 - revealValue),
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: Opacity(
                      opacity: (revealValue / 90).clamp(0.0, 1.0),
                      child: Text(
                        fullTimeStr,
                        style: GoogleFonts.outfit(
                            color: Colors.white70, fontSize: 11),
                      ),
                    ),
                  ),
                ),

                // Main Bubble with dual animation capability
                AnimatedContainer(
                  duration:
                      Duration(milliseconds: _replyDragOffset == 0 ? 300 : 0),
                  curve: Curves.easeOutBack,
                  transform: Matrix4.translationValues(
                      _replyDragOffset - revealValue, 0, 0),
                  child: Align(
                    alignment: widget.isMe
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                          vertical: 4, horizontal: 8),
                      constraints: BoxConstraints(
                          maxWidth: MediaQuery.of(context).size.width * 0.75),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          // Bubble Background
                          if (widget.isMe)
                            Container(
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF7C4DFF),
                                    Color(0xFFDD2476)
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius:
                                    BorderRadius.circular(20).copyWith(
                                  bottomRight: const Radius.circular(5),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFFDD2476)
                                        .withOpacity(0.25),
                                    blurRadius: 8,
                                    offset: const Offset(1, 3),
                                  ),
                                ],
                              ),
                              child: _buildBubbleContent(context, content, type,
                                  isDeleted, isEdited, isRead, replyTo, l10n),
                            )
                          else
                            Container(
                              decoration: BoxDecoration(
                                color: isDarkMode
                                    ? Colors.white.withOpacity(0.08)
                                    : Colors.black.withOpacity(0.04),
                                borderRadius:
                                    BorderRadius.circular(20).copyWith(
                                  bottomLeft: const Radius.circular(5),
                                ),
                                border: Border.all(
                                    color: isDarkMode
                                        ? Colors.white.withOpacity(0.12)
                                        : Colors.black.withOpacity(0.06)),
                              ),
                              child: _buildBubbleContent(context, content, type,
                                  isDeleted, isEdited, isRead, replyTo, l10n),
                            ),
                          // Reactions
                          if (likeCount > 0)
                            Positioned(
                              bottom: -8,
                              right: widget.isMe ? null : -8,
                              left: widget.isMe ? -8 : null,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                    color: isDarkMode
                                        ? Colors.grey[900]!.withOpacity(0.9)
                                        : Colors.white.withOpacity(0.9),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                        color: isDarkMode
                                            ? Colors.white.withOpacity(0.12)
                                            : Colors.black.withOpacity(0.08)),
                                    boxShadow: [
                                      BoxShadow(
                                          blurRadius: 6,
                                          spreadRadius: 1,
                                          color: Colors.black.withOpacity(0.15))
                                    ]),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.favorite,
                                        size: 14, color: Colors.red),
                                    if (likeCount > 1)
                                      Text(" $likeCount",
                                          style: GoogleFonts.outfit(
                                              fontSize: 10,
                                              fontWeight: FontWeight.bold,
                                              color: isDarkMode
                                                  ? Colors.white70
                                                  : Colors.black87))
                                  ],
                                ),
                              ),
                            )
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
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: (type == 'image' || type == 'teaser' || type == 'story')
          ? EdgeInsets.zero
          : const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (replyTo != null)
            Container(
              margin: const EdgeInsets.only(bottom: 5),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border(
                      left: BorderSide(
                          color: widget.isMe ? Colors.white.withOpacity(0.8) : const Color(0xFFDD2476), width: 3))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                      replyTo['senderId'] == widget.currentUserId
                          ? l10n.you
                          : widget.otherUserName,
                      style: GoogleFonts.outfit(
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                          color: widget.isMe
                              ? Colors.white
                              : Theme.of(context).textTheme.bodySmall?.color)),
                  Text(
                      replyTo['type'] == 'image'
                          ? l10n.photoMessage
                          : replyTo['content'],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.outfit(
                          fontSize: 10,
                          color: widget.isMe
                              ? Colors.white70
                              : Theme.of(context).textTheme.bodySmall?.color)),
                ],
              ),
            ),
          if (isDeleted)
            Text("🚫 ${l10n.messageDeleted}",
                style: GoogleFonts.outfit(
                    fontStyle: FontStyle.italic,
                    color: widget.isMe
                        ? Colors.white70
                        : Theme.of(context).textTheme.bodySmall?.color))
          else if (type == 'image')
            ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: widget.imageThumbnailBuilder(content))
          else if (type == 'teaser')
            _buildTeaserCard(widget.data, context)
          else if (type == 'story')
            _buildStoryCard(widget.data, context)
          else
            Text(content,
                style: GoogleFonts.outfit(
                    color: widget.isMe
                        ? Colors.white
                        : Theme.of(context).textTheme.bodyLarge?.color,
                    fontSize: 15,
                    height: 1.4)),
          _buildLinkPreview(context, content),
          const SizedBox(height: 5),
          Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (isEdited && !isDeleted)
                Text(l10n.messageEdited,
                    style: GoogleFonts.outfit(
                        fontSize: 10,
                        color: widget.isMe
                            ? Colors.white70
                            : Theme.of(context).textTheme.bodySmall?.color)),
              if (widget.isMe && !isDeleted) ...[
                const SizedBox(width: 5),
                Icon(Icons.done_all, size: 14, color: isRead ? const Color(0xFF00E5FF) : Colors.white60),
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
        final l10n = AppLocalizations.of(context)!;
      return Text(data['content'] ?? l10n.chatBubblePost,
          style: GoogleFonts.outfit(fontStyle: FontStyle.italic));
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
            return const SizedBox(
                height: 100,
                width: 200,
                child: Center(
                    child: CircularProgressIndicator(color: Colors.orange)));

          final teaserData = snapshot.data!.data() as Map<String, dynamic>?;
          if (teaserData == null)
            return Text(data['content'] ?? l10n.chatBubblePostNotFound,
                style: GoogleFonts.outfit(fontStyle: FontStyle.italic));

          final String text = teaserData['teaserText'] ?? '';
          final String imageUrl = teaserData['backgroundImageUrl'] ?? '';
          final String author = teaserData['authorName'] ?? l10n.chatBubbleAnonymous;

          List<Color> colors = [Colors.black87, Colors.grey.shade900];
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
            height: 320,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2))
              ],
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
                              end: Alignment.bottomRight),
                        ),
                      ),
                    )
                  else
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                            colors: colors,
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight),
                      ),
                    ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withOpacity(0.0),
                          Colors.black.withOpacity(0.4),
                          Colors.black.withOpacity(0.8)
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
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 16,
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.w600,
                        ),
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
                            style: GoogleFonts.outfit(
                                color: Colors.white70,
                                fontSize: 12,
                                fontWeight: FontWeight.bold),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                              color: Colors.white24,
                              borderRadius: BorderRadius.circular(12)),
                          child: Text(l10n.codyTitle,
                              style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold)),
                        )
                      ],
                    ),
                  )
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
    final String storyId = data['storyId'] ?? '';
    if (storyId.isEmpty) {
        final l10n = AppLocalizations.of(context)!;
      return Text(data['content'] ?? l10n.chatBubbleStory,
          style: GoogleFonts.outfit(fontStyle: FontStyle.italic));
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
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2))
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Cover image
              SizedBox(
                height: 160,
                width: double.infinity,
                child: data['storyCover'] != null && (data['storyCover'] as String).isNotEmpty
                    ? Image.network(
                        data['storyCover'],
                        fit: BoxFit.cover,
                        errorBuilder: (c, e, s) => Container(
                          color: Colors.grey[800],
                          child: const Center(
                            child: Icon(Icons.auto_stories, color: Colors.white54, size: 48),
                          ),
                        ),
                      )
                    : Container(
                        color: Colors.grey[800],
                        child: const Center(
                          child: Icon(Icons.auto_stories, color: Colors.white54, size: 48),
                        ),
                      ),
              ),
              // Info section
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF1A1A2E),
                      const Color(0xFF16213E).withOpacity(0.95),
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data['storyTitle'] ?? l10n.chatBubbleStory,
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            data['storyAuthor'] ?? '',
                            style: GoogleFonts.outfit(color: Colors.white60, fontSize: 12),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFFF6B6B), Color(0xFFFF8E53)],
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.menu_book_rounded, color: Colors.white, size: 12),
                              const SizedBox(width: 4),
                              Text(l10n.chatBubbleRead,
                                  style: GoogleFonts.outfit(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold)),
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
      final bool isMe = widget.isMe;
      final Color bgColor = isMe
          ? Colors.black.withOpacity(0.1)
          : (Theme.of(context).brightness == Brightness.dark
              ? Colors.white.withOpacity(0.05)
              : Colors.black.withOpacity(0.05));

      final Color textColor = isMe
          ? Colors.white
          : (Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black);
      final Color subtitleColor = isMe
          ? Colors.white70
          : (Theme.of(context).textTheme.bodySmall?.color ?? Colors.grey);

      return Padding(
        padding: const EdgeInsets.only(top: 8),
        child: AnyLinkPreview(
          link: url,
          displayDirection: UIDirection.uiDirectionVertical,
          bodyMaxLines: 3,
          borderRadius: 12,
          removeElevation: true,
          boxShadow: const [],
          backgroundColor: bgColor,
          titleStyle: GoogleFonts.outfit(
              color: textColor, fontSize: 13, fontWeight: FontWeight.bold),
          bodyStyle: GoogleFonts.outfit(color: subtitleColor, fontSize: 11),
          placeholderWidget: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child:
                const Center(child: CircularProgressIndicator(strokeWidth: 2)),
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
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: isMe ? Colors.white24 : Colors.grey.withOpacity(0.2)),
            ),
            child: Row(
              children: [
                Icon(Icons.link_rounded, color: subtitleColor, size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(Uri.tryParse(url)?.host ?? url,
                          style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 12, color: textColor),
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                      Text(url, style: GoogleFonts.outfit(fontSize: 10, color: subtitleColor),
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
                Icon(Icons.open_in_new, size: 14, color: subtitleColor),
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
