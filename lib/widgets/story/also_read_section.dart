import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../theme/mobile_folio_theme.dart';
import '../../screens/story_detail_screen.dart';
import '../mobile/folio_bento.dart';

/// "Bunu okuyanlar şunu da okudu" — Lightweight, cached category & popularity
/// recommendations shown on story detail pages.
///
/// Uses the indexed `categories` + `isPublished` + `stats.views` query with a
/// 10-minute in-memory TTL cache to avoid N+1 `readers` subcollection scans.
class AlsoReadSection extends StatefulWidget {
  final String storyId;
  final String? storyGenre;

  const AlsoReadSection({
    super.key,
    required this.storyId,
    this.storyGenre,
  });

  @override
  State<AlsoReadSection> createState() => _AlsoReadSectionState();
}

class _AlsoReadSectionState extends State<AlsoReadSection> {
  static const Duration _cacheTtl = Duration(minutes: 10);
  static final Map<String, List<Map<String, dynamic>>> _poolCache = {};
  static final Map<String, DateTime> _poolCacheAt = {};

  List<Map<String, dynamic>> _recommendations = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchAlsoRead();
  }

  Future<void> _fetchAlsoRead() async {
    try {
      final genre = widget.storyGenre?.trim();
      final cacheKey = (genre != null && genre.isNotEmpty)
          ? 'cat:$genre'
          : 'popular:all';

      List<Map<String, dynamic>> pool;
      final cached = _poolCache[cacheKey];
      final cachedAt = _poolCacheAt[cacheKey];
      if (cached != null &&
          cachedAt != null &&
          DateTime.now().difference(cachedAt) < _cacheTtl) {
        pool = cached;
      } else {
        pool = await _queryPool(genre);
        _poolCache[cacheKey] = pool;
        _poolCacheAt[cacheKey] = DateTime.now();
      }

      final results = pool
          .where((story) => story['id'] != widget.storyId)
          .take(8)
          .toList();

      if (mounted) {
        setState(() {
          _recommendations = results;
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('AlsoReadSection error: $e');
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<List<Map<String, dynamic>>> _queryPool(String? genre) async {
    final firestore = FirebaseFirestore.instance;
    List<Map<String, dynamic>> results = [];

    if (genre != null && genre.isNotEmpty) {
      try {
        final snap = await firestore
            .collection('stories')
            .where('isPublished', isEqualTo: true)
            .where('categories', arrayContains: genre)
            .orderBy('stats.views', descending: true)
            .limit(10)
            .get();

        results = snap.docs
            .where((d) => d.data()['moderationHidden'] != true)
            .map((d) {
          final data = Map<String, dynamic>.from(d.data());
          data['id'] = d.id;
          return data;
        }).toList();
      } catch (e) {
        debugPrint('AlsoReadSection category query error: $e');
      }
    }

    if (results.length < 3) {
      try {
        final fallbackSnap = await firestore
            .collection('stories')
            .where('isPublished', isEqualTo: true)
            .orderBy('stats.views', descending: true)
            .limit(10)
            .get();

        final existingIds = results.map((s) => s['id']).toSet();
        for (final d in fallbackSnap.docs) {
          if (existingIds.contains(d.id)) continue;
          if (d.data()['moderationHidden'] == true) continue;
          final data = Map<String, dynamic>.from(d.data());
          data['id'] = d.id;
          results.add(data);
        }
      } catch (e) {
        debugPrint('AlsoReadSection popular fallback error: $e');
      }
    }

    return results;
  }

  @override
  Widget build(BuildContext context) {
    final t = context.folio;

    if (_isLoading) {
      return SizedBox(
        height: 196,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: 4,
          itemBuilder: (_, __) => Container(
            width: 122,
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: t.surfaceElevated,
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
              border: Border.all(
                  color: t.borderSubtle, width: FolioMetrics.hairline),
            ),
          ),
        ),
      );
    }
    if (_recommendations.isEmpty) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FolioSectionHeader(
          title: l10n.readersAlsoRead,
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 204,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _recommendations.length,
            itemBuilder: (context, index) {
              final story = _recommendations[index];
              return _buildStoryCard(context, story, t);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildStoryCard(
    BuildContext context,
    Map<String, dynamic> story,
    FolioTokens t,
  ) {
    final title = story['title'] ?? '';
    final coverUrl = (story['coverUrl'] ?? story['imageUrl'] ?? '').toString();
    final matchPercent = story['_matchPercent'] as int?;
    final storyId = story['id'] as String;
    final hasValidCover =
        coverUrl.startsWith('http') && !coverUrl.contains('picsum.photos');

    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => StoryDetailScreen(
              storyId: storyId,
              storyTitle: title,
              imageUrl: hasValidCover ? coverUrl : '',
            ),
          ),
        );
      },
      child: Container(
        width: 122,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: t.surfaceElevated,
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                border: Border.all(
                  color: t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                child: Stack(
                  children: [
                    hasValidCover
                        ? CachedNetworkImage(
                            imageUrl: coverUrl,
                            width: 122,
                            height: 152,
                            fit: BoxFit.cover,
                            placeholder: (_, __) => Container(
                              color: t.surfaceElevated,
                            ),
                            errorWidget: (_, __, ___) => Container(
                              color: t.surfaceElevated,
                              child: Icon(Icons.book,
                                  size: 30, color: t.inkMuted),
                            ),
                          )
                        : Container(
                            width: 122,
                            height: 152,
                            color: t.surfaceElevated,
                            child: Icon(Icons.book,
                                size: 30, color: t.inkMuted),
                          ),
                    if (matchPercent != null && matchPercent > 0)
                      Positioned(
                        top: 6,
                        right: 6,
                        child: FolioMonoBadge(
                          label: '%$matchPercent',
                          backgroundColor: t.statusSuccess,
                          textColor: Colors.white,
                          borderColor: Colors.white.withValues(alpha: 0.35),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: FolioTypography.body(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: t.inkPrimary,
                height: 1.25,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
