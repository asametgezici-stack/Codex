import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:google_fonts/google_fonts.dart';

import '../services/discussion_service.dart';
import '../widgets/discussion/feed_tab.dart';
import '../widgets/discussion/discussion_search_delegate.dart';
import '../widgets/discussion/create_post_sheet.dart';
import '../widgets/discussion/discussion_actions.dart';
import '../widgets/author_avatar.dart';
import '../theme/app_theme.dart';
import 'discussion_detail_screen.dart';
import 'public_profile_screen.dart';
import 'story_detail_screen.dart';
import 'profile_screen.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class DiscussionScreen extends ConsumerStatefulWidget {
  const DiscussionScreen({super.key});

  @override
  ConsumerState<DiscussionScreen> createState() => _DiscussionScreenState();
}

class _DiscussionScreenState extends ConsumerState<DiscussionScreen> {
  final DiscussionService _service = DiscussionService();
  final DiscussionActions _actions = DiscussionActions();
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

  String _selectedCategory = 'all';

  /// Category data matching the web design's sidebar categories
  List<Map<String, dynamic>> get _filterCategories => [
        {'id': 'all', 'icon': Icons.auto_awesome_rounded},
        {'id': 'popular', 'icon': Icons.local_fire_department_rounded},
        {'id': 'following', 'icon': Icons.people_outline_rounded},
        {'id': 'my_posts', 'icon': Icons.person_rounded},
        {'id': 'Kitap Kulübü', 'icon': Icons.menu_book_rounded},
        {'id': 'Yazarlık Tavsiyeleri', 'icon': Icons.edit_note_rounded},
        {'id': 'Karakter Analizi', 'icon': Icons.psychology_rounded},
        {'id': 'Teori & İnceleme', 'icon': Icons.lightbulb_outline_rounded},
        {'id': 'Evren Tasarımı', 'icon': Icons.palette_outlined},
        {'id': 'Sesli Hikayeler', 'icon': Icons.headphones_rounded},
      ];

  String _getCategoryLabel(String id, AppLocalizations l10n) {
    switch (id) {
      case 'all':
        return l10n.localeName == 'tr' ? 'Sizin İçin' : 'For You';
      case 'popular':
        return l10n.populerVeTrend;
      case 'following':
        return l10n.localeName == 'tr' ? 'Takip Edilenler' : 'Following';
      case 'my_posts':
        return l10n.benimBasliklarim;
      case 'Kitap Kulübü':
        return l10n.kitapKulubu;
      case 'Yazarlık Tavsiyeleri':
        return l10n.yazarlikTavsiyeleri;
      case 'Karakter Analizi':
        return l10n.karakterAnalizi;
      case 'Teori & İnceleme':
        return l10n.teoriVeInceleme;
      case 'Evren Tasarımı':
        return l10n.evrenTasarimi;
      case 'Sesli Hikayeler':
        return l10n.sesliHikayeler;
      default:
        return id;
    }
  }

  void _showCreatePostDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => const CreatePostSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardBg = isDark ? AppTheme.darkSurface : Colors.white;
    final borderColor = isDark
        ? Colors.white.withValues(alpha: 0.08)
        : Colors.black.withValues(alpha: 0.06);

