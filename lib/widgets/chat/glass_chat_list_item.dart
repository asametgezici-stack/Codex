import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:any_link_preview/any_link_preview.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../screens/chat/chat_detail_screen.dart';
import '../../providers/user_provider.dart';
import '../user_badge_widget.dart';

class GlassChatListItem extends ConsumerWidget {
  final String chatId;
  final String currentUserId;
  final String lastMessage;
  final Timestamp? lastMessageTimestamp;
  final Function(int) onUnreadCountChanged;
  final Future<bool> Function(String, String) relationCheck;
  final bool isMatchTab;

  const GlassChatListItem({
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
    final unreadAsync = ref.watch(chatUnreadCountProvider(chatId: chatId, userId: currentUserId));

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
                
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: RepaintBoundary(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.white.withOpacity(0.05)
                            : Colors.black.withOpacity(0.02),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                           BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))
                        ],
                        border: Border.all(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.white.withOpacity(0.08)
                              : Colors.black.withOpacity(0.05),
                        ),
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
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
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Row(
                                children: [
                                  // Avatar with status ring
                                  Stack(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(2),
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          gradient: isOnline ? const LinearGradient(
                                            colors: [Colors.greenAccent, Colors.green],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                          ) : null,
                                        ),
                                        child: CircleAvatar(
                                          radius: 28,
                                          backgroundImage: NetworkImage(displayImg),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Row(
                                                children: [
                                                  Flexible(
                                                    child: Text(
                                                      displayName,
                                                      style: GoogleFonts.outfit(
                                                        fontWeight: FontWeight.bold,
                                                        fontSize: 16,
                                                        color: Theme.of(context).textTheme.titleMedium?.color,
                                                      ),
                                                      overflow: TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                  UserBadgeWidget(userData: userData, iconSize: 16),
                                                ],
                                              ),
                                            ),
                                            if (lastMessageTimestamp != null)
                                              Text(
                                                timeago.format(lastMessageTimestamp!.toDate(), locale: 'en_short'),
                                                style: GoogleFonts.outfit(
                                                  fontSize: 12,
                                                  color: Theme.of(context).textTheme.bodySmall?.color,
                                                ),
                                              ),
                                          ],
                                        ),
                                        const SizedBox(height: 4),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                chatData['lastMessage'] ?? "",
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: GoogleFonts.outfit(
                                                  color: unreadCount > 0 ? Theme.of(context).textTheme.bodyLarge?.color : Theme.of(context).textTheme.bodyMedium?.color,
                                                  fontWeight: unreadCount > 0 ? FontWeight.bold : FontWeight.normal,
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ),
                                            if (unreadCount > 0)
                                              Container(
                                                margin: const EdgeInsets.only(left: 8),
                                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                decoration: BoxDecoration(
                                                  gradient: const LinearGradient(
                                                    colors: [Color(0xFF7C4DFF), Color(0xFFDD2476)],
                                                  ),
                                                  borderRadius: BorderRadius.circular(10),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: const Color(0xFFDD2476).withOpacity(0.4),
                                                      blurRadius: 4,
                                                      offset: const Offset(0, 2),
                                                    )
                                                  ],
                                                ),
                                                child: Text(
                                                  '$unreadCount',
                                                  style: const TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  ),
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

  Widget _buildLinkPreview(BuildContext context, String text) {
    if (text.isEmpty) return const SizedBox.shrink();

    final RegExp urlRegex = RegExp(
      r"(https?:\/\/(?:www\.|(?!www))[a-zA-Z0-9][a-zA-Z0-9-]+[a-zA-Z0-9]\.[^\s]{2,}|www\.[a-zA-Z0-9][a-zA-Z0-9-]+[a-zA-Z0-9]\.[^\s]{2,}|https?:\/\/(?:www\.|(?!www))[a-zA-Z0-9]+\.[^\s]{2,}|www\.[a-zA-Z0-9]+\.[^\s]{2,})",
      caseSensitive: false,
    );

    final match = urlRegex.firstMatch(text);
    if (match != null) {
      final String url = match.group(0)!;
      final isDark = Theme.of(context).brightness == Brightness.dark;
      
      return Padding(
        padding: const EdgeInsets.only(top: 6),
        child: AnyLinkPreview(
          link: url,
          displayDirection: UIDirection.uiDirectionHorizontal,
          bodyMaxLines: 1,
          previewHeight: 60,
          borderRadius: 8,
          removeElevation: true,
          boxShadow: const [],
          backgroundColor: isDark ? Colors.white.withOpacity(0.05) : Colors.grey.withOpacity(0.05),
          titleStyle: TextStyle(
            color: Theme.of(context).textTheme.bodyLarge?.color, 
            fontSize: 12, 
            fontWeight: FontWeight.w600
          ),
          bodyStyle: TextStyle(color: Theme.of(context).textTheme.bodySmall?.color, fontSize: 10),
          placeholderWidget: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey.withOpacity(0.05),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Center(child: SizedBox(height: 16, width: 16, child: CircularProgressIndicator(strokeWidth: 2))),
          ),
          errorWidget: const SizedBox.shrink(),
        ),
      );
    }
    return const SizedBox.shrink();
  }
}

class BoxColor extends Color {
  const BoxColor(super.value);
}
