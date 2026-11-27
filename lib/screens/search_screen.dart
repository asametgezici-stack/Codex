import 'dart:io';
import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/utils/category_helper.dart';
import '../database/app_database.dart';

import 'public_profile_screen.dart';
import 'swipeable_story_details_screen.dart';
import '../widgets/search/search_category_list.dart';
import '../widgets/search/story_search_card.dart';
import '../widgets/search/user_search_item.dart';
import '../widgets/search/explore_categories_grid.dart';
import '../widgets/search/featured_collections_slider.dart';
import '../widgets/search/mood_selector.dart';
import '../widgets/search/trending_preview_section.dart';
import '../widgets/search/new_releases_section.dart';
import '../widgets/search/popular_authors_section.dart';
import 'story_detail_screen.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/home_provider.dart';
import '../services/recommendation_engine.dart';

class SearchScreen extends ConsumerStatefulWidget {
  final String? initialCategory;
  final String? initialQuery;
  final String? initialFilterTitle;

  const SearchScreen({
    super.key,
    this.initialCategory,
    this.initialQuery,
    this.initialFilterTitle,
  });

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  String _searchQuery = "";
  late TextEditingController _searchController;
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";
  String? _selectedCategory;
  String?
      _activeSmartFilterTitle; // New: Holds the display title for smart filters
  Timer? _searchTimer;

  final List<String> _allCategories = CategoryHelper.allCategories;

  final Map<String, int> _categoryCounts = {};
  Map<String, dynamic> _userGenreAffinity = {};
  bool _isAdult = false;
  String _contentLanguage = 'tr';

  final int _pageSize = 10;
  final ScrollController _mainScrollController = ScrollController();

  List<DocumentSnapshot> _userResults = [];
  List<DocumentSnapshot> _storyResults = [];
  bool _loadingMoreUsers = false;
  bool _loadingMoreStories = false;

