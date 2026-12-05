import 'dart:io';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/utils/category_helper.dart';
import '../database/app_database.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';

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
import '../services/reading_habit_service.dart';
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
  final FocusNode _searchFocusNode = FocusNode();
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";
  String? _selectedCategory;
  String? _activeSmartFilterTitle;
  String _selectedFormat = 'all'; // 'all' | 'text' | 'audio' | 'interactive'
  Timer? _searchTimer;

  final List<String> _allCategories = CategoryHelper.allCategories;

  final Map<String, int> _categoryCounts = {};
  Map<String, dynamic> _userGenreAffinity = {};
  UserHabitProfile? _habitProfile;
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
    _loadHabitProfile();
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

  Future<void> _loadHabitProfile() async {
    final profile = await ReadingHabitService.instance.getProfile();
    if (mounted) {
      setState(() => _habitProfile = profile);
    }
  }

  @override
  void dispose() {
    _searchTimer?.cancel();
    _searchFocusNode.dispose();
    _searchController.dispose();
    _mainScrollController.dispose();
    super.dispose();
  }

  Future<void> _loadCategoryCounts() async {
    // 1. Load from Hive cache instantly
    for (var cat in _allCategories) {
      final cachedCount = AppDatabase.getCategoryCount(cat);
      if (cachedCount != null && mounted) {
        _categoryCounts[cat] = cachedCount;
      }
    }
    if (mounted && _categoryCounts.isNotEmpty) {
      setState(() {});
    }

    // 2. Single document read from app_config/category_counts (replaces 58 .count() queries)
    try {
      final doc = await FirebaseFirestore.instance
          .collection('app_config')
          .doc('category_counts')
          .get()
          .timeout(const Duration(seconds: 4));
      final data = doc.data();
      if (data == null || !mounted) return;
      final countsMap = (data['counts'] is Map)
          ? Map<String, dynamic>.from(data['counts'] as Map)
          : data;
      final Map<String, int> updated = {};
      for (var cat in _allCategories) {
        final val = countsMap[cat];
        if (val is num) {
          updated[cat] = val.toInt();
          AppDatabase.saveCategoryCount(cat, val.toInt());
        }
      }
      if (updated.isNotEmpty && mounted) {
        setState(() => _categoryCounts.addAll(updated));
      }
    } catch (_) {
      // Keep cached counts safely on offline/missing doc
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

    if (_searchQuery.startsWith('format:')) {
      final fmt = _searchQuery.substring('format:'.length);
      try {
        QuerySnapshot snapshot;
        if (fmt == 'interactive') {
          snapshot = await collectionRef
              .where('storyFormat', isEqualTo: 'interactive')
              .limit(40)
              .get();
        } else {
          snapshot = await collectionRef
              .where('isPublished', isEqualTo: true)
              .orderBy('stats.views', descending: true)
              .limit(60)
              .get();
        }
        final matched = snapshot.docs.where((d) {
          final data = d.data() as Map<String, dynamic>;
          if (data['isPublished'] != true) return false;
          if ((data['isMature'] ?? false) && !_isAdult) return false;
          return _storyMatchesFormat(data, fmt);
        }).toList();
        if (mounted) {
          setState(() {
            _storyResults = matched;
            _loadingMoreStories = false;
            _hasMoreStories = false;
          });
        }
      } catch (_) {
        if (mounted) {
          setState(() {
            _loadingMoreStories = false;
            _hasMoreStories = false;
          });
        }
      }
      return;
    }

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
      final List<String> relatedCategories = switch (tag) {
        '#hüzün' || 'hüzünlü' || '#sad' => ['Dram', 'Şiir'],
        '#aksiyon' || 'heyecanlı' || '#action' => ['Aksiyon & Macera', 'Gerilim'],
        '#korku' || 'korkutucu' || '#horror' => ['Korku', 'Gerilim'],
        '#aşk' || 'romantik' || '#romance' => ['Romantik'],
        '#huzur' || 'rahatlatıcı' || '#calm' => ['Spiritüel', 'Mizah'],
        '#gizem' || '#mystery' => ['Gizem & Polisiye'],
        '#komedi' || 'komik' || '#comedy' => ['Mizah'],
        _ => const [],
      };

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
        // Fetch top 30 by engagement rather than arbitrary unsorted 10, then habit-rank
        Query query = collectionRef
            .where('isPublished', isEqualTo: true)
            .where('categories', arrayContains: _selectedCategory)
            .orderBy('stats.views', descending: true)
            .limit(25);
        if (_lastStoryDocument != null) {
          query = query.startAfterDocument(_lastStoryDocument!);
        }
        final snapshot = await query.get();
        fetchedDocs = snapshot.docs;
        if (snapshot.docs.isNotEmpty) _lastStoryDocument = snapshot.docs.last;
        if (snapshot.docs.length < 25) _hasMoreStories = false;
      } else {
        final cleanQuery = _searchQuery
            .trim()
            .replaceAll('İ', 'i')
            .replaceAll('I', 'ı')
            .toLowerCase()
            .replaceAll('\u0307', '');
        final foldTr = (String s) => s
            .replaceAll('İ', 'i')
            .replaceAll('I', 'ı')
            .toLowerCase()
            .replaceAll('\u0307', '')
            .replaceAll('ı', 'i')
            .replaceAll('ş', 's')
            .replaceAll('ğ', 'g')
            .replaceAll('ü', 'u')
            .replaceAll('ö', 'o')
            .replaceAll('ç', 'c');
        final foldedQuery = foldTr(_searchQuery.trim());
        if (cleanQuery.isEmpty) {
          if (mounted) setState(() => _loadingMoreStories = false);
          return;
        }
        if (isInitial && cleanQuery.length >= 2) {
          AppDatabase.addSearchToHistory(cleanQuery);
        }
        // Search ALL stories (prefix + keywords + recent substring/author fallback)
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
        Query keywordQuery = collectionRef
            .where('isPublished', isEqualTo: true)
            .where('keywords', arrayContains: cleanQuery)
            .limit(15);
        Query recentQuery = collectionRef
            .where('isPublished', isEqualTo: true)
            .orderBy('publishedDate', descending: true)
            .limit(60);
        final results = await Future.wait([
          titleQuery.get(),
          if (isInitial) tagQuery.get(),
          if (isInitial) keywordQuery.get(),
          if (isInitial) recentQuery.get(),
        ]);
        final titleSnap = results[0];
        final tagSnap = (isInitial && results.length > 1) ? results[1] : null;
        final keywordSnap = (isInitial && results.length > 2) ? results[2] : null;
        final recentSnap = (isInitial && results.length > 3) ? results[3] : null;
        final Map<String, DocumentSnapshot> uniqueDocs = {};
        for (var doc in titleSnap.docs) {
          uniqueDocs[doc.id] = doc;
        }
        if (tagSnap != null) {
          for (var doc in tagSnap.docs) {
            uniqueDocs.putIfAbsent(doc.id, () => doc);
          }
        }
        if (keywordSnap != null) {
          for (var doc in keywordSnap.docs) {
            uniqueDocs.putIfAbsent(doc.id, () => doc);
          }
        }
        if (recentSnap != null) {
          for (var doc in recentSnap.docs) {
            final d = doc.data() as Map<String, dynamic>;
            final t = foldTr((d['title'] ?? '').toString());
            final a = foldTr((d['authorName'] ?? '').toString());
            final s = foldTr((d['summary'] ?? '').toString());
            if (t.contains(foldedQuery) || a.contains(foldedQuery) || s.contains(foldedQuery)) {
              uniqueDocs.putIfAbsent(doc.id, () => doc);
            }
          }
        }
        fetchedDocs = uniqueDocs.values.toList();
        if (titleSnap.docs.isNotEmpty) _lastStoryDocument = titleSnap.docs.last;
        if (titleSnap.docs.length < _pageSize) _hasMoreStories = false;
      }
      final filteredNewDocs = fetchedDocs.where((doc) {
        final data = doc.data() as Map<String, dynamic>;
        final matureOk = !(data['isMature'] ?? false) || _isAdult;
        return matureOk && _storyMatchesFormat(data, _selectedFormat);
      }).toList();

      // Skorla ve kullanıcı okuma alışkanlıklarına + kaliteye göre sırala
      final habit = _habitProfile ?? await ReadingHabitService.instance.getProfile();
      if (filteredNewDocs.length > 1) {
        filteredNewDocs.sort((a, b) {
          final da = Map<String, dynamic>.from(a.data() as Map<String, dynamic>)
            ..['_id'] = a.id;
          final db = Map<String, dynamic>.from(b.data() as Map<String, dynamic>)
            ..['_id'] = b.id;
          final scoreA = RecommendationEngine.calculateStoryScore(
            da,
            userGenreAffinity: _userGenreAffinity,
            habitProfile: habit,
            userRecentTags: habit.topTags(),
          );
          final scoreB = RecommendationEngine.calculateStoryScore(
            db,
            userGenreAffinity: _userGenreAffinity,
            habitProfile: habit,
            userRecentTags: habit.topTags(),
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

  bool _storyMatchesFormat(Map<String, dynamic> data, String fmt) {
    if (fmt == 'all') return true;
    final bool hasAudio =
        (data['podcast'] is Map && data['podcast']['isEnabled'] == true) ||
            data['storyFormat'] == 'audio';
    final bool isInteractive = data['storyFormat'] == 'interactive';
    final bool isDuet =
        data['coAuthorIds'] is List && (data['coAuthorIds'] as List).isNotEmpty;
    return switch (fmt) {
      'audio' => hasAudio,
      'interactive' => isInteractive,
      'duet' => isDuet,
      'text' => !isInteractive && !hasAudio,
      _ => true,
    };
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
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;
    final String searchHint = _selectedCategory != null
        ? l10n.categorySearchHint(
            CategoryHelper.getTranslatedCategory(context, _selectedCategory!))
        : l10n.searchHint;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Neo-Swiss Discovery Header
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (_selectedCategory != null ||
                      _searchQuery.isNotEmpty ||
                      Navigator.canPop(context)) ...[
                    FolioIconButton(
                      icon: Icons.arrow_back_rounded,
                      size: 38,
                      borderRadius: 10,
                      onPressed: () {
                        if (_selectedCategory != null || _searchQuery.isNotEmpty) {
                          setState(() {
                            _searchQuery = '';
                            _searchController.clear();
                            _selectedCategory = null;
                            _activeSmartFilterTitle = null;
                            _resetLists();
                          });
                        } else if (Navigator.canPop(context)) {
                          Navigator.pop(context);
                        }
                      },
                    ),
                    const SizedBox(width: 8),
                  ],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                _selectedCategory != null
                                    ? CategoryHelper.getTranslatedCategory(
                                        context, _selectedCategory!)
                                    : (_searchQuery.isNotEmpty
                                        ? l10n.sonuc
                                        : l10n.explore),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: FolioTypography.display(
                                  color: t.inkPrimary,
                                  fontSize: 25,
                                  letterSpacing: -0.7,
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (_searchQuery.isEmpty && _selectedCategory == null) ...[
                          const SizedBox(height: 2),
                          Text(
                            l10n.exploreSubtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: FolioTypography.body(
                              color: t.inkSecondary,
                              fontSize: 12.5,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 2. Kinetic Command Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Container(
                decoration: BoxDecoration(
                  color: t.surfaceCard,
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  border: Border.all(
                    color: t.borderSubtle,
                    width: FolioMetrics.hairline,
                  ),
                ),
                child: TextField(
                  controller: _searchController,
                  focusNode: _searchFocusNode,
                  keyboardType: TextInputType.text,
                  textInputAction: TextInputAction.search,
                  enableInteractiveSelection: true,
                  onSubmitted: (_) => _loadInitialSearchData(),
                  onChanged: _onSearchQueryChanged,
                  style: FolioTypography.body(
                    color: t.inkPrimary,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w500,
                  ),
                  decoration: InputDecoration(
                    hintText: searchHint,
                    hintStyle: FolioTypography.body(
                      color: t.inkMuted,
                      fontSize: 13.5,
                    ),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: t.signalCoral,
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.innerRadius + 2),
                        ),
                        child: const Icon(
                          Icons.search_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                    fillColor: Colors.transparent,
                    filled: true,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 14),
                    suffixIcon: (_searchQuery.isNotEmpty ||
                            _selectedCategory != null)
                        ? IconButton(
                            icon: const Icon(Icons.close_rounded),
                            color: t.inkSecondary,
                            onPressed: () {
                              setState(() {
                                _searchQuery = '';
                                _searchController.clear();
                                _selectedCategory = null;
                                _activeSmartFilterTitle = null;
                                _selectedFormat = 'all';
                                _resetLists();
                              });
                            },
                          )
                        : null,
                  ),
                ),
              ),
            ),

            // 2.5 Quick Genre Command Strip
            if (_searchQuery.isEmpty && _selectedCategory == null)
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: Row(
                  children: [
                    _buildTrendChip('Fantastik', Icons.auto_awesome_rounded, t),
                    _buildTrendChip('Bilim Kurgu', Icons.rocket_launch_rounded, t),
                    _buildTrendChip('Gizem & Polisiye', Icons.search_rounded, t),
                    _buildTrendChip('Romantik', Icons.favorite_outline_rounded, t),
                    _buildTrendChip(
                      'Aksiyon & Macera',
                      Icons.local_fire_department_rounded,
                      t,
                    ),
                    _buildTrendChip('Gerilim', Icons.psychology_rounded, t),
                    _buildTrendChip('Dünya Klasikleri', Icons.menu_book_rounded, t),
                  ],
                ),
              ),

            // 3. Main Content Area
            Expanded(
              child: Builder(
                builder: (context) {
                  if (_searchQuery.isNotEmpty || _selectedCategory != null) {
                    return _buildSearchResults(l10n);
                  }
                  return _buildDiscoveryFeed(l10n);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTrendChip(String category, IconData icon, FolioTokens t) {
    final display = CategoryHelper.getTranslatedCategory(context, category);
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        _onCategorySelected(category);
      },
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: BorderRadius.circular(FolioMetrics.innerRadius + 2),
          border: Border.all(
            color: t.borderSubtle,
            width: FolioMetrics.hairline,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: t.signalCoral),
            const SizedBox(width: 6),
            Text(
              display,
              style: FolioTypography.display(
                color: t.inkPrimary,
                fontSize: 12,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.15,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDiscoveryFeed(AppLocalizations l10n) {
    final t = context.folio;
    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),

              FolioSectionHeader(
                title: l10n.popularGenres,
                accentColor: t.signalCoral,
                actionLabel: '${_allCategories.length}',
                onActionTap: () => _onCategorySelected(_allCategories.first),
              ),
              const SizedBox(height: 12),

              ExploreCategoriesGrid(
                onCategorySelected: _onCategorySelected,
                contentLanguage: _contentLanguage,
              ),

              const SizedBox(height: 22),

              FolioSectionHeader(
                title: l10n.trendingStories,
                accentColor: t.signalCoral,
                actionLabel: folioUpper(context, l10n.topTenBadge),
                onActionTap: () =>
                    _onSmartFilterSelected('collection:weekly_best', l10n.trendingStories),
              ),
              const SizedBox(height: 12),
              TrendingPreviewSection(
                onStoryTap: (id, title, cover) => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (c) => StoryDetailScreen(
                      storyId: id,
                      storyTitle: title,
                      imageUrl: cover,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              FeaturedCollectionsSlider(
                onCollectionSelected: _onSmartFilterSelected,
              ),

              const SizedBox(height: 24),

              FolioSectionHeader(
                title: l10n.whatsYourMood,
                accentColor: t.petrolTeal,
              ),
              const SizedBox(height: 12),
              MoodSelector(
                onMoodSelected: _onSmartFilterSelected,
              ),

              const SizedBox(height: 24),

              const NewReleasesSection(),

              const SizedBox(height: 24),

              const PopularAuthorsSection(),

              const SizedBox(height: 20),
            ],
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.only(
            bottom: 112 + MediaQuery.paddingOf(context).bottom,
          ),
        ),
      ],
    );
  }

  Widget _buildSearchResults(AppLocalizations l10n) {
    final t = context.folio;
    final isTr = l10n.localeName == 'tr';
    final displayedStories =
        _selectedFormat == 'all' || _searchQuery.startsWith('format:')
            ? _storyResults
            : _storyResults.where((d) {
                final data = d.data() as Map<String, dynamic>;
                return _storyMatchesFormat(data, _selectedFormat);
              }).toList();

    return Column(
      children: [
        SearchCategoryList(
          allCategories: _allCategories,
          selectedCategory: _selectedCategory,
          onCategorySelected: _onCategorySelected,
        ),
        if (!_searchQuery.startsWith('format:'))
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              children: [
                for (final entry in [
                  ('all', l10n.all),
                  ('text', isTr ? 'Metin' : 'Text'),
                  ('audio', l10n.audioStory),
                  ('interactive', l10n.formatInteractive),
                ])
                  GestureDetector(
                    onTap: () {
                      HapticFeedback.selectionClick();
                      setState(() => _selectedFormat = entry.$1);
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: _selectedFormat == entry.$1
                            ? t.signalCoral
                            : t.surfaceCard,
                        borderRadius: BorderRadius.circular(
                          FolioMetrics.innerRadius + 2,
                        ),
                        border: Border.all(
                          color: _selectedFormat == entry.$1
                              ? t.signalCoral
                              : t.borderSubtle,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          entry.$2,
                          style: FolioTypography.mono(
                            color: _selectedFormat == entry.$1
                                ? Colors.white
                                : t.inkSecondary,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        Expanded(
          child: CustomScrollView(
            controller: _mainScrollController,
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            physics: const BouncingScrollPhysics(),
            slivers: [
              if (_userResults.isNotEmpty)
                _buildSliverHeader(l10n.author.toUpperCase()),
              if (_userResults.isNotEmpty)
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => UserSearchItem(
                      data: _userResults[index].data() as Map<String, dynamic>,
                      userId: _userResults[index].id,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (c) => PublicProfileScreen(
                            userId: _userResults[index].id,
                          ),
                        ),
                      ),
                    ),
                    childCount: _userResults.length,
                  ),
                ),

              if (displayedStories.isNotEmpty)
                _buildSliverHeader(
                  _activeSmartFilterTitle ??
                      (_selectedCategory != null
                          ? '${CategoryHelper.getTranslatedCategory(context, _selectedCategory!)} (${_categoryCounts[_selectedCategory] ?? displayedStories.length})'
                          : l10n.works),
                ),

              if (displayedStories.isNotEmpty)
                SliverPadding(
                  padding: const EdgeInsets.all(16),
                  sliver: SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.65,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 14,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final doc = displayedStories[index];
                        return StorySearchCard(
                          data: doc.data() as Map<String, dynamic>,
                          storyId: doc.id,
                          onTap: () {
                            final fullIdx = _storyResults.indexOf(doc);
                            _openSwipeableStories(fullIdx >= 0 ? fullIdx : index);
                          },
                        );
                      },
                      childCount: displayedStories.length,
                    ),
                  ),
                ),

              if (_userResults.isEmpty &&
                  displayedStories.isEmpty &&
                  !_loadingMoreStories)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 28),
                      child: FolioBentoCard(
                        padding: const EdgeInsets.all(28),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: t.signalCoral.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(
                                  FolioMetrics.midRadius,
                                ),
                              ),
                              child: Icon(
                                Icons.search_off_rounded,
                                size: 30,
                                color: t.signalCoral,
                              ),
                            ),
                            const SizedBox(height: 14),
                            Text(
                              l10n.noRecordFound,
                              textAlign: TextAlign.center,
                              style: FolioTypography.display(
                                color: t.inkSecondary,
                                fontSize: 15.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

              if (_loadingMoreStories || _loadingMoreUsers)
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.only(top: 12),
                    child: SearchResultSkeleton(count: 4),
                  ),
                ),

              SliverToBoxAdapter(
                child: SizedBox(
                  height: 60 + MediaQuery.paddingOf(context).bottom,
                ),
              ),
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
          final data = d.data();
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
          final data = d.data();
          final views = data['stats']?['views'] ?? 0;
          final likes = data['stats']?['likes'] ?? 0;
          if (views == 0) return false;
          // Engagement > 3%
          return (likes / views) > 0.03;
        }).toList();

        docs.sort((a, b) {
          final da = a.data();
          final db = b.data();
          final va = da['stats']?['views'] ?? 1;
          final vb = db['stats']?['views'] ?? 1;
          final la = da['stats']?['likes'] ?? 0;
          final lb = db['stats']?['likes'] ?? 0;
          return (lb / vb).compareTo(la / va);
        });

        return docs.take(15).toList();
      }

      if (key == 'collection:short_stories') {
        final snapshot = await collectionRef
            .where('isPublished', isEqualTo: true)
            .where('isCompleted', isEqualTo: true)
            .orderBy('stats.likes', descending: true)
            .limit(40)
            .get();
        final docs = snapshot.docs.where((d) {
          final stats = (d.data()['stats'] as Map<String, dynamic>?) ?? {};
          final words = (stats['totalWords'] as num?)?.toInt() ?? 0;
          final chapters = (stats['chapters'] as num?)?.toInt() ?? 0;
          return (words > 0 && words <= 15000) ||
              (words == 0 && chapters <= 12);
        }).toList();
        final list = docs.isNotEmpty ? docs : snapshot.docs.toList();
        list.sort((a, b) => _calculateScore(b).compareTo(_calculateScore(a)));
        return list.take(20).toList();
      }
    } catch (e) {
      debugPrint("Error fetching collection $key: $e");
    }
    return [];
  }

  double _calculateScore(DocumentSnapshot doc) {
    final raw = Map<String, dynamic>.from(doc.data() as Map<String, dynamic>)
      ..['_id'] = doc.id;
    return RecommendationEngine.calculateStoryScore(
      raw,
      userGenreAffinity: _userGenreAffinity,
      habitProfile: _habitProfile,
      userRecentTags: _habitProfile?.topTags(),
    );
  }

  Widget _buildSliverHeader(String title) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.only(top: 18, bottom: 8),
        child: FolioSectionHeader(
          title: title,
          accentColor: context.folio.signalCoral,
        ),
      ),
    );
  }
}
