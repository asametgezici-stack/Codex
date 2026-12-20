import 'package:codex_app/theme/mobile_folio_theme.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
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
    final t = context.folio;
    final timestamp = data['timestamp'] != null
        ? (data['timestamp'] as dynamic).toDate()
        : DateTime.now();
    final timeFormat = DateFormat('HH:mm');
    final roleColor = _getRoleColor(t, data['role']);

    return InkWell(
      onLongPress: onLongPress,
      splashColor: t.signalCoral.withValues(alpha: 0.08),
      highlightColor: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (data['replyTo'] != null) _buildReplyIndicator(t, data['replyTo']),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!isSameAuthor)
                  GestureDetector(
                    onTap: onHeaderTap,
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: t.surfaceElevated,
                        shape: BoxShape.circle,
                        border: Border.all(color: roleColor.withValues(alpha: 0.45), width: 1.5),
                      ),
                      child: ClipOval(
                        child: _userAvatar(
                          t: t,
                          userId: data['senderId'],
                          imageUrl: data['senderImage'],
                        ),
                      ),
                    ),
                  )
                else
                  const SizedBox(width: 36),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (!isSameAuthor)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 5, left: 2),
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: onHeaderTap,
                                child: Text(
                                  data['senderName'] ?? '',
                                  style: FolioTypography.body(
                                    color: roleColor,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                timeFormat.format(timestamp),
                                style: FolioTypography.mono(
                                  color: t.inkMuted,
                                  fontSize: 10.5,
                                ),
                              ),
                              if (data['isPinned'] == true) ...[
                                const SizedBox(width: 6),
                                Icon(
                                  Icons.push_pin_rounded,
                                  size: 11,
                                  color: t.signalCoral,
                                ),
                              ],
                            ],
                          ),
                        ),
                      Container(
                        decoration: BoxDecoration(
                          color: t.surfaceCard,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(isSameAuthor ? 14 : 4),
                            topRight: const Radius.circular(14),
                            bottomLeft: const Radius.circular(14),
                            bottomRight: const Radius.circular(14),
                          ),
                          border: Border.all(
                            color: t.borderSubtle,
                            width: FolioMetrics.hairline,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(isSameAuthor ? 14 : 4),
                            topRight: const Radius.circular(14),
                            bottomLeft: const Radius.circular(14),
                            bottomRight: const Radius.circular(14),
                          ),
                          child: IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Container(
                                  width: 3,
                                  color: roleColor,
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 13, vertical: 10),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        if (data['type'] != 'image' &&
                                            data['type'] != 'video') ...[
                                          Text(
                                            data['content'] ?? '',
                                            style: FolioTypography.body(
                                              color: t.inkPrimary,
                                              fontSize: 14,
                                              height: 1.45,
                                            ),
                                          ),
                                          _buildLinkPreview(
                                              t, data['content'] ?? ''),
                                        ],
                                        if (data['type'] == 'image')
                                          _buildMediaContent(t, data['content'], isVideo: false),
                                        if (data['type'] == 'video')
                                          _buildMediaContent(t, data['content'], isVideo: true),
                                        if ((data['reactionsMap'] is Map &&
                                                (data['reactionsMap'] as Map)
                                                    .isNotEmpty) ||
                                            (data['reactions'] is Map &&
                                                (data['reactions'] as Map)
                                                    .isNotEmpty))
                                          _buildReactions(
                                            t,
                                            data['reactions'] is Map
                                                ? data['reactions'] as Map
                                                : const {},
                                            data['reactionsMap'] is Map
                                                ? data['reactionsMap'] as Map
                                                : const {},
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
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReplyIndicator(FolioTokens t, Map<String, dynamic> replyTo) {
    return Padding(
      padding: const EdgeInsets.only(left: 46, bottom: 4),
      child: Row(
        children: [
          Icon(Icons.reply_rounded, size: 13, color: t.inkMuted),
          const SizedBox(width: 6),
          Text(
            "${replyTo['senderName']}: ",
            style: FolioTypography.body(
              color: t.inkSecondary,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
            ),
          ),
          Expanded(
            child: Text(
              replyTo['content'] ?? '',
              style: FolioTypography.body(color: t.inkMuted, fontSize: 11.5),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLinkPreview(FolioTokens t, String text) {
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
          backgroundColor: t.surfaceElevated,
          titleStyle: FolioTypography.body(
            color: t.inkPrimary,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
          bodyStyle: FolioTypography.body(color: t.inkSecondary, fontSize: 11),
          placeholderWidget: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: t.surfaceElevated,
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
                color: t.surfaceElevated,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: t.borderSubtle, width: FolioMetrics.hairline),
              ),
              child: Row(
                children: [
                  Icon(Icons.link_rounded, color: t.petrolTeal, size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          Uri.tryParse(url)?.host ?? url,
                          style: FolioTypography.body(
                            color: t.inkPrimary,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          url,
                          style: FolioTypography.mono(color: t.inkMuted, fontSize: 10),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.open_in_new_rounded, size: 14, color: t.inkMuted),
                ],
              ),
            ),
          ),
        ),
      );
    }
    return const SizedBox.shrink();
  }

  Widget _buildMediaContent(FolioTokens t, String url, {required bool isVideo}) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: isVideo
            ? Container(
                height: 160,
                color: t.contrastBlock,
                child: Center(
                  child: Icon(
                    Icons.play_circle_filled_rounded,
                    color: t.contrastInk,
                    size: 40,
                  ),
                ),
              )
            : Image.network(
                url,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 100,
                  color: t.surfaceElevated,
                  child: Center(
                    child: Icon(Icons.broken_image_rounded, color: t.inkMuted),
                  ),
                ),
              ),
      ),
    );
  }

  Widget _buildReactions(
    FolioTokens t,
    Map<dynamic, dynamic> legacyReactions,
    Map<dynamic, dynamic> reactionsMap,
  ) {
    final counts = <String, int>{};
    if (reactionsMap.isNotEmpty) {
      reactionsMap.forEach((_, emoji) {
        final e = emoji?.toString() ?? '';
        if (e.isNotEmpty) counts[e] = (counts[e] ?? 0) + 1;
      });
    } else {
      legacyReactions.forEach((emoji, users) {
        final e = emoji?.toString() ?? '';
        if (e.isNotEmpty && users is List && users.isNotEmpty) {
          counts[e] = users.length;
        }
      });
    }
    if (counts.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Wrap(
        spacing: 5,
        runSpacing: 5,
        children: counts.entries.map((entry) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 7.5, vertical: 3),
            decoration: BoxDecoration(
              color: t.signalCoral.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: t.signalCoral.withValues(alpha: 0.35),
                width: FolioMetrics.hairline,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(entry.key, style: const TextStyle(fontSize: 12)),
                const SizedBox(width: 4),
                Text(
                  '${entry.value}',
                  style: FolioTypography.mono(
                    color: t.inkPrimary,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Color _getRoleColor(FolioTokens t, String? role) {
    switch (role) {
      case 'owner':
        return t.signalCoral;
      case 'admin':
        return t.petrolTeal;
      default:
        return t.inkMuted;
    }
  }

  Widget _userAvatar({required FolioTokens t, String? userId, String? imageUrl}) {
    if (imageUrl != null && imageUrl.isNotEmpty) {
      return Image.network(
        imageUrl,
        width: 36,
        height: 36,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Icon(
          Icons.person_rounded,
          color: t.inkMuted,
          size: 20,
        ),
      );
    } else {
      return Icon(
        Icons.person_rounded,
        color: t.inkMuted,
        size: 20,
      );
    }
  }
}
