import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/discussion_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../../screens/story_detail_screen.dart';
import '../../screens/discussion_detail_screen.dart';
import '../../screens/profile_screen.dart';
import '../../screens/public_profile_screen.dart';
import '../common/codex_cached_image.dart';
import '../mobile/folio_bento.dart';
import 'discussion_item_card.dart';
import 'discussion_actions.dart';
import '../skeleton/skeleton_loaders.dart';

class DiscussionSearchDelegate extends SearchDelegate {
  final DiscussionService service;
  final String searchHint;
  final DiscussionActions _actions = DiscussionActions();

  DiscussionSearchDelegate({required this.service, required this.searchHint});

  @override
  ThemeData appBarTheme(BuildContext context) {
    final t = context.folio;
    final ThemeData theme = Theme.of(context);
    return theme.copyWith(
      scaffoldBackgroundColor: t.bgCanvas,
      appBarTheme: theme.appBarTheme.copyWith(
        backgroundColor: t.bgCanvas,
        surfaceTintColor: Colors.transparent,
        foregroundColor: t.inkPrimary,
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: InputBorder.none,
        hintStyle: FolioTypography.body(color: t.inkMuted, fontSize: 15),
      ),
      textTheme: theme.textTheme.copyWith(
        titleLarge: FolioTypography.body(color: t.inkPrimary, fontSize: 16, fontWeight: FontWeight.w600),
      ),
    );
  }

  @override
  String get searchFieldLabel => searchHint;

