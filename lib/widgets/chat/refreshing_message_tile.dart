import 'package:codex_app/theme/channel_theme.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:any_link_preview/any_link_preview.dart';
import 'package:url_launcher/url_launcher.dart';

class RefreshingMessageTile extends StatelessWidget {
  final Map<String, dynamic> data;
  final bool isSameAuthor;
  final VoidCallback? onLongPress;
  final VoidCallback? onHeaderTap;

  const RefreshingMessageTile({
    super.key,
    required this.data,
    this.isSameAuthor = false,
    this.onLongPress,
    this.onHeaderTap,
  });

  @override
  Widget build(BuildContext context) {
    final timestamp = data['timestamp'] != null
        ? (data['timestamp'] as dynamic).toDate()
        : DateTime.now();
    final timeFormat = DateFormat('HH:mm');
    final roleColor = _getRoleColor(data['role']);

    return InkWell(
      onLongPress: onLongPress,
      splashColor: ChannelTheme.accentColor.withOpacity(0.05),
      highlightColor: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (data['replyTo'] != null) _buildReplyIndicator(data['replyTo']),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!isSameAuthor)
                  GestureDetector(
                    onTap: onHeaderTap,
                    child: CircleAvatar(
                      radius: 18,
                      backgroundColor: ChannelTheme.matteSurface,
                      child: ClipOval(
                        child: _UserAvatar(
                          userId: data['senderId'],
                          imageUrl: data['senderImage'],
                        ),
                      ),
                    ),
                  )
                else
                  const SizedBox(width: 36),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (!isSameAuthor)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6, left: 4),
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: onHeaderTap,
                                child: Text(
                                  data['senderName'] ?? '',
                                  style: GoogleFonts.outfit(
                                    color: roleColor,
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                timeFormat.format(timestamp),
                                style: GoogleFonts.outfit(
                                  color: ChannelTheme.textMuted,
                                  fontSize: 10,
                                ),
                              ),
                              if (data['isPinned'] == true) ...[
                                const SizedBox(width: 6),
                                const Icon(Icons.push_pin_rounded,
                                    size: 10, color: Colors.amber),
                              ],
                            ],
                          ),
                        ),
                      Container(
                        decoration: BoxDecoration(
                          color: ChannelTheme.matteSurface,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(isSameAuthor ? 12 : 2),
                            topRight: const Radius.circular(12),
                            bottomLeft: const Radius.circular(12),
                            bottomRight: const Radius.circular(12),
                          ),
                          boxShadow: [
                             BoxShadow(
                               color: Colors.black.withOpacity(0.2),
                               blurRadius: 4,
                               offset: const Offset(0, 2),
                             )
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(isSameAuthor ? 12 : 2),
                            topRight: const Radius.circular(12),
                            bottomLeft: const Radius.circular(12),
                            bottomRight: const Radius.circular(12),
                          ),
                          child: IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                // Role Accent Bar
                                Container(
                                  width: 3,
                                  color: roleColor.withOpacity(0.8),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          data['content'] ?? '',
                                          style: GoogleFonts.outfit(
                                            color: ChannelTheme.textPrimary,
                                            fontSize: 14,
                                            height: 1.4,
                                          ),
                                        ),
                                        _buildLinkPreview(data['content'] ?? ''),
                                        if (data['type'] == 'image') _buildMediaContent(data['content'], isVideo: false),
                                        if (data['type'] == 'video') _buildMediaContent(data['content'], isVideo: true),
                                        if (data['reactions'] != null && (data['reactions'] as Map).isNotEmpty)
                                          _buildReactions(data['reactions']),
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
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReplyIndicator(Map<String, dynamic> replyTo) {
    return Padding(
      padding: const EdgeInsets.only(left: 48, bottom: 4),
      child: Row(
        children: [
          const Icon(Icons.reply_rounded, size: 14, color: ChannelTheme.textMuted),
          const SizedBox(width: 6),
          Text(
            "${replyTo['senderName']}: ",
            style: GoogleFonts.outfit(
                color: ChannelTheme.textMuted,
                fontSize: 11,
                fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: Text(
              replyTo['content'] ?? '',
              style: GoogleFonts.outfit(color: ChannelTheme.textMuted.withOpacity(0.5), fontSize: 11),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLinkPreview(String text) {
    // Basic regex to find URL
    final RegExp urlRegex = RegExp(
      r"(https?:\/\/(?:www\.|(?!www))[a-zA-Z0-9][a-zA-Z0-9-]+[a-zA-Z0-9]\.[^\s]{2,}|www\.[a-zA-Z0-9][a-zA-Z0-9-]+[a-zA-Z0-9]\.[^\s]{2,}|https?:\/\/(?:www\.|(?!www))[a-zA-Z0-9]+\.[^\s]{2,}|www\.[a-zA-Z0-9]+\.[^\s]{2,})",
      caseSensitive: false,
    );

    final match = urlRegex.firstMatch(text);
    if (match != null) {
      final String url = match.group(0)!;
      return Padding(
        padding: const EdgeInsets.only(top: 8),
        child: AnyLinkPreview(
          link: url,
          displayDirection: UIDirection.uiDirectionVertical,
          bodyMaxLines: 3,
          borderRadius: 10,
          removeElevation: true,
          boxShadow: const [],
          backgroundColor: ChannelTheme.darkBackground.withOpacity(0.5),
          titleStyle: GoogleFonts.outfit(
              color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
          bodyStyle: GoogleFonts.outfit(color: Colors.white70, fontSize: 11),
          placeholderWidget: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: ChannelTheme.darkBackground.withOpacity(0.5),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
          ),
          errorWidget: GestureDetector(
          onTap: () async {
            final uri = Uri.parse(url.startsWith('http') ? url : 'https://$url');
            if (await canLaunchUrl(uri)) launchUrl(uri);
          },
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: ChannelTheme.darkBackground.withOpacity(0.5),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.white12),
            ),
            child: Row(
              children: [
                const Icon(Icons.link_rounded, color: Colors.white54, size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(Uri.tryParse(url)?.host ?? url,
                          style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.white),
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                      Text(url, style: GoogleFonts.outfit(fontSize: 10, color: Colors.white54),
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
                Icon(Icons.open_in_new, size: 14, color: Colors.white38),
              ],
            ),
          ),
        ),
        ),
      );
    }
    return const SizedBox.shrink();
  }

  Widget _buildMediaContent(String url, {required bool isVideo}) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: isVideo
            ? Container(
                height: 160,
                color: Colors.black45,
                child: const Center(
                  child: Icon(Icons.play_circle_filled_rounded, color: Colors.white70, size: 40),
                ),
              )
            : Image.network(
                url,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Icon(Icons.broken_image_rounded, color: Colors.white10),
              ),
      ),
    );
  }

  Widget _buildReactions(Map<dynamic, dynamic> reactions) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Wrap(
        spacing: 4,
        runSpacing: 4,
        children: reactions.entries.map((entry) {
          final List users = entry.value as List;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.03),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.white.withOpacity(0.05)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(entry.key, style: const TextStyle(fontSize: 11)),
                const SizedBox(width: 4),
                Text("${users.length}",
                    style: GoogleFonts.outfit(color: ChannelTheme.textSecondary, fontSize: 10)),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Color _getRoleColor(String? role) {
    switch (role) {
      case 'owner':
        return Colors.amberAccent;
      case 'admin':
        return ChannelTheme.accentColor;
      default:
        return ChannelTheme.textSecondary;
    }
  }

  // EKSİK OLAN VE HATA VEREN FONKSİYON BURASIYDI, EKLENDİ:
  Widget _UserAvatar({String? userId, String? imageUrl}) {
    if (imageUrl != null && imageUrl.isNotEmpty) {
      return Image.network(
        imageUrl,
        width: 36,
        height: 36,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => const Icon(
          Icons.person_rounded,
          color: Colors.white54,
          size: 20,
        ),
      );
    } else {
      return const Icon(
        Icons.person_rounded,
        color: Colors.white54,
        size: 20,
      );
    }
  }
}
