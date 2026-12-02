import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../models/story_teaser.dart';
import '../../services/notification_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../mobile/folio_buttons.dart';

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
        '🎬 ${widget.teaser.storyTitle ?? "Cody's"}';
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
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;
    final keyboardPadding = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(FolioMetrics.outerRadius),
        ),
        border: Border(
          top: BorderSide(color: t.borderSubtle),
          left: BorderSide(color: t.borderSubtle),
          right: BorderSide(color: t.borderSubtle),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.only(bottom: keyboardPadding),
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.65,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
                  child: Column(
                    children: [
                      Container(
                        width: 38,
                        height: 4,
                        decoration: BoxDecoration(
                          color: t.borderSubtle,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: FolioMonoBadge(
                                label: folioUpper(context, l10n.sendToFriend),
                                backgroundColor:
                                    t.signalCoral.withValues(alpha: 0.14),
                                textColor: t.signalCoral,
                                fontSize: 12.5,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 5,
                                ),
                              ),
                            ),
                          ),
                          FolioIconButton(
                            icon: Icons.close_rounded,
                            size: 36,
                            onPressed: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  child: Container(
                    decoration: BoxDecoration(
                      color: t.surfaceElevated,
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.midRadius),
                      border: Border.all(color: t.borderSubtle),
                    ),
                    child: TextField(
                      controller: _searchController,
                      onChanged: (val) =>
                          setState(() => _searchQuery = val.toLowerCase()),
                      style: FolioTypography.body(
                        color: t.inkPrimary,
                        fontSize: 14,
                      ),
                      decoration: InputDecoration(
                        hintText: l10n.searchFriend,
                        hintStyle: FolioTypography.body(color: t.inkMuted),
                        prefixIcon:
                            Icon(Icons.search_rounded, color: t.inkSecondary),
                        border: InputBorder.none,
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Expanded(
                  child: StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection('users')
                        .doc(_currentUserId)
                        .collection('following')
                        .snapshots(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(
                          child: CircularProgressIndicator(color: t.signalCoral),
                        );
                      }
                      if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                        final l10n = AppLocalizations.of(context)!;
                        return Center(
                          child: Text(
                            l10n.noResults,
                            style: FolioTypography.body(color: t.inkSecondary),
                          ),
                        );
                      }

                      final List<String> friendIds =
                          snapshot.data!.docs.map((doc) => doc.id).toList();

                      return ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                        itemCount: friendIds.length,
                        itemBuilder: (context, index) {
                          return FutureBuilder<DocumentSnapshot>(
                            future: FirebaseFirestore.instance
                                .collection('users')
                                .doc(friendIds[index])
                                .get(),
                            builder: (context, userSnap) {
                              if (!userSnap.hasData) {
                                return const SizedBox.shrink();
                              }

                              final userData = userSnap.data!.data()
                                  as Map<String, dynamic>?;
                              if (userData == null) {
                                return const SizedBox.shrink();
                              }

                              final String name = userData['name'] ?? "";
                              final String profilePic =
                                  userData['profilePic'] ?? "";

                              if (_searchQuery.isNotEmpty &&
                                  !name.toLowerCase().contains(_searchQuery)) {
                                return const SizedBox.shrink();
                              }

                              return Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: FolioBentoCard(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 10),
                                  borderRadius: FolioMetrics.midRadius,
                                  backgroundColor: t.surfaceElevated,
                                  enableHaptics: false,
                                  child: Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 20,
                                        backgroundColor: t.surfaceCard,
                                        backgroundImage: profilePic.isNotEmpty
                                            ? NetworkImage(profilePic)
                                            : null,
                                        child: profilePic.isEmpty
                                            ? Icon(
                                                Icons.person_rounded,
                                                color: t.inkSecondary,
                                                size: 18,
                                              )
                                            : null,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          name,
                                          style: FolioTypography.body(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 14,
                                            color: t.inkPrimary,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      FolioTactileButton(
                                        label: l10n.sendToFriend,
                                        height: 36,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 14),
                                        borderRadius: FolioMetrics.midRadius,
                                        variant:
                                            FolioButtonVariant.primaryCoral,
                                        onPressed: _isSending
                                            ? null
                                            : () => _sendTeaserToFriend(
                                                  friendIds[index],
                                                  name,
                                                  profilePic,
                                                ),
                                      ),
                                    ],
                                  ),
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
