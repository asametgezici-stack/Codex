import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../screens/story_detail_screen.dart';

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
    if (_isLoading) {
      return const SizedBox(
        height: 180,
        child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
      );
    }
    if (_recommendations.isEmpty) return const SizedBox.shrink();

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Icon(Icons.people_outline,
                  size: 18,
                  color: isDark ? Colors.white54 : Colors.black45),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.readersAlsoRead,
                  style: GoogleFonts.outfit(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _recommendations.length,
            itemBuilder: (context, index) {
              final story = _recommendations[index];
              return _buildStoryCard(context, story, isDark);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildStoryCard(
      BuildContext context, Map<String, dynamic> story, bool isDark) {
    final title = story['title'] ?? '';
    final coverUrl = story['coverUrl'] ?? story['imageUrl'] ?? '';
    final matchPercent = story['_matchPercent'] as int?;
    final storyId = story['id'] as String;
    const defaultImg = 'https://picsum.photos/200/300';

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => StoryDetailScreen(
            storyId: storyId,
            storyTitle: title,
            imageUrl: coverUrl.isNotEmpty ? coverUrl : defaultImg,
          ),
        ),
      ),
      child: Container(
        width: 120,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cover image with glassmorphic border
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isDark
                      ? Colors.white.withOpacity(0.1)
                      : Colors.black.withOpacity(0.06),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(isDark ? 0.3 : 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Stack(
                  children: [
                    CachedNetworkImage(
                      imageUrl: coverUrl.isNotEmpty ? coverUrl : defaultImg,
                      width: 120,
                      height: 150,
                      fit: BoxFit.cover,
                      placeholder: (_, __) => Container(
                        color: isDark ? Colors.white10 : Colors.grey.shade200,
                      ),
                      errorWidget: (_, __, ___) => Container(
                        color: isDark ? Colors.white10 : Colors.grey.shade200,
                        child: const Icon(Icons.book, size: 30),
                      ),
                    ),
                    // Bottom gradient overlay
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      height: 50,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withOpacity(0.4),
                            ],
                          ),
                        ),
                      ),
                    ),
                    // Match percentage badge with glow
                    if (matchPercent != null && matchPercent > 0)
                      Positioned(
                        top: 6,
                        right: 6,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 3),
                          decoration: BoxDecoration(
                            color: Colors.green.withValues(alpha: 0.9),
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.greenAccent.withOpacity(0.3),
                                blurRadius: 8,
                              ),
                            ],
                          ),
                          child: Text(
                            '%$matchPercent',
                            style: GoogleFonts.outfit(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 6),
            // Title
            Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.outfit(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white70 : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
