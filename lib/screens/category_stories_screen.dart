import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/mobile_folio_theme.dart';
import '../utils/category_helper.dart';
import '../widgets/home/cinematic_poster_card.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';
import 'story_detail_screen.dart';

class CategoryStoriesScreen extends StatefulWidget {
  static const String filterOriginals = 'CODEX_ORIGINALS_FILTER';
  static const String filterPopular = 'POPULAR_TREND_FILTER';
  final String categoryName;

  const CategoryStoriesScreen({super.key, required this.categoryName});

  @override
  State<CategoryStoriesScreen> createState() => _CategoryStoriesScreenState();
}

class _CategoryStoriesScreenState extends State<CategoryStoriesScreen> {
  static const int _pageSize = 18;

  String _sortBy = 'popular';
  bool _onlyCompleted = false;

  final List<DocumentSnapshot> _docs = [];
  DocumentSnapshot? _lastDoc;
  bool _isLoading = true;
  bool _isLoadingMore = false;
  bool _hasMore = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadStories(reset: true);
  }

  Query _buildQuery() {
    Query query = FirebaseFirestore.instance.collection('stories');

    if (widget.categoryName == CategoryStoriesScreen.filterOriginals) {
      query = query
          .where('isOriginal', isEqualTo: true)
          .orderBy('publishedDate', descending: true);
    } else if (widget.categoryName == CategoryStoriesScreen.filterPopular) {
      query = query.where('isPublished', isEqualTo: true);
      if (_sortBy == 'newest') {
        query = query.orderBy('publishedDate', descending: true);
      } else if (_sortBy == 'likes') {
        query = query.orderBy('stats.likes', descending: true);
      } else {
        query = query.orderBy('stats.views', descending: true);
      }
    } else {
      query = query
          .where('categories', arrayContains: widget.categoryName)
          .where('isPublished', isEqualTo: true);
      if (_sortBy == 'likes') {
        query = query.orderBy('stats.likes', descending: true);
      } else {
        query = query.orderBy('stats.views', descending: true);
      }
    }

    query = query.limit(_pageSize);
    if (_lastDoc != null) {
      query = query.startAfterDocument(_lastDoc!);
    }
    return query;
  }

  Future<void> _loadStories({bool reset = false}) async {
    if (reset) {
      setState(() {
        _docs.clear();
        _lastDoc = null;
        _hasMore = true;
        _isLoading = true;
        _isLoadingMore = false;
        _error = null;
      });
    } else {
      if (_isLoadingMore || !_hasMore) return;
      setState(() => _isLoadingMore = true);
    }

    try {
      final snap = await _buildQuery().get();
      if (!mounted) return;
      setState(() {
        _docs.addAll(snap.docs);
        if (snap.docs.isNotEmpty) _lastDoc = snap.docs.last;
        if (snap.docs.length < _pageSize) _hasMore = false;
        _isLoading = false;
        _isLoadingMore = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _isLoading = false;
        _isLoadingMore = false;
      });
    }
  }

  List<DocumentSnapshot> get _visibleDocs {
    List<DocumentSnapshot> list = List.of(_docs);
    if (_onlyCompleted) {
      list = list.where((d) {
        final data = d.data() as Map<String, dynamic>? ?? {};
        return data['isCompleted'] == true;
      }).toList();
    }
    if (_sortBy == 'newest' &&
        widget.categoryName != CategoryStoriesScreen.filterPopular) {
      list.sort((a, b) {
        final ta = ((a.data() as Map<String, dynamic>?)?['publishedDate']
                    as Timestamp?)
                ?.millisecondsSinceEpoch ??
            0;
        final tb = ((b.data() as Map<String, dynamic>?)?['publishedDate']
                    as Timestamp?)
                ?.millisecondsSinceEpoch ??
            0;
        return tb.compareTo(ta);
      });
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final bool isTr = l10n.localeName == 'tr';
    final bool isOriginals =
        widget.categoryName == CategoryStoriesScreen.filterOriginals;
    final Color accent = isOriginals ? t.petrolTeal : t.signalCoral;

    final String displayTitle;
    if (isOriginals) {
      displayTitle = l10n.codexOriginals;
    } else if (widget.categoryName == CategoryStoriesScreen.filterPopular) {
      displayTitle = l10n.popularTrend;
    } else {
      displayTitle =
          CategoryHelper.getTranslatedCategory(context, widget.categoryName);
    }

    final visibleDocs = _visibleDocs;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      body: RefreshIndicator(
        color: t.signalCoral,
        backgroundColor: t.surfaceCard,
        onRefresh: () => _loadStories(reset: true),
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverAppBar(
              expandedHeight: 132,
              pinned: true,
              backgroundColor: t.bgCanvas,
              surfaceTintColor: Colors.transparent,
              leading: FolioIconButton(
                icon: Icons.arrow_back_rounded,
                size: 38,
                borderRadius: 10,
                onPressed: () => Navigator.pop(context),
              ),
              flexibleSpace: FlexibleSpaceBar(
                titlePadding: const EdgeInsets.fromLTRB(56, 0, 16, 14),
                title: Row(
                  children: [
                    Expanded(
                      child: Text(
                        displayTitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.display(
                          color: t.inkPrimary,
                          fontSize: 19,
                          letterSpacing: -0.4,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    FolioMonoBadge(
                      label: '${visibleDocs.length}',
                      backgroundColor: t.contrastBlock,
                      textColor: t.contrastInk,
                      borderColor: Colors.transparent,
                      fontSize: 9.5,
                    ),
                  ],
                ),
                background: Container(
                  decoration: BoxDecoration(
                    color: t.bgCanvas,
                    border: Border(
                      bottom: BorderSide(
                        color: t.borderSubtle,
                        width: FolioMetrics.hairline,
                      ),
                    ),
                  ),
                  alignment: Alignment.topRight,
                  padding: const EdgeInsets.only(top: 44, right: 20),
                  child: Icon(
                    isOriginals
                        ? Icons.verified_rounded
                        : (widget.categoryName ==
                                CategoryStoriesScreen.filterPopular
                            ? Icons.trending_up_rounded
                            : Icons.grid_view_rounded),
                    size: 56,
                    color: accent.withValues(alpha: 0.14),
                  ),
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: SizedBox(
                height: 48,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  children: [
                    _filterChip(
                      t: t,
                      label: l10n.enPopuler,
                      selected: _sortBy == 'popular',
                      onTap: () {
                        if (_sortBy != 'popular') {
                          _sortBy = 'popular';
                          _loadStories(reset: true);
                        }
                      },
                    ),
                    const SizedBox(width: 8),
                    _filterChip(
                      t: t,
                      label: l10n.enYeni,
                      selected: _sortBy == 'newest',
                      onTap: () {
                        if (_sortBy != 'newest') {
                          _sortBy = 'newest';
                          _loadStories(reset: true);
                        }
                      },
                    ),
                    const SizedBox(width: 8),
                    _filterChip(
                      t: t,
                      label: l10n.enCokBegenilen,
                      selected: _sortBy == 'likes',
                      onTap: () {
                        if (_sortBy != 'likes') {
                          _sortBy = 'likes';
                          _loadStories(reset: true);
                        }
                      },
                    ),
                    const SizedBox(width: 8),
                    _filterChip(
                      t: t,
                      label: l10n.completed,
                      selected: _onlyCompleted,
                      onTap: () =>
                          setState(() => _onlyCompleted = !_onlyCompleted),
                    ),
                  ],
                ),
              ),
            ),

            if (_isLoading)
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: SearchResultSkeleton(count: 6),
                ),
              )
            else if (_error != null && _docs.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: FolioBentoCard(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.error_outline_rounded,
                            size: 38,
                            color: t.statusDanger,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            l10n.errorLoadingContent,
                            textAlign: TextAlign.center,
                            style: FolioTypography.body(color: t.inkSecondary),
                          ),
                          const SizedBox(height: 16),
                          FolioTactileButton(
                            label: l10n.yenile,
                            leadingIcon: Icons.refresh_rounded,
                            onPressed: () => _loadStories(reset: true),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              )
            else if (visibleDocs.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: _buildEmptyState(displayTitle, accent, t),
              )
            else ...[
              SliverPadding(
                padding: const EdgeInsets.all(16),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    childAspectRatio: 0.50,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 16,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final doc = visibleDocs[index];
                      final data = doc.data() as Map<String, dynamic>;
                      final stats =
                          data['stats'] as Map<String, dynamic>? ?? {};

                      return CinematicPosterCard(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => StoryDetailScreen(
                                storyTitle: (data['title'] ?? '').toString(),
                                imageUrl: (data['coverUrl'] ?? '').toString(),
                                storyId: doc.id,
                              ),
                            ),
                          );
                        },
                        title: (data['title'] ?? '').toString(),
                        authorName: (data['realAuthorName'] ??
                                data['authorName'] ??
                                l10n.anonymous)
                            .toString(),
                        imageUrl: (data['coverUrl'] ?? '').toString(),
                        viewCount: (stats['views'] as num?)?.toInt() ?? 0,
                        voteCount: (stats['likes'] as num?)?.toInt() ?? 0,
                        commentCount:
                            (stats['comments'] as num?)?.toInt() ?? 0,
                        isCompleted: data['isCompleted'] ?? false,
                        chapterCount: (stats['chapters'] as num?)?.toInt() ??
                            (data['chapterCount'] as num?)?.toInt() ??
                            0,
                        isOriginal: data['isOriginal'] ?? false,
                        isCodexLibrary: data['isCodexLibrary'] ??
                            (data['authorId'] == 'codex_library_official'),
                        isDuet: data['coAuthorIds'] is List &&
                            (data['coAuthorIds'] as List).isNotEmpty,
                        coAuthorNames:
                            List<String>.from(data['coAuthorNames'] ?? []),
                        hasAudio: (data['podcast'] is Map)
                            ? (data['podcast']['isEnabled'] ?? false)
                            : false,
                        isInteractive: data['storyFormat'] == 'interactive',
                      );
                    },
                    childCount: visibleDocs.length,
                  ),
                ),
              ),
              if (_hasMore)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
                    child: FolioTactileButton(
                      label: isTr ? 'Daha Fazla Göster' : 'Load More',
                      variant: FolioButtonVariant.outlineHairline,
                      phase: _isLoadingMore
                          ? FolioButtonPhase.loading
                          : FolioButtonPhase.idle,
                      expanded: true,
                      onPressed:
                          _isLoadingMore ? null : () => _loadStories(reset: false),
                    ),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _filterChip({
    required FolioTokens t,
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? t.contrastBlock : t.surfaceCard,
          borderRadius: BorderRadius.circular(FolioMetrics.innerRadius + 2),
          border: Border.all(
            color: selected ? t.signalCoral : t.borderSubtle,
            width: FolioMetrics.hairline,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: FolioTypography.display(
              color: selected ? t.contrastInk : t.inkSecondary,
              fontSize: 12.5,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(String title, Color accent, FolioTokens t) {
    return Center(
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
                  color: accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                ),
                child: Icon(Icons.auto_stories_rounded, size: 34, color: accent),
              ),
              const SizedBox(height: 16),
              Text(
                AppLocalizations.of(context)!.noStoriesInCat(title),
                textAlign: TextAlign.center,
                style: FolioTypography.display(
                  color: t.inkSecondary,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
