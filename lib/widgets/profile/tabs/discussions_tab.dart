import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../discussion/feed_tab.dart';
import '../../discussion/discussion_actions.dart';
import '../../../services/discussion_service.dart';
import '../../../screens/public_profile_screen.dart';
import '../../../screens/discussion_detail_screen.dart';
import '../../../screens/story_detail_screen.dart';
import '../../../screens/profile_screen.dart';

class DiscussionsTab extends StatelessWidget {
  final String userId;
  final String currentUserId;

  const DiscussionsTab({
    super.key,
    required this.userId,
    required this.currentUserId,
  });

  @override
  Widget build(BuildContext context) {
    final DiscussionService service = DiscussionService();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    final DiscussionActions actions = DiscussionActions();

    return FeedTab(
      feedType: 'user_profile_${userId}',
      shrinkWrap: kIsWeb,
      physics: kIsWeb ? const NeverScrollableScrollPhysics() : null,
      fetchFunction: ({DocumentSnapshot? lastDoc, String? category}) =>
          service.getUserPosts(userId: userId, lastDoc: lastDoc),
      onNavigateToDetail: (postId) => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => DiscussionDetailScreen(postId: postId),
        ),
      ),
      onNavigateToProfile: (uid) {
        if (uid == currentUserId) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProfileScreen(
                isDarkMode: isDark,
                toggleTheme: () {}, // Not used here
              ),
            ),
          );
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PublicProfileScreen(userId: uid),
            ),
          );
        }
      },
      onNavigateToStory: (sid, title, img) => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => StoryDetailScreen(
            storyId: sid,
            storyTitle: title,
            imageUrl: img,
          ),
        ),
      ),
      onShowRepostOptions: actions.showRepostOptions,
      onShowMoreOptions: actions.showMoreOptions,
    );
  }
}
