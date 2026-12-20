import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';
import 'story_detail_screen.dart';

class BookClubScreen extends StatefulWidget {
  const BookClubScreen({super.key});
  @override
  State<BookClubScreen> createState() => _BookClubScreenState();
}

class _BookClubScreenState extends State<BookClubScreen>
    with SingleTickerProviderStateMixin {
  static const int _pageSize = 20;
  static const Color _midnightCharcoal = Color(0xFF0E1017);
  static const Color _codexOrange = Color(0xFFF97316);

  static List<QueryDocumentSnapshot<Map<String, dynamic>>>? _discoverCache;
  static DocumentSnapshot<Map<String, dynamic>>? _discoverLastDocCache;
  static bool _discoverHasMoreCache = false;
  static DateTime? _discoverFetchedAt;
  static List<QueryDocumentSnapshot<Map<String, dynamic>>>? _myClubsCache;
  static DateTime? _myClubsFetchedAt;
  static String? _cacheUid;

  static const List<String> _categories = [
    'all',
    'general',
    'fantasy',
    'romance',
    'scifi',
    'mystery',
    'writers',
  ];

  late TabController _tabCtrl;
  final TextEditingController _searchCtrl = TextEditingController();
  final String uid = FirebaseAuth.instance.currentUser?.uid ?? '';

  List<QueryDocumentSnapshot<Map<String, dynamic>>> _discoverDocs = [];
  DocumentSnapshot<Map<String, dynamic>>? _lastDiscoverDoc;
  bool _hasMoreDiscover = false;
  bool _loadingMoreDiscover = false;

  List<QueryDocumentSnapshot<Map<String, dynamic>>> _myDocs = [];
  bool _loadingDiscover = true;
  bool _loadingMine = true;

  String _selectedCategory = 'all';
  String _searchQuery = '';
  final Set<String> _joiningIds = <String>{};

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 2, vsync: this);
    _loadClubs();
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadClubs({bool forceRefresh = false}) async {
    final now = DateTime.now();
    final sameUser = _cacheUid == uid;
    final discoverFresh = !forceRefresh &&
        sameUser &&
        _discoverCache != null &&
        _discoverFetchedAt != null &&
        now.difference(_discoverFetchedAt!) < const Duration(seconds: 90);
    final mineFresh = !forceRefresh &&
        sameUser &&
        _myClubsCache != null &&
        _myClubsFetchedAt != null &&
        now.difference(_myClubsFetchedAt!) < const Duration(seconds: 90);

    if (discoverFresh && mineFresh) {
      if (mounted) {
        setState(() {
          _discoverDocs = _discoverCache!;
          _lastDiscoverDoc = _discoverLastDocCache;
          _hasMoreDiscover = _discoverHasMoreCache;
          _myDocs = _myClubsCache!;
          _loadingDiscover = false;
          _loadingMine = false;
        });
      }
      return;
    }

    if (mounted) {
      setState(() {
        _loadingDiscover = !discoverFresh;
        _loadingMine = !mineFresh;
      });
    }

    try {
      final futures = <Future<QuerySnapshot<Map<String, dynamic>>>>[];
      if (!discoverFresh) {
        futures.add(FirebaseFirestore.instance
            .collection('book_clubs')
            .orderBy('createdAt', descending: true)
            .limit(_pageSize)
            .get());
      }
      if (!mineFresh && uid.isNotEmpty) {
        futures.add(FirebaseFirestore.instance
            .collection('book_clubs')
            .where('members', arrayContains: uid)
            .limit(30)
            .get());
      }

      final results = await Future.wait(futures);
      int cursor = 0;
      if (!discoverFresh) {
        final docs = results[cursor++].docs;
        _discoverCache = docs;
        _discoverLastDocCache = docs.isNotEmpty ? docs.last : null;
        _discoverHasMoreCache = docs.length >= _pageSize;
        _discoverFetchedAt = DateTime.now();
      }
      if (!mineFresh && uid.isNotEmpty) {
        _myClubsCache = results[cursor++].docs;
        _myClubsFetchedAt = DateTime.now();
      }
      _cacheUid = uid;

      if (mounted) {
        setState(() {
          _discoverDocs = _discoverCache ?? [];
          _lastDiscoverDoc = _discoverLastDocCache;
          _hasMoreDiscover = _discoverHasMoreCache;
          _myDocs = _myClubsCache ?? [];
          _loadingDiscover = false;
          _loadingMine = false;
        });
      }
    } catch (e) {
      debugPrint('BookClubScreen load error: $e');
      if (mounted) {
        setState(() {
          _loadingDiscover = false;
          _loadingMine = false;
        });
      }
    }
  }

  /// BILLING-SAFE: Cursor-paginated next page via startAfterDocument.
  Future<void> _loadMoreDiscover() async {
    if (_loadingMoreDiscover || !_hasMoreDiscover || _lastDiscoverDoc == null) {
      return;
    }
    setState(() => _loadingMoreDiscover = true);
    try {
      final snap = await FirebaseFirestore.instance
          .collection('book_clubs')
          .orderBy('createdAt', descending: true)
          .startAfterDocument(_lastDiscoverDoc!)
          .limit(_pageSize)
          .get();

      final existingIds = _discoverDocs.map((d) => d.id).toSet();
      final merged = <QueryDocumentSnapshot<Map<String, dynamic>>>[
        ..._discoverDocs,
        ...snap.docs.where((d) => !existingIds.contains(d.id)),
      ];
      final nextLast = snap.docs.isNotEmpty ? snap.docs.last : _lastDiscoverDoc;
      final nextHasMore = snap.docs.length >= _pageSize;

      _discoverCache = merged;
      _discoverLastDocCache = nextLast;
      _discoverHasMoreCache = nextHasMore;
      _discoverFetchedAt = DateTime.now();

      if (mounted) {
        setState(() {
          _discoverDocs = merged;
          _lastDiscoverDoc = nextLast;
          _hasMoreDiscover = nextHasMore;
          _loadingMoreDiscover = false;
        });
      }
    } catch (e) {
      debugPrint('BookClubScreen loadMore error: $e');
      if (mounted) setState(() => _loadingMoreDiscover = false);
    }
  }

  String _categoryLabel(AppLocalizations l10n, String id) {
    switch (id) {
      case 'fantasy':
        return l10n.clubV2CatFantasy;
      case 'romance':
        return l10n.clubV2CatRomance;
      case 'scifi':
        return l10n.clubV2CatSciFi;
      case 'mystery':
        return l10n.clubV2CatMystery;
      case 'writers':
        return l10n.clubV2CatWriters;
      case 'general':
        return l10n.clubV2CatGeneral;
      default:
        return l10n.clubV2CatAll;
    }
  }

  List<QueryDocumentSnapshot<Map<String, dynamic>>> _applyFilters(
    List<QueryDocumentSnapshot<Map<String, dynamic>>> source,
  ) {
    return source.where((doc) {
      final data = doc.data();
      if (_selectedCategory != 'all') {
        final cat = (data['category'] ?? 'general').toString().toLowerCase();
        if (cat != _selectedCategory) return false;
      }
      if (_searchQuery.isNotEmpty) {
        final name = (data['name'] ?? '').toString().toLowerCase();
        final desc = (data['description'] ?? '').toString().toLowerCase();
        final story = (data['storyTitle'] ?? '').toString().toLowerCase();
        if (!name.contains(_searchQuery) &&
            !desc.contains(_searchQuery) &&
            !story.contains(_searchQuery)) {
          return false;
        }
      }
      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            pinned: true,
            expandedHeight: 224,
            backgroundColor: _midnightCharcoal,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            leading: Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Center(
                child: FolioIconButton(
                  icon: Icons.arrow_back_rounded,
                  size: 38,
                  backgroundColor: Colors.white.withValues(alpha: 0.08),
                  borderColor: Colors.white.withValues(alpha: 0.16),
                  iconColor: Colors.white,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: Center(
                  child: FolioIconButton(
                    icon: Icons.refresh_rounded,
                    size: 38,
                    backgroundColor: Colors.white.withValues(alpha: 0.08),
                    borderColor: Colors.white.withValues(alpha: 0.16),
                    iconColor: Colors.white,
                    onPressed: () => _loadClubs(forceRefresh: true),
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              collapseMode: CollapseMode.pin,
              background: _buildNocturnalHero(l10n),
            ),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(48),
              child: Container(
                decoration: BoxDecoration(
                  color: t.surfaceCard,
                  border: Border(
                    top: BorderSide(
                      color: t.borderSubtle,
                      width: FolioMetrics.hairline,
                    ),
                    bottom: BorderSide(
                      color: t.borderSubtle,
                      width: FolioMetrics.hairline,
                    ),
                  ),
                ),
                child: TabBar(
                  controller: _tabCtrl,
                  indicatorColor: _codexOrange,
                  indicatorWeight: 2.5,
                  dividerColor: Colors.transparent,
                  labelColor: t.inkPrimary,
                  unselectedLabelColor: t.inkMuted,
                  labelStyle: FolioTypography.mono(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: t.inkPrimary,
                  ),
                  tabs: [
                    Tab(text: folioUpper(context, l10n.bookClubDiscover)),
                    Tab(
                      text:
                          '${folioUpper(context, l10n.bookClubMine)} (${_myDocs.length})',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
        body: Column(
          children: [
            _buildSearchAndCategories(t, l10n),
            Expanded(
              child: TabBarView(
                controller: _tabCtrl,
                children: [
                  _buildDiscoverTab(l10n),
                  _buildMyClubsTab(l10n),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showCreateDialog(l10n),
        backgroundColor: _codexOrange,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        ),
        icon: const Icon(Icons.add_rounded),
        label: Text(
          l10n.bookClubCreate,
          style: FolioTypography.display(color: Colors.white, fontSize: 14),
        ),
      ),
    );
  }

  Widget _buildNocturnalHero(AppLocalizations l10n) {
    final isTr = Localizations.localeOf(context).languageCode == 'tr';
    return Container(
      decoration: const BoxDecoration(
        color: _midnightCharcoal,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF161923),
            _midnightCharcoal,
            Color(0xFF1A120E),
          ],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -32,
            top: -28,
            child: Container(
              width: 170,
              height: 170,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _codexOrange.withValues(alpha: 0.14),
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 48, 20, 56),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 9, vertical: 3.5),
                        decoration: BoxDecoration(
                          color: _codexOrange.withValues(alpha: 0.18),
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.innerRadius),
                          border: Border.all(
                            color: _codexOrange.withValues(alpha: 0.45),
                          ),
                        ),
                        child: Text(
                          isTr ? 'NOCTURNAL FOLIO · TOPLULUK' : 'NOCTURNAL FOLIO · CLUBS',
                          style: FolioTypography.mono(
                            color: _codexOrange,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.07),
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.innerRadius),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.14),
                          ),
                        ),
                        child: Text(
                          '${_discoverDocs.length} ${isTr ? 'KULÜP' : 'CLUBS'}',
                          style: FolioTypography.mono(
                            color: Colors.white70,
                            fontSize: 9.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    l10n.bookClubTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: FolioTypography.display(
                      color: const Color(0xFFFAF7F2),
                      fontSize: 26,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.bookClubsDesc,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: FolioTypography.body(
                      color: const Color(0xFFB2B7C4),
                      fontSize: 12.5,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndCategories(FolioTokens t, AppLocalizations l10n) {
    return Container(
      color: t.bgCanvas,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: t.surfaceCard,
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
              border: Border.all(
                color: t.borderSubtle,
                width: FolioMetrics.hairline,
              ),
            ),
            child: TextField(
              controller: _searchCtrl,
              style: FolioTypography.body(color: t.inkPrimary, fontSize: 13.5),
              onChanged: (v) =>
                  setState(() => _searchQuery = v.trim().toLowerCase()),
              decoration: InputDecoration(
                hintText: l10n.searchChannels,
                hintStyle: FolioTypography.body(color: t.inkMuted, fontSize: 13),
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  color: _codexOrange,
                  size: 19,
                ),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: Icon(Icons.close_rounded,
                            size: 17, color: t.inkMuted),
                        onPressed: () {
                          _searchCtrl.clear();
                          setState(() => _searchQuery = '');
                        },
                      )
                    : null,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: false,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
              ),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 34,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 7),
              itemBuilder: (_, idx) {
                final cat = _categories[idx];
                final active = _selectedCategory == cat;
                return GestureDetector(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    setState(() => _selectedCategory = cat);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 160),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: active
                          ? _codexOrange.withValues(alpha: 0.16)
                          : t.surfaceCard,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: active
                            ? _codexOrange
                            : t.borderSubtle,
                        width: active ? 1.1 : FolioMetrics.hairline,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        _categoryLabel(l10n, cat),
                        style: FolioTypography.mono(
                          fontSize: 10.5,
                          fontWeight:
                              active ? FontWeight.w700 : FontWeight.w600,
                          color: active ? _codexOrange : t.inkSecondary,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiscoverTab(AppLocalizations l10n) {
    final t = context.folio;
    if (_loadingDiscover) {
      return const SingleChildScrollView(child: SearchResultSkeleton(count: 4));
    }
    final filtered = _applyFilters(_discoverDocs);
    if (filtered.isEmpty) {
      return RefreshIndicator(
        color: _codexOrange,
        onRefresh: () => _loadClubs(forceRefresh: true),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 24),
            FolioBentoCard(
              padding: const EdgeInsets.all(26),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.auto_stories_rounded,
                      size: 40, color: _codexOrange.withValues(alpha: 0.8)),
                  const SizedBox(height: 12),
                  Text(
                    l10n.bookClubNoClubs,
                    textAlign: TextAlign.center,
                    style: FolioTypography.body(color: t.inkMuted),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }
    return RefreshIndicator(
      color: _codexOrange,
      onRefresh: () => _loadClubs(forceRefresh: true),
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 108),
        itemCount: filtered.length + (_hasMoreDiscover ? 1 : 0),
        itemBuilder: (ctx, i) {
          if (i >= filtered.length) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Center(
                child: FolioTactileButton(
                  label: l10n.clubV2LoadMore,
                  variant: FolioButtonVariant.outlineHairline,
                  height: 40,
                  phase: _loadingMoreDiscover
                      ? FolioButtonPhase.loading
                      : FolioButtonPhase.idle,
                  onPressed: _loadingMoreDiscover ? null : _loadMoreDiscover,
                ),
              ),
            );
          }
          return _buildClubCard(filtered[i], l10n);
        },
      ),
    );
  }

  Widget _buildMyClubsTab(AppLocalizations l10n) {
    final t = context.folio;
    if (_loadingMine) {
      return const SingleChildScrollView(child: SearchResultSkeleton(count: 4));
    }
    final filtered = _applyFilters(_myDocs);
    if (filtered.isEmpty) {
      return RefreshIndicator(
        color: _codexOrange,
        onRefresh: () => _loadClubs(forceRefresh: true),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 24),
            FolioBentoCard(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.menu_book_rounded, size: 46, color: t.petrolTeal),
                  const SizedBox(height: 12),
                  Text(
                    l10n.bookClubNoJoined,
                    textAlign: TextAlign.center,
                    style: FolioTypography.body(
                      color: t.inkSecondary,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }
    return RefreshIndicator(
      color: _codexOrange,
      onRefresh: () => _loadClubs(forceRefresh: true),
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 108),
        itemCount: filtered.length,
        itemBuilder: (ctx, i) => _buildClubCard(filtered[i], l10n),
      ),
    );
  }

  Widget _buildClubCard(
    QueryDocumentSnapshot<Map<String, dynamic>> doc,
    AppLocalizations l10n,
  ) {
    final t = context.folio;
    final data = doc.data();
    final name = (data['name'] ?? l10n.bookClubDefaultName).toString();
    final description = (data['description'] ?? '').toString();
    final storyTitle = (data['storyTitle'] ?? '').toString();
    final coverUrl = data['storyCoverUrl']?.toString();
    final members = (data['members'] is List) ? (data['members'] as List) : const [];
    final memberCount = members.length;
    final currentWeek = (data['currentWeek'] ?? l10n.bookClubNotStarted).toString();
    final category = (data['category'] ?? 'general').toString().toLowerCase();
    final isMember = uid.isNotEmpty && members.contains(uid);
    final isJoining = _joiningIds.contains(doc.id);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: FolioBentoCard(
        onTap: () => _openClubDetail(doc.id, data),
        borderRadius: FolioMetrics.outerRadius,
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 62,
              height: 88,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _codexOrange.withValues(alpha: 0.35),
                  width: 1,
                ),
                color: _midnightCharcoal,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(11),
                child: coverUrl != null && coverUrl.isNotEmpty
                    ? CachedNetworkImage(
                        imageUrl: coverUrl,
                        width: 62,
                        height: 88,
                        fit: BoxFit.cover,
                      )
                    : Center(
                        child: Icon(
                          Icons.menu_book_rounded,
                          color: _codexOrange.withValues(alpha: 0.85),
                          size: 24,
                        ),
                      ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: FolioTypography.display(
                            fontSize: 16.5,
                            color: t.inkPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      FolioMonoBadge(
                        label: _categoryLabel(l10n, category),
                        backgroundColor: t.petrolTeal.withValues(alpha: 0.12),
                        textColor: t.petrolTeal,
                        borderColor: t.petrolTeal.withValues(alpha: 0.28),
                        fontSize: 9.5,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 7, vertical: 2.5),
                      ),
                    ],
                  ),
                  if (storyTitle.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.auto_stories_rounded,
                            size: 12, color: _codexOrange),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            storyTitle,
                            style: FolioTypography.mono(
                              fontSize: 10.5,
                              color: _codexOrange,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                  if (description.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: FolioTypography.body(
                        fontSize: 12.5,
                        color: t.inkSecondary,
                        height: 1.4,
                      ),
                    ),
                  ],
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            FolioMonoBadge(
                              icon: Icons.people_rounded,
                              label: l10n.bookClubMembers(memberCount),
                              backgroundColor: t.surfaceElevated,
                              textColor: t.inkSecondary,
                              borderColor: t.borderSubtle,
                              fontSize: 9.5,
                            ),
                            FolioMonoBadge(
                              icon: Icons.schedule_rounded,
                              label: currentWeek,
                              backgroundColor:
                                  _codexOrange.withValues(alpha: 0.12),
                              textColor: _codexOrange,
                              borderColor: _codexOrange.withValues(alpha: 0.3),
                              fontSize: 9.5,
                            ),
                          ],
                        ),
                      ),
                      if (!isMember && uid.isNotEmpty) ...[
                        const SizedBox(width: 8),
                        FolioTactileButton(
                          label: l10n.bookClubJoin,
                          variant: FolioButtonVariant.primaryCoral,
                          height: 34,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          phase: isJoining
                              ? FolioButtonPhase.loading
                              : FolioButtonPhase.idle,
                          onPressed:
                              isJoining ? null : () => _joinClub(doc.id),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openClubDetail(String clubId, Map<String, dynamic> data) {
    final storyId = data['storyId'] as String?;
    if (storyId != null && storyId.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => StoryDetailScreen(
            storyTitle: (data['storyTitle'] ?? '').toString(),
            imageUrl: (data['storyCoverUrl'] ?? '').toString(),
            storyId: storyId,
          ),
        ),
      );
    }
  }

  Future<void> _joinClub(String clubId) async {
    if (uid.isEmpty || _joiningIds.contains(clubId)) return;
    final t = context.folio;
    setState(() => _joiningIds.add(clubId));
    try {
      await FirebaseFirestore.instance
          .collection('book_clubs')
          .doc(clubId)
          .update({
        'members': FieldValue.arrayUnion([uid]),
      });
      _discoverCache = null;
      _myClubsCache = null;
      await _loadClubs(forceRefresh: true);
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.bookClubJoined),
            backgroundColor: t.statusSuccess,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$e'), backgroundColor: t.statusDanger),
        );
      }
    } finally {
      if (mounted) setState(() => _joiningIds.remove(clubId));
    }
  }

  void _showCreateDialog(AppLocalizations l10n) {
    final t = context.folio;
    final nameCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    String? selectedStoryId;
    String selectedStoryTitle = '';
    String selectedStoryCover = '';
    String selectedCat = 'general';
    bool creating = false;

    showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          backgroundColor: t.surfaceCard,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
            side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
          ),
          title: Text(
            l10n.bookClubCreate,
            style: FolioTypography.display(color: t.inkPrimary, fontSize: 19),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: nameCtrl,
                  style: FolioTypography.body(color: t.inkPrimary),
                  decoration: InputDecoration(
                    labelText: l10n.bookClubName,
                    labelStyle: FolioTypography.body(color: t.inkMuted),
                    filled: true,
                    fillColor: t.surfaceElevated,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                      borderSide: BorderSide(color: t.borderSubtle),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descCtrl,
                  maxLines: 3,
                  style: FolioTypography.body(color: t.inkPrimary),
                  decoration: InputDecoration(
                    labelText: l10n.bookClubDescription,
                    labelStyle: FolioTypography.body(color: t.inkMuted),
                    filled: true,
                    fillColor: t.surfaceElevated,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                      borderSide: BorderSide(color: t.borderSubtle),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: _categories.where((c) => c != 'all').map((cat) {
                    final active = selectedCat == cat;
                    return ChoiceChip(
                      label: Text(
                        _categoryLabel(l10n, cat),
                        style: FolioTypography.mono(
                          fontSize: 10.5,
                          color: active ? Colors.white : t.inkSecondary,
                        ),
                      ),
                      selected: active,
                      selectedColor: _codexOrange,
                      backgroundColor: t.surfaceElevated,
                      onSelected: (_) => setDialogState(() => selectedCat = cat),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 12),
                FutureBuilder<QuerySnapshot>(
                  future: FirebaseFirestore.instance
                      .collection('stories')
                      .where('isPublished', isEqualTo: true)
                      .orderBy('stats.views', descending: true)
                      .limit(20)
                      .get(),
                  builder: (context, storySnap) {
                    final docs = storySnap.data?.docs ?? [];
                    return DropdownButtonFormField<String>(
                      initialValue: selectedStoryId,
                      isExpanded: true,
                      dropdownColor: t.surfaceCard,
                      style: FolioTypography.body(color: t.inkPrimary),
                      decoration: InputDecoration(
                        labelText: l10n.pickClubStoryOptional,
                        labelStyle: FolioTypography.body(color: t.inkMuted),
                        filled: true,
                        fillColor: t.surfaceElevated,
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.midRadius),
                          borderSide: BorderSide(color: t.borderSubtle),
                        ),
                      ),
                      items: docs.map((d) {
                        final sData = d.data() as Map<String, dynamic>;
                        return DropdownMenuItem<String>(
                          value: d.id,
                          child: Text(
                            (sData['title'] ?? '').toString(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val == null) return;
                        final match = docs.firstWhere((d) => d.id == val);
                        final sData = match.data() as Map<String, dynamic>;
                        setDialogState(() {
                          selectedStoryId = val;
                          selectedStoryTitle = (sData['title'] ?? '').toString();
                          selectedStoryCover =
                              (sData['coverUrl'] ?? '').toString();
                        });
                      },
                    );
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: creating ? null : () => Navigator.pop(ctx),
              child: Text(
                l10n.cancel,
                style: FolioTypography.body(color: t.inkMuted),
              ),
            ),
            FolioTactileButton(
              label: l10n.create,
              variant: FolioButtonVariant.primaryCoral,
              height: 40,
              phase: creating ? FolioButtonPhase.loading : FolioButtonPhase.idle,
              onPressed: creating
                  ? null
                  : () async {
                      if (nameCtrl.text.trim().isEmpty || uid.isEmpty) return;
                      setDialogState(() => creating = true);
                      try {
                        await FirebaseFirestore.instance
                            .collection('book_clubs')
                            .add({
                          'name': nameCtrl.text.trim(),
                          'description': descCtrl.text.trim(),
                          'category': selectedCat,
                          'storyId': selectedStoryId ?? '',
                          'storyTitle': selectedStoryTitle,
                          'storyCoverUrl': selectedStoryCover,
                          'createdBy': uid,
                          'members': [uid],
                          'currentWeek': l10n.bookClubWeek1,
                          'createdAt': FieldValue.serverTimestamp(),
                        });
                        if (ctx.mounted) Navigator.pop(ctx);
                        _discoverCache = null;
                        _myClubsCache = null;
                        await _loadClubs(forceRefresh: true);
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(l10n.bookClubCreated),
                              backgroundColor: t.statusSuccess,
                            ),
                          );
                        }
                      } catch (e) {
                        if (ctx.mounted) {
                          setDialogState(() => creating = false);
                        }
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('$e'),
                              backgroundColor: t.statusDanger,
                            ),
                          );
                        }
                      }
                    },
            ),
          ],
        ),
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        nameCtrl.dispose();
        descCtrl.dispose();
      });
    });
  }
}
