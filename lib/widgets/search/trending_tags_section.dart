import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class TrendingTagsSection extends StatefulWidget {
  final Function(String) onTagSelected;

  const TrendingTagsSection({super.key, required this.onTagSelected});

  @override
  State<TrendingTagsSection> createState() => _TrendingTagsSectionState();
}

class _TrendingTagsSectionState extends State<TrendingTagsSection> {
  List<Map<String, dynamic>> _trendingTags = [];
  bool _isLoading = true;

  // Fallback tags if database fetch fails
  static const List<String> _fallbackTags = [
    'Aşk', 'Büyü', 'Okul', 'Düşman', 'Sırlar', 
    'Vampir', 'ZamanYolculuğu', 'Dedektif', 'YazAşkı', 'HayattaKalma'
  ];

  // Gradient colors for tags
  static const List<List<Color>> _tagColors = [
    [Color(0xFFFF6B6B), Color(0xFFEE5A24)],
    [Color(0xFF00D2D3), Color(0xFF0984E3)],
    [Color(0xFFA29BFE), Color(0xFF6C5CE7)],
    [Color(0xFFFDCB6E), Color(0xFFE17055)],
    [Color(0xFFFF9FF3), Color(0xFFF368E0)],
    [Color(0xFF00B894), Color(0xFF00A170)],
    [Color(0xFF74B9FF), Color(0xFF0984E3)],
    [Color(0xFFB53471), Color(0xFF6F1E51)],
    [Color(0xFFFFB347), Color(0xFFFF8C00)],
    [Color(0xFF55EFC4), Color(0xFF00B894)],
  ];

  @override
  void initState() {
    super.initState();
    _loadTrendingTags();
  }

  Future<void> _loadTrendingTags() async {
    try {
      // Get most used tags from stories
      final snapshot = await FirebaseFirestore.instance
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .orderBy('stats.views', descending: true)
          .limit(50)
          .get();

      final Map<String, int> tagCounts = {};
      for (var doc in snapshot.docs) {
        final data = doc.data();
        final tags = data['tags'] as List<dynamic>? ?? [];
        for (var tag in tags) {
          final tagStr = tag.toString();
          tagCounts[tagStr] = (tagCounts[tagStr] ?? 0) + 1;
        }
      }

      // Sort by count and take top 10
      final sortedTags = tagCounts.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));

      if (mounted) {
        setState(() {
          if (sortedTags.isNotEmpty) {
            _trendingTags = sortedTags.take(10).map((e) => {
              'tag': e.key,
              'count': e.value,
            }).toList();
          } else {
            _trendingTags = _fallbackTags.map((t) => {
              'tag': t,
              'count': 0,
            }).toList();
          }
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _trendingTags = _fallbackTags.map((t) => {
            'tag': t,
            'count': 0,
          }).toList();
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFF6B6B), Color(0xFFFF8E53)],
                    ),
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.orange.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.trending_up_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  l10n.popularTags,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 44,
            child: _isLoading
                ? ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: 5,
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: Container(
                        width: 80,
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                  )
                : ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _trendingTags.length,
                    itemBuilder: (context, index) {
                      final tagData = _trendingTags[index];
                      final colors = _tagColors[index % _tagColors.length];
                      
                      return Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: GestureDetector(
                          onTap: () => widget.onTagSelected(tagData['tag']),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: colors,
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(22),
                              boxShadow: [
                                BoxShadow(
                                  color: colors.first.withOpacity(0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '#${tagData['tag']}',
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                if (tagData['count'] > 0) ...[
                                  const SizedBox(width: 6),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.25),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Text(
                                      '${tagData['count']}',
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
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
}
