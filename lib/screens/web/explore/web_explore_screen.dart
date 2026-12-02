import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../theme/app_theme.dart';
import '../../../utils/category_helper.dart';
import '../../../utils/web_url_helper.dart';
import '../../../widgets/common/codex_cached_image.dart';
import '../../../widgets/skeleton/skeleton_loaders.dart';
import '../../../widgets/web/web_ad_banner.dart';
import '../profile/web_public_profile_screen.dart';
import 'widgets/explore_grid.dart';
import 'widgets/explore_sidebar.dart';

class WebExploreScreen extends StatefulWidget {
  final String? initialQuery;
  final String? initialCategory;

  const WebExploreScreen({super.key, this.initialQuery, this.initialCategory});

  @override
  State<WebExploreScreen> createState() => _WebExploreScreenState();
}

class _WebExploreScreenState extends State<WebExploreScreen> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  String _selectedCategory = 'Tümü';
  String _selectedSort = 'newest';
  String _searchQuery = '';

  List<DocumentSnapshot> _stories = [];
  List<DocumentSnapshot> _users = [];
  bool _isLoading = false;
  bool _isLoadingMore = false;
  DocumentSnapshot? _lastStoryDocument;
  bool _hasMoreStories = true;
  Timer? _searchTimer;

  @override
  void initState() {
    super.initState();
    if (widget.initialQuery != null) {
      _searchQuery = widget.initialQuery!;
    }
    if (widget.initialCategory != null && widget.initialCategory!.isNotEmpty) {
      _selectedCategory = widget.initialCategory!;
    }
    _fetchStories(isInitial: true);
  }

  @override
  void didUpdateWidget(WebExploreScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    bool shouldReload = false;
    if (widget.initialQuery != oldWidget.initialQuery) {
      _searchQuery = widget.initialQuery ?? '';
      shouldReload = true;
    }
    if (widget.initialCategory != oldWidget.initialCategory) {
      _selectedCategory = (widget.initialCategory?.isNotEmpty == true)
          ? widget.initialCategory!
          : 'Tümü';
      shouldReload = true;
    }
    if (shouldReload) {
      _fetchStories(isInitial: true);
    }
  }

  @override
  void dispose() {
    _searchTimer?.cancel();
    super.dispose();
  }

  bool _matchesSearchQuery(Map<String, dynamic> data, String q) {
    final title = (data['title'] ?? '').toString().toLowerCase();
    if (title.contains(q)) return true;
    final author = (data['authorName'] ?? '').toString().toLowerCase();
    if (author.contains(q)) return true;
    final cats = data['categories'];
    if (cats is List && cats.any((c) => c.toString().toLowerCase().contains(q))) {
      return true;
    }
    final tags = data['tags'];
    if (tags is List && tags.any((t) => t.toString().toLowerCase().contains(q))) {
      return true;
    }
    return false;
  }

  bool _matchesSpecialFilter(Map<String, dynamic> data) {
    if (_selectedCategory == 'filter:original') {
      return data['isOriginal'] == true || data['authorId'] == 'codex_library_official';
    }
    if (_selectedCategory == 'filter:audio') {
      return data['hasAudio'] == true ||
          data['isAudio'] == true ||
          (data['podcast'] is Map && data['podcast']['isEnabled'] == true);
    }
    return true;
  }

  Future<void> _fetchStories({bool isInitial = true}) async {
    if (isInitial) {
      setState(() {
        _isLoading = true;
        _stories = [];
        _users = [];
        _lastStoryDocument = null;
        _hasMoreStories = true;
      });
    } else {
      if (!_hasMoreStories || _isLoadingMore) return;
      setState(() => _isLoadingMore = true);
    }

    Query query = FirebaseFirestore.instance
        .collection('stories')
        .where('isPublished', isEqualTo: true);

    final bool isSpecialFilter = _selectedCategory.startsWith('filter:');
    if (_selectedCategory != 'Tümü' && !isSpecialFilter) {
      query = query.where('categories', arrayContains: _selectedCategory);
    }

    if (_selectedSort == 'popular') {
      query = query.orderBy('stats.views', descending: true);
    } else if (_selectedSort == 'likes') {
      query = query.orderBy('stats.likes', descending: true);
    } else {
      query = query.orderBy('publishedDate', descending: true);
    }

    if (_lastStoryDocument != null && !isInitial) {
      query = query.startAfterDocument(_lastStoryDocument!);
    }

    final q = _searchQuery.trim().toLowerCase();
    final int batchSize = (q.isNotEmpty || isSpecialFilter) ? 60 : 20;
    query = query.limit(batchSize);

    try {
      final snapshot = await query.get();
      final rawDocs = snapshot.docs;

      if (rawDocs.length < batchSize) {
        _hasMoreStories = false;
      }
      if (rawDocs.isNotEmpty) {
        _lastStoryDocument = rawDocs.last;
      }

      List<DocumentSnapshot> filteredStories = rawDocs;
      if (isSpecialFilter) {
        filteredStories = filteredStories
            .where((doc) => _matchesSpecialFilter(doc.data() as Map<String, dynamic>? ?? {}))
            .toList();
      }
      if (q.isNotEmpty) {
        filteredStories = filteredStories
            .where((doc) => _matchesSearchQuery(doc.data() as Map<String, dynamic>? ?? {}, q))
            .toList();
      }

      List<DocumentSnapshot> users = [];
      if (isInitial && q.isNotEmpty) {
        if (q.startsWith('@')) {
          final userSnapshot = await FirebaseFirestore.instance
              .collection('users')
              .where('username', isGreaterThanOrEqualTo: q)
              .where('username', isLessThanOrEqualTo: '$q\uf8ff')
              .limit(10)
              .get();
          users = userSnapshot.docs;
        } else {
          final nameSnap = FirebaseFirestore.instance
              .collection('users')
              .where('name_lowercase', isGreaterThanOrEqualTo: q)
              .where('name_lowercase', isLessThanOrEqualTo: '$q\uf8ff')
              .limit(10)
              .get();

          final uWithAt = '@$q';
          final usernameSnap = FirebaseFirestore.instance
              .collection('users')
              .where('username', isGreaterThanOrEqualTo: uWithAt)
              .where('username', isLessThanOrEqualTo: '$uWithAt\uf8ff')
              .limit(10)
              .get();

          final snaps = await Future.wait([nameSnap, usernameSnap]);
          final combined = [...snaps[0].docs, ...snaps[1].docs];
          final seen = <String>{};
          users = combined.where((doc) => seen.add(doc.id)).toList();
        }
      }

      if (!mounted) return;
      setState(() {
        if (isInitial) {
          _stories = filteredStories;
          _users = users;
        } else {
          _stories.addAll(filteredStories);
        }
      });
    } catch (e) {
      debugPrint('Error fetching stories: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _isLoadingMore = false;
        });
      }
    }
  }

  String _resolveDisplayCategory(AppLocalizations l10n) {
    if (_selectedCategory == 'Tümü') return l10n.all;
    if (_selectedCategory == 'filter:original') return l10n.codexOriginals;
    if (_selectedCategory == 'filter:audio') return l10n.sesliHikayelerAnlatilar;
    return CategoryHelper.getTranslatedCategoryWithL10n(l10n, _selectedCategory);
  }

  void _onFilterChanged(String category, String sort) {
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _selectedCategory = category;
      _selectedSort = sort;
    });
    if (category != 'Tümü') {
      final displayCat = _resolveDisplayCategory(l10n);
      WebUrlHelper.setUrl('/explore?category=${Uri.encodeComponent(category)}');
      WebUrlHelper.setTitle('$displayCat - ${l10n.kesfetCodex}');
    } else {
      WebUrlHelper.setUrl('/explore');
      WebUrlHelper.setTitle(l10n.kesfetCodex);
    }
    _fetchStories();
  }

  void _onSearchInput(String val) {
    setState(() => _searchQuery = val);
    _searchTimer?.cancel();
    _searchTimer = Timer(const Duration(milliseconds: 500), () {
      if (!mounted) return;
      final trimmed = val.trim();
      if (trimmed.isNotEmpty) {
        WebUrlHelper.setUrl('/explore?q=${Uri.encodeComponent(trimmed)}');
        WebUrlHelper.setTitle('$trimmed - ${l10n.kesfetCodex}');
      } else if (_selectedCategory != 'Tümü') {
        WebUrlHelper.setUrl('/explore?category=${Uri.encodeComponent(_selectedCategory)}');
      } else {
        WebUrlHelper.setUrl('/explore');
      }
      _fetchStories(isInitial: true);
    });
  }

  void _openMobileFiltersSheet(BuildContext context, CodexTokens t) {
    showModalBottomSheet(
      context: context,
      backgroundColor: t.surfaceCard,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => SafeArea(
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.78,
          child: ExploreSidebar(
            selectedCategory: _selectedCategory,
            selectedSort: _selectedSort,
            onFilterChanged: (cat, sort) {
              Navigator.pop(context);
              _onFilterChanged(cat, sort);
            },
            onSearch: _onSearchInput,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = CodexTokens.of(context);
    final isWide = MediaQuery.sizeOf(context).width >= 900;

    return Container(
      color: t.bgCanvas,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1440),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (isWide)
                SizedBox(
                  width: 300,
                  child: ExploreSidebar(
                    selectedCategory: _selectedCategory,
                    selectedSort: _selectedSort,
                    onFilterChanged: _onFilterChanged,
                    onSearch: _onSearchInput,
                  ),
                ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(isWide ? 24 : 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${_resolveDisplayCategory(l10n)} (${_stories.length} ${l10n.sonuc})',
                              style: GoogleFonts.outfit(
                                fontSize: isWide ? 24 : 20,
                                fontWeight: FontWeight.w800,
                                color: t.textPrimary,
                              ),
                            ),
                          ),
                          if (!isWide)
                            OutlinedButton.icon(
                              onPressed: () => _openMobileFiltersSheet(context, t),
                              icon: Icon(Icons.filter_list_rounded, size: 18, color: t.accentPrimary),
                              label: Text(
                                l10n.filter,
                                style: GoogleFonts.outfit(
                                  color: t.textPrimary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(color: t.borderSubtle),
                                backgroundColor: t.surfaceCard,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      if (_searchQuery.isNotEmpty && _users.isNotEmpty) ...[
                        Text(
                          l10n.users,
                          style: GoogleFonts.outfit(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: t.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 14),
                        SizedBox(
                          height: 120,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: _users.length,
                            itemBuilder: (context, index) {
                              final uData = _users[index].data() as Map<String, dynamic>;
                              return _buildUserResultCard(uData, _users[index].id, t);
                            },
                          ),
                        ),
                        const SizedBox(height: 24),
                        Divider(color: t.borderSubtle),
                        const SizedBox(height: 24),
                        Text(
                          l10n.writerStories,
                          style: GoogleFonts.outfit(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: t.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 14),
                      ],
                      Expanded(
                        child: _isLoading
                            ? const SearchResultSkeleton(count: 6)
                            : SingleChildScrollView(
                                child: Column(
                                  children: [
                                    const WebAdBanner(),
                                    const SizedBox(height: 16),
                                    ExploreGrid(stories: _stories, shrinkWrap: true),
                                    if (_hasMoreStories && _stories.isNotEmpty)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 32),
                                        child: _isLoadingMore
                                            ? SizedBox(
                                                width: 28,
                                                height: 28,
                                                child: CircularProgressIndicator(
                                                  strokeWidth: 2.5,
                                                  color: t.accentPrimary,
                                                ),
                                              )
                                            : ElevatedButton(
                                                onPressed: () => _fetchStories(isInitial: false),
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: t.accentPrimary,
                                                  foregroundColor: Colors.white,
                                                  padding: const EdgeInsets.symmetric(
                                                    horizontal: 40,
                                                    vertical: 18,
                                                  ),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius: BorderRadius.circular(12),
                                                  ),
                                                ),
                                                child: Text(
                                                  l10n.dahaFazlaGor,
                                                  style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
                                                ),
                                              ),
                                      ),
                                    const SizedBox(height: 80),
                                  ],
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
      ),
    );
  }

  Widget _buildUserResultCard(Map<String, dynamic> data, String id, CodexTokens t) {
    final l10n = AppLocalizations.of(context)!;
    final name = (data['name'] ?? l10n.defaultUserName).toString();
    final pic = (data['profilePic'] ?? data['profileImageUrl'] ?? data['photoURL'] ?? '').toString();
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: InkWell(
        onTap: () {
          WebUrlHelper.setUrl('/user?id=$id');
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => WebPublicProfileScreen(userId: id)),
          ).then((_) {
            WebUrlHelper.replaceUrl('/explore');
          });
        },
        borderRadius: BorderRadius.circular(14),
        child: Column(
          children: [
            CodexAvatar(
              imageUrl: pic,
              name: name,
              radius: 35,
            ),
            const SizedBox(height: 8),
            Text(
              name,
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.w700,
                fontSize: 13,
                color: t.textPrimary,
              ),
            ),
            Text(
              '${data['username'] ?? ''}',
              style: GoogleFonts.outfit(color: t.textSecondary, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}
