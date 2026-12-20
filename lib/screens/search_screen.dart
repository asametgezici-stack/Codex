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
import '../widgets/search/trending_tags_rail.dart';
import '../widgets/search/trending_preview_section.dart';
import '../widgets/search/new_releases_section.dart';
import '../widgets/search/popular_authors_section.dart';
import 'story_detail_screen.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/home_provider.dart';
import '../services/reading_habit_service.dart';
import '../services/age_eligibility_service.dart';
import '../services/recommendation_engine.dart';
import '../services/user_service.dart';
import '../utils/discovery_matcher.dart';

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
  static const Duration _sharedPoolTtl = Duration(minutes: 15);
  static List<DocumentSnapshot>? _sharedDiscoveryPool;
  static DateTime? _sharedDiscoveryPoolAt;
  static Future<List<DocumentSnapshot>>? _sharedDiscoveryPoolInFlight;

  static Future<List<DocumentSnapshot>> _getSharedDiscoveryPool() {
    final now = DateTime.now();
    if (_sharedDiscoveryPool != null &&
        _sharedDiscoveryPoolAt != null &&
        now.difference(_sharedDiscoveryPoolAt!) < _sharedPoolTtl) {
      return Future.value(_sharedDiscoveryPool!);
    }
    if (_sharedDiscoveryPoolInFlight != null) {
      return _sharedDiscoveryPoolInFlight!;
    }

    final future = () async {
      try {
        final col = FirebaseFirestore.instance.collection('stories');
        final snaps = await Future.wait([
          col
              .where('isPublished', isEqualTo: true)
              .orderBy('stats.views', descending: true)
              .limit(35)
              .get(),
          col
              .where('isPublished', isEqualTo: true)
              .orderBy('publishedDate', descending: true)
              .limit(35)
              .get(),
        ]);
        final merged = <String, DocumentSnapshot>{};
        for (final snap in snaps) {
          for (final d in snap.docs) {
            merged.putIfAbsent(d.id, () => d);
          }
        }
        final list = merged.values.toList();
        _sharedDiscoveryPool = list;
        _sharedDiscoveryPoolAt = DateTime.now();
        return list;
      } catch (_) {
        return _sharedDiscoveryPool ?? const <DocumentSnapshot>[];
      } finally {
        _sharedDiscoveryPoolInFlight = null;
      }
    }();

    _sharedDiscoveryPoolInFlight = future;
    return future;
  }

  String _searchQuery = "";
  late TextEditingController _searchController;
  final FocusNode _searchFocusNode = FocusNode();
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";
  String? _selectedCategory;
  String? _activeSmartFilterTitle;
  String _selectedFormat = 'all'; // 'all' | 'text' | 'audio' | 'interactive'
  String _searchScope = 'all'; // 'all' | 'stories' | 'users'
  Timer? _searchTimer;
  int _userSearchGeneration = 0;

  final List<String> _allCategories = CategoryHelper.allCategories;

  final Map<String, int> _categoryCounts = {};
  final Map<String, int> _moodCounts = {};
  List<TrendingTagItem> _trendingTags = const [];
  Map<String, dynamic> _userGenreAffinity = {};
  UserHabitProfile? _habitProfile;
  bool _isAdult = false;
  String _contentLanguage = 'tr';

  final int _pageSize = 10;
  final ScrollController _mainScrollController = ScrollController();

  List<Map<String, dynamic>> _userResults = [];
  List<DocumentSnapshot> _storyResults = [];
  bool _loadingMoreUsers = false;
  bool _loadingMoreStories = false;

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
    _loadExploreIndex();
  }

  Future<void> _loadExploreIndex() async {
    // Reuse cached shared discovery pool (<=70 stories, 15m TTL) + top 20 hashtags
    // instead of scanning 270+ uncached stories on every Explore open.
    try {
      final results = await Future.wait([
        _getSharedDiscoveryPool(),
        FirebaseFirestore.instance
            .collection('hashtags')
            .orderBy('count', descending: true)
            .limit(20)
            .get()
            .timeout(const Duration(seconds: 4))
            .catchError((_) => FirebaseFirestore.instance
                .collection('hashtags')
                .limit(1)
                .get()),
      ]);

      final poolDocs = results[0] as List<DocumentSnapshot>;
      final hashtagSnap = results[1] as QuerySnapshot<Map<String, dynamic>>;

      final uniqueStories = <String, Map<String, dynamic>>{};
      for (final d in poolDocs) {
        final m = d.data() as Map<String, dynamic>?;
        if (m != null) uniqueStories.putIfAbsent(d.id, () => m);
      }

      final blockedSlugs = {'novella', 'interactive', 'audio', 'genel'};
      final categorySlugs = _allCategories
          .map((c) => DiscoveryMatcher.normalizeTagSlug(c))
          .where((s) => s.isNotEmpty)
          .toSet();

      final tagCounts = <String, int>{};
      final tagLabelVotes = <String, Map<String, int>>{};
      final moodCounts = <String, int>{
        for (final m in DiscoveryMatcher.moodKeys) m: 0
      };

      for (final data in uniqueStories.values) {
        if (AgeEligibilityService.isMatureStory(data) && !_isAdult) continue;
        final rawTags =
            (data['tags'] is List) ? (data['tags'] as List) : const [];
        final seenForBook = <String>{};
        for (final t in rawTags) {
          final rawStr = t.toString().trim();
          if (rawStr.isEmpty || rawStr.startsWith('__')) continue;
          final slug = DiscoveryMatcher.normalizeTagSlug(rawStr);
          if (slug.length < 2 ||
              slug.length > 28 ||
              seenForBook.contains(slug) ||
              blockedSlugs.contains(slug)) {
            continue;
          }
          seenForBook.add(slug);
          tagCounts[slug] = (tagCounts[slug] ?? 0) + 1;
          final lbl = DiscoveryMatcher.formatTagLabel(rawStr);
          final votes = tagLabelVotes.putIfAbsent(slug, () => {});
          final resolvedLbl = lbl.isNotEmpty ? lbl : slug;
          votes[resolvedLbl] = (votes[resolvedLbl] ?? 0) + 1;
        }
        for (final m in DiscoveryMatcher.moodKeys) {
          if (DiscoveryMatcher.moodScore(data, m) >= 24.0) {
            moodCounts[m] = (moodCounts[m] ?? 0) + 1;
          }
        }
      }

      for (final hDoc in hashtagSnap.docs) {
        final hData = hDoc.data();
        final rawName =
            (hData['name'] ?? hData['tag'] ?? hDoc.id).toString().trim();
        final hCount = (hData['count'] as num?)?.toInt() ?? 0;
        if (rawName.isEmpty || rawName.startsWith('__') || hCount <= 0) continue;
        final slug = DiscoveryMatcher.normalizeTagSlug(rawName);
        if (slug.length < 2 ||
            slug.length > 28 ||
            blockedSlugs.contains(slug) ||
            categorySlugs.contains(slug)) {
          continue;
        }
        if (hCount > (tagCounts[slug] ?? 0)) {
          tagCounts[slug] = hCount;
        }
        tagLabelVotes.putIfAbsent(slug, () {
          final lbl = DiscoveryMatcher.formatTagLabel(rawName);
          return {lbl.isNotEmpty ? lbl : slug: 1};
        });
      }

      final sorted = tagCounts.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));
      final multiUse = sorted.where((e) => e.value >= 2).toList();
      final chosen = (multiUse.length >= 6 ? multiUse : sorted).take(12).toList();

      final parsedTags = chosen.map((e) {
        String bestLbl = e.key;
        int bestVotes = -1;
        final votes = tagLabelVotes[e.key];
        if (votes != null) {
          for (final v in votes.entries) {
            if (v.value > bestVotes) {
              bestVotes = v.value;
              bestLbl = v.key;
            }
          }
        }
        return TrendingTagItem(slug: e.key, label: bestLbl, count: e.value);
      }).toList();

      if (mounted) {
        setState(() {
          _trendingTags = parsedTags;
          _moodCounts
            ..clear()
            ..addAll(moodCounts);
        });
      }
    } catch (_) {}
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
      const supportedLanguages = {
        'tr', 'en', 'de', 'fr', 'es', 'it', 'pt', 'ru', 'zh', 'hi', 'ja', 'ko',
        'ar', 'nl', 'pl', 'sv', 'da', 'nb', 'fi', 'el', 'cs', 'ro', 'hu', 'uk',
        'bg', 'hr', 'sr', 'bs', 'sk', 'sl', 'sq', 'id', 'ms', 'vi', 'th', 'fil',
        'he', 'fa', 'az', 'uz', 'kk', 'ky', 'tk', 'ka', 'bn', 'ur', 'ta', 'te',
        'mr', 'gu', 'kn', 'ml', 'pa', 'my', 'km', 'sw', 'af', 'am', 'ha', 'yo',
      };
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
        final canAccessMatureContent =
            await AgeEligibilityService.canAccessMatureContent(
          currentUserId,
        );
        if (mounted) {
          setState(() {
            _isAdult = canAccessMatureContent;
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
    final trimmed = value.trim();
    setState(() {
      _searchQuery = value;
      _selectedCategory = null;
      _activeSmartFilterTitle =
          null; // Clear smart filter title on manual search
      if (trimmed.startsWith('@')) {
        _searchScope = 'users';
      } else if (trimmed.isEmpty) {
        _searchScope = 'all';
      }
      _resetLists();
      if (trimmed.isNotEmpty) {
        _loadingMoreUsers = true;
        if (_searchScope != 'users') {
          _loadingMoreStories = true;
        }
      }
    });

    // Debounce search to prevent excessive Firestore hits (reduces connection drops)
    _searchTimer?.cancel();
    if (trimmed.isNotEmpty) {
      _searchTimer = Timer(const Duration(milliseconds: 350), () {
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
    _userSearchGeneration++;
    _userResults = [];
    _storyResults = [];
    _lastStoryDocument = null;
    _hasMoreUsers = true;
    _hasMoreStories = true;
    _loadingMoreUsers = false;
    _loadingMoreStories = false;
  }

  void _loadInitialSearchData() {
    _loadMoreUsers(isInitial: true);
    if (_searchScope != 'users') {
      _loadMoreStories(isInitial: true);
    }
  }

  void _loadCategoryStories() {
    _loadMoreStories(isInitial: true, isCategoryMode: true);
  }

  Future<void> _loadMoreUsers({bool isInitial = false}) async {
    if (!isInitial && (_loadingMoreUsers || !_hasMoreUsers)) return;
    final trimmed = _searchQuery.trim();
    final lower = trimmed.toLowerCase();
    if (trimmed.isEmpty ||
        lower.startsWith('#') ||
        lower.startsWith('mood:') ||
        lower.startsWith('tag:') ||
        lower.startsWith('collection:') ||
        lower.startsWith('format:')) {
      if (mounted) {
        setState(() {
          _loadingMoreUsers = false;
          _hasMoreUsers = false;
        });
      }
      return;
    }

    final int requestGen = ++_userSearchGeneration;
    if (mounted) {
      setState(() => _loadingMoreUsers = true);
    }
    try {
      final results = await UserService.instance.searchUsers(
        trimmed,
        limit: 30,
      );
      if (!mounted || requestGen != _userSearchGeneration) return;
      setState(() {
        _userResults = results;
        _hasMoreUsers = false;
        _loadingMoreUsers = false;
      });
    } catch (e) {
      debugPrint('SearchScreen user search failed: $e');
      if (mounted && requestGen == _userSearchGeneration) {
        setState(() {
          _loadingMoreUsers = false;
          _hasMoreUsers = false;
        });
      }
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
              .where('isPublished', isEqualTo: true)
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
          if (AgeEligibilityService.isMatureStory(data) && !_isAdult) {
            return false;
          }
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
    } else if (_searchQuery.startsWith('mood:') ||
        (_searchQuery.startsWith('#') &&
            DiscoveryMatcher.resolveMoodKey(_searchQuery) != null)) {
      // Wattpad-grade Mood Matching: combines server-indexed `moods`, category affinity,
      // explicit tag tropes, and title/summary semantic scoring across ALL published books.
      final moodKey = DiscoveryMatcher.resolveMoodKey(_searchQuery);
      if (moodKey != null) {
        try {
          final primaryCats = DiscoveryMatcher.primaryCategoriesForMood(moodKey);
          final futures = <Future<QuerySnapshot>>[
            collectionRef
                .where('isPublished', isEqualTo: true)
                .where('moods', arrayContains: moodKey)
                .limit(45)
                .get()
                .catchError((_) => collectionRef.where('isPublished', isEqualTo: true).limit(1).get()),
            if (primaryCats.isNotEmpty)
              collectionRef
                  .where('isPublished', isEqualTo: true)
                  .where('categories', arrayContainsAny: primaryCats)
                  .limit(45)
                  .get(),
          ];
          final [snapsRaw, poolDocsRaw] = await Future.wait<dynamic>([
            Future.wait(futures),
            _getSharedDiscoveryPool(),
          ]);
          final snaps = snapsRaw as List<QuerySnapshot>;
          final poolDocs = poolDocsRaw as List<DocumentSnapshot>;
          final uniqueDocs = <String, DocumentSnapshot>{};
          for (final snap in snaps) {
            for (final d in snap.docs) {
              uniqueDocs.putIfAbsent(d.id, () => d);
            }
          }
          for (final d in poolDocs) {
            uniqueDocs.putIfAbsent(d.id, () => d);
          }

          final habit = _habitProfile ?? await ReadingHabitService.instance.getProfile();
          final scored = <(DocumentSnapshot, double)>[];
          for (final d in uniqueDocs.values) {
            final data = Map<String, dynamic>.from(d.data() as Map<String, dynamic>)
              ..['_id'] = d.id;
            if (data['isPublished'] != true) continue;
            if (AgeEligibilityService.isMatureStory(data) && !_isAdult) {
              continue;
            }
            if (!_storyMatchesFormat(data, _selectedFormat)) continue;

            final mScore = DiscoveryMatcher.moodScore(data, moodKey);
            if (mScore < 20.0) continue;

            final quality = RecommendationEngine.calculateStoryScore(
              data,
              userGenreAffinity: _userGenreAffinity,
              habitProfile: habit,
              userRecentTags: habit.topTags(),
            );
            scored.add((d, mScore * 1.45 + quality * 0.75));
          }
          scored.sort((a, b) => b.$2.compareTo(a.$2));
          final diversified = DiscoveryMatcher.diversifyByAuthor(
            scored.map((e) => e.$1).toList(),
            (d) => ((d.data() as Map<String, dynamic>)['authorId'] ?? '').toString(),
            maxPerAuthor: 2,
            limit: 40,
          );

          if (mounted) {
            setState(() {
              _storyResults = diversified;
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
    } else if (_searchQuery.startsWith('tag:') || _searchQuery.startsWith('#')) {
      // Wattpad-grade Tag Matching: accent/case-insensitive across normalizedTags, raw tags,
      // categories, and inline summary hashtags, ranked by tag relevance + discovery quality.
      final rawTag = _searchQuery.startsWith('tag:')
          ? _searchQuery.substring(4)
          : _searchQuery.substring(1);
      final slug = DiscoveryMatcher.normalizeTagSlug(rawTag);
      final label = DiscoveryMatcher.formatTagLabel(rawTag);
      if (slug.isNotEmpty) {
        try {
          final rawVariants = <String>{
            rawTag.trim(),
            rawTag.trim().toLowerCase(),
            slug,
            '#$slug',
            if (label.isNotEmpty) label,
            if (label.isNotEmpty) '#$label',
          }.where((e) => e.isNotEmpty).take(10).toList();

          final [snapsRaw, poolDocsRaw] = await Future.wait<dynamic>([
            Future.wait([
              collectionRef
                  .where('isPublished', isEqualTo: true)
                  .where('normalizedTags', arrayContains: slug)
                  .limit(45)
                  .get()
                  .catchError((_) => collectionRef.where('isPublished', isEqualTo: true).limit(1).get()),
              if (rawVariants.isNotEmpty)
                collectionRef
                    .where('isPublished', isEqualTo: true)
                    .where('tags', arrayContainsAny: rawVariants)
                    .limit(45)
                    .get()
                    .catchError((_) => collectionRef.where('isPublished', isEqualTo: true).limit(1).get()),
            ]),
            _getSharedDiscoveryPool(),
          ]);
          final snaps = snapsRaw as List<QuerySnapshot>;
          final poolDocs = poolDocsRaw as List<DocumentSnapshot>;

          final uniqueDocs = <String, DocumentSnapshot>{};
          for (final snap in snaps) {
            for (final d in snap.docs) {
              uniqueDocs.putIfAbsent(d.id, () => d);
            }
          }
          for (final d in poolDocs) {
            uniqueDocs.putIfAbsent(d.id, () => d);
          }

          final habit = _habitProfile ?? await ReadingHabitService.instance.getProfile();
          final scored = <(DocumentSnapshot, double)>[];
          for (final d in uniqueDocs.values) {
            final data = Map<String, dynamic>.from(d.data() as Map<String, dynamic>)
              ..['_id'] = d.id;
            if (data['isPublished'] != true) continue;
            if (AgeEligibilityService.isMatureStory(data) && !_isAdult) {
              continue;
            }
            if (!_storyMatchesFormat(data, _selectedFormat)) continue;

            final tScore = DiscoveryMatcher.tagMatchScore(data, slug);
            if (tScore < 18.0) continue;

            final quality = RecommendationEngine.calculateStoryScore(
              data,
              userGenreAffinity: _userGenreAffinity,
              habitProfile: habit,
              userRecentTags: habit.topTags(),
            );
            scored.add((d, tScore * 1.45 + quality * 0.75));
          }
          scored.sort((a, b) => b.$2.compareTo(a.$2));
          final diversified = DiscoveryMatcher.diversifyByAuthor(
            scored.map((e) => e.$1).toList(),
            (d) => ((d.data() as Map<String, dynamic>)['authorId'] ?? '').toString(),
            maxPerAuthor: 2,
            limit: 40,
          );

          if (mounted) {
            setState(() {
              _storyResults = diversified;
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
        final foldedQuery = DiscoveryMatcher.foldText(_searchQuery.trim());
        final slugQuery = DiscoveryMatcher.normalizeTagSlug(_searchQuery.trim());
        if (cleanQuery.isEmpty) {
          if (mounted) setState(() => _loadingMoreStories = false);
          return;
        }
        if (isInitial && cleanQuery.length >= 2) {
          AppDatabase.addSearchToHistory(cleanQuery);
        }
        // Multi-index search: title prefix + normalizedTags + searchKeywords + raw tags + recent/popular semantic scan
        Query titleQuery = collectionRef
            .where('isPublished', isEqualTo: true)
            .orderBy('title_lowercase')
            .where('title_lowercase', isGreaterThanOrEqualTo: cleanQuery)
            .where('title_lowercase', isLessThan: '$cleanQuery\uf8ff')
            .limit(_pageSize);
        if (_lastStoryDocument != null) {
          titleQuery = titleQuery.startAfterDocument(_lastStoryDocument!);
        }
        final [resultsRaw, poolDocsRaw] = await Future.wait<dynamic>([
          Future.wait([
            titleQuery.get(),
            if (isInitial && slugQuery.isNotEmpty)
              collectionRef
                  .where('isPublished', isEqualTo: true)
                  .where('normalizedTags', arrayContains: slugQuery)
                  .limit(25)
                  .get()
                  .catchError((_) => collectionRef.where('isPublished', isEqualTo: true).limit(1).get()),
            if (isInitial && slugQuery.isNotEmpty)
              collectionRef
                  .where('isPublished', isEqualTo: true)
                  .where('searchKeywords', arrayContains: slugQuery)
                  .limit(25)
                  .get()
                  .catchError((_) => collectionRef.where('isPublished', isEqualTo: true).limit(1).get()),
            if (isInitial)
              collectionRef
                  .where('isPublished', isEqualTo: true)
                  .where('tags', arrayContains: cleanQuery)
                  .limit(15)
                  .get(),
          ]),
          if (isInitial) _getSharedDiscoveryPool() else Future.value(const <DocumentSnapshot>[]),
        ]);
        final results = resultsRaw as List<QuerySnapshot>;
        final poolDocs = poolDocsRaw as List<DocumentSnapshot>;
        final titleSnap = results[0];
        final Map<String, DocumentSnapshot> uniqueDocs = {};
        for (var doc in titleSnap.docs) {
          uniqueDocs[doc.id] = doc;
        }
        for (int rIdx = 1; rIdx < results.length; rIdx++) {
          for (var doc in results[rIdx].docs) {
            final d = doc.data() as Map<String, dynamic>;
            if (d['isPublished'] != true) continue;
            if (DiscoveryMatcher.queryMatchScore(d, foldedQuery) >= 14.0) {
              uniqueDocs.putIfAbsent(doc.id, () => doc);
            }
          }
        }
        for (final doc in poolDocs) {
          final d = doc.data() as Map<String, dynamic>;
          if (d['isPublished'] != true) continue;
          if (DiscoveryMatcher.queryMatchScore(d, foldedQuery) >= 14.0) {
            uniqueDocs.putIfAbsent(doc.id, () => doc);
          }
        }
        fetchedDocs = uniqueDocs.values.toList();
        if (titleSnap.docs.isNotEmpty) _lastStoryDocument = titleSnap.docs.last;
        if (titleSnap.docs.length < _pageSize) _hasMoreStories = false;
      }
      final filteredNewDocs = fetchedDocs.where((doc) {
        final data = doc.data() as Map<String, dynamic>;
        final matureOk =
            !AgeEligibilityService.isMatureStory(data) || _isAdult;
        return matureOk && _storyMatchesFormat(data, _selectedFormat);
      }).toList();

      // Score by query relevance (when searching) + Discovery quality + user habit affinity
      final habit = _habitProfile ?? await ReadingHabitService.instance.getProfile();
      final bool hasQueryText = !isCategoryMode && _searchQuery.trim().isNotEmpty;
      if (filteredNewDocs.length > 1) {
        filteredNewDocs.sort((a, b) {
          final da = Map<String, dynamic>.from(a.data() as Map<String, dynamic>)
            ..['_id'] = a.id;
          final db = Map<String, dynamic>.from(b.data() as Map<String, dynamic>)
            ..['_id'] = b.id;
          final relA = hasQueryText
              ? DiscoveryMatcher.queryMatchScore(da, _searchQuery) * 2.2
              : 0.0;
          final relB = hasQueryText
              ? DiscoveryMatcher.queryMatchScore(db, _searchQuery) * 2.2
              : 0.0;
          final scoreA = relA + RecommendationEngine.calculateStoryScore(
            da,
            userGenreAffinity: _userGenreAffinity,
            habitProfile: habit,
            userRecentTags: habit.topTags(),
          );
          final scoreB = relB + RecommendationEngine.calculateStoryScore(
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
        : (_searchScope == 'users' ? l10n.searchByUsername : l10n.searchHint);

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
                                _searchScope = 'all';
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

              if (_trendingTags.isNotEmpty) ...[
                FolioSectionHeader(
                  title: '#${l10n.trendingTagsTitle}',
                  accentColor: t.signalCoral,
                ),
                const SizedBox(height: 10),
                TrendingTagsRail(
                  tags: _trendingTags,
                  selectedTagSlug: _searchQuery.startsWith('tag:')
                      ? _searchQuery.substring(4)
                      : null,
                  onTagSelected: _onSmartFilterSelected,
                ),
                const SizedBox(height: 22),
              ],

              FolioSectionHeader(
                title: l10n.whatsYourMood,
                accentColor: t.petrolTeal,
              ),
              const SizedBox(height: 12),
              MoodSelector(
                onMoodSelected: _onSmartFilterSelected,
                moodCounts: _moodCounts,
                selectedMoodKey: _searchQuery.startsWith('mood:')
                    ? _searchQuery.substring(5)
                    : null,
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
    final displayedStories = _searchScope == 'users'
        ? <DocumentSnapshot>[]
        : (_selectedFormat == 'all' || _searchQuery.startsWith('format:')
            ? _storyResults
            : _storyResults.where((d) {
                final data = d.data() as Map<String, dynamic>;
                return _storyMatchesFormat(data, _selectedFormat);
              }).toList());
    final displayedUsers = _searchScope == 'stories'
        ? <Map<String, dynamic>>[]
        : _userResults;
    final bool isManualTextQuery = _searchQuery.isNotEmpty &&
        !_searchQuery.startsWith('#') &&
        !_searchQuery.startsWith('mood:') &&
        !_searchQuery.startsWith('tag:') &&
        !_searchQuery.startsWith('collection:') &&
        !_searchQuery.startsWith('format:');

    return Column(
      children: [
        if (isManualTextQuery)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 6),
            child: Row(
              children: [
                for (final scope in [
                  ('all', l10n.all, Icons.grid_view_rounded),
                  ('stories', l10n.stories, Icons.menu_book_rounded),
                  ('users', l10n.users, Icons.people_alt_rounded),
                ])
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        right: scope.$1 == 'users' ? 0 : 8,
                      ),
                      child: GestureDetector(
                        onTap: () {
                          HapticFeedback.selectionClick();
                          setState(() => _searchScope = scope.$1);
                          if (scope.$1 != 'users' &&
                              _storyResults.isEmpty &&
                              !_loadingMoreStories) {
                            _loadMoreStories(isInitial: true);
                          }
                          if (scope.$1 != 'stories' &&
                              _userResults.isEmpty &&
                              !_loadingMoreUsers) {
                            _loadMoreUsers(isInitial: true);
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: _searchScope == scope.$1
                                ? t.contrastBlock
                                : t.surfaceCard,
                            borderRadius: BorderRadius.circular(11),
                            border: Border.all(
                              color: _searchScope == scope.$1
                                  ? t.signalCoral
                                  : t.borderSubtle,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                scope.$3,
                                size: 13.5,
                                color: _searchScope == scope.$1
                                    ? t.signalCoral
                                    : t.inkSecondary,
                              ),
                              const SizedBox(width: 5),
                              Flexible(
                                child: Text(
                                  scope.$1 == 'users' && _userResults.isNotEmpty
                                      ? '${scope.$2} (${_userResults.length})'
                                      : scope.$2,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: FolioTypography.mono(
                                    color: _searchScope == scope.$1
                                        ? t.contrastInk
                                        : t.inkPrimary,
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        if (_searchScope != 'users')
          SearchCategoryList(
            allCategories: _allCategories,
            selectedCategory: _selectedCategory,
            onCategorySelected: _onCategorySelected,
          ),
        if (_searchScope != 'users' && !_searchQuery.startsWith('format:'))
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              children: [
                for (final entry in [
                  ('all', l10n.all),
                  ('text', l10n.searchFormatTextLabel),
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
              if (displayedUsers.isNotEmpty)
                _buildSliverHeader(
                  '${folioUpper(context, l10n.users)} (${displayedUsers.length})',
                ),
              if (displayedUsers.isNotEmpty)
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final userMap = displayedUsers[index];
                      final uid = (userMap['uid'] ?? '').toString();
                      return UserSearchItem(
                        data: userMap,
                        userId: uid,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (c) => PublicProfileScreen(
                              userId: uid,
                            ),
                          ),
                        ),
                      );
                    },
                    childCount: displayedUsers.length,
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

              if (displayedUsers.isEmpty &&
                  displayedStories.isEmpty &&
                  !_loadingMoreStories &&
                  !_loadingMoreUsers)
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
                                _searchScope == 'users'
                                    ? Icons.person_search_rounded
                                    : Icons.search_off_rounded,
                                size: 30,
                                color: t.signalCoral,
                              ),
                            ),
                            const SizedBox(height: 14),
                            Text(
                              _searchScope == 'users'
                                  ? l10n.userNotFound
                                  : l10n.noRecordFound,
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
      if (key == 'collection:freshly_updated') {
        final snapshot = await collectionRef
            .where('isPublished', isEqualTo: true)
            .orderBy('publishedDate', descending: true)
            .limit(30)
            .get();
        return snapshot.docs.where((d) {
          final data = d.data();
          if (data['moderationHidden'] == true) return false;
          if (AgeEligibilityService.isMatureStory(data) && !_isAdult) {
            return false;
          }
          return true;
        }).toList();
      }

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
              final safeIds = featuredIds.take(10).toList();
              final fetchedDocs = await Future.wait(
                safeIds.map(
                  (id) => collectionRef
                      .doc(id)
                      .get()
                      .then<DocumentSnapshot<Map<String, dynamic>>?>((d) => d)
                      .catchError((_) => null),
                ),
              );

              final docs = <DocumentSnapshot>[];
              for (final doc in fetchedDocs) {
                if (doc == null || !doc.exists) continue;
                final storyData = doc.data();
                if (storyData == null ||
                    storyData['isPublished'] != true ||
                    storyData['moderationHidden'] == true) {
                  continue;
                }
                docs.add(doc);
              }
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
