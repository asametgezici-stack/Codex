import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/discussion_service.dart';
import '../../screens/story_detail_screen.dart';
import '../../screens/discussion_detail_screen.dart';
import '../../screens/profile_screen.dart';
import '../../screens/public_profile_screen.dart';
import 'discussion_item_card.dart';
import 'discussion_actions.dart';

class DiscussionSearchDelegate extends SearchDelegate {
  final DiscussionService service;
  final String searchHint;
  final DiscussionActions _actions = DiscussionActions();

  DiscussionSearchDelegate({required this.service, required this.searchHint});

  @override
  ThemeData appBarTheme(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return theme.copyWith(
      appBarTheme: theme.appBarTheme.copyWith(
        backgroundColor: theme.scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
      ),
      inputDecorationTheme: const InputDecorationTheme(border: InputBorder.none),
    );
  }

  @override
  String get searchFieldLabel => searchHint;

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [if (query.isNotEmpty) IconButton(icon: const Icon(Icons.clear), onPressed: () => query = "")];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => close(context, null));
  }

  @override
  Widget buildResults(BuildContext context) => _buildSearchResults(context);

  @override
  Widget buildSuggestions(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (query.isEmpty) {
        final l10n = AppLocalizations.of(context)!;
      return Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(l10n.trendingTitle, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
            FutureBuilder<List<Map<String, dynamic>>>(
              future: service.getTrendingTags(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) return const LinearProgressIndicator();
                if (!snapshot.hasData || snapshot.data!.isEmpty) return ListTile(title: Text(l10n.noTrendingTags));
                return Column(
                  children: snapshot.data!.map((trend) {
                    return ListTile(
                      leading: const Icon(Icons.trending_up, color: Colors.orange),
                      title: Text(trend['tag'], style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text("${trend['count']} ${l10n.discussionTitle}"),
                      onTap: () { query = trend['tag']; showResults(context); },
                    );
                  }).toList(),
                );
              },
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(l10n.quickSearch, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            _searchSuggestionItem(context, "#Edebiyat"),
            _searchSuggestionItem(context, "#Roman"),
            _searchSuggestionItem(context, "#Klasikler"),
          ],
        ),
      );
    }
    return _buildSearchResults(context);
  }

  Widget _searchSuggestionItem(BuildContext context, String text) {
    final l10n = AppLocalizations.of(context)!;
    return ListTile(
      leading: const Icon(Icons.search, size: 20, color: Colors.grey),
      title: Text(text),
      onTap: () { query = text; showResults(context); },
    );
  }

  Widget _buildSearchResults(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: SingleChildScrollView(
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
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(l10n.books, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.orange)),
                    ),
                    ListView.builder(
                      shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
                      itemCount: snapshot.data!.length,
                      itemBuilder: (context, index) {
                        final story = snapshot.data![index];
                        return ListTile(
                          leading: story['coverUrl'] != "" ? Image.network(story['coverUrl'], width: 40, fit: BoxFit.cover) : const Icon(Icons.book),
                          title: Text(story['title']),
                          subtitle: Text(story['author']),
                          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => StoryDetailScreen(storyId: story['id'], storyTitle: story['title'], imageUrl: story['coverUrl']))),
                        );
                      },
                    ),
                    const Divider(),
                  ],
                );
              },
            ),
            FutureBuilder<List<DocumentSnapshot>>(
              future: service.searchDiscussions(query),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: Padding(padding: EdgeInsets.all(20.0), child: CircularProgressIndicator()));
                if (!snapshot.hasData || snapshot.data!.isEmpty) return Center(child: Padding(padding: const EdgeInsets.all(20.0), child: Text(l10n.noResults)));
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(l10n.discussionTitle, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.orange)),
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
