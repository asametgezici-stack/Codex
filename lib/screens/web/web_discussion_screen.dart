import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../../services/discussion_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common/codex_cached_image.dart';
import '../../widgets/discussion/web_create_discussion_dialog.dart';
import '../../widgets/skeleton/skeleton_loaders.dart';
import '../../widgets/author_avatar.dart';
import '../../widgets/user_badge_widget.dart';
import '../../widgets/web/web_native_ad_widget.dart';
import '../../utils/web_url_helper.dart';
import '../../utils/author_resolver.dart';
import 'discussion/web_discussion_detail_screen.dart';
import 'profile/web_public_profile_screen.dart';
import 'story_detail/web_story_detail_screen.dart';

class WebDiscussionScreen extends StatefulWidget {
  final bool isDarkMode;
  const WebDiscussionScreen({super.key, required this.isDarkMode});

  @override
  State<WebDiscussionScreen> createState() => _WebDiscussionScreenState();
}

class _WebDiscussionScreenState extends State<WebDiscussionScreen> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  final DiscussionService _service = DiscussionService();
  final String _currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

  String _selectedCategory = 'all'; // 'all', 'popular', 'my_posts', or category name
  String _searchQuery = "";
  final TextEditingController _searchController = TextEditingController();
  final ValueNotifier<List<MapEntry<String, int>>> _trendingTagsNotifier =
      ValueNotifier<List<MapEntry<String, int>>>(const []);
  String _lastTrendingSignature = '';

  final List<Map<String, dynamic>> _filterCategories = [
    {'id': 'all', 'name': 'Tüm Tartışmalar', 'icon': Icons.public_rounded},
    {'id': 'popular', 'name': 'Popüler & Trend', 'icon': Icons.local_fire_department_rounded},
    {'id': 'my_posts', 'name': 'Benim Başlıklarım', 'icon': Icons.person_rounded},
    {'id': 'Kitap Kulübü', 'name': 'Kitap Kulübü', 'icon': Icons.menu_book_rounded},
    {'id': 'Yazarlık Tavsiyeleri', 'name': 'Yazarlık Tavsiyeleri', 'icon': Icons.edit_note_rounded},
    {'id': 'Karakter Analizi', 'name': 'Karakter Analizi', 'icon': Icons.psychology_rounded},
    {'id': 'Teori & İnceleme', 'name': 'Teori & İnceleme', 'icon': Icons.lightbulb_outline_rounded},
    {'id': 'Evren Tasarımı', 'name': 'Evren Tasarımı', 'icon': Icons.auto_awesome_rounded},
    {'id': 'Sesli Hikayeler', 'name': 'Sesli Hikayeler', 'icon': Icons.headphones_rounded},
  ];

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _trendingTagsNotifier.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _openCreatePostDialog() {
    WebCreateDiscussionDialog.show(
      context,
      initialCategory: (_selectedCategory != 'all' && _selectedCategory != 'popular' && _selectedCategory != 'my_posts')
          ? _selectedCategory
          : 'Genel',
    ).then((created) {
      if (created == true && mounted) {
        setState(() {});
      }
    });
  }

  void _sharePostUrl(String postId, String title) {
    final url = "${Uri.base.origin}/discussions?id=$postId";
    Clipboard.setData(ClipboardData(text: url));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white, size: 18),
            const SizedBox(width: 8),
            Text(l10n.baglantiPanoyaKopyalandi),
          ],
        ),
        backgroundColor: Colors.orange.shade800,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDarkMode;
    final tokens = CodexTokens.of(context);
    final bg = tokens.bgCanvas;
    final cardBg = tokens.surfaceCard;
    final borderColor = isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.08);
    final textColor = isDark ? Colors.white : Colors.black87;

    return Scaffold(
      backgroundColor: bg,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1440),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final bool showRightSidebar = constraints.maxWidth >= 1150;
              final bool showLeftSidebar = constraints.maxWidth >= 800;

              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ─── LEFT SIDEBAR (Categories, Quick Filters & Stats) ───
                  if (showLeftSidebar)
                    SizedBox(
                      width: 280,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                        decoration: BoxDecoration(
                          color: cardBg,
                          border: Border(right: BorderSide(color: borderColor)),
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Create Post CTA
                              Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [Color(0xFFFF8A00), Color(0xFFFF5E00)],
                                  ),
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.orange.withValues(alpha: 0.35),
                                      blurRadius: 14,
                                      offset: const Offset(0, 6),
                                    ),
                                  ],
                                ),
                                child: ElevatedButton.icon(
                                  onPressed: _openCreatePostDialog,
                                  icon: const Icon(Icons.add_rounded, color: Colors.white, size: 20),
                                  label: Text(
                                    l10n.newDiscussion,
                                    style: GoogleFonts.outfit(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                      letterSpacing: 0.5,
                                      color: Colors.white,
                                    ),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                    padding: const EdgeInsets.symmetric(vertical: 14),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 20),

                              // Search Bar
                              TextField(
                                controller: _searchController,
                                onChanged: (val) => setState(() => _searchQuery = val.trim().toLowerCase()),
                                decoration: InputDecoration(
                                  hintText: l10n.searchDiscussionsHint,
                                  hintStyle: TextStyle(fontSize: 13, color: isDark ? Colors.grey[500] : Colors.grey[400]),
                                  prefixIcon: const Icon(Icons.search_rounded, size: 20),
                                  suffixIcon: _searchQuery.isNotEmpty
                                      ? IconButton(
                                          icon: const Icon(Icons.clear, size: 16),
                                          onPressed: () {
                                            _searchController.clear();
                                            setState(() => _searchQuery = "");
                                          },
                                        )
                                      : null,
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
                                  filled: true,
                                  fillColor: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey.withValues(alpha: 0.08),
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                                ),
                              ),
                              const SizedBox(height: 24),

                              // Categories Section
                              Text(
                                l10n.kategorilerVeKanallar,
                                style: GoogleFonts.outfit(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.orange,
                                  letterSpacing: 1.2,
                                ),
                              ),
                              const SizedBox(height: 10),
                              ..._filterCategories.map((cat) {
                                final isSelected = _selectedCategory == cat['id'];
                                return Container(
                                  margin: const EdgeInsets.only(bottom: 4),
                                  child: Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      borderRadius: BorderRadius.circular(12),
                                      onTap: () => setState(() => _selectedCategory = cat['id'] as String),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                        decoration: BoxDecoration(
                                          color: isSelected ? Colors.orange.withValues(alpha: 0.14) : Colors.transparent,
                                          borderRadius: BorderRadius.circular(12),
                                          border: Border.all(
                                            color: isSelected ? Colors.orange.withValues(alpha: 0.3) : Colors.transparent,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            Icon(
                                              cat['icon'] as IconData,
                                              size: 18,
                                              color: isSelected ? Colors.orange : (isDark ? Colors.grey[400] : Colors.grey[600]),
                                            ),
                                            const SizedBox(width: 10),
                                            Expanded(
                                              child: Text(
                                                cat['name'] as String,
                                                style: GoogleFonts.outfit(
                                                  fontSize: 13,
                                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                                                  color: isSelected ? Colors.orange : textColor,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }),

                              const SizedBox(height: 20),
                              const Divider(),
                              const SizedBox(height: 10),

                              // Sidebar Native Ad
                              const WebNativeAdWidget.sidebar(),
                            ],
                          ),
                        ),
                      ),
                    ),

                  // ─── CENTER COLUMN (Main Feed Timeline) ───
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 820),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Inline Composer Banner (Hero Card)
                              _buildInlineComposer(context, isDark, cardBg, borderColor, l10n),
                              const SizedBox(height: 20),

                              // Feed Header & Active Filter Strip
                              Row(
                                children: [
                                  Text(
                                    _getCategoryTitle(l10n),
                                    style: GoogleFonts.outfit(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                      color: textColor,
                                    ),
                                  ),
                                  const Spacer(),
                                  IconButton(
                                    icon: const Icon(Icons.refresh_rounded, size: 20),
                                    tooltip: l10n.yenile,
                                    onPressed: () => setState(() {}),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),

                              // Discussions Stream
                              _buildDiscussionsStream(isDark, cardBg, borderColor, textColor, l10n),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  // ─── RIGHT SIDEBAR (Spotlight, Trending & Guidelines) ───
                  if (showRightSidebar)
                    SizedBox(
                      width: 320,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                        decoration: BoxDecoration(
                          color: cardBg,
                          border: Border(left: BorderSide(color: borderColor)),
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Trending Topics Card
                              _buildTrendingTopicsCard(isDark, borderColor, l10n),
                              const SizedBox(height: 20),

                              // Community Spotlight Authors Card
                              _buildSpotlightAuthorsCard(isDark, borderColor, l10n),
                              const SizedBox(height: 20),

                              // Native Ad Slot
                              const WebNativeAdWidget.sidebar(),
                              const SizedBox(height: 20),

                              // Community Guidelines Mini Card
                              _buildGuidelinesCard(isDark, borderColor, l10n),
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
      ),
    );
  }

  String _getCategoryTitle(AppLocalizations l10n) {
    if (_selectedCategory == 'popular') return '🔥 ${l10n.popularTopics}';
    if (_selectedCategory == 'my_posts') return '👤 ${l10n.myPosts}';
    if (_selectedCategory == 'all') return '💬 ${l10n.communityFeed}';
    return '📌 $_selectedCategory';
  }

  // ─── INLINE COMPOSER CARD ───
  Widget _buildInlineComposer(
    BuildContext context,
    bool isDark,
    Color cardBg,
    Color borderColor,
    AppLocalizations l10n,
  ) {
    final user = FirebaseAuth.instance.currentUser;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AuthorAvatar(
                imageUrl: user?.photoURL ?? '',
                name: user?.displayName ?? 'Okur',
                radius: 21,
                showName: false,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: _openCreatePostDialog,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: borderColor),
                    ),
                    child: Text(
                      l10n.dusunceleriniTopluluklaPaylas,
                      style: TextStyle(
                        color: isDark ? Colors.grey[400] : Colors.grey[600],
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _composerActionButton(Icons.menu_book_rounded, l10n.hikayeHakkinda, Colors.orange, _openCreatePostDialog),
              _composerActionButton(Icons.lightbulb_outline_rounded, l10n.teoriVeInceleme, Colors.amber.shade700, _openCreatePostDialog),
              _composerActionButton(Icons.image_outlined, l10n.gorsel, Colors.teal, _openCreatePostDialog),
              _composerActionButton(Icons.edit_note_rounded, l10n.yazarlikTavsiyesi, Colors.blue, _openCreatePostDialog),
            ],
          ),
        ],
      ),
    );
  }

  Widget _composerActionButton(IconData icon, String label, Color color, VoidCallback onTap) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Row(
          children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(width: 6),
            Text(
              label,
              style: GoogleFonts.outfit(
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── DISCUSSIONS STREAM ───
  Widget _buildDiscussionsStream(
    bool isDark,
    Color cardBg,
    Color borderColor,
    Color textColor,
    AppLocalizations l10n,
  ) {
    Query query = FirebaseFirestore.instance.collection('discussions');

    if (_selectedCategory == 'popular') {
      query = query.orderBy('popularityScore', descending: true);
    } else if (_selectedCategory == 'my_posts' && _currentUserId.isNotEmpty) {
      query = query.where('authorId', isEqualTo: _currentUserId).orderBy('timestamp', descending: true);
    } else if (_selectedCategory != 'all' && _selectedCategory.isNotEmpty) {
      query = query.where('category', isEqualTo: _selectedCategory).orderBy('timestamp', descending: true);
    } else {
      query = query.orderBy('timestamp', descending: true);
    }

    return StreamBuilder<QuerySnapshot>(
      stream: query.limit(40).snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: NotificationListSkeleton(count: 4),
          );
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Container(
            padding: const EdgeInsets.all(60),
            decoration: BoxDecoration(
              color: cardBg,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: borderColor),
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.orange.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.forum_outlined, size: 48, color: Colors.orange),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    l10n.henuzTartismaBulunmuyor,
                    style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.ilkTartismayiSenBaslat,
                    style: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey[600], fontSize: 13),
                  ),
                  const SizedBox(height: 18),
                  ElevatedButton.icon(
                    onPressed: _openCreatePostDialog,
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: Text(l10n.newDiscussion),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        var docs = snapshot.data!.docs;

        // Compute real trending hashtags from loaded discussions without extra Firestore reads
        final String sig = '${docs.length}_${docs.isNotEmpty ? docs.first.id : ''}';
        if (sig != _lastTrendingSignature) {
          _lastTrendingSignature = sig;
          final Map<String, int> tagCounts = {};
          for (final doc in docs) {
            final data = doc.data() as Map<String, dynamic>;
            final rawTags = data['tags'];
            if (rawTags is List && rawTags.isNotEmpty) {
              for (final t in rawTags) {
                final clean = t.toString().replaceAll('#', '').trim();
                if (clean.isNotEmpty) {
                  tagCounts[clean] = (tagCounts[clean] ?? 0) + 1;
                }
              }
            } else {
              final content = (data['content'] ?? '').toString();
              for (final m in RegExp(r'#([A-Za-z0-9_ğüşöçıİĞÜŞÖÇ]+)').allMatches(content)) {
                final tag = m.group(1)?.trim() ?? '';
                if (tag.isNotEmpty) {
                  tagCounts[tag] = (tagCounts[tag] ?? 0) + 1;
                }
              }
            }
          }
          final sorted = tagCounts.entries.toList()
            ..sort((a, b) => b.value.compareTo(a.value));
          final top5 = sorted.take(5).toList();
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _trendingTagsNotifier.value = top5;
          });
        }

        if (_searchQuery.isNotEmpty) {
          docs = docs.where((doc) {
            final data = doc.data() as Map<String, dynamic>;
            final content = (data['content'] ?? '').toString().toLowerCase();
            final title = (data['title'] ?? '').toString().toLowerCase();
            final author = (data['authorName'] ?? '').toString().toLowerCase();
            final category = (data['category'] ?? '').toString().toLowerCase();
            return content.contains(_searchQuery) ||
                title.contains(_searchQuery) ||
                author.contains(_searchQuery) ||
                category.contains(_searchQuery);
          }).toList();
        }

        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: docs.length,
          itemBuilder: (context, index) {
            final doc = docs[index];
            final data = doc.data() as Map<String, dynamic>;

            final postWidget = _buildDiscussionPostCard(
              doc.id,
              data,
              isDark,
              cardBg,
              borderColor,
              textColor,
              l10n,
            );

            // Seamlessly intersperse native ad every 5 posts
            if (index > 0 && index % 5 == 0) {
              return Column(
                children: [
                  const WebNativeAdWidget.card(),
                  const SizedBox(height: 16),
                  postWidget,
                  const SizedBox(height: 16),
                ],
              );
            }

            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: postWidget,
            );
          },
        );
      },
    );
  }

  // ─── POST CARD ───
  Widget _buildDiscussionPostCard(
    String postId,
    Map<String, dynamic> data,
    bool isDark,
    Color cardBg,
    Color borderColor,
    Color textColor,
    AppLocalizations l10n,
  ) {
    final List likes = (data['likes'] is List) ? data['likes'] : [];
    final bool isLiked = likes.contains(_currentUserId);
    final int commentCount = data['commentCount'] ?? 0;
    final int likeCount = data['likeCount'] ?? likes.length;
    final String authorId = data['authorId'] ?? '';
    final String rawAuthorName = data['authorName'] ?? '';
    final String rawAuthorUsername = data['authorUsername'] ?? '';
    final String rawAuthorImg = data['authorImage'] ?? data['authorPic'] ?? '';
    final String title = data['title'] ?? '';
    final String content = data['content'] ?? '';
    final String category = data['category'] ?? 'Genel';
    final String? imageUrl = data['imageUrl'];
    final List tags = (data['tags'] is List) ? data['tags'] : [];

    // Attached Story
    final String? attachedStoryId = data['attachedStoryId'];
    final String? attachedStoryTitle = data['attachedStoryTitle'];
    final String? attachedStoryCover = data['attachedStoryCover'];

    // Timestamp formatting
    String timeAgo = "";
    if (data['timestamp'] != null && data['timestamp'] is Timestamp) {
      final DateTime dt = (data['timestamp'] as Timestamp).toDate();
      final Duration diff = DateTime.now().difference(dt);
      if (diff.inMinutes < 60) {
        timeAgo = "${diff.inMinutes} ${l10n.dakikaOnce}";
      } else if (diff.inHours < 24) {
        timeAgo = "${diff.inHours} ${l10n.saatOnce}";
      } else {
        timeAgo = DateFormat.MMMd().format(dt);
      }
    }

    return Container(
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            WebUrlHelper.setUrl('/discussions?id=$postId');
            WebUrlHelper.setTitle('${title.isNotEmpty ? title : rawAuthorName} - Codex');
            Navigator.push(
              context,
              MaterialPageRoute(builder: (c) => WebDiscussionDetailScreen(postId: postId)),
            ).then((_) {
              WebUrlHelper.replaceUrl('/discussions');
              WebUrlHelper.setTitle(l10n.tartismalarCodex);
            });
          },
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Author Row
                FutureBuilder<Map<String, dynamic>>(
                  initialData: AuthorResolver.getCached(authorId),
                  future: AuthorResolver.resolveAuthor(
                    authorId: authorId,
                    fallbackName: rawAuthorName,
                    fallbackUsername: rawAuthorUsername,
                    fallbackImage: rawAuthorImg,
                    isVerified: data['isVerified'],
                    isFounder: data['isFounder'],
                    isPremium: data['isPremium'],
                  ),
                  builder: (context, authSnap) {
                    final authorInfo = authSnap.data ?? {
                      'name': (rawAuthorName.isNotEmpty && rawAuthorName != 'Anonim' && rawAuthorName != 'Anonymous') ? rawAuthorName : l10n.author,
                      'username': rawAuthorUsername.isNotEmpty ? rawAuthorUsername : '@okur',
                      'image': rawAuthorImg,
                    };

                    final String authorName = authorInfo['name'] ?? l10n.author;
                    final String authorUsername = authorInfo['username'] ?? '@okur';
                    final String authorImg = authorInfo['image'] ?? '';

                    return Row(
                      children: [
                        InkWell(
                          onTap: () {
                            if (authorId.isNotEmpty) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (c) => WebPublicProfileScreen(userId: authorId)),
                              );
                            }
                          },
                          child: AuthorAvatar(
                            imageUrl: authorImg,
                            name: authorName,
                            radius: 22,
                            showName: false,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      authorName,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.outfit(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: textColor,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  UserBadgeWidget(
                                    userData: authorInfo,
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Text(
                                    authorUsername.startsWith('@') ? authorUsername : '@$authorUsername',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                                    ),
                                  ),
                                  if (timeAgo.isNotEmpty) ...[
                                    Text(' • ', style: TextStyle(color: isDark ? Colors.grey[500] : Colors.grey[400])),
                                    Text(
                                      timeAgo,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: isDark ? Colors.grey[400] : Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ],
                          ),
                        ),
                        // Category pill
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.orange.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.orange.withValues(alpha: 0.3), width: 0.8),
                          ),
                          child: Text(
                            category,
                            style: GoogleFonts.outfit(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Colors.orange,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 14),

                // 2. Title (if present)
                if (title.isNotEmpty) ...[
                  Text(
                    title,
                    style: GoogleFonts.outfit(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                ],

                // 3. Content Body
                Text(
                  content,
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.45,
                    color: isDark ? Colors.grey[200] : Colors.grey[800],
                  ),
                ),
                const SizedBox(height: 12),

                // 4. Attached Image Preview
                if (imageUrl != null && imageUrl.isNotEmpty) ...[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 340),
                      child: CodexCachedImage(
                        imageUrl: imageUrl,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        memCacheWidth: 800,
                        errorWidget: const SizedBox.shrink(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],

                // 5. Attached Story Card
                if (attachedStoryId != null && attachedStoryId.isNotEmpty) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.grey.withValues(alpha: 0.06),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: borderColor),
                    ),
                    child: Row(
                      children: [
                        if (attachedStoryCover != null && attachedStoryCover.isNotEmpty)
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: CodexCachedImage(
                              imageUrl: attachedStoryCover,
                              width: 44,
                              height: 60,
                              fit: BoxFit.cover,
                              memCacheWidth: 120,
                            ),
                          )
                        else
                          Container(
                            width: 44,
                            height: 60,
                            decoration: BoxDecoration(
                              color: Colors.orange.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(Icons.menu_book_rounded, color: Colors.orange),
                          ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.bagliHikaye,
                                style: GoogleFonts.outfit(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.orange,
                                ),
                              ),
                              Text(
                                attachedStoryTitle ?? l10n.isimsizHikaye,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.outfit(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: textColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        OutlinedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (c) => WebStoryDetailScreen(storyId: attachedStoryId),
                              ),
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.orange,
                            side: const BorderSide(color: Colors.orange),
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: Text(l10n.oku, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],

                // 6. Tags
                if (tags.isNotEmpty) ...[
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: tags.map((t) {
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
                  const SizedBox(height: 12),
                ],

                // 7. Action Bar (Likes, Comments, Share)
                Row(
                  children: [
                    // Like Action
                    InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap: () async {
                        if (_currentUserId.isEmpty) return;
                        await _service.toggleLike(
                          postId: postId,
                          postOwnerId: authorId,
                          isLiked: isLiked,
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        child: Row(
                          children: [
                            Icon(
                              isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                              size: 18,
                              color: isLiked ? Colors.red : (isDark ? Colors.grey[400] : Colors.grey[600]),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              "$likeCount",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: isLiked ? Colors.red : (isDark ? Colors.grey[400] : Colors.grey[600]),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),

                    // Comment Action
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      child: Row(
                        children: [
                          Icon(
                            Icons.chat_bubble_outline_rounded,
                            size: 18,
                            color: isDark ? Colors.grey[400] : Colors.grey[600],
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "$commentCount",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: isDark ? Colors.grey[400] : Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),

                    // Share Post URL Button
                    IconButton(
                      icon: const Icon(Icons.share_outlined, size: 18),
                      tooltip: l10n.paylas,
                      splashRadius: 18,
                      onPressed: () => _sharePostUrl(postId, title),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ─── RIGHT SIDEBAR WIDGETS ───
  Widget _buildTrendingTopicsCard(bool isDark, Color borderColor, AppLocalizations l10n) {
    return ValueListenableBuilder<List<MapEntry<String, int>>>(
      valueListenable: _trendingTagsNotifier,
      builder: (context, topics, _) {
        if (topics.isEmpty) {
          return const SizedBox.shrink();
        }
        return Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: CodexTokens.of(context).surfaceCard,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: borderColor),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.local_fire_department_rounded, color: Colors.orange, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    l10n.gundemdekiKonular,
                    style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              ...topics.map((t) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: InkWell(
                      onTap: () => setState(() => _searchQuery = t.key.toLowerCase()),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(
                              '#${t.key}',
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.outfit(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: isDark ? Colors.white : Colors.black87,
                              ),
                            ),
                          ),
                          Text(
                            '${t.value}',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[500],
                            ),
                          ),
                        ],
                      ),
                    ),
                  )),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSpotlightAuthorsCard(bool isDark, Color borderColor, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: CodexTokens.of(context).surfaceCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.stars_rounded, color: Colors.orange, size: 20),
              const SizedBox(width: 8),
              Text(
                l10n.haftaninYazarlari,
                style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 15),
              ),
            ],
          ),
          const SizedBox(height: 14),
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('users')
                .orderBy('followersCount', descending: true)
                .limit(4)
                .snapshots(),
            builder: (context, snap) {
              if (!snap.hasData || snap.data!.docs.isEmpty) {
                return Text(
                  l10n.yazarlarYukleniyor,
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                );
              }

              return Column(
                children: snap.data!.docs.map((doc) {
                  final u = doc.data() as Map<String, dynamic>;
                  final name = u['displayName'] ?? u['fullName'] ?? u['username'] ?? l10n.author;
                  final username = u['username'] ?? 'okur';
                  final img = (u['profilePic'] ?? u['profileImageUrl'] ?? u['avatarUrl'] ?? u['photoUrl'] ?? '').toString();

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        AuthorAvatar(imageUrl: img, name: name, radius: 18, showName: false),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                '@$username',
                                style: TextStyle(fontSize: 11, color: isDark ? Colors.grey[400] : Colors.grey[600]),
                              ),
                            ],
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (c) => WebPublicProfileScreen(userId: doc.id)),
                            );
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.orange,
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          ),
                          child: Text(l10n.profil, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildGuidelinesCard(bool isDark, Color borderColor, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.03) : Colors.grey.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.policy_outlined, size: 16, color: Colors.orange),
              const SizedBox(width: 6),
              Text(
                l10n.toplulukKurallari,
                style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            l10n.toplulukKurallariKisa,
            style: TextStyle(fontSize: 11, color: isDark ? Colors.grey[400] : Colors.grey[600], height: 1.35),
          ),
        ],
      ),
    );
  }
}