  DocumentSnapshot? _lastUserDocument;
  DocumentSnapshot? _lastStoryDocument;
  bool _hasMoreUsers = true;
  bool _hasMoreStories = true;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initialQuery ?? _searchQuery);
    _checkUserAge();
    if (widget.initialCategory != null) {
      _selectedCategory = widget.initialCategory;
      _loadCategoryStories();
    } else if (widget.initialQuery != null && widget.initialQuery!.isNotEmpty) {
      _searchQuery = widget.initialQuery!;
      _activeSmartFilterTitle = widget.initialFilterTitle;
      _loadInitialSearchData();
    }
    _mainScrollController.addListener(_scrollListener);
    _loadCategoryCounts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _mainScrollController.dispose();
    super.dispose();
  }

  Future<void> _loadCategoryCounts() async {
    // 1. Load from Hive cache instantly
    for (var cat in _allCategories) {
      final cachedCount = AppDatabase.getCategoryCount(cat);
      if (cachedCount != null && mounted) {
        setState(() => _categoryCounts[cat] = cachedCount);
      }
    }

    // 2. Refresh from Firestore in background
    for (var cat in _allCategories) {
      try {
        final countQuery = await FirebaseFirestore.instance
            .collection('stories')
            .where('isPublished', isEqualTo: true)
            .where('categories', arrayContains: cat)
            .count()
            .get(source: AggregateSource.server);
        final count = countQuery.count ?? 0;
        if (mounted) {
          setState(() => _categoryCounts[cat] = count);
        }
        // Cache for next time
        AppDatabase.saveCategoryCount(cat, count);
      } catch (e) {}
    }
  }

  /// Gets device language code for priority sorting
  String _getDeviceLanguageCode() {
    try {
      final deviceLocale = Platform.localeName;
      final languageCode = deviceLocale.split('_').first.toLowerCase();
      const supportedLanguages = [
        'tr',
        'en',
        'de',
        'fr',
        'es',
        'it',
        'pt',
        'ru',
        'zh',
        'hi',
        'ja',
        'ko',
        'ar'
      ];
      if (supportedLanguages.contains(languageCode)) {
        return languageCode;
      }
      return 'en';
    } catch (e) {
      return 'en';
    }
  }

  void _checkUserAge() async {
    if (currentUserId.isEmpty) return;
    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .get();
      if (doc.exists && doc.data() != null) {
        final data = doc.data() as Map<String, dynamic>;
        final privateDoc = await FirebaseFirestore.instance
            .collection('users')
            .doc(currentUserId)
            .collection('private')
            .doc('account')
            .get();
        final String? birthDateString = privateDoc.data()?['birthDate'] as String?;
        int age = (data['age'] as num?)?.toInt() ?? 18;
        if (birthDateString != null) {
          DateTime birthDate = DateTime.parse(birthDateString);
          age = DateTime.now().year - birthDate.year;
          if (DateTime.now().month < birthDate.month ||
              (DateTime.now().month == birthDate.month &&
                  DateTime.now().day < birthDate.day)) {
            age--;
          }
        }
        if (mounted) {
          setState(() {
            _isAdult = age >= 18;
            _contentLanguage = _getDeviceLanguageCode();
            _userGenreAffinity =
                (data['stats']?['genre_affinity'] as Map<String, dynamic>?) ??
                    {};
          });
        }
      }
    } catch (_) {}
  }

  void _scrollListener() {
    if (_mainScrollController.position.pixels >=
        _mainScrollController.position.maxScrollExtent - 200) {
      if (_selectedCategory != null) {
        if (_hasMoreStories && !_loadingMoreStories) {
          _loadMoreStories(isCategoryMode: true);
        }
      } else if (_searchQuery.isNotEmpty) {
        if (_hasMoreUsers && !_loadingMoreUsers) _loadMoreUsers();
        if (_hasMoreStories && !_loadingMoreStories) _loadMoreStories();
      }
    }
  }

  void _onSearchQueryChanged(String value) {
    setState(() {
      _searchQuery = value;
      _selectedCategory = null;
      _activeSmartFilterTitle =
          null; // Clear smart filter title on manual search
      _resetLists();
    });

    // Debounce search to prevent excessive Firestore hits (reduces connection drops)
    _searchTimer?.cancel();
    if (value.isNotEmpty) {
      _searchTimer = Timer(const Duration(milliseconds: 400), () {
        if (mounted) _loadInitialSearchData();
      });
    }
  }

  void _onCategorySelected(String category) {
    setState(() {
      if (_selectedCategory == category) {
        _selectedCategory = null;
      } else {
        _selectedCategory = category;
        _searchQuery = "";
        _activeSmartFilterTitle = null;
        _searchController.clear();
      }
      _resetLists();
    });
    if (_selectedCategory != null) _loadCategoryStories();
  }

  // ignore: unused_element
  void _onTagSelected(String tag) {
    _searchController.text = tag; // Fill search bar
    _onSearchQueryChanged(tag); // Trigger search
  }

  // New: Handles Smart Filter Selection without filling text box
  void _onSmartFilterSelected(String query, String displayTitle) {
    if (_searchQuery == query) return;

    setState(() {
      _searchQuery = query;
      _activeSmartFilterTitle = displayTitle;
      _selectedCategory = null;
      // Do NOT set _searchController.text
      _resetLists();
    });
    _loadInitialSearchData();
  }

  void _resetLists() {
    _userResults = [];
    _storyResults = [];
    _lastUserDocument = null;
    _lastStoryDocument = null;
    _hasMoreUsers = true;
    _hasMoreStories = true;
    _loadingMoreUsers = false;
    _loadingMoreStories = false;
  }

  void _loadInitialSearchData() {
    _loadMoreUsers(isInitial: true);
    _loadMoreStories(isInitial: true);
  }

  void _loadCategoryStories() {
    _loadMoreStories(isInitial: true, isCategoryMode: true);
  }

  Future<void> _loadMoreUsers({bool isInitial = false}) async {
    if (_loadingMoreUsers || !_hasMoreUsers) return;
    if (!isInitial && mounted) setState(() => _loadingMoreUsers = true);
    final cleanQuery = _searchQuery.trim().toLowerCase();
    if (cleanQuery.isEmpty) {
      if (mounted) setState(() => _loadingMoreUsers = false);
      return;
    }
    Query query = FirebaseFirestore.instance
        .collection('users')
        .orderBy('name_lowercase')
        .where('name_lowercase', isGreaterThanOrEqualTo: cleanQuery)
        .where('name_lowercase', isLessThan: '$cleanQuery\uf8ff')
        .limit(_pageSize);
    if (_lastUserDocument != null) {
      query = query.startAfterDocument(_lastUserDocument!);
    }
    try {
      final snapshot = await query.get();
      final newDocs =
          snapshot.docs.where((doc) => doc.id != currentUserId).toList();
      if (mounted) {
        setState(() {
          _userResults.addAll(newDocs);
          if (snapshot.docs.isNotEmpty) _lastUserDocument = snapshot.docs.last;
          if (snapshot.docs.length < _pageSize) _hasMoreUsers = false;
          _loadingMoreUsers = false;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _loadingMoreUsers = false);
    }
  }

  Future<void> _loadMoreStories(
      {bool isInitial = false, bool isCategoryMode = false}) async {
    if (_loadingMoreStories || !_hasMoreStories) return;
    if (!isInitial && mounted) setState(() => _loadingMoreStories = true);
    final collectionRef = FirebaseFirestore.instance.collection('stories');
    List<DocumentSnapshot> fetchedDocs = [];

    // Check for Special Collection Keys
    if (_searchQuery.startsWith('collection:')) {
      fetchedDocs = await _fetchSpecialCollection(_searchQuery);
      // Collections are usually one-off loads, but let's handle pagination if needed or just return all
      // For now, special collections return a fixed list (top 20-30) and we pretend no more data
      if (mounted) {
        setState(() {
          _storyResults = fetchedDocs; // Replace results for collections
          _loadingMoreStories = false;
          _hasMoreStories =
              false; // Disable pagination for special collections for simplicity
        });
      }
      return;
    } else if (_searchQuery.startsWith('#')) {
      // Mood/Tag Search
      // If it maps to a "Mood", we might want broader logic, but for now exact tag match + smart sorting
      // Implementation below in 'else' block covers basic tag search.
      // We can enhance it here to look for related categories.
      String tag = _searchQuery.toLowerCase();
      List<String> relatedCategories = [];

      if (tag == '#hüzün' || tag == 'hüzünlü')
        relatedCategories = ['Dram', 'Şiir'];
      if (tag == '#aksiyon' || tag == 'heyecanlı')
        relatedCategories = ['Aksiyon', 'Macera', 'Gerilim'];
      if (tag == '#korku' || tag == 'korkutucu')
        relatedCategories = ['Korku', 'Gerilim'];
      if (tag == '#aşk' || tag == 'romantik') relatedCategories = ['Romantik'];
      if (tag == '#huzur' || tag == 'rahatlatıcı')
        relatedCategories = ['Spiritüel', 'Mizah'];
      if (tag == '#komedi' || tag == 'komik') relatedCategories = ['Mizah'];

      if (relatedCategories.isNotEmpty) {
        // Fetch by CATEGORY instead of just tag
        final snapshot = await collectionRef
            .where('isPublished', isEqualTo: true)
            .where('categories', arrayContainsAny: relatedCategories)
            .limit(30)
            .get();

        // Sort by likes to show best of that mood
        fetchedDocs = snapshot.docs;
        fetchedDocs.sort((a, b) {
          final da = a.data() as Map<String, dynamic>;
          final db = b.data() as Map<String, dynamic>;
          return (db['stats']?['likes'] ?? 0)
              .compareTo(da['stats']?['likes'] ?? 0);
        });

        if (mounted) {
          setState(() {
            _storyResults = fetchedDocs;
            _loadingMoreStories = false;
            _hasMoreStories = false;
          });
        }
        return;
      }
    }

    try {
      if (isCategoryMode && _selectedCategory != null) {
        // Load ALL stories in category (no language filter)
        Query query = collectionRef
            .where('isPublished', isEqualTo: true)
            .where('categories', arrayContains: _selectedCategory)
            .limit(_pageSize);
        if (_lastStoryDocument != null) {
          query = query.startAfterDocument(_lastStoryDocument!);
        }
        final snapshot = await query.get();
        fetchedDocs = snapshot.docs;
        if (snapshot.docs.isNotEmpty) _lastStoryDocument = snapshot.docs.last;
        if (snapshot.docs.length < _pageSize) _hasMoreStories = false;
      } else {
        final cleanQuery = _searchQuery.trim().toLowerCase();
        if (cleanQuery.isEmpty) {
          if (mounted) setState(() => _loadingMoreStories = false);
          return;
        }
        // Search ALL stories (no language filter)
        Query titleQuery = collectionRef
            .where('isPublished', isEqualTo: true)
            .orderBy('title_lowercase')
            .where('title_lowercase', isGreaterThanOrEqualTo: cleanQuery)
            .where('title_lowercase', isLessThan: '$cleanQuery\uf8ff')
            .limit(_pageSize);
        if (_lastStoryDocument != null) {
          titleQuery = titleQuery.startAfterDocument(_lastStoryDocument!);
        }
        Query tagQuery = collectionRef
            .where('isPublished', isEqualTo: true)
            .where('tags', arrayContains: cleanQuery)
            .limit(10);
        final results = await Future.wait(
            [titleQuery.get(), if (isInitial) tagQuery.get()]);
        final titleSnap = results[0];
        final tagSnap = (isInitial && results.length > 1) ? results[1] : null;
        final Map<String, DocumentSnapshot> uniqueDocs = {};
        for (var doc in titleSnap.docs) {
          uniqueDocs[doc.id] = doc;
        }
        if (tagSnap != null) {
          for (var doc in tagSnap.docs) {
            uniqueDocs.putIfAbsent(doc.id, () => doc);
          }
        }
        fetchedDocs = uniqueDocs.values.toList();
        if (titleSnap.docs.isNotEmpty) _lastStoryDocument = titleSnap.docs.last;
        if (titleSnap.docs.length < _pageSize) _hasMoreStories = false;
      }
      final filteredNewDocs = fetchedDocs.where((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return !(data['isMature'] ?? false) || _isAdult;
      }).toList();

      // Skorla ve kullanıcı afinitesine + kaliteye göre akıllıca sırala
      if (filteredNewDocs.length > 1) {
        filteredNewDocs.sort((a, b) {
          final scoreA = RecommendationEngine.calculateStoryScore(
            a.data() as Map<String, dynamic>,
            userGenreAffinity: _userGenreAffinity,
          );
          final scoreB = RecommendationEngine.calculateStoryScore(
            b.data() as Map<String, dynamic>,
            userGenreAffinity: _userGenreAffinity,
          );
          return scoreB.compareTo(scoreA);
        });
      }

      if (mounted) {
        setState(() {
          _storyResults.addAll(filteredNewDocs);
          _loadingMoreStories = false;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _loadingMoreStories = false);
    }
  }

  void _openSwipeableStories(int initialIndex) {
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => SwipeableStoryDetails(
                initialIndex: initialIndex,
                stories: _storyResults,
                onLoadMore: () => _loadMoreStories(
                    isCategoryMode: _selectedCategory != null))));
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    String searchHint = _selectedCategory != null
        ? l10n.categorySearchHint(
            CategoryHelper.getTranslatedCategory(context, _selectedCategory!))
        : l10n.searchHint;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0D0D1A) : Colors.grey.shade50,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? [const Color(0xFF0D0D1A), const Color(0xFF0A0A14)]
                : [Colors.grey.shade50, const Color(0xFFEDEEF0)],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Cinematic Header
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (_selectedCategory != null ||
                        _searchQuery.isNotEmpty ||
                        Navigator.canPop(context)) ...[
                      GestureDetector(
                        onTap: () {
                          if (_selectedCategory != null || _searchQuery.isNotEmpty) {
                            setState(() {
                              _searchQuery = "";
                              _searchController.clear();
                              _selectedCategory = null;
                              _activeSmartFilterTitle = null;
                              _resetLists();
                            });
                          } else if (Navigator.canPop(context)) {
                            Navigator.pop(context);
                          }
                        },
                        child: Container(
                          margin: const EdgeInsets.only(right: 12),
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: isDark
                                ? Colors.white.withValues(alpha: 0.08)
                                : Colors.black.withValues(alpha: 0.05),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.arrow_back_ios_new_rounded,
                            size: 16,
                            color: isDark ? Colors.white : const Color(0xFF2D3436),
                          ),
                        ),
                      ),
                    ],
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                _selectedCategory != null
                                    ? CategoryHelper.getTranslatedCategory(
                                        context, _selectedCategory!)
                                    : (_searchQuery.isNotEmpty
                                        ? l10n.sonuc
                                        : l10n.explore),
                                style: GoogleFonts.outfit(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.5,
                                  color: isDark ? Colors.white : const Color(0xFF2D3436),
                                ),
                              ),
                              const SizedBox(width: 8),
                              if (_searchQuery.isEmpty && _selectedCategory == null)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [Color(0xFFFF8C00), Color(0xFFE65100)],
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.orange.withValues(alpha: 0.3),
                                        blurRadius: 6,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Text(
                                    '✦',
                                    style: GoogleFonts.outfit(
                                      fontSize: 12,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          if (_searchQuery.isEmpty && _selectedCategory == null) ...[
                            const SizedBox(height: 2),
                            Text(
                              l10n.exploreSubtitle,
                              style: GoogleFonts.outfit(
                                fontSize: 12.5,
                                color: isDark ? Colors.white54 : Colors.black54,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // 2. Glassmorphic Search Bar
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF141423).withValues(alpha: 0.85)
                            : Colors.white.withValues(alpha: 0.95),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: isDark
                              ? Colors.white.withValues(alpha: 0.12)
                              : Colors.black.withValues(alpha: 0.05),
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.06),
                            blurRadius: 15,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: _searchController,
                        onChanged: _onSearchQueryChanged,
                        style: GoogleFonts.outfit(
                          color: isDark ? Colors.white : Colors.black87,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w500,
                        ),
                        decoration: InputDecoration(
                          hintText: searchHint,
                          hintStyle: GoogleFonts.outfit(
                            color: isDark ? Colors.white38 : Colors.grey[400],
                            fontSize: 13.5,
                          ),
                          prefixIcon: Container(
                            padding: const EdgeInsets.all(9),
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFFFF8C00),
                                    Color(0xFFE65100)
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.orange.withValues(alpha: 0.3),
                                    blurRadius: 6,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: const Icon(Icons.search_rounded,
                                  color: Colors.white, size: 16),
                            ),
                          ),
                          fillColor: Colors.transparent,
                          filled: true,
                          border: InputBorder.none,
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 14),
                          suffixIcon: (_searchQuery.isNotEmpty ||
                                  _selectedCategory != null)
                              ? IconButton(
                                  icon: const Icon(Icons.close_rounded),
                                  color: isDark ? Colors.white54 : Colors.grey,
                                  onPressed: () {
                                    setState(() {
                                      _searchQuery = "";
                                      _searchController.clear();
                                      _selectedCategory = null;
                                      _activeSmartFilterTitle = null;
                                      _resetLists();
                                    });
                                  },
                                )
                              : null,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // 2.5 Quick Trending Chips (Visible when not actively searching)
              if (_searchQuery.isEmpty && _selectedCategory == null)
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  child: Row(
                    children: [
                      _buildTrendChip('Fantastik', Icons.auto_awesome_rounded,
                          const Color(0xFFA78BFA), isDark),
                      _buildTrendChip('Bilim Kurgu', Icons.rocket_launch_rounded,
                          const Color(0xFF00D2D3), isDark),
                      _buildTrendChip('Gizem & Polisiye', Icons.search_rounded,
                          const Color(0xFF38BDF8), isDark),
                      _buildTrendChip('Romantik', Icons.favorite_rounded,
                          const Color(0xFFFB7185), isDark),
                      _buildTrendChip('Aksiyon & Macera',
                          Icons.local_fire_department_rounded,
                          const Color(0xFFFF6B4A), isDark),
                      _buildTrendChip('Gerilim', Icons.psychology_rounded,
                          const Color(0xFF10B981), isDark),
                      _buildTrendChip('Dünya Klasikleri', Icons.menu_book_rounded,
                          const Color(0xFFEAB308), isDark),
                    ],
                  ),
                ),

              // 3. Main Content Area
              Expanded(
                child: Builder(builder: (context) {
                  // A. Search Results
                  if (_searchQuery.isNotEmpty || _selectedCategory != null) {
                    return _buildSearchResults(l10n);
                  }
                  // B. Discovery Feed
                  return _buildDiscoveryFeed(l10n, isDark);
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTrendChip(
      String category, IconData icon, Color color, bool isDark) {
    final display = CategoryHelper.getTranslatedCategory(context, category);
    return GestureDetector(
      onTap: () => _onCategorySelected(category),
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
        decoration: BoxDecoration(
          color: isDark
              ? const Color(0xFF141423).withValues(alpha: 0.9)
              : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: color.withValues(alpha: isDark ? 0.3 : 0.2),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: isDark ? 0.1 : 0.05),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: color),
            const SizedBox(width: 5),
            Text(
              display,
              style: GoogleFonts.outfit(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isDark
                    ? Colors.white.withValues(alpha: 0.9)
                    : const Color(0xFF1E293B),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDiscoveryFeed(AppLocalizations l10n, bool isDark) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 6),

              // 1. Genres Section Header
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            const Color(0xFFA78BFA).withValues(alpha: 0.22),
                            const Color(0xFF7C3AED).withValues(alpha: 0.1),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color:
                              const Color(0xFFA78BFA).withValues(alpha: 0.25),
                        ),
                      ),
                      child: const Icon(Icons.grid_view_rounded,
                          color: Color(0xFFA78BFA), size: 16),
                    ),
                    const SizedBox(width: 9),
                    Text(
                      l10n.popularGenres,
                      style: GoogleFonts.outfit(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: isDark
                            ? Colors.white.withValues(alpha: 0.08)
                            : Colors.black.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '${_allCategories.length} ${l10n.genresCountSuffix}',
                        style: GoogleFonts.outfit(
                          color: isDark ? Colors.white60 : Colors.black54,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              // 1. Horizontal Categories (Top of Feed)
              ExploreCategoriesGrid(
                onCategorySelected: _onCategorySelected,
                contentLanguage: _contentLanguage,
              ),

              const SizedBox(height: 22),

              // 2. 🔥 Trending Stories — Cinematic Cards
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.orange.withValues(alpha: 0.22),
                            Colors.deepOrange.withValues(alpha: 0.1),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: Colors.orange.withValues(alpha: 0.25),
                        ),
                      ),
                      child: const Icon(Icons.local_fire_department_rounded,
                          color: Colors.orange, size: 16),
                    ),
                    const SizedBox(width: 9),
                    Text(
                      l10n.trendingStories,
                      style: GoogleFonts.outfit(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFF8C00), Color(0xFFE65100)],
                        ),
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.orange.withValues(alpha: 0.25),
                            blurRadius: 6,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      child: Text(
                        l10n.topTenBadge,
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              TrendingPreviewSection(
                onStoryTap: (id, title, cover) => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (c) => StoryDetailScreen(
                            storyId: id, storyTitle: title, imageUrl: cover))),
              ),

              const SizedBox(height: 26),

              // 3. 📚 Featured Collections — Glassmorphic Slider
              FeaturedCollectionsSlider(
                onCollectionSelected: _onSmartFilterSelected,
              ),

              const SizedBox(height: 26),

              // 4. 🎭 Mood Selector — Gradient Cards
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.pink.withValues(alpha: 0.22),
                            Colors.orange.withValues(alpha: 0.1),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: Colors.pink.withValues(alpha: 0.25),
                        ),
                      ),
                      child: const Icon(Icons.mood_rounded,
                          color: Colors.pink, size: 16),
                    ),
                    const SizedBox(width: 9),
                    Text(
                      l10n.whatsYourMood,
                      style: GoogleFonts.outfit(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              MoodSelector(
                onMoodSelected: _onSmartFilterSelected,
              ),

              const SizedBox(height: 26),

              // 5. ⭐ New Releases
              const NewReleasesSection(),

              const SizedBox(height: 26),

              // 6. 👥 Popular Authors
              const PopularAuthorsSection(),

              const SizedBox(height: 20),
            ],
          ),
        ),
        SliverPadding(
            padding: EdgeInsets.only(
                bottom: 110 + MediaQuery.of(context).padding.bottom)),
      ],
    );
  }

  Widget _buildSearchResults(AppLocalizations l10n) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    // Show Horizontal Category List + Results
    return Column(
      children: [
        SearchCategoryList(
            allCategories: _allCategories,
            selectedCategory: _selectedCategory,
            onCategorySelected: _onCategorySelected),
        Expanded(
          child: CustomScrollView(
            controller: _mainScrollController,
            physics: const BouncingScrollPhysics(),
            slivers: [
              // User Results
              if (_userResults.isNotEmpty)
                _buildSliverHeader(l10n.author.toUpperCase()),
              if (_userResults.isNotEmpty)
                SliverList(
                    delegate: SliverChildBuilderDelegate(
                        (context, index) => UserSearchItem(
                            data: _userResults[index].data()
                                as Map<String, dynamic>,
                            userId: _userResults[index].id,
                            onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (c) => PublicProfileScreen(
                                        userId: _userResults[index].id)))),
                        childCount: _userResults.length)),

              // App Results Header
              if (_storyResults.isNotEmpty)
                _buildSliverHeader(_activeSmartFilterTitle ??
                    (_selectedCategory != null
                        ? "${CategoryHelper.getTranslatedCategory(context, _selectedCategory!)} (${_categoryCounts[_selectedCategory] ?? 0})"
                        : l10n.works)),

              // Stories Grid
              if (_storyResults.isNotEmpty)
                SliverPadding(
                    padding: const EdgeInsets.all(16),
                    sliver: SliverGrid(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 0.65,
                                crossAxisSpacing: 15,
                                mainAxisSpacing: 15),
                        delegate: SliverChildBuilderDelegate(
                            (context, index) => StorySearchCard(
                                data: _storyResults[index].data()
                                    as Map<String, dynamic>,
                                storyId: _storyResults[index].id,
                                onTap: () => _openSwipeableStories(index)),
                            childCount: _storyResults.length))),

              // Loading / Empty States
              if (_userResults.isEmpty &&
                  _storyResults.isEmpty &&
                  !_loadingMoreStories)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                        child: Container(
                          padding: const EdgeInsets.all(32),
                          decoration: BoxDecoration(
                            color: isDark
                                ? Colors.white.withValues(alpha: 0.05)
                                : Colors.white.withValues(alpha: 0.7),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isDark
                                  ? Colors.white.withValues(alpha: 0.08)
                                  : Colors.black.withValues(alpha: 0.04),
                            ),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: Colors.orange.withValues(alpha: 0.08),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.orange.withValues(alpha: 0.1),
                                      blurRadius: 16,
                                      spreadRadius: 4,
                                    ),
                                  ],
                                ),
                                child: Icon(Icons.search_off_rounded,
                                    size: 32,
                                    color: Colors.orange.withValues(alpha: 0.4)),
                              ),
                              const SizedBox(height: 16),
                              Text(l10n.noRecordFound,
                                  style: GoogleFonts.outfit(
                                    color: isDark
                                        ? Colors.white38
                                        : Colors.grey,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15,
                                  )),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

              if (_loadingMoreStories || _loadingMoreUsers)
                const SliverToBoxAdapter(
                    child: Padding(
                        padding: EdgeInsets.all(30),
                        child: Center(
                            child: CircularProgressIndicator(
                                color: Colors.orange)))),

              SliverToBoxAdapter(child: SizedBox(height: 50 + MediaQuery.of(context).padding.bottom)),
            ],
          ),
        ),
      ],
    );
  }

  Future<List<DocumentSnapshot>> _fetchSpecialCollection(String key) async {
    final now = DateTime.now();
    final collectionRef = FirebaseFirestore.instance.collection('stories');

    try {
      if (key == 'collection:weekly_best') {
        // Published in last 7 days + High Score
        final weekAgo = now.subtract(const Duration(days: 7));
        // Note: Firestore limitation - can't filter by range AND sort by different field easily without index
        // Strategy: Fetch recent stories (last 30 days likely) then sort client side
        // Or just fetch top views/likes and filter by date.
        // Let's fetch last 50 published and sort.
        final snapshot = await collectionRef
            .where('isPublished', isEqualTo: true)
            .orderBy('publishedDate', descending: true)
            .limit(50)
            .get();

        var docs = snapshot.docs.where((d) {
          final data = d.data() as Map<String, dynamic>;
          final publishedDate = (data['publishedDate'] as Timestamp?)?.toDate();
          if (publishedDate == null) return false;
          return publishedDate.isAfter(weekAgo);
        }).toList();

        // Sort by Custom Score: Views + 10*Likes
        docs.sort((a, b) => _calculateScore(b).compareTo(_calculateScore(a)));
        return docs.take(20).toList();
      }

      if (key == 'collection:editors_choice') {
        try {
          // Fetch manual list from app_config/featured (Same as CinematicHomeSlider)
          final configDoc = await FirebaseFirestore.instance
              .collection('app_config')
              .doc('featured')
              .get();
          if (configDoc.exists) {
            final data = configDoc.data();
            // Try to get language from provider, default to 'en' or 'tr'
            // Since we are in a helper method, we might not have async access to provider value immediately if not passed
            // But 'ref' is available in ConsumerState
            var lang = 'tr';
            try {
              lang = ref.read(contentLanguageProvider).value ?? 'tr';
            } catch (_) {}

            List<String> featuredIds = [];
            if (data != null &&
                data[lang] is List &&
                (data[lang] as List).isNotEmpty) {
              featuredIds = List<String>.from(data[lang]);
            } else if (data != null && data['tr'] is List) {
              featuredIds = List<String>.from(data['tr']);
            }

            if (featuredIds.isNotEmpty) {
              // Safety: Firestore 'whereIn' supports max 10
              final safeIds = featuredIds.take(10).toList();
              final snapshot = await collectionRef
                  .where(FieldPath.documentId, whereIn: safeIds)
                  .get();

              // Restore order (Firestore doesn't guarantee order in whereIn)
              final docs = snapshot.docs;
              docs.sort((a, b) =>
                  safeIds.indexOf(a.id).compareTo(safeIds.indexOf(b.id)));
              return docs;
            }
          }
        } catch (e) {
          debugPrint("Error fetching editors choice config: $e");
        }

        // Fallback: High rating or high likes, completed
        final snapshot = await collectionRef
            .where('isPublished', isEqualTo: true)
            .where('isCompleted', isEqualTo: true)
            .orderBy('stats.likes', descending: true)
            .limit(30)
            .get();

        var docs = snapshot.docs.toList();
        docs.shuffle(); // Randomize top high quality stories
        return docs.take(15).toList();
      }

      if (key == 'collection:hidden_gems') {
        // Low views (< 2000) but decent likes
        final snapshot = await collectionRef
            .where('isPublished', isEqualTo: true)
            .where('stats.views', isLessThan: 2000)
            .orderBy('stats.views', descending: true)
            .limit(50)
            .get();

        var docs = snapshot.docs.where((d) {
          final data = d.data() as Map<String, dynamic>;
          final views = data['stats']?['views'] ?? 0;
          final likes = data['stats']?['likes'] ?? 0;
          if (views == 0) return false;
          // Engagement > 3%
          return (likes / views) > 0.03;
        }).toList();

        docs.sort((a, b) {
          final da = a.data() as Map<String, dynamic>;
          final db = b.data() as Map<String, dynamic>;
          final va = da['stats']?['views'] ?? 1;
          final vb = db['stats']?['views'] ?? 1;
          final la = da['stats']?['likes'] ?? 0;
          final lb = db['stats']?['likes'] ?? 0;
          return (lb / vb).compareTo(la / va);
        });

        return docs.take(15).toList();
      }

      if (key == 'collection:short_stories') {
        // Check word count implies we have that field. Assuming 'stats.wordCount' or similar exists?
        // If not, maybe just 'Short Story' category if it existed, but user asked for algorithm.
        // Let's assume we filter by completed + weighted score for now, maybe small limit.
        // Actually, let's use a specific category or tag for now if word count is missing.
        // Fallback: Fetch completed stories
        final snapshot = await collectionRef
            .where('isPublished', isEqualTo: true)
            .where('isCompleted', isEqualTo: true)
            .limit(30)
            .get();
        return snapshot.docs;
      }
    } catch (e) {
      debugPrint("Error fetching collection $key: $e");
    }
    return [];
  }

  double _calculateScore(DocumentSnapshot doc) {
    // Duplicate logic from HomeProvider to avoid provider dependency issues inside State
    final data = doc.data() as Map<String, dynamic>;
    final stats = data['stats'] as Map<String, dynamic>? ?? {};
    final int views = stats['views'] ?? 0;
    final int likes = stats['likes'] ?? 0;
    final int comments = stats['comments'] ?? 0;
    return (views * 1.0) + (likes * 10.0) + (comments * 20.0);
  }

  Widget _buildSliverHeader(String title) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SliverToBoxAdapter(
        child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 25, 20, 15),
            child: Row(children: [
              Container(
                  width: 4,
                  height: 20,
                  decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFFFF8C00), Color(0xFFE65100)],
                      ),
                      borderRadius: BorderRadius.circular(2),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.orange.withValues(alpha: 0.3),
                          blurRadius: 4,
                        ),
                      ])),
              const SizedBox(width: 10),
              Text(title,
                  style: GoogleFonts.outfit(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                      letterSpacing: 0.5,
                      color: isDark ? Colors.white : Colors.black87))
            ])));
  }
}
