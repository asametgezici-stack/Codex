import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/discussion_service.dart';
import '../../services/app_config_service.dart';
import '../../services/ad_helper.dart';
import '../comment_tile.dart';
import '../banner_ad_widget.dart';

class CommentListSection extends StatelessWidget {
  final String postId;
  final DiscussionService service;
  final Function(String, String, String) onReplyRequest;
  final Function(String) onProfileTap;

  // Ad interval for comments - show ad every 6 comments
  static const int _adInterval = 6;

  const CommentListSection({
    super.key,
    required this.postId,
    required this.service,
    required this.onReplyRequest,
    required this.onProfileTap,
  });

  // Calculate total item count including ads
  int _calculateItemCount(int commentCount) {
    final adCount = commentCount ~/ _adInterval;
    return commentCount + adCount;
  }

  // Check if this index should be an ad slot
  bool _isAdSlot(int index) {
    if (index == 0) return false;
    // Ad appears after every 6 comments (at index 6, 13, 20, etc.)
    return (index + 1) % (_adInterval + 1) == 0;
  }

  // Get actual comment index accounting for ad slots
  int _getCommentIndex(int index) {
    final adsBeforeThisIndex = index ~/ (_adInterval + 1);
    return index - adsBeforeThisIndex;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return StreamBuilder<QuerySnapshot>(
      stream: service.getComments(postId),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const SizedBox(height: 100, child: Center(child: CircularProgressIndicator()));
        }
        final comments = snapshot.data!.docs;

        if (comments.isEmpty) {
          return _buildEmptyState(l10n);
        }

        final totalItemCount = _calculateItemCount(comments.length);

        return Column(
          children: [
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: totalItemCount,
              itemBuilder: (context, index) {
                // Check if this is an ad slot
                if (_isAdSlot(index)) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                    child: BannerAdWidget(
                      adUnitId: AdHelper.munakasaFeedBannerId,
                      size: AdSize.banner,
                    ),
                  );
                }

                // Get actual comment index
                final commentIndex = _getCommentIndex(index);
                if (commentIndex >= comments.length) {
                  return const SizedBox.shrink();
                }

                final commentDoc = comments[commentIndex];
                final commentData = commentDoc.data() as Map<String, dynamic>;

                return Dismissible(
                  key: Key(commentDoc.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: AppConfig.primaryColor.withValues(alpha: 0.1),
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20.0),
                    child: Icon(Icons.reply, color: AppConfig.primaryColor),
                  ),
                  confirmDismiss: (direction) async {
                    onReplyRequest(commentDoc.id, commentData['authorName'] ?? l10n.user, commentData['authorId'] ?? "");
                    return false; // Listeden silinmesini engelle
                  },
                  child: CommentTile(
                    doc: commentDoc,
                    postId: postId,
                    showThreadLine: commentIndex != comments.length - 1,
                    isDetailView: true,
                    onProfileTap: onProfileTap,
                    onReplyTap: (id, name, uid) => onReplyRequest(id, name, uid),
                  ),
                );
              },
            ),
            // Bottom banner after all comments
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: BannerAdWidget(adUnitId: AdHelper.munakasaFeedBannerId, size: AdSize.banner),
            ),
          ],
        );
      },
    );
  }

  Widget _buildEmptyState(AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Center(child: Text(l10n.noComments, style: const TextStyle(color: Colors.grey))),
    );
  }
}
