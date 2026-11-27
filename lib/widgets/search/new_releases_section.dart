import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../screens/story_detail_screen.dart';

/// Shows the latest published stories in a horizontal scroll.
/// Fetches stories published in the last 7 days, sorted by publishedDate DESC.
class NewReleasesSection extends StatefulWidget {
  const NewReleasesSection({super.key});

  @override
  State<NewReleasesSection> createState() => _NewReleasesSectionState();
}

class _NewReleasesSectionState extends State<NewReleasesSection> {
  List<DocumentSnapshot> _stories = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchNewReleases();
  }

  Future<void> _fetchNewReleases() async {
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .orderBy('publishedDate', descending: true)
          .limit(15)
          .get();

      if (mounted) {
        setState(() {
          _stories = snapshot.docs;
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('Error fetching new releases: $e');
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);

    if (_isLoading) {
      return const SizedBox(
        height: 220,
        child: Center(child: CircularProgressIndicator(color: Colors.orange)),
      );
    }

    if (_stories.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF10B981).withValues(alpha: 0.22),
                      Colors.green.withValues(alpha: 0.1),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: const Color(0xFF10B981).withValues(alpha: 0.25),
                  ),
                ),
                child: const Icon(Icons.new_releases_rounded,
                    color: Color(0xFF10B981), size: 16),
              ),
              const SizedBox(width: 9),
              Text(
                l10n?.newReleases ?? 'New Releases',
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
        const SizedBox(height: 14),

        // Horizontal list
        SizedBox(
          height: 220,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _stories.length,
            itemBuilder: (context, index) {
              final data = _stories[index].data() as Map<String, dynamic>;
              final storyId = _stories[index].id;
              final title = data['title'] ?? '';
              final coverUrl = data['coverUrl'] as String?;
              final authorName = data['authorName'] ?? '';
              final publishedDate =
                  (data['publishedDate'] as Timestamp?)?.toDate();

              return Padding(
                padding: const EdgeInsets.only(right: 14),
                child: GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => StoryDetailScreen(
                        storyId: storyId,
                        storyTitle: title,
                        imageUrl: coverUrl ?? '',
                      ),
                    ),
                  ),
                  child: SizedBox(
                    width: 130,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Cover with "NEW" badge
                        Stack(
                          children: [
                            Container(
                              height: 170,
                              width: 130,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: isDark
                                    ? const Color(0xFF2A2A3A)
                                    : Colors.grey.shade200,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.1),
                                    blurRadius: 8,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: coverUrl != null && coverUrl.isNotEmpty
                                    ? CachedNetworkImage(
                                        imageUrl: coverUrl,
                                        fit: BoxFit.cover,
                                        placeholder: (_, __) => Container(
                                          color: isDark
                                              ? const Color(0xFF2A2A3A)
                                              : Colors.grey.shade200,
                                        ),
                                        errorWidget: (_, __, ___) =>
                                            const Icon(Icons.book,
                                                color: Colors.grey),
                                      )
                                    : Center(
                                        child: Icon(
                                          Icons.auto_stories_rounded,
                                          color: isDark
                                              ? Colors.white24
                                              : Colors.grey.shade400,
                                          size: 40,
                                        ),
                                      ),
                              ),
                            ),

                            // NEW badge
                            if (publishedDate != null &&
                                DateTime.now()
                                        .difference(publishedDate)
                                        .inDays <
                                    7)
                              Positioned(
                                top: 8,
                                left: 8,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: Colors.green,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    l10n?.newBadge ?? 'NEW',
                                    style: GoogleFonts.outfit(
                                      color: Colors.white,
                                      fontSize: 9,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 8),

                        // Title
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                        // Author
                        Text(
                          authorName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.outfit(
                            fontSize: 11,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
