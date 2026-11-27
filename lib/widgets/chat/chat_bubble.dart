import 'package:flutter/material.dart';
import '../../models/story_teaser.dart';
import '../../screens/teaser_detail_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class ChatBubble extends StatefulWidget {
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

  const ChatBubble({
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
  State<ChatBubble> createState() => _ChatBubbleState();
}

class _ChatBubbleState extends State<ChatBubble> {
  double _replyDragOffset = 0.0;
  static const double _replyThreshold = 50.0;
  bool _replyTriggered = false;

  // Performance: Cache DateFormatters
  static final DateFormat _fullDateFormat = DateFormat('d MMM, HH:mm');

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
    final String fullTimeStr =
        time != null ? _fullDateFormat.format(time) : "";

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
                // Reply Icon Background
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
                            color: Colors.black.withOpacity(0.05),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.reply,
                            color: _replyTriggered ? Colors.orange : Colors.grey,
                            size: 24,
                          ),
                        ),
                      ),
                    ),
                  ),

                // Hidden Timestamp Area
                Positioned(
                  right: 10 - (90 - revealValue),
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: Opacity(
                      opacity: (revealValue / 90).clamp(0.0, 1.0),
                      child: Text(
                        fullTimeStr,
                        style: const TextStyle(color: Colors.grey, fontSize: 11),
                      ),
                    ),
                  ),
                ),

                // Main Bubble Slide Animation
                AnimatedContainer(
                  duration: Duration(milliseconds: _replyDragOffset == 0 ? 300 : 0),
                  curve: Curves.easeOutBack,
                  transform: Matrix4.translationValues(
                      _replyDragOffset - revealValue, 0, 0),
                  child: Align(
                    alignment:
                        widget.isMe ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                      constraints: BoxConstraints(
                          maxWidth: MediaQuery.of(context).size.width * 0.75),
                      decoration: BoxDecoration(
                        color: widget.isSelected
                            ? Colors.blue.withOpacity(0.5)
                            : widget.isMe
                                ? ((type == 'image' || type == 'teaser')
                                    ? Colors.transparent
                                    : Colors.orange)
                                : Colors.grey[200],
                        borderRadius: BorderRadius.circular(16).copyWith(
                          bottomRight: widget.isMe ? const Radius.circular(0) : null,
                          bottomLeft: !widget.isMe ? const Radius.circular(0) : null,
                        ),
                        border: isDeleted ? Border.all(color: Colors.grey) : null,
                      ),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Padding(
                            padding: (type == 'image' || type == 'teaser')
                                ? EdgeInsets.zero
                                : const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (replyTo != null)
                                  Container(
                                    margin: const EdgeInsets.only(bottom: 5),
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                        color: Colors.black.withOpacity(0.05),
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border(
                                            left: BorderSide(
                                                color: widget.isMe
                                                    ? Colors.white
                                                    : Colors.orange,
                                                width: 3))),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                            replyTo['senderId'] == widget.currentUserId
                                                ? l10n.you
                                                : widget.otherUserName,
                                            style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 10)),
                                        Text(
                                            replyTo['type'] == 'image'
                                                ? l10n.photoMessage
                                                : replyTo['content'],
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(fontSize: 10)),
                                      ],
                                    ),
                                  ),
                                if (isDeleted)
                                  Text("🚫 ${l10n.messageDeleted}",
                                      style: const TextStyle(
                                          fontStyle: FontStyle.italic,
                                          color: Colors.grey))
                                else if (type == 'image')
                                  widget.imageThumbnailBuilder(content)
                                else if (type == 'teaser')
                                  _buildTeaserCard(widget.data, context)
                                else
                                  Text(content,
                                      style: TextStyle(
                                          color: widget.isMe
                                              ? Colors.white
                                              : Colors.black87,
                                          fontSize: 16)),
                                const SizedBox(height: 5),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    if (isEdited && !isDeleted)
                                      Text(l10n.messageEdited,
                                          style: TextStyle(
                                              fontSize: 10,
                                              color: widget.isMe
                                                  ? Colors.white70
                                                  : Colors.black54)),
                                    if (widget.isMe && !isDeleted) ...[
                                      const SizedBox(width: 5),
                                      const Icon(Icons.done_all,
                                          size: 14, color: Colors.white),
                                    ],
                                  ],
                                ),
                              ],
                            ),
                          ),
                          if (likeCount > 0)
                            Positioned(
                              bottom: -10,
                              right: widget.isMe ? null : -10,
                              left: widget.isMe ? -10 : null,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(blurRadius: 2, color: Colors.black12)
                                    ]),
                                child: Row(
                                  children: [
                                    const Icon(Icons.favorite,
                                        size: 14, color: Colors.red),
                                    if (likeCount > 1)
                                      Text(" $likeCount",
                                          style: const TextStyle(fontSize: 10))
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

  Widget _buildTeaserCard(Map<String, dynamic> data, BuildContext context) {
    final String teaserId = data['teaserId'] ?? '';
    if (teaserId.isEmpty) {
      return Text(data['content'] ?? 'Gönderi', style: const TextStyle(fontStyle: FontStyle.italic));
    }

    return GestureDetector(
      onTap: () async {
        try {
          final doc = await FirebaseFirestore.instance.collection('story_teasers').doc(teaserId).get();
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
        future: FirebaseFirestore.instance.collection('story_teasers').doc(teaserId).get(),
        builder: (context, snapshot) {
          final l10n = AppLocalizations.of(context)!;
          if (!snapshot.hasData) return const SizedBox(height: 100, width: 200, child: Center(child: CircularProgressIndicator(color: Colors.orange)));
          
          final teaserData = snapshot.data!.data() as Map<String, dynamic>?;
          if (teaserData == null) return Text(data['content'] ?? 'Gönderi bulunamadı', style: const TextStyle(fontStyle: FontStyle.italic));

          final String text = teaserData['teaserText'] ?? '';
          final String imageUrl = teaserData['backgroundImageUrl'] ?? '';
          final String author = teaserData['authorName'] ?? 'Anonim';
          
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
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2))],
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
                          gradient: LinearGradient(colors: colors, begin: Alignment.topLeft, end: Alignment.bottomRight),
                        ),
                      ),
                    )
                  else
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: colors, begin: Alignment.topLeft, end: Alignment.bottomRight),
                      ),
                    ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.black.withOpacity(0.0), Colors.black.withOpacity(0.4), Colors.black.withOpacity(0.8)],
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
                        style: const TextStyle(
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
                            style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(12)),
                          child: Text(l10n.codyTitle, style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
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
}
