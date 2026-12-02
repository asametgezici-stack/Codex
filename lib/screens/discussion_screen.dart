import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../services/discussion_service.dart';
import '../widgets/discussion/feed_tab.dart';
import '../widgets/discussion/discussion_search_delegate.dart';
import '../widgets/discussion/create_post_sheet.dart';
import '../widgets/discussion/discussion_actions.dart';
import '../widgets/author_avatar.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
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
    final t = context.folio;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      body: NestedScrollView(
        floatHeaderSlivers: true,
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            SliverAppBar(
              floating: true,
              snap: true,
              pinned: false,
              elevation: 0,
              backgroundColor: t.bgCanvas,
              surfaceTintColor: Colors.transparent,
              automaticallyImplyLeading: false,
              titleSpacing: 16,
              title: Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: t.contrastBlock,
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.innerRadius + 4),
                    ),
                    child: Icon(Icons.forum_rounded,
                        color: t.signalCoral, size: 17),
                  ),
                  const SizedBox(width: 10),
                  Flexible(
                    child: FolioMonoBadge(
                      label: folioUpper(context, l10n.discussionTitle),
                      backgroundColor: t.signalCoral.withValues(alpha: 0.12),
                      textColor: t.signalCoral,
                      borderColor: t.signalCoral.withValues(alpha: 0.28),
                      fontSize: 12.5,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                    ),
                  ),
                ],
              ),
              actions: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Center(
                    child: FolioIconButton(
                      icon: Icons.search_rounded,
                      size: 40,
                      onPressed: () => showSearch(
                        context: context,
                        delegate: DiscussionSearchDelegate(
                          service: _service,
                          searchHint: l10n.searchBook,
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 14),
                  child: Center(
                    child: FolioIconButton(
                      icon: Icons.edit_note_rounded,
                      size: 40,
                      iconColor: Colors.white,
                      backgroundColor: t.signalCoral,
                      borderColor: t.signalCoral,
                      onPressed: _showCreatePostDialog,
                    ),
                  ),
                ),
              ],
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(48),
                child: _buildCategoryChipStrip(l10n),
              ),
            ),
            SliverToBoxAdapter(
              child: _buildInlineComposer(l10n),
            ),
          ];
        },
        body: _buildFeed(l10n, Theme.of(context).brightness == Brightness.dark),
      ),
      floatingActionButton: Padding(
        padding: EdgeInsets.only(
            bottom: 85 + MediaQuery.of(context).padding.bottom),
        child: FloatingActionButton(
          onPressed: _showCreatePostDialog,
          backgroundColor: t.signalCoral,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          ),
          child: const Icon(Icons.edit_rounded, size: 22),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildCategoryChipStrip(AppLocalizations l10n) {
    final t = context.folio;
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: t.bgCanvas,
        border: Border(
          bottom: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
      ),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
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
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: isSelected ? t.contrastBlock : t.surfaceCard,
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius - 2),
                border: Border.all(
                  color: isSelected ? t.contrastBlock : t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    cat['icon'] as IconData,
                    size: 14,
                    color: isSelected ? t.signalCoral : t.inkMuted,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    label,
                    style: FolioTypography.body(
                      fontSize: 12,
                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                      color: isSelected ? t.contrastInk : t.inkPrimary,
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

  Widget _buildInlineComposer(AppLocalizations l10n) {
    final user = FirebaseAuth.instance.currentUser;
    final t = context.folio;
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 6),
      child: FolioBentoCard(
        onTap: _showCreatePostDialog,
        borderRadius: FolioMetrics.outerRadius,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          children: [
            AuthorAvatar(
              imageUrl: user?.photoURL ?? '',
              name: user?.displayName ?? 'Okur',
              radius: 16,
              showName: false,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                l10n.discussionPlaceholder,
                style: FolioTypography.body(
                  color: t.inkMuted,
                  fontSize: 13,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: t.signalCoral.withValues(alpha: 0.14),
                borderRadius:
                    BorderRadius.circular(FolioMetrics.innerRadius + 2),
                border: Border.all(
                  color: t.signalCoral.withValues(alpha: 0.35),
                  width: FolioMetrics.hairline,
                ),
              ),
              child: Icon(
                Icons.add_rounded,
                color: t.signalCoral,
                size: 17,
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
