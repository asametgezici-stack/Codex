import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'story_detail_screen.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../services/app_config_service.dart';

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
    final primaryColor = AppConfig.primaryColor;

    return Scaffold(
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('reading_lists')
            .doc(listId)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
              final l10n = AppLocalizations.of(context)!;
            return Center(child: Text(l10n.error(snapshot.error.toString())));
          }
          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(child: CircularProgressIndicator());
          }

          final listData = snapshot.data!.data() as Map<String, dynamic>;
          final List<dynamic> storyIds = listData['storyIds'] ?? [];

          return CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 200,
                pinned: true,
                backgroundColor: primaryColor,
                flexibleSpace: FlexibleSpaceBar(
                  centerTitle: true,
                  title: Text(
                    listName.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.2,
                    ),
                  ),
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [primaryColor, Colors.black87],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                      const Opacity(
                        opacity: 0.2,
                        child: Icon(Icons.auto_stories,
                            size: 120, color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
              if (storyIds.isEmpty)
                SliverFillRemaining(
                  child: Center(
                    child: Text(l10n.noStoriesYet),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final String storyId = storyIds[index];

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
                            final String title = story['title'] ?? "Adsız";
                            final String coverUrl =
                                story['coverUrl'] ?? story['img'] ?? "";
                            final String author =
                                story['authorName'] ?? "Yazar";

                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              child: InkWell(
                                onTap: () {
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
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).cardColor,
                                    borderRadius: BorderRadius.circular(12),
                                    boxShadow: [
                                      BoxShadow(
                                          color: Colors.black.withValues(alpha: 0.05),
                                          blurRadius: 5)
                                    ],
                                  ),
                                  child: Row(
                                    children: [
                                      ClipRRect(
                                        borderRadius:
                                            const BorderRadius.horizontal(
                                                left: Radius.circular(12)),
                                        child: Image.network(
                                          coverUrl,
                                          width: 70,
                                          height: 100,
                                          fit: BoxFit.cover,
                                          errorBuilder: (c, e, s) => Container(
                                            width: 70,
                                            height: 100,
                                            color: Colors.grey[300],
                                            child:
                                                const Icon(Icons.broken_image),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 15),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              title,
                                              style: const TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 15),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            const SizedBox(height: 5),
                                            Text(
                                              author,
                                              style: TextStyle(
                                                  color: Colors.grey[600],
                                                  fontSize: 13),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const Padding(
                                        padding: EdgeInsets.only(right: 12.0),
                                        child: Icon(Icons.chevron_right,
                                            color: Colors.grey),
                                      ),
                                    ],
                                  ),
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
