import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../../screens/chat/chat_detail_screen.dart';
import '../../providers/user_provider.dart';
import '../../theme/mobile_folio_theme.dart';
import '../common/codex_cached_image.dart';
import '../mobile/folio_bento.dart';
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
            final displayImg = (userData['profilePic'] ?? "").toString();
            final bool hasDisplayImg = displayImg.startsWith('http') &&
                !displayImg.contains('picsum.photos');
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
                final t = context.folio;

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                  child: FolioBentoCard(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    borderRadius: FolioMetrics.outerRadius,
                    borderColor: unreadCount > 0
                        ? t.signalCoral.withValues(alpha: 0.55)
                        : t.borderSubtle,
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
                    child: Row(
                      children: [
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: isOnline
                                      ? t.statusSuccess
                                      : (unreadCount > 0 ? t.signalCoral : t.borderSubtle),
                                  width: isOnline || unreadCount > 0 ? 2 : 1,
                                ),
                              ),
                              child: CodexAvatar(
                                imageUrl: hasDisplayImg ? displayImg : null,
                                name: displayName,
                                radius: 24,
                              ),
                            ),
                            if (isOnline)
                              Positioned(
                                right: 0,
                                bottom: 0,
                                child: Container(
                                  width: 12,
                                  height: 12,
                                  decoration: BoxDecoration(
                                    color: t.statusSuccess,
                                    shape: BoxShape.circle,
                                    border: Border.all(color: t.surfaceCard, width: 2),
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(width: 14),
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
                                            style: FolioTypography.body(
                                              color: t.inkPrimary,
                                              fontSize: 15,
                                              fontWeight: FontWeight.w700,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        UserBadgeWidget(
                                          userData: userData,
                                          userId: otherUserId,
                                          iconSize: 15,
                                        ),
                                      ],
                                    ),
                                  ),
                                  if (lastMessageTimestamp != null)
                                    Text(
                                      timeago.format(lastMessageTimestamp!.toDate(), locale: 'en_short'),
                                      style: FolioTypography.mono(
                                        color: unreadCount > 0 ? t.signalCoral : t.inkMuted,
                                        fontSize: 11,
                                        fontWeight: unreadCount > 0 ? FontWeight.w700 : FontWeight.w500,
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 5),
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      chatData['lastMessage'] ?? "",
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: FolioTypography.body(
                                        color: unreadCount > 0 ? t.inkPrimary : t.inkSecondary,
                                        fontWeight: unreadCount > 0 ? FontWeight.w600 : FontWeight.w400,
                                        fontSize: 13.5,
                                      ),
                                    ),
                                  ),
                                  if (unreadCount > 0)
                                    Container(
                                      margin: const EdgeInsets.only(left: 8),
                                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                                      decoration: BoxDecoration(
                                        color: t.signalCoral,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        '$unreadCount',
                                        style: FolioTypography.mono(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w800,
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

class BoxColor extends Color {
  const BoxColor(super.value);
}