    return Scaffold(
      backgroundColor: isDark ? AppTheme.darkBackground : Colors.grey[50],
      body: NestedScrollView(
        floatHeaderSlivers: true,
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            SliverAppBar(
              floating: true,
              snap: true,
              pinned: false,
              elevation: 0,
              backgroundColor: isDark ? AppTheme.darkBackground : Colors.white,
              surfaceTintColor: Colors.transparent,
              automaticallyImplyLeading: false,
              titleSpacing: 16,
              title: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFF8A00), Color(0xFFFF5E00)],
                      ),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFF8A00).withValues(alpha: 0.35),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Icon(Icons.forum_rounded, color: Colors.white, size: 17),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    l10n.discussionTitle,
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.w800,
                      fontSize: 20,
                      letterSpacing: -0.3,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                ],
              ),
              actions: [
                Container(
                  margin: const EdgeInsets.only(right: 8),
                  decoration: BoxDecoration(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.08)
                        : Colors.grey.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isDark ? Colors.white12 : Colors.black.withValues(alpha: 0.05),
                    ),
                  ),
                  child: IconButton(
                    icon: Icon(
                      Icons.search_rounded,
                      color: isDark ? Colors.white70 : Colors.black87,
                      size: 20,
                    ),
                    onPressed: () => showSearch(
                      context: context,
                      delegate: DiscussionSearchDelegate(
                        service: _service,
                        searchHint: l10n.searchBook,
                      ),
                    ),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(right: 14),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFF8A00), Color(0xFFFF5E00)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFF8A00).withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.edit_note_rounded, color: Colors.white, size: 20),
                    onPressed: _showCreatePostDialog,
                  ),
                ),
              ],
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(46),
                child: _buildCategoryChipStrip(l10n, isDark),
              ),
            ),
            SliverToBoxAdapter(
              child: _buildInlineComposer(l10n, isDark, cardBg, borderColor),
            ),
          ];
        },
        body: _buildFeed(l10n, isDark),
      ),
      floatingActionButton: Padding(
        padding:
            EdgeInsets.only(bottom: 85 + MediaQuery.of(context).padding.bottom),
        child: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFFF8A00), Color(0xFFFF5E00)],
            ),
            borderRadius: BorderRadius.circular(26),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFF8A00).withValues(alpha: 0.4),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(26),
              onTap: _showCreatePostDialog,
              child: const Icon(
                Icons.edit_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  // â”€â”€â”€ CATEGORY CHIP STRIP (replaces TabBar) â”€â”€â”€
  // ─── CATEGORY CHIP STRIP (collapsible bottom in SliverAppBar) ───
  Widget _buildCategoryChipStrip(AppLocalizations l10n, bool isDark) {
    return Container(
      height: 46,
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkBackground : Colors.white,
        border: Border(
          bottom: BorderSide(
            color: isDark
                ? Colors.white.withValues(alpha: 0.06)
                : Colors.grey.withValues(alpha: 0.12),
          ),
        ),
      ),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        itemCount: _filterCategories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final cat = _filterCategories[index];
          final isSelected = _selectedCategory == cat['id'];
          final label = _getCategoryLabel(cat['id'] as String, l10n);

          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = cat['id'] as String),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOutCubic,
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 5),
              decoration: BoxDecoration(
                gradient: isSelected
                    ? const LinearGradient(
                        colors: [Color(0xFFFF8A00), Color(0xFFFF5E00)],
                      )
                    : null,
                color: isSelected
                    ? null
                    : (isDark
                        ? Colors.white.withValues(alpha: 0.05)
                        : Colors.grey.withValues(alpha: 0.08)),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: isSelected
                      ? Colors.transparent
                      : (isDark
                          ? Colors.white.withValues(alpha: 0.08)
                          : Colors.grey.withValues(alpha: 0.18)),
                  width: 0.8,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: Colors.orange.withValues(alpha: 0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ]
                    : null,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    cat['icon'] as IconData,
                    size: 14,
                    color: isSelected
                        ? Colors.white
                        : (isDark ? Colors.grey[400] : Colors.grey[600]),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    label,
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.w500,
                      color: isSelected
                          ? Colors.white
                          : (isDark ? Colors.grey[300] : Colors.grey[700]),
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

  // ─── COMPACT INLINE COMPOSER (collapsible SliverToBoxAdapter) ───
  Widget _buildInlineComposer(
    AppLocalizations l10n,
    bool isDark,
    Color cardBg,
    Color borderColor,
  ) {
    final user = FirebaseAuth.instance.currentUser;
    return GestureDetector(
      onTap: _showCreatePostDialog,
      child: Container(
        margin: const EdgeInsets.fromLTRB(14, 8, 14, 4),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF131322) : Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: borderColor),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            AuthorAvatar(
              imageUrl: user?.photoURL ?? '',
              name: user?.displayName ?? 'Okur',
              radius: 15,
              showName: false,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                l10n.discussionPlaceholder,
                style: GoogleFonts.outfit(
                  color: isDark ? Colors.white38 : Colors.grey[500],
                  fontSize: 12.5,
                  fontWeight: FontWeight.w400,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: const Color(0xFFFF9800).withValues(alpha: isDark ? 0.2 : 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.add_rounded,
                color: Color(0xFFFF9800),
                size: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── FEED BUILDER ───
  Widget _buildFeed(AppLocalizations l10n, bool isDark) {
    return FeedTab(
      key: ValueKey(_selectedCategory),
      feedType: _selectedCategory,
      isNested: true,
      shrinkWrap: false,
      fetchFunction: ({DocumentSnapshot? lastDoc, String? category}) {
        if (_selectedCategory == 'popular') {
          return _service.getPopularPosts(lastDoc: lastDoc);
        } else if (_selectedCategory == 'following') {
          return _service.getFollowingPosts(lastDoc: lastDoc);
        } else if (_selectedCategory == 'my_posts') {
          return _service.getUserPosts(userId: currentUserId, lastDoc: lastDoc);
        } else if (_selectedCategory == 'all') {
          return _service.getForYouDiscussions(lastDoc: lastDoc);
        } else {
          return _service.getDiscoveryPosts(
              lastDoc: lastDoc, category: _selectedCategory);
        }
      },
      onNavigateToDetail: (postId) => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => DiscussionDetailScreen(postId: postId),
        ),
      ),
      onNavigateToProfile: _navigateToProfile,
      onNavigateToStory: (sid, title, img) => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => StoryDetailScreen(
            storyId: sid,
            storyTitle: title,
            imageUrl: img,
          ),
        ),
      ),
      onShowRepostOptions: _actions.showRepostOptions,
      onShowMoreOptions: _actions.showMoreOptions,
    );
  }

  void _navigateToProfile(String userId) async {
    if (userId == currentUserId) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProfileScreen(
            isDarkMode: Theme.of(context).brightness == Brightness.dark,
            toggleTheme: () {},
          ),
        ),
      );
    } else {
      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .get();
      List blockedUsers = List.from(userDoc.data()?['blockedUsers'] ?? []);
      if (blockedUsers.contains(userId)) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content:
                  Text(AppLocalizations.of(context)!.userBlockedDescription),
            ),
          );
        }
        return;
      }
      if (mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PublicProfileScreen(userId: userId),
          ),
        );
      }
    }
  }
}
