import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';
import 'story_detail_screen.dart';

class PlaylistDetailScreen extends StatelessWidget {
  final String listId;
  final String listName;
  final String creatorName;

  const PlaylistDetailScreen({
    super.key,
    required this.listId,
    required this.listName,
    required this.creatorName,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('reading_lists')
            .doc(listId)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text(
                l10n.error(snapshot.error.toString()),
                style: FolioTypography.body(color: t.statusDanger),
              ),
            );
          }
          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const SearchResultSkeleton();
          }

          final listData = snapshot.data!.data() as Map<String, dynamic>;
          final List<dynamic> storyIds = listData['storyIds'] ?? [];

          return CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverAppBar(
                expandedHeight: 190,
                pinned: true,
                backgroundColor: t.contrastBlock,
                surfaceTintColor: Colors.transparent,
                leading: Padding(
                  padding: const EdgeInsets.all(6),
                  child: FolioIconButton(
                    icon: Icons.arrow_back_rounded,
                    size: 38,
                    borderRadius: 10,
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                flexibleSpace: FlexibleSpaceBar(
                  titlePadding: const EdgeInsets.fromLTRB(56, 0, 16, 16),
                  title: Text(
                    listName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: FolioTypography.display(
                      color: t.contrastInk,
                      fontSize: 18,
                      letterSpacing: -0.4,
                    ),
                  ),
                  background: Container(
                    color: t.contrastBlock,
                    padding: const EdgeInsets.fromLTRB(20, 74, 20, 56),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            FolioMonoBadge(
                              label: folioUpper(
                                context,
                                l10n.storiesInList(storyIds.length),
                              ),
                              backgroundColor: t.signalCoral,
                              textColor: Colors.white,
                              borderColor: Colors.transparent,
                              fontSize: 9.5,
                            ),
                            const SizedBox(width: 8),
                            if (creatorName.isNotEmpty)
                              FolioMonoBadge(
                                label: folioUpper(context, creatorName),
                                backgroundColor:
                                    t.contrastInk.withValues(alpha: 0.14),
                                textColor: t.contrastInk,
                                borderColor: Colors.transparent,
                                fontSize: 9.5,
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (storyIds.isEmpty)
                SliverFillRemaining(
                  child: Center(
                    child: FolioBentoCard(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.playlist_remove_rounded,
                            size: 36,
                            color: t.signalCoral,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            l10n.noStoriesYet,
                            style: FolioTypography.display(
                              color: t.inkSecondary,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 32),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final String storyId = storyIds[index].toString();
                        return FutureBuilder<DocumentSnapshot>(
                          future: FirebaseFirestore.instance
                              .collection('stories')
                              .doc(storyId)
                              .get(),
                          builder: (context, storySnap) {
                            if (!storySnap.hasData || !storySnap.data!.exists) {
                              return const SizedBox.shrink();
                            }

                            final story =
                                storySnap.data!.data() as Map<String, dynamic>;
                            final String title =
                                (story['title'] ?? l10n.untitled).toString();
                            final String coverUrl =
                                (story['coverUrl'] ?? story['img'] ?? '')
                                    .toString();
                            final String author =
                                (story['authorName'] ?? l10n.anonymous).toString();

                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: FolioBentoCard(
                                onTap: () {
                                  HapticFeedback.selectionClick();
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => StoryDetailScreen(
                                        storyTitle: title,
                                        imageUrl: coverUrl,
                                        storyId: storyId,
                                      ),
                                    ),
                                  );
                                },
                                padding: const EdgeInsets.all(10),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 28,
                                      height: 28,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        color: t.surfaceElevated,
                                        borderRadius: BorderRadius.circular(
                                          FolioMetrics.innerRadius,
                                        ),
                                        border: Border.all(
                                          color: t.borderSubtle,
                                          width: FolioMetrics.hairline,
                                        ),
                                      ),
                                      child: Text(
                                        (index + 1).toString().padLeft(2, '0'),
                                        style: FolioTypography.mono(
                                          color: index == 0
                                              ? t.signalCoral
                                              : t.inkPrimary,
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(
                                        FolioMetrics.innerRadius + 2,
                                      ),
                                      child: Image.network(
                                        coverUrl,
                                        width: 58,
                                        height: 82,
                                        fit: BoxFit.cover,
                                        errorBuilder: (c, e, s) => Container(
                                          width: 58,
                                          height: 82,
                                          color: t.surfaceElevated,
                                          child: Icon(
                                            Icons.auto_stories_rounded,
                                            color: t.inkMuted,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            title,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: FolioTypography.display(
                                              color: t.inkPrimary,
                                              fontSize: 15,
                                              letterSpacing: -0.3,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            author,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: FolioTypography.body(
                                              color: t.inkSecondary,
                                              fontSize: 12.5,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Icon(
                                      Icons.arrow_forward_rounded,
                                      size: 16,
                                      color: t.inkMuted,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                      childCount: storyIds.length,
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
