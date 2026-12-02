import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../theme/app_theme.dart';
import '../../story_detail/web_reading_screen.dart';
import '../../../../utils/web_url_helper.dart';

class WebContinueReadingSection extends StatefulWidget {
  const WebContinueReadingSection({super.key});

  @override
  State<WebContinueReadingSection> createState() => _WebContinueReadingSectionState();
}

class _WebContinueReadingSectionState extends State<WebContinueReadingSection> {
  final ScrollController _scrollController = ScrollController();

  String get currentUserId => FirebaseAuth.instance.currentUser?.uid ?? "";

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scroll(double offset) {
    if (!_scrollController.hasClients) return;
    final target = (_scrollController.offset + offset).clamp(
      0.0,
      _scrollController.position.maxScrollExtent,
    );
    _scrollController.animateTo(
      target,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (currentUserId.isEmpty) return const SizedBox.shrink();

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final headerColor = isDark ? Colors.white : Colors.black87;

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .collection('library')
          .orderBy('lastReadAt', descending: true)
          .limit(8)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const SizedBox.shrink();
        }

        final books = snapshot.data!.docs;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [Colors.orange, Colors.deepOrange]),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.bookmark_added_rounded, color: Colors.white, size: 16),
                  ),
                  const SizedBox(width: 10),
                  Text(l10n.kaldiginYerdenDevamEt, style: GoogleFonts.outfit(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: headerColor,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => _scroll(-400),
                    icon: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.04),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.chevron_left_rounded, size: 18, color: headerColor),
                    ),
                  ),
                  IconButton(
                    onPressed: () => _scroll(400),
                    icon: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.04),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.chevron_right_rounded, size: 18, color: headerColor),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            SizedBox(
              height: 125,
              child: ListView.builder(
                controller: _scrollController,
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                itemCount: books.length,
                itemBuilder: (context, index) {
                  final data = books[index].data() as Map<String, dynamic>;
                  final storyId = data['storyId'] ?? books[index].id;
                  final title = data['title'] ?? l10n.untitledBook;
                  final chapterTitle = data['lastChapterName'] ?? data['lastChapterTitle'] ?? l10n.firstChapter;
                  final coverUrl = data['coverUrl'] ?? '';
                  final chapterId = data['lastChapterId'] ?? '';

                  return _ContinueReadingCardItem(
                    storyId: storyId,
                    title: title,
                    chapterTitle: chapterTitle,
                    coverUrl: coverUrl,
                    chapterId: chapterId,
                    isDark: isDark,
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
          ],
        );
      },
    );
  }
}

class _ContinueReadingCardItem extends StatefulWidget {
  final String storyId;
  final String title;
  final String chapterTitle;
  final String coverUrl;
  final String chapterId;
  final bool isDark;

  const _ContinueReadingCardItem({
    required this.storyId,
    required this.title,
    required this.chapterTitle,
    required this.coverUrl,
    required this.chapterId,
    required this.isDark,
  });

  @override
  State<_ContinueReadingCardItem> createState() => _ContinueReadingCardItemState();
}

class _ContinueReadingCardItemState extends State<_ContinueReadingCardItem> {
  bool _isHovered = false;

  void _resumeReading() {
    WebUrlHelper.setUrl('/read?storyId=${widget.storyId}&chapterId=${widget.chapterId}');
    WebUrlHelper.setTitle('${widget.chapterTitle} - ${widget.title} - Codex');

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (c) => WebReadingScreen(
          storyId: widget.storyId,
          chapterId: widget.chapterId,
          storyTitle: widget.title,
          imageUrl: widget.coverUrl,
        ),
      ),
    ).then((_) {
      WebUrlHelper.setUrl('/');
      WebUrlHelper.setTitle('Codex');
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: _resumeReading,
        child: Container(
          width: 310,
          margin: const EdgeInsets.only(right: 18),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: _isHovered
                ? CodexTokens.of(context).surfaceElevated
                : CodexTokens.of(context).surfaceCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: _isHovered
                  ? CodexTokens.of(context).accentPrimary.withValues(alpha: 0.5)
                  : CodexTokens.of(context).borderSubtle,
            ),
          ),
          child: Row(
            children: [
              // Cover
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: (widget.coverUrl.isNotEmpty &&
                        widget.coverUrl.startsWith('http') &&
                        !widget.coverUrl.contains('picsum.photos'))
                    ? Image.network(
                        widget.coverUrl,
                        width: 68,
                        height: 98,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          width: 68,
                          height: 98,
                          color: Colors.grey[800],
                          child: const Icon(Icons.book, color: Colors.white38),
                        ),
                      )
                    : Container(
                        width: 68,
                        height: 98,
                        color: Colors.grey[800],
                        child: const Icon(Icons.book, color: Colors.white38),
                      ),
              ),
              const SizedBox(width: 14),

              // Text Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      widget.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.outfit(
                        fontSize: 14.5,
                        fontWeight: FontWeight.bold,
                        color: widget.isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.chapterTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        color: Colors.orange,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Resume pill
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.orange.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.play_arrow_rounded, color: Colors.orange, size: 14),
                              const SizedBox(width: 4),
                              Text(l10n.continueAction, style: GoogleFonts.outfit(
                                  color: Colors.orange,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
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
    );
  }
}
