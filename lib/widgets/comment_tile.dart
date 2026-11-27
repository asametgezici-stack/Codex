import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../screens/discussion_detail_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/discussion_service.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:any_link_preview/any_link_preview.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:google_fonts/google_fonts.dart';
import 'user_badge_widget.dart';
import 'author_avatar.dart';
import '../utils/author_resolver.dart';

class CommentTile extends StatefulWidget {
  final DocumentSnapshot doc;
  final String postId;
  final Function(String) onProfileTap;
  final Function(String, String, String) onReplyTap;
  final bool showThreadLine;
  final bool isDetailView;

  const CommentTile({
    super.key,
    required this.doc,
    required this.postId,
    required this.onProfileTap,
    required this.onReplyTap,
    this.showThreadLine = true,
    this.isDetailView = false,
  });

  @override
  State<CommentTile> createState() => _CommentTileState();
}

class _CommentTileState extends State<CommentTile> {
  final DiscussionService _service = DiscussionService();
  final String _currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

  @override
  Widget build(BuildContext context) {
    final data = widget.doc.data() as Map<String, dynamic>;
    final l10n = AppLocalizations.of(context)!;
    final List likes = data['likes'] ?? [];

    // replyCount'un Firestore'dan int veya string gelme ihtimaline karşı güvenli dönüşüm
    final dynamic rawReplyCount = data['replyCount'];
    final int replyCount = rawReplyCount is int
        ? rawReplyCount
        : (int.tryParse(rawReplyCount?.toString() ?? '0') ?? 0);

    final DateTime date =
        (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now();

    final String authorId = (data['authorId'] ?? '').toString();
    final String rawAuthorName = (data['authorName'] ?? data['userName'] ?? '').toString();
    final String rawAuthorUsername = (data['authorUsername'] ?? '').toString();
    final String rawAuthorImage = (data['authorImage'] ?? data['authorPic'] ?? data['userPic'] ?? '').toString();

    return FutureBuilder<Map<String, dynamic>>(
      initialData: AuthorResolver.getCached(authorId),
      future: AuthorResolver.resolveAuthor(
        authorId: authorId,
        fallbackName: (rawAuthorName.isNotEmpty &&
                rawAuthorName != 'Anonim' &&
                rawAuthorName != 'Anonymous')
            ? rawAuthorName
            : l10n.anonymous,
        fallbackUsername: rawAuthorUsername,
        fallbackImage: rawAuthorImage,
      ),
      builder: (context, authorSnap) {
        final resolved = authorSnap.data ?? {
          'name': (rawAuthorName.isNotEmpty &&
                  rawAuthorName != 'Anonim' &&
                  rawAuthorName != 'Anonymous')
              ? rawAuthorName
              : l10n.anonymous,
          'username': rawAuthorUsername,
          'image': rawAuthorImage,
        };
        final String resolvedName = resolved['name'] ?? l10n.anonymous;
        final String resolvedUsername = resolved['username'] ?? '';
        final String resolvedAvatar = resolved['image'] ?? '';
        final String formattedHandle = resolvedUsername.isNotEmpty
            ? (resolvedUsername.startsWith('@') ? resolvedUsername : '@$resolvedUsername')
            : '';

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Sol Kısım: Profil Fotoğrafı ve Dikey Çizgi
                Column(
                  children: [
                    GestureDetector(
                      onTap: () => widget.onProfileTap(authorId),
                      child: AuthorAvatar(
                        name: resolvedName,
                        imageUrl: resolvedAvatar,
                        radius: 18,
                        showName: false,
                      ),
                    ),
                    // Çizgi mantığı: Eğer alt öğeler varsa veya thread devam ediyorsa gösterilir
                    if (widget.showThreadLine)
                      Expanded(
                        child: Container(
                          width: 2,
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          color: Colors.grey.withOpacity(0.2),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 12),
                // Sağ Kısım: İçerik
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: GestureDetector(
                              onTap: () => widget.onProfileTap(authorId),
                              child: Text(
                                resolvedName,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                          UserBadgeWidget(
                            userData: resolved,
                          ),
                          if (formattedHandle.isNotEmpty) ...[
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(
                                formattedHandle,
                                style: TextStyle(color: Colors.grey[500], fontSize: 12),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                          const SizedBox(width: 4),
                          Text(
                            "• ${timeago.format(date, locale: Localizations.localeOf(context).languageCode)}",
                            style: TextStyle(color: Colors.grey[600], fontSize: 13),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        data['content'] ?? "",
                        style: const TextStyle(fontSize: 15, height: 1.3),
                      ),
                      _buildLinkPreview(context, data['content'] ?? ""),
                      const SizedBox(height: 8),
                      // Aksiyonlar
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildActionIcon(
                            Icons.chat_bubble_outline,
                            onTap: () => widget.onReplyTap(
                              widget.doc.id,
                              resolvedName,
                              authorId,
                            ),
                          ),
                          _buildActionIcon(Icons.repeat),
                          _buildActionIcon(
                            likes.contains(_currentUserId) ? Icons.favorite : Icons.favorite_border,
                            color: likes.contains(_currentUserId) ? Colors.red : null,
                            onTap: () async {
                              final isLiked = likes.contains(_currentUserId);
                              
                              String? notifTitle;
                              String? notifBody;
                              
                              if (!isLiked) {
                                final l10n = AppLocalizations.of(context)!;
                                final userDoc = await FirebaseFirestore.instance.collection('users').doc(_currentUserId).get();
                                final myName = userDoc.data()?['name'] ?? l10n.defaultUserName;
                                notifTitle = l10n.socialLikeNotifTitle;
                                notifBody = l10n.socialLikeNotifBody(myName, data['content'] ?? "");
                              }
                              
                              await _service.toggleCommentLike(
                                widget.postId, 
                                widget.doc.id, 
                                authorId, 
                                isLiked,
                                notificationTitle: notifTitle,
                                notificationBody: notifBody,
                              );
                            },
                          ),
                          _buildActionIcon(Icons.share_outlined),
                          const SizedBox(width: 20),
                        ],
                      ),

                      // Yanıtları Gör Butonu
                      if (replyCount > 0 && !widget.isDetailView)
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      DiscussionDetailScreen(postId: widget.postId),
                                ),
                              );
                            },
                            child: Text(
                              l10n.viewReplies(replyCount),
                              style: const TextStyle(
                                color: Colors.blue,
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Kod tekrarını önlemek için küçük bir yardımcı widget
  Widget _buildActionIcon(IconData icon, {VoidCallback? onTap, Color? color}) {
    return GestureDetector(
      onTap: onTap,
      child: Icon(icon, size: 16, color: color ?? Colors.grey[600]),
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
      final bool isDark = Theme.of(context).brightness == Brightness.dark;
      
      return Padding(
        padding: const EdgeInsets.only(top: 8),
        child: AnyLinkPreview(
          link: url,
          displayDirection: UIDirection.uiDirectionVertical,
          bodyMaxLines: 2,
          borderRadius: 10,
          removeElevation: true,
          boxShadow: const [],
          backgroundColor: isDark ? Colors.white.withOpacity(0.05) : Colors.grey.withOpacity(0.05),
          titleStyle: GoogleFonts.poppins(
            color: isDark ? Colors.white : Colors.black87, 
            fontSize: 12, 
            fontWeight: FontWeight.w600
          ),
          bodyStyle: GoogleFonts.poppins(color: Colors.grey[500], fontSize: 10),
          placeholderWidget: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey.withOpacity(0.05),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
          ),
          errorWidget: GestureDetector(
            onTap: () => launchUrl(Uri.parse(url.startsWith('http') ? url : 'https://$url')),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey.withOpacity(0.05),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: isDark ? Colors.white12 : Colors.grey.withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  Icon(Icons.link_rounded, color: isDark ? Colors.white54 : Colors.grey, size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(Uri.tryParse(url)?.host ?? url,
                        style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 11,
                            color: isDark ? Colors.white : Colors.black87),
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                  ),
                  Icon(Icons.open_in_new, size: 14, color: Colors.grey[400]),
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
