import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:share_plus/share_plus.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:any_link_preview/any_link_preview.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../services/app_config_service.dart';
import '../../widgets/user_badge_widget.dart';
import '../../widgets/author_avatar.dart';
import '../../utils/author_resolver.dart';
import '../../theme/app_theme.dart';

class DiscussionItemCard extends StatelessWidget {
  final DocumentSnapshot doc;
  final Function(String) onProfileTap;
  final Function(String) onCommentTap;
  final Function(String, String, String) onStoryTap;
  final VoidCallback onLikeTap;
  final VoidCallback onRepostTap;
  final Function(String?) onQuoteTap;
  final VoidCallback onMoreTap;

  const DiscussionItemCard({
    super.key,
    required this.doc,
    required this.onProfileTap,
    required this.onCommentTap,
    required this.onStoryTap,
    required this.onLikeTap,
    required this.onRepostTap,
    required this.onQuoteTap,
    required this.onMoreTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final data = doc.data() as Map<String, dynamic>;
    final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

    final List likes = data['likes'] ?? [];
    final List reposts = data['reposts'] ?? [];
    final bool isLiked = likes.contains(currentUserId);
    final bool isReposted = reposts.contains(currentUserId);
    final bool isQuote = data['isQuote'] ?? false;
    final bool isStoryShare = data['storyId'] != null;
    final int viewCount = data['views'] ?? 0;
    final int commentCount = data['commentCount'] ?? 0;
    final String category = (data['category'] ?? '').toString();
    final List tags = (data['tags'] is List) ? data['tags'] : [];

    DateTime postDate =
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
                rawAuthorName.toLowerCase() != 'anonim' &&
                rawAuthorName.toLowerCase() != 'anonymous' &&
                rawAuthorName.toLowerCase() != 'user' &&
                rawAuthorName.toLowerCase() != 'users')
            ? rawAuthorName
            : null,
        fallbackUsername: rawAuthorUsername.isNotEmpty ? rawAuthorUsername : null,
        fallbackImage: rawAuthorImage.isNotEmpty ? rawAuthorImage : null,
      ),
      builder: (context, authorSnap) {
        final resolved = authorSnap.data ?? {
          'name': (rawAuthorName.isNotEmpty &&
                  rawAuthorName.toLowerCase() != 'anonim' &&
                  rawAuthorName.toLowerCase() != 'anonymous' &&
                  rawAuthorName.toLowerCase() != 'user')
              ? rawAuthorName
              : l10n.author,
          'username': rawAuthorUsername,
          'image': rawAuthorImage,
        };
        final String resolvedName = resolved['name'] ?? l10n.anonymous;
        final String resolvedUsername = resolved['username'] ?? '';
        final String resolvedAvatar = resolved['image'] ?? '';
        final String formattedHandle = resolvedUsername.isNotEmpty
            ? (resolvedUsername.startsWith('@') ? resolvedUsername : '@$resolvedUsername')
            : '';

        return RepaintBoundary(
          child: GestureDetector(
            onTap: () => onCommentTap(doc.id),
            behavior: HitTestBehavior.opaque,
            child: Container(
              decoration: BoxDecoration(
                color: isDark ? AppTheme.darkSurface : Colors.white,
                border: Border(
                  bottom: BorderSide(
                    color: isDark
                        ? Colors.white.withOpacity(0.06)
                        : Colors.grey.withOpacity(0.12),
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 12, 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Avatar
                    GestureDetector(
                      onTap: () => onProfileTap(authorId),
                      child: Container(
                        padding: const EdgeInsets.all(1.5),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [
                              AppConfig.primaryColor,
                              AppConfig.primaryColor.withOpacity(0.4),
                            ],
                          ),
                        ),
                        child: AuthorAvatar(
                          name: resolvedName,
                          imageUrl: resolvedAvatar,
                          radius: 20,
                          showName: false,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Content area
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header row
                          Row(
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    Flexible(
                                      child: GestureDetector(
                                        onTap: () => onProfileTap(authorId),
                                        child: Text(
                                          resolvedName,
                                          style: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 15,
                                            color: isDark ? Colors.white : Colors.black87,
                                          ),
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
                                          style: GoogleFonts.poppins(
                                            color: Colors.grey[500],
                                            fontSize: 12,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                    Container(
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 4),
                                      width: 3,
                                      height: 3,
                                      decoration: BoxDecoration(
                                        color: Colors.grey[500],
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    Text(
                                      timeago.format(postDate,
                                          locale: Localizations.localeOf(context)
                                              .languageCode),
                                      style: GoogleFonts.poppins(
                                        color: Colors.grey[500],
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              GestureDetector(
                                onTap: onMoreTap,
                                behavior: HitTestBehavior.opaque,
                                child: Padding(
                                  padding: const EdgeInsets.all(4),
                                  child: Icon(
                                    Icons.more_horiz,
                                    size: 18,
                                    color: Colors.grey[500],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          // Category pill badge (matching web design)
                          if (category.isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.orange.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.orange.withOpacity(0.3), width: 0.6),
                              ),
                              child: Text(
                                category,
                                style: GoogleFonts.outfit(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.orange,
                                ),
                              ),
                            ),
                          ],
                          const SizedBox(height: 6),
                          // Post content
                          Text(
                            data['content'] ?? "",
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                          height: 1.45,
                          color: isDark
                              ? Colors.white.withOpacity(0.92)
                              : Colors.black87,
                        ),
                      ),
                      _buildLinkPreview(context, data['linkUrl'] ?? data['content'] ?? "", isDark),
                      // Image Display
                      if (data['imageUrl'] != null && data['imageUrl'].toString().isNotEmpty) ...[
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: CachedNetworkImage(
                            imageUrl: data['imageUrl'],
                            fit: BoxFit.cover,
                            width: double.infinity,
                            placeholder: (context, url) => Container(
                              height: 200,
                              color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[100],
                              child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
                            ),
                            errorWidget: (context, url, error) => const SizedBox.shrink(),
                          ),
                        ),
                      ],
                      // Story Preview
                      if (isStoryShare) ...[
                        const SizedBox(height: 10),
                        _buildStoryPreview(context, data, l10n, isDark),
                      ],
                      // Quote Preview
                      if (isQuote) ...[
                        const SizedBox(height: 10),
                        _buildQuotePreview(context, data, l10n, isDark),
                      ],
                      // Tags (matching web design)
                      if (tags.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 2,
                          children: tags.map<Widget>((t) {
                            return Text(
                              '#$t',
                              style: GoogleFonts.outfit(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.orange,
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                      // Action Bar
                      Padding(
                        padding: const EdgeInsets.only(top: 10, bottom: 4),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _ActionButton(
                              icon: Icons.chat_bubble_outline_rounded,
                              count: commentCount,
                              onTap: () => onCommentTap(doc.id),
                              isDark: isDark,
                            ),
                            AnimatedActionButton(
                              icon: Icons.repeat_rounded,
                              activeIcon: Icons.repeat_on_rounded,
                              count: reposts.length,
                              isActive: isReposted,
                              activeColor: const Color(0xFF00B894),
                              onTap: onRepostTap,
                              isDark: isDark,
                            ),
                            AnimatedActionButton(
                              icon: Icons.favorite_outline_rounded,
                              activeIcon: Icons.favorite_rounded,
                              count: likes.length,
                              isActive: isLiked,
                              activeColor: const Color(0xFFFF6B6B),
                              onTap: onLikeTap,
                              isDark: isDark,
                            ),
                            _ActionButton(
                              icon: Icons.visibility_outlined,
                              count: viewCount,
                              onTap: null,
                              isDark: isDark,
                            ),
                            _ActionButton(
                              icon: Icons.share_outlined,
                              count: 0,
                              showCount: false,
                              onTap: () => Share.share(
                                  l10n.shareText(data['content'] ?? "")),
                              isDark: isDark,
                            ),
                          ],
                        ),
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
      },
    );
  }

  Widget _buildStoryPreview(BuildContext context, Map<String, dynamic> data,
      AppLocalizations l10n, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    return GestureDetector(
      onTap: () => onStoryTap(
        data['storyId'] ?? "",
        data['storyTitle'] ?? "",
        data['storyCover'] ?? "",
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isDark
                ? Colors.white.withOpacity(0.1)
                : Colors.grey.withOpacity(0.2),
          ),
        ),
        child: Row(
          children: [
            // Book cover
            ClipRRect(
              borderRadius:
                  const BorderRadius.horizontal(left: Radius.circular(13)),
              child: CachedNetworkImage(
                imageUrl:
                    data['storyCover'] ?? "https://picsum.photos/80/120",
                width: 60,
                height: 88,
                memCacheHeight: 250,
                fit: BoxFit.cover,
                placeholder: (c, url) =>
                    Container(width: 60, height: 88, color: Colors.grey[300]),
                errorWidget: (c, url, e) => Container(
                  width: 60,
                  height: 88,
                  color: Colors.grey[300],
                  child: const Icon(Icons.book, size: 24, color: Colors.grey),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data['storyTitle'] ?? l10n.unknown,
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      data['storyAuthor'] ?? l10n.anonymous,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey[500],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 5),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFF6B6B), Color(0xFFFF8E53)],
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        l10n.readButton,
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuotePreview(BuildContext context, Map<String, dynamic> data,
      AppLocalizations l10n, bool isDark) {
    final origAuthorId = (data['originalAuthorId'] ?? '').toString();
    final rawOrigName = (data['originalAuthorName'] ?? '').toString();
    final rawOrigUsername = (data['originalAuthorUsername'] ?? '').toString();
    final rawOrigImage = (data['originalAuthorImage'] ?? '').toString();

    return GestureDetector(
      onTap: () => onQuoteTap(data['originalPostId']),
      child: FutureBuilder<Map<String, dynamic>>(
        initialData: AuthorResolver.getCached(origAuthorId),
        future: AuthorResolver.resolveAuthor(
          authorId: origAuthorId,
          fallbackName: (rawOrigName.isNotEmpty &&
                  rawOrigName.toLowerCase() != 'anonim' &&
                  rawOrigName.toLowerCase() != 'anonymous' &&
                  rawOrigName.toLowerCase() != 'user')
              ? rawOrigName
              : null,
          fallbackUsername: rawOrigUsername.isNotEmpty ? rawOrigUsername : null,
          fallbackImage: rawOrigImage.isNotEmpty ? rawOrigImage : null,
        ),
        builder: (context, authorSnap) {
          final resolved = authorSnap.data ?? {
            'name': (rawOrigName.isNotEmpty &&
                    rawOrigName.toLowerCase() != 'anonim' &&
                    rawOrigName.toLowerCase() != 'anonymous' &&
                    rawOrigName.toLowerCase() != 'user')
                ? rawOrigName
                : l10n.author,
            'username': rawOrigUsername,
            'image': rawOrigImage,
          };
          final String resolvedName = resolved['name'] ?? l10n.anonymous;
          final String resolvedUsername = resolved['username'] ?? '';
          final String resolvedAvatar = resolved['image'] ?? '';
          final String formattedHandle = resolvedUsername.isNotEmpty
              ? (resolvedUsername.startsWith('@') ? resolvedUsername : '@$resolvedUsername')
              : '';

          return Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isDark
                    ? Colors.white.withOpacity(0.12)
                    : Colors.grey.withOpacity(0.2),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    AuthorAvatar(
                      name: resolvedName,
                      imageUrl: resolvedAvatar,
                      radius: 12,
                      showName: false,
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        resolvedName,
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (formattedHandle.isNotEmpty) ...[
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          formattedHandle,
                          style: GoogleFonts.poppins(
                            color: Colors.grey[500],
                            fontSize: 11,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  data['originalContent'] ?? "",
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    height: 1.4,
                    color: isDark ? Colors.white.withOpacity(0.8) : Colors.black87,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildLinkPreview(BuildContext context, String text, bool isDark) {
    if (text.isEmpty) return const SizedBox.shrink();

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
          borderRadius: 12,
          removeElevation: true,
          boxShadow: const [],
          backgroundColor: isDark ? Colors.white.withOpacity(0.05) : Colors.grey.withOpacity(0.05),
          titleStyle: GoogleFonts.poppins(
            color: isDark ? Colors.white : Colors.black87, 
            fontSize: 13, 
            fontWeight: FontWeight.w600
          ),
          bodyStyle: GoogleFonts.poppins(color: Colors.grey[500], fontSize: 11),
          placeholderWidget: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey.withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
          ),
          errorWidget: GestureDetector(
          onTap: () => launchUrl(Uri.parse(url.startsWith('http') ? url : 'https://$url')),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey.withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: isDark ? Colors.white12 : Colors.grey.withOpacity(0.2)),
            ),
            child: Row(
              children: [
                Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(Icons.link_rounded, color: isDark ? Colors.white54 : Colors.grey, size: 20),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(Uri.tryParse(url)?.host ?? url,
                          style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 12,
                              color: isDark ? Colors.white : Colors.black87),
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                      Text(url, style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey[500]),
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
                Icon(Icons.open_in_new, size: 16, color: Colors.grey[400]),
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

// Simple action button
class _ActionButton extends StatelessWidget {
  final IconData icon;
  final int count;
  final bool showCount;
  final VoidCallback? onTap;
  final bool isDark;

  const _ActionButton({
    required this.icon,
    required this.count,
    this.showCount = true,
    this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 18,
              color: isDark ? Colors.grey[500] : Colors.grey[600],
            ),
            if (showCount && count > 0) ...[
              const SizedBox(width: 4),
              Text(
                _formatCount(count),
                style: GoogleFonts.poppins(
                  color: isDark ? Colors.grey[500] : Colors.grey[600],
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return count.toString();
  }
}

// Animated action button with tap animation
class AnimatedActionButton extends StatefulWidget {
  final IconData icon;
  final IconData activeIcon;
  final int count;
  final Color activeColor;
  final bool isActive;
  final VoidCallback? onTap;
  final bool isDark;

  const AnimatedActionButton({
    super.key,
    required this.icon,
    required this.activeIcon,
    required this.count,
    required this.activeColor,
    this.isActive = false,
    this.onTap,
    required this.isDark,
  });

  @override
  State<AnimatedActionButton> createState() => _AnimatedActionButtonState();
}

class _AnimatedActionButtonState extends State<AnimatedActionButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late bool _isLocalActive;

  @override
  void initState() {
    super.initState();
    _isLocalActive = widget.isActive;
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.3).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );
  }

  @override
  void didUpdateWidget(AnimatedActionButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isActive != widget.isActive) {
      _isLocalActive = widget.isActive;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _formatCount(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return count.toString();
  }

  @override
  Widget build(BuildContext context) {
    final color = _isLocalActive
        ? widget.activeColor
        : (widget.isDark ? Colors.grey[500] : Colors.grey[600]);
    final icon = _isLocalActive ? widget.activeIcon : widget.icon;

    return GestureDetector(
      onTap: () {
        setState(() => _isLocalActive = !_isLocalActive);
        _controller.forward().then((_) => _controller.reverse());
        widget.onTap?.call();
      },
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 18, color: color),
              if (widget.count > 0) ...[
                const SizedBox(width: 4),
                Text(
                  _formatCount(widget.count),
                  style: GoogleFonts.poppins(
                    color: color,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
