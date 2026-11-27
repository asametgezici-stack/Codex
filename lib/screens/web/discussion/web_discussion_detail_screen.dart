import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:any_link_preview/any_link_preview.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';

import '../../../gen_l10n/app_localizations.dart';
import '../../../providers/locale_provider.dart';
import '../../../providers/theme_mode_provider.dart';
import '../../../services/discussion_service.dart';
import '../../../utils/web_url_helper.dart';
import '../../../utils/author_resolver.dart';
import '../../../widgets/user_badge_widget.dart';
import '../../../widgets/author_avatar.dart';
import '../../../widgets/auth/login_dialog.dart';
import '../../../widgets/discussion/discussion_actions.dart';
import '../profile/web_public_profile_screen.dart';
import '../story_detail/web_story_detail_screen.dart';
import '../leaderboard/web_leaderboard_screen.dart';
import '../notification/web_notification_screen.dart';
import '../web_main_screen.dart';

class WebDiscussionDetailScreen extends ConsumerStatefulWidget {
  final String postId;

  const WebDiscussionDetailScreen({super.key, required this.postId});

  @override
  ConsumerState<WebDiscussionDetailScreen> createState() => _WebDiscussionDetailScreenState();
}

class _WebDiscussionDetailScreenState extends ConsumerState<WebDiscussionDetailScreen> {
  final DiscussionService _service = DiscussionService();
  final DiscussionActions _actions = DiscussionActions();
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _commentController = TextEditingController();
  final FocusNode _commentFocusNode = FocusNode();

  String? _replyToCommentId;
  String? _replyToUserName;
  String? _replyToAuthorId;
  String? _postOwnerId;
  bool _isSendingComment = false;
  bool _hasCommentText = false;

  String get _currentUserId => FirebaseAuth.instance.currentUser?.uid ?? "";

  @override
  void initState() {
    super.initState();
    _service.incrementViewCount(widget.postId);
    WebUrlHelper.setUrl('/discussions?id=${widget.postId}');

    _commentController.addListener(() {
      final hasText = _commentController.text.trim().isNotEmpty;
      if (hasText != _hasCommentText) {
        setState(() => _hasCommentText = hasText);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    _commentController.dispose();
    _commentFocusNode.dispose();
    super.dispose();
  }

  void _onNavigateTab(int index, {String? query}) {
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop(query != null ? {'tab': index, 'query': query} : index);
    } else {
      final isDark = Theme.of(context).brightness == Brightness.dark;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (c) => WebMainScreen(
            isDarkMode: isDark,
            toggleTheme: _toggleTheme,
            initialTabIndex: index,
          ),
        ),
      );
    }
  }

