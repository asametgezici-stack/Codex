import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'story_detail_screen.dart';

class ReadingHistoryScreen extends StatelessWidget {
  const ReadingHistoryScreen({super.key});

  String get _currentUserId =>
      FirebaseAuth.instance.currentUser?.uid ?? '';

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final isTr = l10n.localeName == 'tr';

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0D0D1A) : Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          isTr ? 'Okuma Geçmişi' : 'Reading History',
          style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_rounded,
              color: isDark ? Colors.white : Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _currentUserId.isEmpty
          ? _buildEmptyState(
              isDark, isTr ? 'Giriş yapmalısınız' : 'Please sign in')
          : StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('users')
                  .doc(_currentUserId)
                  .collection('library')
                  .orderBy('lastReadAt', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return _buildEmptyState(
                    isDark,
                    isTr
                        ? 'Henüz okuma geçmişiniz yok.\nBir hikaye okumaya başlayın!'
                        : 'No reading history yet.\nStart reading a story!',
                  );
                }

                final docs = snapshot.data!.docs;

                return ListView.builder(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final data = docs[index].data() as Map<String, dynamic>;
                    final docId = docs[index].id;
                    return _HistoryItem(
                      data: data,
                      docId: docId,
                      isDark: isDark,
                      isTr: isTr,
                      userId: _currentUserId,
                    );
                  },
                );
              },
            ),
    );
  }

  Widget _buildEmptyState(bool isDark, String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.history_rounded,
              size: 80, color: isDark ? Colors.white24 : Colors.grey.shade300),
          const SizedBox(height: 20),
          Text(
            message,
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              fontSize: 16,
              color: isDark ? Colors.white54 : Colors.grey.shade600,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryItem extends StatelessWidget {
  final Map<String, dynamic> data;
  final String docId;
  final bool isDark;
  final bool isTr;
  final String userId;

  const _HistoryItem({
    required this.data,
    required this.docId,
    required this.isDark,
    required this.isTr,
    required this.userId,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final title = data['title'] ?? (isTr ? 'Başlıksız' : 'Untitled');
    final coverUrl = data['coverUrl'] ?? '';
    final storyId = data['storyId'] ?? docId;
    final lastChapterTitle = data['lastChapterTitle'] ?? '';
    final lastChapterIndex = data['lastChapterIndex'] ?? 0;
    final readChapters = data['readChapters'] as List<dynamic>? ?? [];
    final isAudioLast = data['isAudioLast'] ?? false;
    final Timestamp? lastReadTs = data['lastReadAt'] as Timestamp?;

    String timeText = '';
    if (lastReadTs != null) {
      timeText = timeago.format(lastReadTs.toDate(),
          locale: isTr ? 'tr' : 'en');
    }

    return Dismissible(
      key: ValueKey(docId),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.redAccent,
          borderRadius: BorderRadius.circular(16),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        child: const Icon(Icons.delete_outline_rounded,
            color: Colors.white, size: 28),
      ),
      confirmDismiss: (direction) async {
        return await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(l10n.gecmistenSil),
            content: Text('"$title" ${l10n.deleteStoryWarning.isNotEmpty ? l10n.gecmistenSil : ""}'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(l10n.cancel),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(l10n.deleteAction,
                    style: const TextStyle(color: Colors.red)),
              ),
            ],
          ),
        );
      },
      onDismissed: (_) {
        FirebaseFirestore.instance
            .collection('users')
            .doc(userId)
            .collection('library')
            .doc(docId)
            .delete();
      },
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => StoryDetailScreen(
                storyTitle: title,
                imageUrl: coverUrl,
                storyId: storyId,
              ),
            ),
          );
        },
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isDark
                ? Colors.white.withValues(alpha: 0.06)
                : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDark ? Colors.white10 : Colors.grey.shade200,
            ),
            boxShadow: isDark
                ? null
                : [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
          ),
          child: Row(
            children: [
              // Cover image
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: coverUrl.isNotEmpty
                    ? CachedNetworkImage(
                        imageUrl: coverUrl,
                        width: 56,
                        height: 80,
                        fit: BoxFit.cover,
                        placeholder: (_, __) => Container(
                          width: 56,
                          height: 80,
                          color: Colors.grey.shade300,
                        ),
                        errorWidget: (_, __, ___) => Container(
                          width: 56,
                          height: 80,
                          color: Colors.grey.shade300,
                          child: const Icon(Icons.book, color: Colors.white54),
                        ),
                      )
                    : Container(
                        width: 56,
                        height: 80,
                        color: Colors.grey.shade300,
                        child: const Icon(Icons.book, color: Colors.white54),
                      ),
              ),
              const SizedBox(width: 14),
              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    if (lastChapterTitle.isNotEmpty)
                      Row(
                        children: [
                          Icon(
                            isAudioLast
                                ? Icons.headphones_rounded
                                : Icons.menu_book_rounded,
                            size: 13,
                            color: isDark ? Colors.white38 : Colors.grey,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              '${isTr ? "Bölüm" : "Ch."} ${lastChapterIndex + 1}: $lastChapterTitle',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.outfit(
                                fontSize: 12,
                                color:
                                    isDark ? Colors.white54 : Colors.grey.shade600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        // Read chapters badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.blue.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '${readChapters.length} ${l10n.bolumOkundu}',
                            style: GoogleFonts.outfit(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Colors.blue,
                            ),
                          ),
                        ),
                        const Spacer(),
                        // Time ago
                        if (timeText.isNotEmpty)
                          Text(
                            timeText,
                            style: GoogleFonts.outfit(
                              fontSize: 11,
                              color:
                                  isDark ? Colors.white38 : Colors.grey.shade500,
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.chevron_right_rounded,
                  size: 20, color: isDark ? Colors.white24 : Colors.grey.shade400),
            ],
          ),
        ),
      ),
    );
  }
}
