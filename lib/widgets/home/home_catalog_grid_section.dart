import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/home_extended_providers.dart';
import '../../screens/story_detail_screen.dart';
import '../../services/age_eligibility_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../../utils/category_helper.dart';
import '../../utils/co_author_helper.dart';
import '../../utils/firestore_constants.dart';
import '../mobile/folio_bento.dart';
import 'cinematic_poster_card.dart';

/// Interactive bottom "Explore Full Catalog" 2-column grid with sort tabs,
/// category filter pills, and Firestore Load More pagination matching Web.
class HomeCatalogGridSection extends ConsumerStatefulWidget {
  final Function(BuildContext, String, Map<String, dynamic>) onLongPress;

  const HomeCatalogGridSection({
    super.key,
    required this.onLongPress,
  });

  @override
  ConsumerState<HomeCatalogGridSection> createState() =>
      _HomeCatalogGridSectionState();
}

class _HomeCatalogGridSectionState
    extends ConsumerState<HomeCatalogGridSection> {
  String _sortMode = 'popular'; // popular | newest | likes | completed
  String _selectedGenre = 'ALL';
  int _visibleCount = 12;
  bool _loadingMore = false;
  bool _fetchedRemote = false;
  final List<Map<String, dynamic>> _remoteExtra = [];

  Future<void> _handleLoadMore(
    List<Map<String, dynamic>> currentPool,
    int filteredLength,
  ) async {
    if (_visibleCount < filteredLength) {
      setState(() => _visibleCount += 12);
      return;
    }
    if (_fetchedRemote || _loadingMore) return;
    setState(() => _loadingMore = true);
    try {
      final snap = await FirebaseFirestore.instance
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .orderBy('publishedDate', descending: true)
          .limit(100)
          .get();
      final existing = currentPool.map((e) => (e['_id'] ?? e['id'] ?? '').toString()).toSet();
      final added = <Map<String, dynamic>>[];
      for (final d in snap.docs) {
        if (existing.contains(d.id)) continue;
        final data = Map<String, dynamic>.from(d.data());
        if (data['moderationHidden'] == true || data['isPublished'] == false) {
          continue;
        }
        if (AgeEligibilityService.isMatureStory(data)) continue;
        data['_id'] = d.id;
        data['id'] = d.id;
        for (final k in ['publishedDate', 'createdAt', 'updatedAt']) {
          final v = data[k];
          if (v is Timestamp) {
            data[k] = v.toDate().toIso8601String();
          }
        }
        existing.add(d.id);
        added.add(data);
      }
      if (mounted) {
        setState(() {
          _remoteExtra.addAll(added);
          _visibleCount += 12;
          _fetchedRemote = true;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _fetchedRemote = true);
    } finally {
      if (mounted) setState(() => _loadingMore = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final catalogAsync = ref.watch(homeCatalogInitialProvider);

    return catalogAsync.when(
      data: (initialPool) {
        if (initialPool.isEmpty && _remoteExtra.isEmpty) {
          return const SizedBox.shrink();
        }
        final combined = <Map<String, dynamic>>[];
        final seen = <String>{};
        for (final m in [...initialPool, ..._remoteExtra]) {
          final id = (m['_id'] ?? m['id'] ?? '').toString();
          if (id.isEmpty || seen.contains(id)) continue;
          if (m['moderationHidden'] == true || m['isPublished'] == false) continue;
          if (AgeEligibilityService.isMatureStory(m)) continue;
          seen.add(id);
          combined.add(m);
        }

        // Compute top genres from pool
        final genreCounts = <String, int>{};
        for (final s in combined) {
          final cats =
              (s['categories'] as List?)?.map((e) => e.toString()).toList() ?? [];
          final primary = cats.isNotEmpty
              ? cats.first.trim()
              : (s['category'] ?? '').toString().trim();
          if (primary.isEmpty || primary == 'Yetişkin') continue;
          genreCounts[primary] = (genreCounts[primary] ?? 0) + 1;
        }
        final topGenres = genreCounts.entries.toList()
          ..sort((a, b) => b.value.compareTo(a.value));
        final genreTabs = ['ALL', ...topGenres.take(7).map((e) => e.key)];

        // Filter & Sort
        var filtered = combined.where((s) {
          if (_selectedGenre != 'ALL') {
            final cats = (s['categories'] as List?)
                    ?.map((e) => e.toString())
                    .toList() ??
                [];
            final primary = (s['category'] ?? '').toString();
            if (!cats.contains(_selectedGenre) && primary != _selectedGenre) {
              return false;
            }
          }
          if (_sortMode == 'completed' && s['isCompleted'] != true) {
            return false;
          }
          return true;
        }).toList();

        int numStat(Map<String, dynamic> s, String key) {
          final st = s['stats'] as Map<String, dynamic>? ?? {};
          return (st[key] as num?)?.toInt() ?? 0;
        }

        if (_sortMode == 'popular' || _sortMode == 'completed') {
          filtered.sort((a, b) => numStat(b, 'views').compareTo(numStat(a, 'views')));
        } else if (_sortMode == 'likes') {
          filtered.sort((a, b) => numStat(b, 'likes').compareTo(numStat(a, 'likes')));
        } else if (_sortMode == 'newest') {
          filtered.sort((a, b) =>
              (b['publishedDate'] ?? b['createdAt'] ?? '')
                  .toString()
                  .compareTo((a['publishedDate'] ?? a['createdAt'] ?? '').toString()));
        }

        final visible = filtered.take(_visibleCount).toList();
        final hasMore = _visibleCount < filtered.length || !_fetchedRemote;

        final sortOptions = [
          ('popular', l10n.popularTrend, Icons.local_fire_department_rounded),
          ('newest', l10n.homeFreshlyUpdated, Icons.schedule_rounded),
          ('likes', l10n.likes, Icons.favorite_rounded),
          ('completed', l10n.completed, Icons.check_circle_rounded),
        ];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Bento
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: FolioBentoCard(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Container(
                                width: 5,
                                height: 20,
                                decoration: BoxDecoration(
                                  color: t.signalCoral,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  l10n.homeExploreAllTitle,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: FolioTypography.display(
                                    color: t.inkPrimary,
                                    fontSize: 17.5,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        FolioMonoBadge(
                          label: l10n.homeShowingStoriesCount(visible.length),
                          backgroundColor: t.petrolTeal.withValues(alpha: 0.12),
                          textColor: t.petrolTeal,
                          borderColor: t.petrolTeal.withValues(alpha: 0.3),
                          fontSize: 9.5,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Padding(
                      padding: const EdgeInsets.only(left: 15),
                      child: Text(
                        l10n.homeExploreAllSub,
                        style: FolioTypography.body(
                          color: t.inkSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Sort Pills
                    SizedBox(
                      height: 34,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: sortOptions.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 7),
                        itemBuilder: (context, idx) {
                          final opt = sortOptions[idx];
                          final active = _sortMode == opt.$1;
                          return GestureDetector(
                            onTap: () {
                              HapticFeedback.selectionClick();
                              setState(() {
                                _sortMode = opt.$1;
                                _visibleCount = 12;
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 11,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: active ? t.signalCoral : t.surfaceElevated,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: active ? Colors.transparent : t.borderSubtle,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    opt.$3,
                                    size: 13,
                                    color: active ? Colors.white : t.inkSecondary,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    opt.$2,
                                    style: FolioTypography.body(
                                      color: active ? Colors.white : t.inkPrimary,
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 8),

                    // Genre Chips
                    SizedBox(
                      height: 32,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: genreTabs.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 6),
                        itemBuilder: (context, idx) {
                          final cat = genreTabs[idx];
                          final active = _selectedGenre == cat;
                          final label = cat == 'ALL'
                              ? l10n.all
                              : CategoryHelper.getTranslatedCategory(context, cat);
                          return GestureDetector(
                            onTap: () {
                              HapticFeedback.selectionClick();
                              setState(() {
                                _selectedGenre = cat;
                                _visibleCount = 12;
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: active ? t.contrastBlock : t.surfaceCard,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: active ? Colors.transparent : t.borderSubtle,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  label,
                                  style: FolioTypography.body(
                                    color: active ? t.contrastInk : t.inkSecondary,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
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
              ),
            ),
            const SizedBox(height: 14),

            // 2-Column Catalog Story Grid
            if (visible.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: visible.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.56,
                  ),
                  itemBuilder: (context, index) {
                    final data = visible[index];
                    final docId = (data['_id'] ?? data['id'] ?? '').toString();
                    final stats = data['stats'] as Map<String, dynamic>? ?? {};

                    return CinematicPosterCard(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => StoryDetailScreen(
                            storyTitle: (data['title'] ?? '').toString(),
                            imageUrl: (data['coverUrl'] ??
                                    FirestoreConstants.placeholderImage)
                                .toString(),
                            storyId: docId,
                          ),
                        ),
                      ),
                      onLongPress: () => widget.onLongPress(context, docId, data),
                      title: (data['title'] ?? '').toString(),
                      authorName: (data['realAuthorName'] ??
                              data['authorName'] ??
                              '')
                          .toString(),
                      imageUrl: (data['coverUrl'] ??
                              FirestoreConstants.placeholderImage)
                          .toString(),
                      viewCount: (stats['views'] as num?)?.toInt() ?? 0,
                      commentCount: (stats['comments'] as num?)?.toInt() ?? 0,
                      voteCount: (stats['likes'] as num?)?.toInt() ?? 0,
                      isCompleted: data['isCompleted'] == true,
                      isOriginal: data['isOriginal'] == true,
                      isCodexLibrary: data['isCodexLibrary'] == true ||
                          data['authorId'] == 'codex_library_official',
                      isDuet: CoAuthorHelper.isCoAuthored(data),
                      coAuthorNames: CoAuthorHelper.parseCoAuthorNamesList(
                        data['coAuthorNames'],
                      ),
                      hasAudio: data['hasAudio'] == true ||
                          (data['podcast'] is Map &&
                              data['podcast']['isEnabled'] == true),
                      isInteractive: data['storyFormat'] == 'interactive',
                      chapterCount: (stats['chapters'] as num?)?.toInt() ??
                          (data['chapterCount'] as num?)?.toInt() ??
                          0,
                    );
                  },
                ),
              )
            else
              Padding(
                padding: const EdgeInsets.all(20),
                child: Center(
                  child: Text(
                    l10n.homeNoMoreStories,
                    style: FolioTypography.body(color: t.inkMuted),
                  ),
                ),
              ),

            // Load More Button
            const SizedBox(height: 18),
            Center(
              child: hasMore
                  ? GestureDetector(
                      onTap: _loadingMore
                          ? null
                          : () => _handleLoadMore(combined, filtered.length),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 22,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: t.contrastBlock,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.16),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (_loadingMore)
                              SizedBox(
                                width: 15,
                                height: 15,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: t.contrastInk,
                                ),
                              )
                            else
                              Icon(
                                Icons.add_rounded,
                                size: 18,
                                color: t.signalCoral,
                              ),
                            const SizedBox(width: 8),
                            Text(
                              l10n.homeLoadMoreStories,
                              style: FolioTypography.display(
                                color: t.contrastInk,
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : Text(
                      l10n.homeNoMoreStories,
                      style: FolioTypography.mono(
                        color: t.inkMuted,
                        fontSize: 11,
                      ),
                    ),
            ),
          ],
        );
      },
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
    );
  }
}