  @override
  List<Widget>? buildActions(BuildContext context) {
    final t = context.folio;
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: Icon(Icons.close_rounded, color: t.inkPrimary),
          onPressed: () => query = "",
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    final t = context.folio;
    return IconButton(
      icon: Icon(Icons.arrow_back_rounded, color: t.inkPrimary),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) => _buildSearchResults(context);

  @override
  Widget buildSuggestions(BuildContext context) {
    final t = context.folio;
    if (query.isEmpty) {
      final l10n = AppLocalizations.of(context)!;
      return Container(
        color: t.bgCanvas,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
          children: [
            FolioSectionHeader(
              title: l10n.trendingTitle,
              padding: const EdgeInsets.only(bottom: 12),
            ),
            FutureBuilder<List<Map<String, dynamic>>>(
              future: service.getTrendingTags(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return LinearProgressIndicator(
                    color: t.signalCoral,
                    backgroundColor: t.surfaceElevated,
                  );
                }
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return FolioBentoCard(
                    child: Text(
                      l10n.noTrendingTags,
                      style: FolioTypography.body(color: t.inkSecondary, fontSize: 14),
                    ),
                  );
                }
                return Column(
                  children: snapshot.data!.map((trend) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: FolioBentoCard(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        borderRadius: FolioMetrics.midRadius,
                        onTap: () {
                          query = trend['tag'];
                          showResults(context);
                        },
                        child: Row(
                          children: [
                            Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                color: t.signalCoral.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(Icons.trending_up_rounded, color: t.signalCoral, size: 18),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    trend['tag'].toString(),
                                    style: FolioTypography.body(color: t.inkPrimary, fontSize: 14, fontWeight: FontWeight.w700),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    "${trend['count']} ${l10n.discussionTitle}",
                                    style: FolioTypography.mono(color: t.inkMuted, fontSize: 11),
                                  ),
                                ],
                              ),
                            ),
                            Icon(Icons.arrow_outward_rounded, size: 16, color: t.inkMuted),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
            const SizedBox(height: 16),
            FolioSectionHeader(
              title: l10n.quickSearch,
              padding: const EdgeInsets.only(bottom: 10),
            ),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _searchSuggestionItem(context, "#Edebiyat"),
                _searchSuggestionItem(context, "#Roman"),
                _searchSuggestionItem(context, "#Klasikler"),
              ],
            ),
          ],
        ),
      );
    }
    return _DebouncedDiscussionResults(
      query: query,
      builder: () => _buildSearchResults(context),
    );
  }

  Widget _searchSuggestionItem(BuildContext context, String text) {
    final t = context.folio;
    return GestureDetector(
      onTap: () {
        query = text;
        showResults(context);
      },
      child: FolioMonoBadge(
        label: text,
        backgroundColor: t.surfaceCard,
        textColor: t.inkPrimary,
        borderColor: t.borderSubtle,
        icon: Icons.search_rounded,
        fontSize: 12,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
    );
  }

  Widget _buildSearchResults(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

    return Container(
      color: t.bgCanvas,
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FutureBuilder<List<Map<String, dynamic>>>(
              future: service.searchStories(query),
              builder: (context, snapshot) {
                if (!snapshot.hasData || snapshot.data!.isEmpty) return const SizedBox.shrink();
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FolioSectionHeader(
                      title: l10n.books,
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
                    ),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: snapshot.data!.length,
                      itemBuilder: (context, index) {
                        final story = snapshot.data![index];
                        final coverUrl = (story['coverUrl'] ?? '').toString();
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: FolioBentoCard(
                            padding: const EdgeInsets.all(10),
                            borderRadius: FolioMetrics.midRadius,
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => StoryDetailScreen(
                                  storyId: story['id'],
                                  storyTitle: story['title'],
                                  imageUrl: coverUrl,
                                ),
                              ),
                            ),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: coverUrl.isNotEmpty
                                      ? CodexCachedImage(imageUrl: coverUrl, width: 42, height: 58, fit: BoxFit.cover)
                                      : Container(
                                          width: 42,
                                          height: 58,
                                          color: t.surfaceElevated,
                                          child: Icon(Icons.menu_book_rounded, color: t.inkMuted),
                                        ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        (story['title'] ?? '').toString(),
                                        style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w700),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        (story['author'] ?? '').toString(),
                                        style: FolioTypography.mono(color: t.inkSecondary, fontSize: 11),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(Icons.arrow_forward_rounded, size: 16, color: t.inkMuted),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    Divider(height: 24, color: t.borderSubtle),
                  ],
                );
              },
            ),
            FutureBuilder<List<DocumentSnapshot>>(
              future: service.searchDiscussions(query),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) return const SearchResultSkeleton(count: 4);
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: FolioBentoCard(
                        child: Text(
                          l10n.noResults,
                          style: FolioTypography.body(color: t.inkSecondary, fontSize: 14),
                        ),
                      ),
                    ),
                  );
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FolioSectionHeader(
                      title: l10n.discussionTitle,
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                    ),
                    ListView.builder(
                      shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
                      itemCount: snapshot.data!.length,
                      itemBuilder: (context, index) {
                        final doc = snapshot.data![index];
                        return DiscussionItemCard(
                          doc: doc,
                          onCommentTap: (id) => Navigator.push(context, MaterialPageRoute(builder: (context) => DiscussionDetailScreen(postId: id))),
                          onProfileTap: (uid) => _navigateToProfile(context, uid, currentUserId, l10n),
                          onStoryTap: (sid, title, img) => Navigator.push(context, MaterialPageRoute(builder: (context) => StoryDetailScreen(storyId: sid, storyTitle: title, imageUrl: img))),
                          onLikeTap: () async {
                            final data = doc.data() as Map<String, dynamic>;
                            final likes = data['likes'] ?? [];
                            final isLiked = likes.contains(currentUserId);
                            
                            if (!isLiked) {
                                final l10n = AppLocalizations.of(context)!;
                               final postContent = data['content'] ?? "";
                               final postSnippet = postContent.length > 30 
                                   ? "${postContent.substring(0, 30)}..." 
                                   : postContent;
                               
                               final userDoc = await FirebaseFirestore.instance.collection('users').doc(currentUserId).get();
                               final myName = userDoc.data()?['name'] ?? l10n.defaultUserName;

                               await service.toggleLike(
                                postId: doc.id, 
                                postOwnerId: data['authorId'], 
                                isLiked: isLiked,
                                notificationTitle: l10n.socialLikeNotifTitle,
                                notificationBody: l10n.socialLikeNotifBody(myName, postSnippet),
                               );
                            } else {
                               await service.toggleLike(
                                postId: doc.id, 
                                postOwnerId: data['authorId'], 
                                isLiked: true,
                               );
                            }
                          },
                          onRepostTap: () => _actions.showRepostOptions(context, doc),
                          onQuoteTap: (oid) { if (oid != null) Navigator.push(context, MaterialPageRoute(builder: (context) => DiscussionDetailScreen(postId: oid))); },
                          onMoreTap: () => _actions.showMoreOptions(context, doc),
                        );
                      },
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToProfile(BuildContext context, String uid, String currentUserId, AppLocalizations l10n) async {
    if (uid == currentUserId) {
      Navigator.push(context, MaterialPageRoute(builder: (context) => ProfileScreen(isDarkMode: Theme.of(context).brightness == Brightness.dark, toggleTheme: () {})));
    } else {
       Navigator.push(context, MaterialPageRoute(builder: (context) => PublicProfileScreen(userId: uid)));
    }
  }
}

class _DebouncedDiscussionResults extends StatefulWidget {
  final String query;
  final Widget Function() builder;

  const _DebouncedDiscussionResults({
    required this.query,
    required this.builder,
  });

  @override
  State<_DebouncedDiscussionResults> createState() =>
      _DebouncedDiscussionResultsState();
}

class _DebouncedDiscussionResultsState
    extends State<_DebouncedDiscussionResults> {
  Timer? _debounce;
  String _debouncedQuery = '';

  @override
  void initState() {
    super.initState();
    _schedule(widget.query);
  }

  @override
  void didUpdateWidget(covariant _DebouncedDiscussionResults oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.query != widget.query) {
      _schedule(widget.query);
    }
  }

  void _schedule(String next) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      if (mounted) setState(() => _debouncedQuery = next.trim());
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_debouncedQuery.isEmpty) {
      return const SearchResultSkeleton(count: 3);
    }
    return KeyedSubtree(
      key: ValueKey(_debouncedQuery),
      child: widget.builder(),
    );
  }
}
