import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../screens/story_detail_screen.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';

/// Shows the latest published stories in a Kinetic Folio horizontal showcase.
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
    final t = context.folio;
    final l10n = AppLocalizations.of(context);

    if (_isLoading) {
      return SizedBox(
        height: 220,
        child: Center(child: CircularProgressIndicator(color: t.signalCoral)),
      );
    }

    if (_stories.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FolioSectionHeader(
          title: l10n?.newReleases ?? 'New Releases',
          accentColor: t.statusSuccess,
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 224,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _stories.length,
            itemBuilder: (context, index) {
              final data = _stories[index].data() as Map<String, dynamic>;
              final storyId = _stories[index].id;
              final title = (data['title'] ?? '').toString();
              final coverUrl = data['coverUrl'] as String?;
              final authorName = (data['authorName'] ?? '').toString();
              final publishedDate =
                  (data['publishedDate'] as Timestamp?)?.toDate();
              final bool isNew = publishedDate != null &&
                  DateTime.now().difference(publishedDate).inDays < 7;

              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: GestureDetector(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => StoryDetailScreen(
                          storyId: storyId,
                          storyTitle: title,
                          imageUrl: coverUrl ?? '',
                        ),
                      ),
                    );
                  },
                  child: SizedBox(
                    width: 130,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          children: [
                            Container(
                              height: 170,
                              width: 130,
                              decoration: BoxDecoration(
                                color: t.surfaceCard,
                                borderRadius: BorderRadius.circular(
                                  FolioMetrics.midRadius,
                                ),
                                border: Border.all(
                                  color: t.borderSubtle,
                                  width: FolioMetrics.hairline,
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(
                                  FolioMetrics.midRadius,
                                ),
                                child: coverUrl != null && coverUrl.isNotEmpty
                                    ? CachedNetworkImage(
                                        imageUrl: coverUrl,
                                        fit: BoxFit.cover,
                                        memCacheHeight: 380,
                                        placeholder: (_, __) => Container(
                                          color: t.surfaceElevated,
                                        ),
                                        errorWidget: (_, __, ___) => Icon(
                                          Icons.menu_book_rounded,
                                          color: t.inkMuted,
                                        ),
                                      )
                                    : Center(
                                        child: Icon(
                                          Icons.auto_stories_rounded,
                                          color: t.inkMuted,
                                          size: 36,
                                        ),
                                      ),
                              ),
                            ),
                            if (isNew)
                              Positioned(
                                top: 8,
                                left: 8,
                                child: FolioMonoBadge(
                                  label: (l10n?.newBadge ?? 'NEW').toUpperCase(),
                                  backgroundColor: t.statusSuccess,
                                  textColor: Colors.white,
                                  borderColor: Colors.transparent,
                                  fontSize: 9,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2.5,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: FolioTypography.display(
                            color: t.inkPrimary,
                            fontSize: 13,
                            letterSpacing: -0.25,
                          ),
                        ),
                        Text(
                          authorName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: FolioTypography.body(
                            color: t.inkSecondary,
                            fontSize: 11,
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
