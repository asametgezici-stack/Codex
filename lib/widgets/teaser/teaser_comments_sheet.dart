import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../user_badge_widget.dart';

class TeaserCommentsSheet extends StatefulWidget {
  final String teaserId;

  const TeaserCommentsSheet({
    super.key,
    required this.teaserId,
  });

  @override
  State<TeaserCommentsSheet> createState() => _TeaserCommentsSheetState();
}

class _TeaserCommentsSheetState extends State<TeaserCommentsSheet> {
  final TextEditingController _commentController = TextEditingController();
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _submitComment() async {
    if (_commentController.text.trim().isEmpty) return;

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final commentText = _commentController.text.trim();
    _commentController.clear();

    await FirebaseFirestore.instance
        .collection('story_teasers')
        .doc(widget.teaserId)
        .collection('comments')
        .add({
      'userId': user.uid,
      'userName': user.displayName ?? "Bilinmeyen Kullanıcı",
      'userPic': user.photoURL,
      'text': commentText,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final keyboardPadding = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.only(bottom: keyboardPadding),
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.75,
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 5),
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(2)),
                      ),
                      Text(l10n.comments,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 18)),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  child: StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection('story_teasers')
                        .doc(widget.teaserId)
                        .collection('comments')
                        .orderBy('createdAt', descending: true)
                        .snapshots(),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                          final l10n = AppLocalizations.of(context)!;
                        return Center(child: Text(l10n.beFirstToComment));
                      }
                      final comments = snapshot.data!.docs;
                      return ListView.builder(
                        itemCount: comments.length,
                        itemBuilder: (context, index) {
                          final comment =
                              comments[index].data() as Map<String, dynamic>;
                          return ListTile(
                            leading: CircleAvatar(
                                backgroundImage: NetworkImage(comment['userPic'] ??
                                    "https://picsum.photos/150")),
                            title: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(comment['userName'] ?? l10n.userColumn,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold)),
                                if (comment['userId'] != null)
                                  FutureBuilder<DocumentSnapshot>(
                                    future: FirebaseFirestore.instance
                                        .collection('users')
                                        .doc(comment['userId'])
                                        .get(),
                                    builder: (context, snap) {
                                      if (snap.hasData &&
                                          snap.data?.data() != null) {
                                        return UserBadgeWidget(
                                          userData: snap.data!.data()
                                              as Map<String, dynamic>,
                                          iconSize: 14,
                                        );
                                      }
                                      return const SizedBox.shrink();
                                    },
                                  ),
                              ],
                            ),
                            subtitle: Text(comment['text'] ?? ""),
                          );
                        },
                      );
                    },
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                  decoration: BoxDecoration(
                    border: Border(top: BorderSide(color: Colors.grey.shade300)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                            controller: _commentController,
                            decoration: InputDecoration(
                                hintText: l10n.writeChapterComment,
                                border: InputBorder.none)),
                      ),
                      IconButton(
                          onPressed: _submitComment,
                          icon: const Icon(Icons.send, color: Colors.orange)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
