import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:share_plus/share_plus.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:any_link_preview/any_link_preview.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../widgets/user_badge_widget.dart';
import '../../widgets/author_avatar.dart';
import '../../utils/author_resolver.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';

class DiscussionItemCard extends StatelessWidget {
  final DocumentSnapshot? doc;
  final String? cachedDocId;
  final Map<String, dynamic>? cachedData;
  final Function(String) onProfileTap;
  final Function(String) onCommentTap;
  final Function(String, String, String) onStoryTap;
  final VoidCallback onLikeTap;
  final VoidCallback onRepostTap;
  final Function(String?) onQuoteTap;
  final VoidCallback onMoreTap;

  const DiscussionItemCard({
    super.key,
    this.doc,
    this.cachedDocId,
    this.cachedData,
    required this.onProfileTap,
    required this.onCommentTap,
    required this.onStoryTap,
    required this.onLikeTap,
    required this.onRepostTap,
    required this.onQuoteTap,
    required this.onMoreTap,
  }) : assert(doc != null || (cachedDocId != null && cachedData != null));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final String docId = cachedDocId ?? doc!.id;
    final data = cachedData ?? (doc!.data() as Map<String, dynamic>);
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

        final t = context.folio;
        return RepaintBoundary(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 6, 14, 6),
            child: FolioBentoCard(
              onTap: () => onCommentTap(docId),
              borderRadius: FolioMetrics.outerRadius,
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () => onProfileTap(authorId),
                    child: Container(
                      padding: const EdgeInsets.all(1.5),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: t.signalCoral.withValues(alpha: 0.7),
                          width: 1.5,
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
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Wrap(
                                spacing: 4,
                                runSpacing: 2,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  GestureDetector(
                                    onTap: () => onProfileTap(authorId),
                                    child: Text(
                                      resolvedName,
                                      style: FolioTypography.display(
                                        fontSize: 15,
                                        color: t.inkPrimary,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  UserBadgeWidget(userData: resolved),
                                  if (formattedHandle.isNotEmpty)
                                    Text(
                                      formattedHandle,
                                      style: FolioTypography.mono(
                                        color: t.inkMuted,
                                        fontSize: 11,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  Container(
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 2),
                                    width: 3,
                                    height: 3,
                                    decoration: BoxDecoration(
                                      color: t.inkMuted,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  Text(
                                    timeago.format(
                                      postDate,
                                      locale: Localizations.localeOf(context)
                                          .languageCode,
                                    ),
                                    style: FolioTypography.mono(
                                      color: t.inkMuted,
                                      fontSize: 10.5,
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
                                  color: t.inkMuted,
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (category.isNotEmpty) ...[
                          const SizedBox(height: 6),
                          FolioMonoBadge(
                            label: category.toUpperCase(),
                            backgroundColor:
                                t.signalCoral.withValues(alpha: 0.12),
                            textColor: t.signalCoral,
                            borderColor: t.signalCoral.withValues(alpha: 0.28),
                            fontSize: 9.5,
                          ),
                        ],
                        const SizedBox(height: 8),
                        Text(
                          data['content'] ?? "",
                          style: FolioTypography.body(
                            fontSize: 14.5,
                            height: 1.45,
                            color: t.inkPrimary,
                          ),
                        ),
                        _buildLinkPreview(
                          context,
                          data['linkUrl'] ?? data['content'] ?? "",
                          isDark,
                        ),
                        if (data['imageUrl'] != null &&
                            data['imageUrl'].toString().isNotEmpty) ...[
                          const SizedBox(height: 10),
                          ClipRRect(
                            borderRadius:
                                BorderRadius.circular(FolioMetrics.midRadius),
                            child: CachedNetworkImage(
                              imageUrl: data['imageUrl'],
                              fit: BoxFit.cover,
                              width: double.infinity,
                              placeholder: (context, url) => Container(
                                height: 200,
                                color: t.surfaceElevated,
                                child: Center(
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: t.signalCoral,
                                  ),
                                ),
                              ),
                              errorWidget: (context, url, error) =>
                                  const SizedBox.shrink(),
                            ),
                          ),
                        ],
                        if (isStoryShare) ...[
                          const SizedBox(height: 10),
                          _buildStoryPreview(context, data, l10n, isDark),
                        ],
                        if (isQuote) ...[
                          const SizedBox(height: 10),
                          _buildQuotePreview(context, data, l10n, isDark),
                        ],
                        if (tags.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 6,
                            runSpacing: 4,
                            children: tags.map<Widget>((tag) {
                              return FolioMonoBadge(
                                label: '#$tag',
                                backgroundColor:
                                    t.petrolTeal.withValues(alpha: 0.1),
                                textColor: t.petrolTeal,
                                borderColor:
                                    t.petrolTeal.withValues(alpha: 0.25),
                                fontSize: 10,
                              );
                            }).toList(),
                          ),
                        ],
                        Padding(
                          padding: const EdgeInsets.only(top: 12, bottom: 2),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _ActionButton(
                                icon: Icons.chat_bubble_outline_rounded,
                                count: commentCount,
                                onTap: () => onCommentTap(docId),
                                isDark: isDark,
                              ),
                              AnimatedActionButton(
                                icon: Icons.repeat_rounded,
                                activeIcon: Icons.repeat_on_rounded,
                                count: reposts.length,
                                isActive: isReposted,
                                activeColor: t.statusSuccess,
                                onTap: onRepostTap,
                                isDark: isDark,
                              ),
                              AnimatedActionButton(
                                icon: Icons.favorite_outline_rounded,
                                activeIcon: Icons.favorite_rounded,
                                count: likes.length,
                                isActive: isLiked,
                                activeColor: t.signalCoral,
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
                                onTap: () => SharePlus.instance.share(
                                  ShareParams(
                                    text:
                                        '${l10n.shareText(data['content'] ?? "")}\nhttps://codexstories.com/discussion/$docId',
                                  ),
                                ),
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
        );
      },
    );
  }

  Widget _buildStoryPreview(BuildContext context, Map<String, dynamic> data,
      AppLocalizations l10n, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    return FolioBentoCard(
      onTap: () => onStoryTap(
        data['storyId'] ?? "",
        data['storyTitle'] ?? "",
        data['storyCover'] ?? "",
      ),
      backgroundColor: t.surfaceElevated,
      borderRadius: FolioMetrics.midRadius,
      padding: EdgeInsets.zero,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(
              left: Radius.circular(FolioMetrics.midRadius - 1),
            ),
            child: (data['storyCover'] != null &&
                    data['storyCover'].toString().startsWith('http') &&
                    !data['storyCover'].toString().contains('picsum.photos'))
                ? CachedNetworkImage(
                    imageUrl: data['storyCover'],
                    width: 60,
                    height: 88,
                    memCacheHeight: 250,
                    fit: BoxFit.cover,
                    placeholder: (c, url) => Container(
                        width: 60, height: 88, color: t.surfaceCard),
                    errorWidget: (c, url, e) => Container(
                      width: 60,
                      height: 88,
                      color: t.surfaceCard,
                      child: Icon(Icons.book, size: 24, color: t.inkMuted),
                    ),
                  )
                : Container(
                    width: 60,
                    height: 88,
                    color: t.surfaceCard,
                    child: Icon(Icons.book, size: 24, color: t.inkMuted),
                  ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data['storyTitle'] ?? l10n.unknown,
                    style: FolioTypography.display(
                      fontSize: 13.5,
                      color: t.inkPrimary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    data['storyAuthor'] ?? l10n.anonymous,
                    style: FolioTypography.mono(
                      fontSize: 10.5,
                      color: t.inkMuted,
                    ),
                  ),
                  const SizedBox(height: 8),
                  FolioMonoBadge(
                    label: folioUpper(context, l10n.readButton),
                    backgroundColor: t.signalCoral,
                    textColor: Colors.white,
                    borderColor: t.signalCoral,
                    fontSize: 10,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuotePreview(BuildContext context, Map<String, dynamic> data,
      AppLocalizations l10n, bool isDark) {
    final t = context.folio;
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
          fallbackUsername:
              rawOrigUsername.isNotEmpty ? rawOrigUsername : null,
          fallbackImage: rawOrigImage.isNotEmpty ? rawOrigImage : null,
        ),
        builder: (context, authorSnap) {
          final resolved = authorSnap.data ??
              {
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
              ? (resolvedUsername.startsWith('@')
                  ? resolvedUsername
                  : '@$resolvedUsername')
              : '';

          return Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: t.surfaceElevated,
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
              border: Border.all(
                color: t.borderSubtle,
                width: FolioMetrics.hairline,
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
                        style: FolioTypography.display(
                          fontSize: 13,
                          color: t.inkPrimary,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (formattedHandle.isNotEmpty) ...[
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          formattedHandle,
                          style: FolioTypography.mono(
                            color: t.inkMuted,
                            fontSize: 10.5,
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
                  style: FolioTypography.body(
                    fontSize: 13,
                    height: 1.4,
                    color: t.inkSecondary,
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
    final t = context.folio;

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
          borderRadius: FolioMetrics.midRadius,
          removeElevation: true,
          boxShadow: const [],
          backgroundColor: t.surfaceElevated,
          titleStyle: FolioTypography.display(
            color: t.inkPrimary,
            fontSize: 13,
          ),
          bodyStyle: FolioTypography.body(color: t.inkMuted, fontSize: 11),
          placeholderWidget: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: t.surfaceElevated,
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
            ),
            child: Center(
              child: CircularProgressIndicator(
                  strokeWidth: 2, color: t.signalCoral),
            ),
          ),
          errorWidget: GestureDetector(
            onTap: () => launchUrl(
                Uri.parse(url.startsWith('http') ? url : 'https://$url')),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: t.surfaceElevated,
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                border: Border.all(color: t.borderSubtle),
              ),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: t.surfaceCard,
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.innerRadius + 2),
                    ),
                    child:
                        Icon(Icons.link_rounded, color: t.inkMuted, size: 19),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          Uri.tryParse(url)?.host ?? url,
                          style: FolioTypography.display(
                              fontSize: 13, color: t.inkPrimary),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          url,
                          style: FolioTypography.mono(
                              fontSize: 10, color: t.inkMuted),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.open_in_new, size: 16, color: t.inkMuted),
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
    final t = context.folio;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: t.inkMuted),
            if (showCount && count > 0) ...[
              const SizedBox(width: 4),
              Text(
                _formatCount(count),
                style: FolioTypography.mono(color: t.inkMuted, fontSize: 11),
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
    final t = context.folio;
    final color = _isLocalActive ? widget.activeColor : t.inkMuted;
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
                  style: FolioTypography.mono(color: color, fontSize: 11),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