  void _toggleTheme() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    ref.read(themeModeProvider.notifier).setMode(
      isDark ? ThemeMode.light : ThemeMode.dark,
    );
  }

  void _navigateToProfile(String userId) {
    if (userId.isEmpty) return;
    WebUrlHelper.setUrl('/user?id=$userId');
    Navigator.push(
      context,
      MaterialPageRoute(builder: (c) => WebPublicProfileScreen(userId: userId)),
    ).then((_) {
      WebUrlHelper.replaceUrl('/discussions?id=${widget.postId}');
    });
  }

  void _copyPostLink() {
    final l10n = AppLocalizations.of(context)!;
    final url = WebUrlHelper.getCurrentFullPath();
    final fullUrl = url.startsWith('http') ? url : "https://codex.com/discussions?id=${widget.postId}";
    Clipboard.setData(ClipboardData(text: fullUrl));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_outline_rounded, color: Colors.greenAccent, size: 20),
            const SizedBox(width: 10),
            Text(l10n.tartisBaglantiKopyalandi),
          ],
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _handleSendComment() async {
    final content = _commentController.text.trim();
    if (content.isEmpty || _isSendingComment) return;

    if (_currentUserId.isEmpty) {
      LoginDialog.show(context);
      return;
    }

    setState(() => _isSendingComment = true);
    try {
      final l10n = AppLocalizations.of(context)!;
      final userDoc = await FirebaseFirestore.instance.collection('users').doc(_currentUserId).get();
      final myName = userDoc.data()?['name'] ?? l10n.defaultUserName;

      if (_replyToCommentId != null) {
        await _service.replyToComment(
          widget.postId,
          _replyToCommentId!,
          _replyToAuthorId ?? "unknown",
          content,
          notificationTitle: l10n.socialCommentNotifTitle,
          notificationBody: l10n.socialCommentNotifBody(myName, content),
        );
      } else if (_postOwnerId != null) {
        await _service.addComment(
          postId: widget.postId,
          postOwnerId: _postOwnerId!,
          commentText: content,
          notificationTitle: l10n.socialCommentNotifTitle,
          notificationBody: l10n.socialCommentNotifBody(myName, content),
        );
      }

      _commentController.clear();
      _commentFocusNode.unfocus();

      if (mounted) {
        setState(() {
          _replyToCommentId = null;
          _replyToUserName = null;
          _replyToAuthorId = null;
          _isSendingComment = false;
        });
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        setState(() => _isSendingComment = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.yorumGonderilemedi)),
        );
      }
    }
  }

  Future<void> _deleteComment(String commentId) async {
    try {
      await FirebaseFirestore.instance
          .collection('discussions')
          .doc(widget.postId)
          .collection('comments')
          .doc(commentId)
          .delete();
      await FirebaseFirestore.instance
          .collection('discussions')
          .doc(widget.postId)
          .update({
        'commentCount': FieldValue.increment(-1),
        'popularityScore': FieldValue.increment(-2),
      });
    } catch (e) {
      debugPrint("Error deleting comment: $e");
    }
  }

  Future<void> _toggleReplyLike(String commentId, String replyId, bool isLiked) async {
    if (_currentUserId.isEmpty) return;
    try {
      final docRef = FirebaseFirestore.instance
          .collection('discussions')
          .doc(widget.postId)
          .collection('comments')
          .doc(commentId)
          .collection('replies')
          .doc(replyId);
      if (isLiked) {
        await docRef.update({'likes': FieldValue.arrayRemove([_currentUserId])});
      } else {
        await docRef.update({'likes': FieldValue.arrayUnion([_currentUserId])});
      }
    } catch (e) {
      debugPrint("Error toggling reply like: $e");
    }
  }

  // ─── TOP APP BAR ─────────────────────────────────────────────
  PreferredSizeWidget _buildTopAppBar(BuildContext context, bool isDark, AppLocalizations l10n) {
    final iconColor = isDark ? Colors.white : Colors.black87;
    final activeLocale = ref.watch(localeProvider) ?? Localizations.localeOf(context);
    final currentLangCode = activeLocale.languageCode.toLowerCase();

    return PreferredSize(
      preferredSize: const Size.fromHeight(88.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 8),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          border: Border(bottom: BorderSide(color: Colors.grey.withValues(alpha: 0.1))),
        ),
        child: Row(
          children: [
            // Logo (navigates home on tap)
            InkWell(
              onTap: () => _onNavigateTab(0),
              borderRadius: BorderRadius.circular(12),
              child: Image.asset('assets/images/logo.png', height: 72, fit: BoxFit.contain),
            ),
            const SizedBox(width: 24),
            // Global Search Bar
            Expanded(
              child: Container(
                height: 45,
                constraints: const BoxConstraints(maxWidth: 500),
                child: TextField(
                  controller: _searchController,
                  onSubmitted: (query) {
                    if (query.trim().isNotEmpty) {
                      _onNavigateTab(1, query: query.trim());
                    }
                  },
                  decoration: InputDecoration(
                    hintText: l10n.searchBookTitle,
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.grey.withValues(alpha: 0.1),
                    contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                  ),
                ),
              ),
            ),
            const Spacer(),
            // User Coins / Diamond Badge
            StreamBuilder<DocumentSnapshot>(
              stream: _currentUserId.isEmpty
                  ? null
                  : FirebaseFirestore.instance.collection('users').doc(_currentUserId).snapshots(),
              builder: (context, userSnap) {
                final curUserData = userSnap.data?.data() as Map<String, dynamic>?;
                final int coins = curUserData?['codexCoins'] ?? 0;
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (_currentUserId.isEmpty)
                      ElevatedButton(
                        onPressed: () => LoginDialog.show(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        ),
                        child: Text(l10n.login, style: const TextStyle(fontWeight: FontWeight.bold)),
                      )
                    else
                      Container(
                        margin: const EdgeInsets.only(right: 15),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.orange.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.orange.withValues(alpha: 0.4)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.diamond, size: 16, color: Colors.orange),
                            const SizedBox(width: 6),
                            Text("$coins", style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    IconButton(
                      icon: Icon(Icons.emoji_events_outlined, color: iconColor),
                      tooltip: l10n.leaderboard,
                      onPressed: () {
                        WebUrlHelper.setUrl('/leaderboard');
                        WebUrlHelper.setTitle('${l10n.leaderboard} - Codex');
                        Navigator.push(context, MaterialPageRoute(builder: (c) => const WebLeaderboardScreen())).then((_) {
                          WebUrlHelper.replaceUrl('/discussions?id=${widget.postId}');
                        });
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.notifications_outlined, color: iconColor),
                      tooltip: l10n.notifications,
                      onPressed: () {
                        WebUrlHelper.setUrl('/notifications');
                        WebUrlHelper.setTitle('${l10n.notifications} - Codex');
                        Navigator.push(context, MaterialPageRoute(builder: (c) => const WebNotificationScreen())).then((_) {
                          WebUrlHelper.replaceUrl('/discussions?id=${widget.postId}');
                        });
                      },
                    ),
                    const SizedBox(width: 6),
                    PopupMenuButton<String>(
                      tooltip: l10n.dilLanguage,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.language, color: iconColor, size: 18),
                            const SizedBox(width: 6),
                            Text(
                              currentLangCode.toUpperCase(),
                              style: TextStyle(color: iconColor, fontWeight: FontWeight.bold, fontSize: 12),
                            ),
                            const SizedBox(width: 4),
                            Icon(Icons.arrow_drop_down, color: iconColor, size: 18),
                          ],
                        ),
                      ),
                      onSelected: (String code) {
                        ref.read(localeProvider.notifier).setLocale(code);
                      },
                      itemBuilder: (context) => kSupportedLanguageCodes.map((code) {
                        final name = kLanguageNames[code] ?? code.toUpperCase();
                        final isSelected = code == currentLangCode;
                        return PopupMenuItem<String>(
                          value: code,
                          child: Row(
                            children: [
                              Text(
                                name,
                                style: TextStyle(
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                  color: isSelected ? Colors.orange : null,
                                ),
                              ),
                              if (isSelected) ...[
                                const Spacer(),
                                const Icon(Icons.check, size: 18, color: Colors.orange),
                              ],
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // ─── GUEST BANNER ────────────────────────────────────────────
  Widget _buildGuestBanner(BuildContext context, AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.orange.shade800,
            Colors.deepOrange.shade600,
          ],
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1400),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.lock_outline_rounded, color: Colors.white, size: 18),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  l10n.webGuestBannerText,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 16),
              ElevatedButton(
                onPressed: () => LoginDialog.show(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.deepOrange.shade700,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Text(
                  l10n.login,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── BUILD ───────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? const Color(0xFF0A0A0F) : const Color(0xFFF5F6FA);

    return Scaffold(
      backgroundColor: bg,
      appBar: _buildTopAppBar(context, isDark, l10n),
      body: Column(
        children: [
          if (_currentUserId.isEmpty) _buildGuestBanner(context, l10n),
          Expanded(
            child: Row(
              children: [
                // 1. SOL MENÜ (NavigationRail)
                NavigationRail(
                  selectedIndex: 2, // 2 = Tartışmalar / Discussions
                  onDestinationSelected: _onNavigateTab,
                  labelType: NavigationRailLabelType.all,
                  minWidth: 100,
                  destinations: [
                    NavigationRailDestination(
                      icon: const Icon(Icons.home_outlined),
                      selectedIcon: const Icon(Icons.home),
                      label: Text(l10n.homeTab),
                    ),
                    NavigationRailDestination(
                      icon: const Icon(Icons.explore_outlined),
                      selectedIcon: const Icon(Icons.explore),
                      label: Text(l10n.explore),
                    ),
                    NavigationRailDestination(
                      icon: const Icon(Icons.forum_outlined),
                      selectedIcon: const Icon(Icons.forum),
                      label: Text(l10n.discussionTitle),
                    ),
                    NavigationRailDestination(
                      icon: const Icon(Icons.mark_chat_unread_outlined),
                      selectedIcon: const Icon(Icons.mark_chat_unread),
                      label: Text(l10n.messagesTab),
                    ),
                    NavigationRailDestination(
                      icon: const Icon(Icons.edit_note_outlined),
                      selectedIcon: const Icon(Icons.edit_note),
                      label: Text(l10n.writeTab),
                    ),
                    NavigationRailDestination(
                      icon: const Icon(Icons.book_outlined),
                      selectedIcon: const Icon(Icons.book),
                      label: Text(l10n.library),
                    ),
                    NavigationRailDestination(
                      icon: const Icon(Icons.person_outline),
                      selectedIcon: const Icon(Icons.person),
                      label: Text(l10n.profile),
                    ),
                  ],
                ),
                const VerticalDivider(thickness: 1, width: 1),

                // 2. MAIN DISCUSSION DETAIL STREAM & CONTENT
                Expanded(
                  child: StreamBuilder<DocumentSnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection('discussions')
                        .doc(widget.postId)
                        .snapshots(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (!snapshot.hasData || !snapshot.data!.exists) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.forum_outlined, size: 64, color: Colors.grey.withValues(alpha: 0.4)),
                              const SizedBox(height: 16),
                              Text(
                                l10n.discussionDeleted,
                                style: GoogleFonts.outfit(
                                  color: isDark ? Colors.white70 : Colors.black87,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        );
                      }

                      final postDoc = snapshot.data!;
                      final postData = postDoc.data() as Map<String, dynamic>?;
                      _postOwnerId = postData?['authorId'] as String?;

                      final List likes = postData?['likes'] ?? [];
                      final List reposts = postData?['reposts'] ?? [];
                      final bool isLiked = likes.contains(_currentUserId);
                      final bool isReposted = reposts.contains(_currentUserId);
                      final int viewCount = postData?['views'] ?? 0;
                      final int commentCount = postData?['commentCount'] ?? 0;
                      final bool isQuote = postData?['isQuote'] ?? false;
                      final bool isStoryShare = postData?['storyId'] != null;
                      final DateTime postDate = (postData?['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now();

                      final content = (postData?['content'] ?? '') as String;
                      final authorName = (postData?['authorName'] ?? l10n.anonymous) as String;

                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        WebUrlHelper.setDiscussionSeo(
                          title: content.isNotEmpty
                              ? (content.length > 60 ? "${content.substring(0, 57)}..." : content)
                              : "${l10n.discussionTitle} - $authorName",
                          content: content,
                          author: authorName,
                          postId: widget.postId,
                        );
                      });

                      return SingleChildScrollView(
                        controller: _scrollController,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 960),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // ─── MAIN POST CARD ──────────────────
                                _buildMainPostCard(
                                  context: context,
                                  postDoc: postDoc,
                                  postData: postData,
                                  isDark: isDark,
                                  l10n: l10n,
                                  authorName: authorName,
                                  content: content,
                                  postDate: postDate,
                                  viewCount: viewCount,
                                  commentCount: commentCount,
                                  likes: likes,
                                  reposts: reposts,
                                  isLiked: isLiked,
                                  isReposted: isReposted,
                                  isQuote: isQuote,
                                  isStoryShare: isStoryShare,
                                ),

                                const SizedBox(height: 24),

                                // ─── COMMENT COMPOSER (TOP INLINE) ───
                                _buildInlineCommentComposer(isDark, l10n),

                                const SizedBox(height: 24),

                                // ─── COMMENTS THREAD SECTION ─────────
                                _buildCommentsSection(isDark, l10n),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── MAIN POST CARD ──────────────────────────────────────────
  Widget _buildMainPostCard({
    required BuildContext context,
    required DocumentSnapshot postDoc,
    required Map<String, dynamic>? postData,
    required bool isDark,
    required AppLocalizations l10n,
    required String authorName,
    required String content,
    required DateTime postDate,
    required int viewCount,
    required int commentCount,
    required List likes,
    required List reposts,
    required bool isLiked,
    required bool isReposted,
    required bool isQuote,
    required bool isStoryShare,
  }) {
    final cardBg = isDark ? const Color(0xFF161522) : Colors.white;
    final borderColor = isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.06);
    final authorId = postData?['authorId'] ?? '';

    return Container(
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.03),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Author Row
          FutureBuilder<Map<String, dynamic>>(
            initialData: AuthorResolver.getCached(authorId),
            future: AuthorResolver.resolveAuthor(
              authorId: authorId,
              fallbackName: postData?['authorName'],
              fallbackUsername: postData?['authorUsername'],
              fallbackImage: (postData?['authorImage'] ?? postData?['authorPic'] ?? postData?['authorProfilePic'] ?? postData?['userPic'] ?? postData?['photoURL'] ?? postData?['photoUrl'])?.toString(),
              isVerified: postData?['isVerified'],
              isFounder: postData?['isFounder'],
              isPremium: postData?['isPremium'],
            ),
            builder: (context, aSnap) {
              final aInfo = aSnap.data ?? {
                'name': (postData?['authorName'] != null && postData!['authorName'] != 'Anonim' && postData['authorName'] != 'Anonymous') ? postData['authorName'] : l10n.author,
                'username': postData?['authorUsername'] ?? '@okur',
                'image': (postData?['authorImage'] ?? postData?['authorPic'] ?? postData?['userPic'] ?? '')?.toString() ?? '',
                'isVerified': postData?['isVerified'] ?? false,
                'isFounder': postData?['isFounder'] ?? false,
                'isPremium': postData?['isPremium'] ?? false,
              };

              final resolvedAuthorName = aInfo['name'] ?? l10n.author;
              final resolvedAuthorImg = (aInfo['image'] ?? '').toString();
              final resolvedUsername = (aInfo['username'] ?? '').toString();

              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () => _navigateToProfile(authorId),
                    child: AuthorAvatar(
                      name: resolvedAuthorName,
                      imageUrl: resolvedAuthorImg,
                      radius: 26,
                      showName: false,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: GestureDetector(
                                onTap: () => _navigateToProfile(authorId),
                                child: Text(
                                  resolvedAuthorName,
                                  style: GoogleFonts.outfit(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color: isDark ? Colors.white : Colors.black87,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            UserBadgeWidget(userData: aInfo, iconSize: 16),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          resolvedUsername.startsWith('@') ? resolvedUsername : "@$resolvedUsername",
                          style: GoogleFonts.outfit(
                            color: Colors.grey[500],
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.more_horiz, color: Colors.grey[500]),
                    onPressed: () => _actions.showMoreOptions(
                      context,
                      postDoc,
                      onDeleteSuccess: () => Navigator.pop(context),
                    ),
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 20),

          // Post Content
          if (content.isNotEmpty)
            SelectableText(
              content,
              style: GoogleFonts.outfit(
                fontSize: 19,
                height: 1.6,
                color: isDark ? Colors.white.withValues(alpha: 0.95) : const Color(0xFF1E293B),
                fontWeight: FontWeight.w400,
              ),
            ),

          // Link Preview
          _buildLinkPreview(context, postData?['linkUrl'] ?? content, isDark),

          // Image Display
          if (postData != null && postData['imageUrl'] != null && postData['imageUrl'].toString().isNotEmpty) ...[
            const SizedBox(height: 18),
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: CachedNetworkImage(
                imageUrl: postData['imageUrl'],
                fit: BoxFit.cover,
                width: double.infinity,
                placeholder: (context, url) => Container(
                  height: 320,
                  color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey[100],
                  child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
                ),
                errorWidget: (context, url, error) => const SizedBox.shrink(),
              ),
            ),
          ],

          // Story Preview
          if (isStoryShare) ...[
            const SizedBox(height: 16),
            _buildStoryPreview(postData!, l10n, isDark),
          ],

          // Quote Preview
          if (isQuote) ...[
            const SizedBox(height: 16),
            _buildQuotePreview(postData!, l10n, isDark),
          ],

          const SizedBox(height: 20),

          // Timestamp & Views Row
          Row(
            children: [
              Text(
                timeago.format(postDate, locale: Localizations.localeOf(context).languageCode),
                style: GoogleFonts.outfit(color: Colors.grey[500], fontSize: 14),
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 8),
                width: 4,
                height: 4,
                decoration: BoxDecoration(color: Colors.grey[500], shape: BoxShape.circle),
              ),
              Icon(Icons.visibility_outlined, size: 16, color: Colors.grey[500]),
              const SizedBox(width: 4),
              Text(
                _formatCount(viewCount),
                style: GoogleFonts.outfit(color: Colors.grey[500], fontSize: 14),
              ),
            ],
          ),

          const SizedBox(height: 16),
          Divider(color: borderColor, height: 1),
          const SizedBox(height: 14),

          // Stats Bar (Counts)
          Row(
            children: [
              _buildStatItem(reposts.length, l10n.repost, isDark),
              const SizedBox(width: 24),
              _buildStatItem(likes.length, l10n.socialLikeNotifTitle, isDark),
              const SizedBox(width: 24),
              _buildStatItem(commentCount, l10n.discussionDetailTitle, isDark),
            ],
          ),

          const SizedBox(height: 14),
          Divider(color: borderColor, height: 1),
          const SizedBox(height: 12),

          // Actions Bar (Like, Repost, Reply, Share)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildActionButton(
                icon: Icons.chat_bubble_outline_rounded,
                label: l10n.reply,
                isDark: isDark,
                onTap: () {
                  _commentFocusNode.requestFocus();
                },
              ),
              _buildActionButton(
                icon: isReposted ? Icons.repeat_on_rounded : Icons.repeat_rounded,
                label: l10n.repost,
                isDark: isDark,
                color: isReposted ? const Color(0xFF00B894) : null,
                onTap: () => _actions.showRepostOptions(context, postDoc),
              ),
              _buildActionButton(
                icon: isLiked ? Icons.favorite_rounded : Icons.favorite_outline_rounded,
                label: "${likes.length}",
                isDark: isDark,
                color: isLiked ? const Color(0xFFFF6B6B) : null,
                onTap: () async {
                  if (_currentUserId.isEmpty) {
                    LoginDialog.show(context);
                    return;
                  }
                  if (!isLiked) {
                    final userDoc = await FirebaseFirestore.instance.collection('users').doc(_currentUserId).get();
                    final myName = userDoc.data()?['name'] ?? l10n.defaultUserName;
                    final snippet = content.length > 30 ? "${content.substring(0, 30)}..." : content;
                    await _service.toggleLike(
                      postId: widget.postId,
                      postOwnerId: _postOwnerId ?? "",
                      isLiked: false,
                      notificationTitle: l10n.socialLikeNotifTitle,
                      notificationBody: l10n.socialLikeNotifBody(myName, snippet),
                    );
                  } else {
                    await _service.toggleLike(
                      postId: widget.postId,
                      postOwnerId: _postOwnerId ?? "",
                      isLiked: true,
                    );
                  }
                },
              ),
              _buildActionButton(
                icon: Icons.link_rounded,
                label: l10n.baglantiyiKopyala,
                isDark: isDark,
                onTap: _copyPostLink,
              ),
              _buildActionButton(
                icon: Icons.share_outlined,
                label: l10n.share,
                isDark: isDark,
                onTap: () => SharePlus.instance.share(ShareParams(text: l10n.shareText(content))),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ─── INLINE COMMENT COMPOSER ─────────────────────────────────
  Widget _buildInlineCommentComposer(bool isDark, AppLocalizations l10n) {
    final cardBg = isDark ? const Color(0xFF161522) : Colors.white;
    final borderColor = isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.06);

    return Container(
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.02),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Reply to indicator
          if (_replyToUserName != null)
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.orange.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.orange.withValues(alpha: 0.3)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.reply_rounded, size: 16, color: Colors.orange),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.replyingTo(_replyToUserName!),
                      style: GoogleFonts.outfit(
                        color: Colors.orange,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  InkWell(
                    onTap: () => setState(() {
                      _replyToCommentId = null;
                      _replyToUserName = null;
                      _replyToAuthorId = null;
                    }),
                    child: const Icon(Icons.close_rounded, size: 18, color: Colors.orange),
                  ),
                ],
              ),
            ),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              StreamBuilder<DocumentSnapshot>(
                stream: _currentUserId.isEmpty
                    ? null
                    : FirebaseFirestore.instance.collection('users').doc(_currentUserId).snapshots(),
                builder: (ctx, snap) {
                  final curData = snap.data?.data() as Map<String, dynamic>?;
                  final photo = (curData?['profilePic'] ??
                          curData?['photoURL'] ??
                          curData?['photoUrl'] ??
                          curData?['profileImageUrl'] ??
                          curData?['avatarUrl'] ??
                          curData?['avatar'] ??
                          FirebaseAuth.instance.currentUser?.photoURL ??
                          '')
                      .toString()
                      .trim();
                  final myName = (curData?['name'] ?? curData?['displayName'] ?? curData?['username'] ?? '').toString();
                  return AuthorAvatar(
                    name: myName,
                    imageUrl: photo,
                    radius: 20,
                    showName: false,
                  );
                },
              ),
              const SizedBox(width: 16),
              Expanded(
                child: TextField(
                  controller: _commentController,
                  focusNode: _commentFocusNode,
                  maxLines: 5,
                  minLines: 2,
                  style: GoogleFonts.outfit(
                    fontSize: 15,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                  decoration: InputDecoration(
                    hintText: _replyToUserName != null ? l10n.hintReply : l10n.hintComment,
                    hintStyle: GoogleFonts.outfit(color: Colors.grey[500], fontSize: 15),
                    filled: true,
                    fillColor: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.grey.withValues(alpha: 0.06),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.all(16),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton.icon(
                onPressed: _hasCommentText ? _handleSendComment : null,
                icon: _isSendingComment
                    ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : const Icon(Icons.send_rounded, size: 18),
                label: Text(
                  _replyToUserName != null ? l10n.reply : l10n.commentAction,
                  style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 2,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ─── COMMENTS LIST SECTION ───────────────────────────────────
  Widget _buildCommentsSection(bool isDark, AppLocalizations l10n) {
    return StreamBuilder<QuerySnapshot>(
      stream: _service.getComments(widget.postId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: Padding(padding: EdgeInsets.all(32), child: CircularProgressIndicator()));
        }
        final comments = snapshot.data?.docs ?? [];
        if (comments.isEmpty) {
          return Container(
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF161522) : Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.06),
              ),
            ),
            child: Center(
              child: Column(
                children: [
                  Icon(Icons.chat_bubble_outline_rounded, size: 48, color: Colors.grey.withValues(alpha: 0.4)),
                  const SizedBox(height: 12),
                  Text(
                    l10n.noComments,
                    style: GoogleFonts.outfit(color: Colors.grey[500], fontSize: 16),
                  ),
                ],
              ),
            ),
          );
        }

        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: comments.length,
          separatorBuilder: (c, i) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final commentDoc = comments[index];
            final commentData = commentDoc.data() as Map<String, dynamic>;
            final List commentLikes = commentData['likes'] ?? [];
            final bool isCommentLiked = commentLikes.contains(_currentUserId);
            final int replyCount = commentData['replyCount'] ?? 0;
            final DateTime commentDate = (commentData['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now();

            return _buildCommentTile(
              commentDoc: commentDoc,
              commentData: commentData,
              commentLikes: commentLikes,
              isCommentLiked: isCommentLiked,
              replyCount: replyCount,
              commentDate: commentDate,
              isDark: isDark,
              l10n: l10n,
            );
          },
        );
      },
    );
  }

  // ─── COMMENT TILE ────────────────────────────────────────────
  Widget _buildCommentTile({
    required DocumentSnapshot commentDoc,
    required Map<String, dynamic> commentData,
    required List commentLikes,
    required bool isCommentLiked,
    required int replyCount,
    required DateTime commentDate,
    required bool isDark,
    required AppLocalizations l10n,
  }) {
    final cardBg = isDark ? const Color(0xFF161522) : Colors.white;
    final borderColor = isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.06);
    final authorId = commentData['authorId'] ?? '';
    final rawName = commentData['authorName']?.toString().trim() ?? '';
    final rawUserName = commentData['userName']?.toString().trim() ?? '';
    final rawAuthorUsername = commentData['authorUsername']?.toString().trim() ?? '';
    final authorName = (rawName.isNotEmpty && rawName.toLowerCase() != 'user' && rawName.toLowerCase() != 'users')
        ? rawName
        : (rawUserName.isNotEmpty && rawUserName.toLowerCase() != 'user' && rawUserName.toLowerCase() != 'users')
            ? rawUserName
            : (rawAuthorUsername.isNotEmpty && rawAuthorUsername != '@new_user')
                ? rawAuthorUsername.replaceAll('@', '')
                : l10n.anonymous;
    final authorImg = (commentData['authorImage'] ??
            commentData['authorPic'] ??
            commentData['userPic'] ??
            commentData['photoURL'] ??
            commentData['photoUrl'] ??
            '')
        .toString();

    return Container(
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FutureBuilder<Map<String, dynamic>>(
            initialData: AuthorResolver.getCached(authorId),
            future: AuthorResolver.resolveAuthor(
              authorId: authorId,
              fallbackName: rawName.isNotEmpty ? rawName : (rawUserName.isNotEmpty ? rawUserName : null),
              fallbackUsername: rawAuthorUsername,
              fallbackImage: authorImg,
              isVerified: commentData['isVerified'],
              isFounder: commentData['isFounder'],
              isPremium: commentData['isPremium'],
            ),
            builder: (context, cSnap) {
              final cInfo = cSnap.data ?? {
                'name': authorName,
                'username': rawAuthorUsername,
                'image': authorImg,
                'isVerified': commentData['isVerified'] ?? false,
                'isFounder': commentData['isFounder'] ?? false,
                'isPremium': commentData['isPremium'] ?? false,
              };

              final resolvedCName = cInfo['name'] ?? authorName;
              final resolvedCImg = (cInfo['image'] ?? '').toString();

              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () => _navigateToProfile(authorId),
                    child: AuthorAvatar(
                      name: resolvedCName,
                      imageUrl: resolvedCImg,
                      radius: 18,
                      showName: false,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Row(
                      children: [
                        Flexible(
                          child: GestureDetector(
                            onTap: () => _navigateToProfile(authorId),
                            child: Text(
                              resolvedCName,
                              style: GoogleFonts.outfit(
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                                color: isDark ? Colors.white : Colors.black87,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        UserBadgeWidget(userData: cInfo, iconSize: 13),
                        const SizedBox(width: 8),
                        Text(
                          "· ${timeago.format(commentDate, locale: Localizations.localeOf(context).languageCode)}",
                          style: GoogleFonts.outfit(color: Colors.grey[500], fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  if (_currentUserId == authorId)
                    IconButton(
                      icon: const Icon(Icons.delete_outline_rounded, size: 18, color: Colors.grey),
                      tooltip: l10n.yorumuSil,
                      onPressed: () => _showDeleteCommentDialog(commentDoc.id, l10n),
                    ),
                ],
              );
            },
          ),

          const SizedBox(height: 10),

          Padding(
            padding: const EdgeInsets.only(left: 48),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SelectableText(
                  commentData['content'] ?? "",
                  style: GoogleFonts.outfit(
                    fontSize: 15.5,
                    height: 1.5,
                    color: isDark ? Colors.white.withValues(alpha: 0.9) : const Color(0xFF334155),
                  ),
                ),
                const SizedBox(height: 12),

                // Comment Actions Row
                Row(
                  children: [
                    _buildCommentActionButton(
                      icon: Icons.reply_rounded,
                      label: l10n.reply,
                      isDark: isDark,
                      onTap: () {
                        setState(() {
                          _replyToCommentId = commentDoc.id;
                          _replyToUserName = authorName;
                          _replyToAuthorId = authorId;
                        });
                        _commentFocusNode.requestFocus();
                      },
                    ),
                    const SizedBox(width: 24),
                    _buildCommentActionButton(
                      icon: isCommentLiked ? Icons.favorite_rounded : Icons.favorite_outline_rounded,
                      label: commentLikes.isNotEmpty ? commentLikes.length.toString() : '',
                      isDark: isDark,
                      color: isCommentLiked ? const Color(0xFFFF6B6B) : null,
                      onTap: () async {
                        if (_currentUserId.isEmpty) {
                          LoginDialog.show(context);
                          return;
                        }
                        String? notifTitle;
                        String? notifBody;
                        if (!isCommentLiked) {
                          final userDoc = await FirebaseFirestore.instance.collection('users').doc(_currentUserId).get();
                          final myName = userDoc.data()?['name'] ?? l10n.defaultUserName;
                          notifTitle = l10n.socialLikeNotifTitle;
                          notifBody = l10n.socialLikeNotifBody(myName, commentData['content'] ?? "");
                        }
                        await _service.toggleCommentLike(
                          widget.postId,
                          commentDoc.id,
                          authorId,
                          isCommentLiked,
                          notificationTitle: notifTitle,
                          notificationBody: notifBody,
                        );
                      },
                    ),
                  ],
                ),

                // Nested Replies Stream
                if (replyCount > 0) ...[
                  const SizedBox(height: 14),
                  _buildRepliesSection(commentDoc.id, isDark, l10n),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── REPLIES SECTION ─────────────────────────────────────────
  Widget _buildRepliesSection(String commentId, bool isDark, AppLocalizations l10n) {
    return StreamBuilder<QuerySnapshot>(
      stream: _service.getReplies(widget.postId, commentId),
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) return const SizedBox.shrink();
        final replies = snapshot.data!.docs;

        return Container(
          margin: const EdgeInsets.only(top: 8),
          padding: const EdgeInsets.only(left: 14),
          decoration: BoxDecoration(
            border: Border(
              left: BorderSide(
                color: Colors.orange.withValues(alpha: 0.3),
                width: 2,
              ),
            ),
          ),
          child: Column(
            children: replies.map((replyDoc) {
              final replyData = replyDoc.data() as Map<String, dynamic>;
              final rLikes = replyData['likes'] ?? [];
              final isRLiked = rLikes.contains(_currentUserId);
              final rDate = (replyData['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now();
              final rAuthorId = replyData['authorId'] ?? '';
              final rawRName = replyData['authorName']?.toString().trim() ?? '';
              final rawRUserName = replyData['userName']?.toString().trim() ?? '';
              final rawRAuthorUsername = replyData['authorUsername']?.toString().trim() ?? '';
              final rAuthorName = (rawRName.isNotEmpty && rawRName.toLowerCase() != 'user' && rawRName.toLowerCase() != 'users')
                  ? rawRName
                  : (rawRUserName.isNotEmpty && rawRUserName.toLowerCase() != 'user' && rawRUserName.toLowerCase() != 'users')
                      ? rawRUserName
                      : (rawRAuthorUsername.isNotEmpty && rawRAuthorUsername != '@new_user')
                          ? rawRAuthorUsername.replaceAll('@', '')
                          : l10n.anonymous;
              final rAuthorImg = (replyData['authorImage'] ??
                      replyData['authorPic'] ??
                      replyData['userPic'] ??
                      replyData['photoURL'] ??
                      replyData['photoUrl'] ??
                      '')
                  .toString();

              return FutureBuilder<Map<String, dynamic>>(
                initialData: AuthorResolver.getCached(rAuthorId),
                future: AuthorResolver.resolveAuthor(
                  authorId: rAuthorId,
                  fallbackName: rawRName.isNotEmpty ? rawRName : (rawRUserName.isNotEmpty ? rawRUserName : null),
                  fallbackUsername: rawRAuthorUsername.isNotEmpty ? rawRAuthorUsername : null,
                  fallbackImage: rAuthorImg.isNotEmpty ? rAuthorImg : null,
                ),
                builder: (context, authorSnap) {
                  final resolved = authorSnap.data ?? {
                    'name': rAuthorName,
                    'username': rawRAuthorUsername,
                    'image': rAuthorImg,
                  };
                  final String resolvedName = resolved['name'] ?? rAuthorName;
                  final String resolvedAvatar = resolved['image'] ?? rAuthorImg;

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () => _navigateToProfile(rAuthorId),
                          child: AuthorAvatar(
                            name: resolvedName,
                            imageUrl: resolvedAvatar,
                            radius: 14,
                            showName: false,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                    child: GestureDetector(
                                      onTap: () => _navigateToProfile(rAuthorId),
                                      child: Text(
                                        resolvedName,
                                        style: GoogleFonts.outfit(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 13.5,
                                          color: isDark ? Colors.white : Colors.black87,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                  UserBadgeWidget(
                                    userData: resolved,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    "· ${timeago.format(rDate, locale: Localizations.localeOf(context).languageCode)}",
                                    style: GoogleFonts.outfit(color: Colors.grey[500], fontSize: 12),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 3),
                              SelectableText(
                                replyData['content'] ?? "",
                                style: GoogleFonts.outfit(
                                  fontSize: 14,
                                  color: isDark ? Colors.white.withValues(alpha: 0.85) : Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            isRLiked ? Icons.favorite_rounded : Icons.favorite_outline_rounded,
                            size: 16,
                            color: isRLiked ? const Color(0xFFFF6B6B) : Colors.grey,
                          ),
                          onPressed: () => _toggleReplyLike(commentId, replyDoc.id, isRLiked),
                        ),
                      ],
                    ),
                  );
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }

  // ─── PREVIEWS & HELPER WIDGETS ───────────────────────────────
  Widget _buildStoryPreview(Map<String, dynamic> data, AppLocalizations l10n, bool isDark) {
    return InkWell(
      onTap: () {
        final sid = data['storyId'] ?? "";
        if (sid.isNotEmpty) {
          WebUrlHelper.setUrl('/story?id=$sid');
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (c) => WebStoryDetailScreen(
                storyId: sid,
                storyTitle: data['storyTitle'] ?? "",
                imageUrl: data['storyCover'] ?? "",
              ),
            ),
          ).then((_) {
            WebUrlHelper.replaceUrl('/discussions?id=${widget.postId}');
          });
        }
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? Colors.white.withValues(alpha: 0.12) : Colors.grey.withValues(alpha: 0.2),
          ),
          color: isDark ? Colors.white.withValues(alpha: 0.03) : Colors.grey.withValues(alpha: 0.04),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(left: Radius.circular(15)),
              child: CachedNetworkImage(
                imageUrl: data['storyCover'] ?? "",
                width: 80,
                height: 110,
                fit: BoxFit.cover,
                errorWidget: (c, u, e) => Container(
                  width: 80,
                  height: 110,
                  color: Colors.grey[300],
                  child: const Icon(Icons.book, color: Colors.grey),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data['storyTitle'] ?? l10n.unknown,
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      data['storyAuthor'] ?? l10n.anonymous,
                      style: GoogleFonts.outfit(fontSize: 13, color: Colors.grey[500]),
                    ),
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(right: 16),
              child: Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuotePreview(Map<String, dynamic> data, AppLocalizations l10n, bool isDark) {
    return InkWell(
      onTap: () {
        final originalId = data['originalPostId'];
        if (originalId != null && originalId.isNotEmpty) {
          WebUrlHelper.setUrl('/discussions?id=$originalId');
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (c) => WebDiscussionDetailScreen(postId: originalId),
            ),
          ).then((_) {
            WebUrlHelper.replaceUrl('/discussions?id=${widget.postId}');
          });
        }
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? Colors.white.withValues(alpha: 0.12) : Colors.grey.withValues(alpha: 0.2),
          ),
          color: isDark ? Colors.white.withValues(alpha: 0.03) : Colors.grey.withValues(alpha: 0.04),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 12,
                  backgroundImage: CachedNetworkImageProvider(
                    data['originalAuthorImage'] ?? "https://picsum.photos/50",
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  data['originalAuthorName'] ?? l10n.anonymous,
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  "@${data['originalAuthorUsername']?.replaceAll('@', '') ?? ''}",
                  style: GoogleFonts.outfit(color: Colors.grey[500], fontSize: 13),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              data['originalContent'] ?? "",
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.outfit(
                fontSize: 15,
                height: 1.5,
                color: isDark ? Colors.white.withValues(alpha: 0.85) : Colors.black87,
              ),
            ),
          ],
        ),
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
        padding: const EdgeInsets.only(top: 14),
        child: AnyLinkPreview(
          link: url,
          displayDirection: UIDirection.uiDirectionVertical,
          bodyMaxLines: 3,
          borderRadius: 14,
          removeElevation: true,
          boxShadow: const [],
          backgroundColor: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey.withValues(alpha: 0.05),
          titleStyle: GoogleFonts.outfit(
            color: isDark ? Colors.white : Colors.black87,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
          bodyStyle: GoogleFonts.outfit(color: Colors.grey[500], fontSize: 13),
          placeholderWidget: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
          ),
          errorWidget: InkWell(
            onTap: () => launchUrl(Uri.parse(url.startsWith('http') ? url : 'https://$url')),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: isDark ? Colors.white12 : Colors.grey.withValues(alpha: 0.2)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white.withValues(alpha: 0.1) : Colors.grey.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(Icons.link_rounded, color: isDark ? Colors.white54 : Colors.grey, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          Uri.tryParse(url)?.host ?? url,
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(url, style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey[500]), maxLines: 1, overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                  Icon(Icons.open_in_new, size: 18, color: Colors.grey[400]),
                ],
              ),
            ),
          ),
        ),
      );
    }
    return const SizedBox.shrink();
  }

  Widget _buildStatItem(int count, String label, bool isDark) {
    if (count == 0) return const SizedBox.shrink();
    return Row(
      children: [
        Text(
          _formatCount(count),
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.bold,
            fontSize: 15,
            color: isDark ? Colors.white : Colors.black87,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: GoogleFonts.outfit(color: Colors.grey[500], fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required bool isDark,
    Color? color,
    VoidCallback? onTap,
  }) {
    final effectiveColor = color ?? (isDark ? Colors.grey[400] : Colors.grey[600]);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 20, color: effectiveColor),
            if (label.isNotEmpty) ...[
              const SizedBox(width: 8),
              Text(
                label,
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: effectiveColor,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildCommentActionButton({
    required IconData icon,
    required String label,
    required bool isDark,
    Color? color,
    VoidCallback? onTap,
  }) {
    final effectiveColor = color ?? (isDark ? Colors.grey[400] : Colors.grey[600]);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: effectiveColor),
            if (label.isNotEmpty) ...[
              const SizedBox(width: 6),
              Text(
                label,
                style: GoogleFonts.outfit(fontSize: 13, color: effectiveColor, fontWeight: FontWeight.w500),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showDeleteCommentDialog(String commentId, AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.yorumuSil, style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
        content: Text(
          l10n.buYorumuSilmekIstediginize,
          style: GoogleFonts.outfit(),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel, style: GoogleFonts.outfit()),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
            onPressed: () async {
              Navigator.pop(ctx);
              await _deleteComment(commentId);
            },
            child: Text(l10n.deleteAction, style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) return "${(count / 1000000).toStringAsFixed(1)}M";
    if (count >= 1000) return "${(count / 1000).toStringAsFixed(1)}K";
    return count.toString();
  }
}
