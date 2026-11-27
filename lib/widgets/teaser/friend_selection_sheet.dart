import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../models/story_teaser.dart';
import '../../services/notification_service.dart';

class FriendSelectionSheet extends StatefulWidget {
  final StoryTeaser teaser;

  const FriendSelectionSheet({super.key, required this.teaser});

  @override
  State<FriendSelectionSheet> createState() => _FriendSelectionSheetState();
}

class _FriendSelectionSheetState extends State<FriendSelectionSheet> {
  final String _currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";
  bool _isSending = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _getChatId(String user1, String user2) {
    List<String> ids = [user1, user2];
    ids.sort();
    return ids.join("_");
  }

  Future<void> _sendTeaserToFriend(
      String targetUserId, String targetName, String? targetImg) async {
    if (_isSending) return;
    setState(() => _isSending = true);
    
    final String chatId = _getChatId(_currentUserId, targetUserId);

    // Get current user data for notification
    final myDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(_currentUserId)
        .get();
    final myName = myDoc.data()?['name'] ?? 'Anonim';
    final myImg = myDoc.data()?['profilePic'];

    final String content =
        '🎬 ${widget.teaser.storyTitle ?? "Cody\'s"}';
    // Use a special type for teaser shares if you want, but text is fine for now
    // Or send as an image if you have a screenshot of the teaser? Let's stick to text + link logic if applicable,
    // but for now, just text stating the shared teaser.

    final Map<String, dynamic> messageData = {
      'senderId': _currentUserId,
      'content': content,
      'type': 'teaser', // Changed from 'text' to 'teaser'
      'teaserId': widget.teaser.id, // Reference to the teaser
      'storyId': widget.teaser.storyId,
      'timestamp': FieldValue.serverTimestamp(),
      'isRead': false,
      'isDeleted': false,
    };

    final chatRef = FirebaseFirestore.instance.collection('chats').doc(chatId);

    await chatRef.set({
      'lastMessage': content,
      'lastMessageTimestamp': FieldValue.serverTimestamp(),
      'lastSenderId': _currentUserId,
      'participants': FieldValue.arrayUnion([_currentUserId, targetUserId]),
    }, SetOptions(merge: true));

    await chatRef.collection('messages').add(messageData);

    NotificationService.sendInAppNotification(
      targetUserId: targetUserId,
      title: myName,
      body: content,
      type: 'chat',
      senderName: myName,
      senderImg: myImg,
      relatedId: chatId,
    );

    if (mounted) {
        final l10n = AppLocalizations.of(context)!;
      Navigator.pop(context);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.sentTo(targetName))));
    }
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
            height: MediaQuery.of(context).size.height * 0.6,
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
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      Text(l10n.sendToFriend,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 18)),
                    ],
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (val) =>
                        setState(() => _searchQuery = val.toLowerCase()),
                    decoration: InputDecoration(
                      hintText: l10n.searchFriend,
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                    ),
                  ),
                ),
                Expanded(
                  child: StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection('users')
                        .doc(_currentUserId)
                        .collection('following')
                        .snapshots(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                          final l10n = AppLocalizations.of(context)!;
                        return Center(child: Text(l10n.noResults));
                      }

                      final List<String> friendIds =
                          snapshot.data!.docs.map((doc) => doc.id).toList();

                      return ListView.builder(
                        itemCount: friendIds.length,
                        itemBuilder: (context, index) {
                          return FutureBuilder<DocumentSnapshot>(
                            future: FirebaseFirestore.instance
                                .collection('users')
                                .doc(friendIds[index])
                                .get(),
                            builder: (context, userSnap) {
                              if (!userSnap.hasData)
                                return const SizedBox.shrink();

                              final userData = userSnap.data!.data()
                                  as Map<String, dynamic>?;
                              if (userData == null)
                                return const SizedBox.shrink();

                              final String name = userData['name'] ?? "";
                              final String profilePic =
                                  userData['profilePic'] ?? "";

                              if (_searchQuery.isNotEmpty &&
                                  !name.toLowerCase().contains(_searchQuery)) {
                                return const SizedBox.shrink();
                              }

                              return ListTile(
                                leading: CircleAvatar(
                                    backgroundImage: NetworkImage(profilePic)),
                                title: Text(name),
                                trailing: ElevatedButton(
                                  onPressed: () => _sendTeaserToFriend(
                                      friendIds[index], name, profilePic),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.orange,
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(18)),
                                  ),
                                  child: Text(l10n.sendToFriend),
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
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
