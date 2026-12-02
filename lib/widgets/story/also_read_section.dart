import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../theme/mobile_folio_theme.dart';
import '../../screens/story_detail_screen.dart';
import '../mobile/folio_bento.dart';

/// "Bunu okuyanlar şunu da okudu" — Amazon-style collaborative filtering
/// widget shown on story detail pages.
///
/// Algorithm:
/// 1. Find users who have this story in their library
/// 2. Collect other stories from those users' libraries
/// 3. Rank by frequency and show top N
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
  List<Map<String, dynamic>> _recommendations = [];
  bool _isLoading = true;
  int _totalReaders = 0;

  @override
  void initState() {
    super.initState();
    _fetchAlsoRead();
  }

  Future<void> _fetchAlsoRead() async {
    try {
      final firestore = FirebaseFirestore.instance;

      // 1. Find recent readers of this story (via library sub-collections)
      // We query the story's "readers" sub-collection
      final readersSnap = await firestore
          .collection('stories')
          .doc(widget.storyId)
          .collection('readers')
          .orderBy('readAt', descending: true)
          .limit(50)
          .get();

      if (readersSnap.docs.isEmpty) {
        // Fallback: query by genre
        if (widget.storyGenre != null) {
          await _fetchByGenre();
        }
        if (mounted) setState(() => _isLoading = false);
        return;
      }

      _totalReaders = readersSnap.docs.length;
      final readerIds = readersSnap.docs.map((d) => d.id).toList();

      // 2. For each reader, find other stories they also read
      //    (via stories/{otherStoryId}/readers/{readerId})
      //    We scan popular stories in the same genre and check reader overlap.
      final Map<String, int> storyFrequency = {};

      // Get candidate stories from same genre
      if (widget.storyGenre != null) {
        final candidateSnap = await firestore
            .collection('stories')
            .where('genre', isEqualTo: widget.storyGenre)
            .where('status', isEqualTo: 'published')
            .orderBy('stats.views', descending: true)
            .limit(20)
            .get();

        for (final candidateDoc in candidateSnap.docs) {
          if (candidateDoc.id == widget.storyId) continue;

          // Check how many of our readers also read this story
          final candidateReadersSnap = await firestore
              .collection('stories')
              .doc(candidateDoc.id)
              .collection('readers')
              .limit(50)
              .get();

          final candidateReaderIds =
              candidateReadersSnap.docs.map((d) => d.id).toSet();
          final overlap =
              readerIds.where((id) => candidateReaderIds.contains(id)).length;

          if (overlap > 0) {
            storyFrequency[candidateDoc.id] = overlap;
          }
        }
      }

      // Fallback: if no overlap found, use genre-based
      if (storyFrequency.isEmpty) {
        if (widget.storyGenre != null) await _fetchByGenre();
        if (mounted) setState(() => _isLoading = false);
        return;
      }

      // 3. Sort by overlap frequency, take top 8
      final sorted = storyFrequency.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));
      final topIds = sorted.take(8).map((e) => e.key).toList();

      // 4. Fetch actual story docs
      final List<Map<String, dynamic>> results = [];
      for (final sid in topIds) {
        final storyDoc = await firestore.collection('stories').doc(sid).get();
        if (storyDoc.exists) {
          final data = storyDoc.data()!;
          data['id'] = storyDoc.id;
          data['_matchPercent'] =
              ((storyFrequency[sid]! / _totalReaders) * 100).round();
          results.add(data);
        }
      }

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

  Future<void> _fetchByGenre() async {
    try {
      final snap = await FirebaseFirestore.instance
          .collection('stories')
          .where('genre', isEqualTo: widget.storyGenre)
          .where('status', isEqualTo: 'published')
          .orderBy('stats.views', descending: true)
          .limit(8)
          .get();

      final results = snap.docs
          .where((d) => d.id != widget.storyId)
          .map((d) {
        final data = d.data();
        data['id'] = d.id;
        return data;
      }).toList();

      if (mounted) setState(() => _recommendations = results);
    } catch (e) {
      debugPrint('AlsoReadSection genre fallback error: $e');
    }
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
