import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../../screens/chat/chat_detail_screen.dart';
import '../../providers/user_provider.dart';

class ChatListItem extends ConsumerWidget {
  final String chatId;
  final String currentUserId;
  final String lastMessage;
  final Timestamp? lastMessageTimestamp;
  final Function(int) onUnreadCountChanged;
  final Future<bool> Function(String, String) relationCheck;
  final bool isMatchTab;

  const ChatListItem({
    super.key,
    required this.chatId,
    required this.currentUserId,
    required this.lastMessage,
    this.lastMessageTimestamp,
    required this.onUnreadCountChanged,
    required this.relationCheck,
    this.isMatchTab = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    // Note: We still need to find otherUserId. We can get it from the chat document stream.
    // To be efficient, let's create a chat participants provider or just fetch it here once.
    
    // Watch unread count
    final unreadAsync = ref.watch(chatUnreadCountProvider(chatId: chatId, userId: currentUserId));

    // Listen for unread count changes to update parent badge
    ref.listen(chatUnreadCountProvider(chatId: chatId, userId: currentUserId), (previous, next) {
      if (next is AsyncData<int>) {
        onUnreadCountChanged(next.value);
      }
    });

    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance.collection('chats').doc(chatId).snapshots(),
      builder: (context, chatSnap) {
        if (!chatSnap.hasData || !chatSnap.data!.exists) return const SizedBox.shrink();
        final chatData = chatSnap.data!.data() as Map<String, dynamic>;
        final List<dynamic> participants = chatData['participants'] ?? [];
        
        String otherUserId = "";
        for (var id in participants) {
          if (id != currentUserId) {
            otherUserId = id;
            break;
          }
        }
        if (otherUserId.isEmpty) otherUserId = currentUserId;

        // Watch user data
        final userAsync = ref.watch(userStreamProvider(otherUserId));

        return userAsync.when(
          data: (userSnap) {
            if (!userSnap.exists) return const SizedBox.shrink();
            final userData = userSnap.data() as Map<String, dynamic>;
            
            final displayName = userData['name'] ?? l10n.userColumn;
            final displayImg = userData['profilePic'] ?? "https://picsum.photos/150";
            final Timestamp? lastSeen = userData['lastSeen'] as Timestamp?;
            final bool isOnline = lastSeen != null &&
                DateTime.now().difference(lastSeen.toDate()).inMinutes < 10;

            return FutureBuilder<bool>(
              future: isMatchTab ? Future.value(true) : relationCheck(currentUserId, otherUserId),
              builder: (context, matchSnap) {
                if (matchSnap.connectionState == ConnectionState.waiting) return const SizedBox.shrink();
                final bool lastSenderIsMe = chatData['lastSenderId'] == currentUserId;
                if (matchSnap.data != true && !lastSenderIsMe) return const SizedBox.shrink();

                final unreadCount = unreadAsync.maybeWhen(data: (v) => v, orElse: () => 0);
                
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(displayImg),
                  ),
                  title: Row(
                    children: [
                      Expanded(
                        child: Text(
                          displayName,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (isOnline)
                        Container(
                          margin: const EdgeInsets.only(right: 6),
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                              color: Colors.green, shape: BoxShape.circle),
                        ),
                      if (lastSeen != null)
                        Text(
                          timeago.format(lastSeen.toDate()),
                          style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[500],
                              fontWeight: FontWeight.normal),
                        ),
                    ],
                  ),
                  subtitle: Text(
                    chatData['lastMessage'] ?? "",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: Colors.grey[600],
                        fontWeight: FontWeight.normal),
                  ),
                  trailing: unreadCount > 0
                      ? CircleAvatar(
                          radius: 12,
                          backgroundColor: Colors.red,
                          child: Text(
                            '$unreadCount',
                            style: const TextStyle(
                                color: Colors.white, fontSize: 12),
                          ),
                        )
                      : null,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChatDetailScreen(
                          chatId: chatId,
                          otherUserId: otherUserId,
                          otherUserName: displayName,
                          otherUserImg: displayImg,
                        ),
                      ),
                    );
                  },
                );
              },
            );
          },
          loading: () => const SizedBox.shrink(),
          error: (e, s) => const SizedBox.shrink(),
        );
      },
    );
  }
}
