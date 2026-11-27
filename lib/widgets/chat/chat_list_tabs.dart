import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../services/chat_service.dart';
import '../../widgets/chat/glass_chat_list_item.dart';
import '../../services/message_cache_service.dart';
import 'package:codex_app/models/chat_summary.dart';

class MessagesTab extends StatefulWidget {
  final Function(int) onUnreadCountChanged;
  const MessagesTab({super.key, required this.onUnreadCountChanged});

  @override
  State<MessagesTab> createState() => _MessagesTabState();
}

class _MessagesTabState extends State<MessagesTab> {
  final ChatService _chatService = ChatService();
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";
  final ValueNotifier<List<ChatSummary>> _summariesNotifier = ValueNotifier([]);
  final MessageCacheService _cacheService = MessageCacheService.instance;

  @override
  void initState() {
    super.initState();
    _loadCache();
  }

  Future<void> _loadCache() async {
    final cached = await _cacheService.getChatSummaries();
    if (mounted) _summariesNotifier.value = cached;
  }

  @override
  void dispose() {
    _summariesNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (currentUserId.isEmpty) return Center(child: Text(l10n.noInternetOrStoryNotFound));

    return StreamBuilder<QuerySnapshot>(
      stream: _chatService.streamChats(currentUserId),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          final List<ChatSummary> summaries = snapshot.data!.docs
              .map((doc) => ChatSummary.fromFirestore(
                  doc.id, doc.data() as Map<String, dynamic>))
              .toList();
          
          // Update Cache
          _cacheService.saveChatSummaries(summaries);
          
          // Update Notifier
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _summariesNotifier.value = summaries;
          });
        }

        return ValueListenableBuilder<List<ChatSummary>>(
          valueListenable: _summariesNotifier,
          builder: (context, summaries, child) {
            if (summaries.isEmpty && !snapshot.hasData) {
              return const Center(child: CircularProgressIndicator(color: Color(0xFF7C4DFF)));
            }
            if (summaries.isEmpty) {
                final l10n = AppLocalizations.of(context)!;
              return _buildEmptyState(
                  context, l10n.noMessagesYet, Icons.chat_bubble_outline_rounded);
            }

            return ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: summaries.length,
              itemBuilder: (context, index) {
                final summary = summaries[index];
                return GlassChatListItem(
                  chatId: summary.chatId,
                  currentUserId: currentUserId,
                  lastMessage: summary.lastMessage,
                  lastMessageTimestamp: Timestamp.fromDate(summary.lastMessageTimestamp),
                  onUnreadCountChanged: widget.onUnreadCountChanged,
                  relationCheck: _chatService.isMutualFollow,
                );
              },
            );
          },
        );
      },
    );
  }

  Widget _buildEmptyState(BuildContext context, String text, IconData icon) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Center(
      child: Container(
        margin: const EdgeInsets.all(24),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        decoration: BoxDecoration(
          color: isDarkMode
              ? Colors.white.withOpacity(0.04)
              : Colors.black.withOpacity(0.02),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isDarkMode
                ? Colors.white.withOpacity(0.08)
                : Colors.black.withOpacity(0.05),
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFF7C4DFF).withOpacity(0.2),
                        const Color(0xFFDD2476).withOpacity(0.2),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF7C4DFF).withOpacity(0.1),
                        blurRadius: 20,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [Color(0xFF7C4DFF), Color(0xFFDD2476)],
                    ).createShader(bounds),
                    child: Icon(
                      icon,
                      size: 48,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  text,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                    color: isDarkMode ? Colors.white70 : Colors.black54,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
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

class RequestsTab extends StatefulWidget {
  final Function(int) onUnreadCountChanged;
  const RequestsTab({super.key, required this.onUnreadCountChanged});

  @override
  State<RequestsTab> createState() => _RequestsTabState();
}

class _RequestsTabState extends State<RequestsTab> {
  final ChatService _chatService = ChatService();
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (currentUserId.isEmpty) return Center(child: Text(l10n.noInternetOrStoryNotFound));

    return StreamBuilder<QuerySnapshot>(
      stream: _chatService.streamChats(currentUserId),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator(color: Color(0xFF7C4DFF)));
        final docs = snapshot.data!.docs;
        if (docs.isEmpty) {
            final l10n = AppLocalizations.of(context)!;
          widget.onUnreadCountChanged(0);
          return _buildEmptyState(context, l10n.noRequests, Icons.mark_email_unread_outlined);
        }

        return ListView.builder(
          physics: const BouncingScrollPhysics(),
          itemCount: docs.length,
          itemBuilder: (context, index) {
            final data = docs[index].data() as Map<String, dynamic>;
            final chatId = docs[index].id;
            return GlassChatListItem(
              chatId: chatId,
              currentUserId: currentUserId,
              lastMessage: data['lastMessage'] ?? "",
              lastMessageTimestamp: data['lastMessageTimestamp'] as Timestamp?,
              onUnreadCountChanged: widget.onUnreadCountChanged,
              relationCheck: _chatService.isRequest,
            );
          },
        );
      },
    );
  }

  Widget _buildEmptyState(BuildContext context, String text, IconData icon) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Center(
      child: Container(
        margin: const EdgeInsets.all(24),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        decoration: BoxDecoration(
          color: isDarkMode
              ? Colors.white.withOpacity(0.04)
              : Colors.black.withOpacity(0.02),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isDarkMode
                ? Colors.white.withOpacity(0.08)
                : Colors.black.withOpacity(0.05),
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFF7C4DFF).withOpacity(0.2),
                        const Color(0xFFDD2476).withOpacity(0.2),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF7C4DFF).withOpacity(0.1),
                        blurRadius: 20,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [Color(0xFF7C4DFF), Color(0xFFDD2476)],
                    ).createShader(bounds),
                    child: Icon(
                      icon,
                      size: 48,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  text,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                    color: isDarkMode ? Colors.white70 : Colors.black54,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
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

class MatchesTab extends StatefulWidget {
  final Function(int) onUnreadCountChanged;
  const MatchesTab({super.key, required this.onUnreadCountChanged});

  @override
  State<MatchesTab> createState() => _MatchesTabState();
}

class _MatchesTabState extends State<MatchesTab> {
  final ChatService _chatService = ChatService();
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (currentUserId.isEmpty) return Center(child: Text(l10n.noInternetOrStoryNotFound));

    return StreamBuilder<QuerySnapshot>(
      stream: _chatService.streamChats(currentUserId, isMatch: true),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator(color: Color(0xFF7C4DFF)));
        final docs = snapshot.data!.docs;
        if (docs.isEmpty) {
            final l10n = AppLocalizations.of(context)!;
          widget.onUnreadCountChanged(0);
          return _buildEmptyState(context, l10n.noMatchesYet, Icons.favorite_border_rounded);
        }

        return ListView.builder(
          physics: const BouncingScrollPhysics(),
          itemCount: docs.length,
          itemBuilder: (context, index) {
            final data = docs[index].data() as Map<String, dynamic>;
            final chatId = docs[index].id;
            return GlassChatListItem(
              chatId: chatId,
              currentUserId: currentUserId,
              lastMessage: data['lastMessage'] ?? "",
              lastMessageTimestamp: data['lastMessageTimestamp'] as Timestamp?,
              onUnreadCountChanged: widget.onUnreadCountChanged,
              relationCheck: (_, __) => Future.value(true),
              isMatchTab: true,
            );
          },
        );
      },
    );
  }

  Widget _buildEmptyState(BuildContext context, String text, IconData icon) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Center(
      child: Container(
        margin: const EdgeInsets.all(24),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        decoration: BoxDecoration(
          color: isDarkMode
              ? Colors.white.withOpacity(0.04)
              : Colors.black.withOpacity(0.02),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isDarkMode
                ? Colors.white.withOpacity(0.08)
                : Colors.black.withOpacity(0.05),
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFF7C4DFF).withOpacity(0.2),
                        const Color(0xFFDD2476).withOpacity(0.2),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF7C4DFF).withOpacity(0.1),
                        blurRadius: 20,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [Color(0xFF7C4DFF), Color(0xFFDD2476)],
                    ).createShader(bounds),
                    child: Icon(
                      icon,
                      size: 48,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  text,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                    color: isDarkMode ? Colors.white70 : Colors.black54,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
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
