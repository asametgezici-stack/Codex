import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class ChapterListView extends StatefulWidget {
  final List<DocumentSnapshot> chapters;
  final List<dynamic> readChapters;
  final Map<String, dynamic> unlockedChapters;
  final bool isOriginal;
  final int freeChapters;
  final String authorId;
  final String currentUserId;
  final String storyId;
  final bool isDownloading;
  final bool isDownloaded;
  final Function(DocumentSnapshot chapter, int index) onChapterTap;
  final Function(String chapterId, String title) onUnlockingChapter;
  final VoidCallback onDownloadTap;
  final bool isSubscribedToAuthor;
  final VoidCallback onPremiumLockedTap;
  final Color? dominantColor;
  final Color? vibrantColor;

  const ChapterListView({
    super.key,
    required this.chapters,
    required this.readChapters,
    required this.unlockedChapters,
    required this.isOriginal,
    required this.freeChapters,
    required this.authorId,
    required this.currentUserId,
    required this.storyId,
    required this.isDownloading,
    required this.isDownloaded,
    required this.onChapterTap,
    required this.onUnlockingChapter,
    required this.onDownloadTap,
    required this.isSubscribedToAuthor,
    required this.onPremiumLockedTap,
    this.dominantColor,
    this.vibrantColor,
  });

  static const Color luxuryGold = Color(0xFFC5A059);

  @override
  State<ChapterListView> createState() => _ChapterListViewState();
}

class _IndexedChapter {
  final DocumentSnapshot doc;
  final int originalIndex;
  _IndexedChapter(this.doc, this.originalIndex);
}

class _ChapterListViewState extends State<ChapterListView> {
  final TextEditingController _searchController = TextEditingController();
  bool _isAscending = true;
  bool _isSearchOpen = false;
  String _searchQuery = "";

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color accentColor = widget.dominantColor ?? ChapterListView.luxuryGold;

    final totalChapters = widget.chapters.length;
    final readCount = widget.chapters.where((c) => widget.readChapters.contains(c.id)).length;
    final double percent = totalChapters > 0 ? (readCount / totalChapters) : 0.0;

    int totalRemainingWords = 0;
    for (var cDoc in widget.chapters) {
      if (!widget.readChapters.contains(cDoc.id)) {
        final cData = cDoc.data() as Map<String, dynamic>?;
        totalRemainingWords += (cData?['wordCount'] as int?) ?? 0;
      }
    }
    final int remainingMinutes = (totalRemainingWords / 200).ceil();

    // Prepare indexed chapters
    List<_IndexedChapter> indexedList = [];
    for (int i = 0; i < widget.chapters.length; i++) {
      indexedList.add(_IndexedChapter(widget.chapters[i], i));
    }

    // Filter by search query
    if (_searchQuery.trim().isNotEmpty) {
      final q = _searchQuery.trim().toLowerCase();
      indexedList = indexedList.where((item) {
        final cData = item.doc.data() as Map<String, dynamic>?;
        final title = (cData?['title'] ?? "").toString().toLowerCase();
        final chNumber = (item.originalIndex + 1).toString();
        return title.contains(q) || chNumber == q;
      }).toList();
    }

    // Sort order
    if (!_isAscending) {
      indexedList = indexedList.reversed.toList();
    }

    // Find first unread chapter index for smart highlight
    int firstUnreadIndex = -1;
    for (int i = 0; i < widget.chapters.length; i++) {
      if (!widget.readChapters.contains(widget.chapters[i].id)) {
        firstUnreadIndex = i;
        break;
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.tableOfContentsUpper,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: textColor,
                    letterSpacing: 1.0,
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  height: 3,
                  width: 36,
                  decoration: BoxDecoration(
                    color: accentColor,
                    borderRadius: BorderRadius.circular(1.5),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                // Search toggle button
                IconButton(
                  tooltip: l10n.searchChaptersTooltip,
                  icon: Icon(
                    _isSearchOpen ? Icons.close_rounded : Icons.search_rounded,
                    size: 20,
                    color: _isSearchOpen ? accentColor : textColor?.withValues(alpha: 0.65),
                  ),
                  onPressed: () {
                    setState(() {
                      _isSearchOpen = !_isSearchOpen;
                      if (!_isSearchOpen) {
                        _searchController.clear();
                        _searchQuery = "";
                      }
                    });
                  },
                ),
                // Sort order toggle button
                IconButton(
                  tooltip: _isAscending
                      ? l10n.sortNewestFirst
                      : l10n.sortOldestFirst,
                  icon: Icon(
                    Icons.swap_vert_rounded,
                    size: 20,
                    color: !_isAscending ? accentColor : textColor?.withValues(alpha: 0.65),
                  ),
                  onPressed: () {
                    setState(() => _isAscending = !_isAscending);
                  },
                ),
                // Download story button
                IconButton(
                  onPressed: widget.isDownloading ? null : widget.onDownloadTap,
                  icon: widget.isDownloading
                      ? SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 1.5, color: accentColor))
                      : Icon(
                          widget.isDownloaded
                              ? Icons.download_done_rounded
                              : Icons.download_rounded,
                          size: 20,
                          color: widget.isDownloaded ? Colors.green : textColor?.withValues(alpha: 0.65)),
                ),
              ],
            ),
          ],
        ),
        // Collapsible Search Field
        if (_isSearchOpen) ...[
          const SizedBox(height: 12),
          Container(
            height: 42,
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.black.withValues(alpha: 0.03),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: accentColor.withValues(alpha: 0.35), width: 0.8),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Icon(Icons.search_rounded, size: 16, color: accentColor),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    onChanged: (val) => setState(() => _searchQuery = val),
                    style: GoogleFonts.plusJakartaSans(fontSize: 12.5, color: textColor),
                    decoration: InputDecoration(
                      hintText: l10n.searchChapterHint,
                      hintStyle: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        color: textColor?.withValues(alpha: 0.4),
                      ),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
                if (_searchQuery.isNotEmpty)
                  GestureDetector(
                    onTap: () => setState(() {
                      _searchController.clear();
                      _searchQuery = "";
                    }),
                    child: Icon(Icons.clear_rounded, size: 14, color: textColor?.withValues(alpha: 0.5)),
                  ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 16),
        if (widget.chapters.isNotEmpty) ...[
          _buildProgressCard(context, readCount, totalChapters, percent, remainingMinutes, isDark, l10n, accentColor),
          const SizedBox(height: 18),
        ],
        if (indexedList.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(36),
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withValues(alpha: 0.02) : Colors.black.withValues(alpha: 0.01),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: accentColor.withValues(alpha: 0.2), width: 0.8),
            ),
            child: Column(
              children: [
                Icon(Icons.search_off_rounded, size: 36, color: accentColor.withValues(alpha: 0.4)),
                const SizedBox(height: 14),
                Text(
                  _searchQuery.isNotEmpty
                      ? l10n.noMatchingChapters
                      : l10n.noChapters,
                  style: GoogleFonts.plusJakartaSans(
                    color: textColor?.withValues(alpha: 0.5),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          )
        else
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: indexedList.length,
            itemBuilder: (context, idx) {
              final item = indexedList[idx];
              final cDoc = item.doc;
              final originalIndex = item.originalIndex;
              final cData = cDoc.data() as Map<String, dynamic>;
              final cId = cDoc.id;
              final int wordCount = cData['wordCount'] ?? 0;
              final int minutes = (wordCount / 200).ceil();
              final bool isRead = widget.readChapters.contains(cId);
              final bool isNextToRead = originalIndex == firstUnreadIndex;
              final bool hasAudio = cData['isAudioChapter'] == true || cData.containsKey('audioUrl');

              final bool isPremium = cData['isPremiumOnly'] == true;
              bool isLocked = false;
              bool isPremiumLocked = false;
              
              if (isPremium && widget.authorId != widget.currentUserId && !widget.isSubscribedToAuthor) {
                isLocked = true;
                isPremiumLocked = true;
              } else if (widget.isOriginal &&
                  originalIndex >= widget.freeChapters &&
                  widget.authorId != widget.currentUserId) {
                String unlockKey = "${widget.storyId}_$cId";
                if (!widget.unlockedChapters.containsKey(unlockKey)) {
                  isLocked = true;
                }
              }

              return StreamBuilder<DocumentSnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('stories')
                    .doc(widget.storyId)
                    .collection('chapters')
                    .doc(cId)
                    .snapshots(),
                builder: (context, chapterRealTimeSnap) {
                  int likes = 0;
                  int commentsCount = 0;
                  if (chapterRealTimeSnap.hasData &&
                      chapterRealTimeSnap.data!.exists) {
                    final rtData = chapterRealTimeSnap.data!.data()
                        as Map<String, dynamic>;
                    likes = rtData['likes'] ?? 0;
                    commentsCount = rtData['comments'] ?? 0;
                  }

                  final String chIndexStr = (originalIndex + 1).toString().padLeft(2, '0');

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: isNextToRead
                          ? accentColor.withValues(alpha: isDark ? 0.07 : 0.04)
                          : (isDark ? Colors.white.withValues(alpha: 0.02) : Colors.black.withValues(alpha: 0.01)),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: isNextToRead
                            ? accentColor.withValues(alpha: 0.45)
                            : (isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.03)),
                        width: isNextToRead ? 1.0 : 0.8,
                      ),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(14),
                      child: InkWell(
                        onTap: () {
                          if (isPremiumLocked) {
                            widget.onPremiumLockedTap();
                          } else if (isLocked) {
                            widget.onUnlockingChapter(
                                cId, cData['title'] ?? l10n.chapter);
                          } else {
                            widget.onChapterTap(cDoc, originalIndex);
                          }
                        },
                        borderRadius: BorderRadius.circular(14),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // Chapter Index Number
                              SizedBox(
                                width: 36,
                                child: Text(
                                  chIndexStr,
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                    color: isLocked 
                                        ? Colors.grey.withValues(alpha: 0.5) 
                                        : (isRead ? Colors.green : accentColor),
                                  ),
                                ),
                              ),
                              
                              // Chapter Title & Meta
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            cData['title'] ?? l10n.chapter,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: GoogleFonts.plusJakartaSans(
                                              fontWeight: isRead ? FontWeight.w500 : FontWeight.w700,
                                              fontSize: 13.5,
                                              color: isRead 
                                                  ? textColor?.withValues(alpha: 0.5) 
                                                  : textColor,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        // Audio Chapter Badge
                                        if (hasAudio) ...[
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                            decoration: BoxDecoration(
                                              color: Colors.purple.withValues(alpha: 0.15),
                                              borderRadius: BorderRadius.circular(6),
                                              border: Border.all(color: Colors.purple.withValues(alpha: 0.35), width: 0.8),
                                            ),
                                            child: const Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(Icons.graphic_eq_rounded, color: Colors.purpleAccent, size: 10),
                                                SizedBox(width: 3),
                                                Text(
                                                  "SESLİ",
                                                  style: TextStyle(
                                                    fontSize: 8,
                                                    fontWeight: FontWeight.w900,
                                                    color: Colors.purpleAccent,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                        ],
                                        // Next to read badge
                                        if (isNextToRead && !isRead) ...[
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                            decoration: BoxDecoration(
                                              color: accentColor.withValues(alpha: 0.18),
                                              borderRadius: BorderRadius.circular(6),
                                              border: Border.all(color: accentColor.withValues(alpha: 0.45), width: 0.8),
                                            ),
                                            child: Text(
                                              l10n.nextUpper,
                                              style: TextStyle(
                                                fontSize: 8,
                                                fontWeight: FontWeight.w900,
                                                color: accentColor,
                                                letterSpacing: 0.5,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                        ],
                                        if (isPremiumLocked)
                                          const Icon(Icons.workspace_premium_rounded,
                                              color: Colors.amber, size: 14)
                                        else if (isLocked)
                                          const Icon(Icons.lock_outline_rounded,
                                              color: Colors.orange, size: 14),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Row(
                                      children: [
                                        _buildDetailStat(Icons.hourglass_empty_rounded,
                                            "$minutes ${l10n.minute}", isDark),
                                        const SizedBox(width: 12),
                                        _buildDetailStat(Icons.favorite_rounded,
                                            "$likes", isDark,
                                            color: Colors.pink.withValues(alpha: 0.6)),
                                        const SizedBox(width: 12),
                                        _buildDetailStat(
                                            Icons.chat_bubble_rounded,
                                            "$commentsCount",
                                            isDark,
                                            color: Colors.blue.withValues(alpha: 0.6)),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              Icon(
                                isLocked 
                                    ? Icons.lock_open_outlined 
                                    : (isRead ? Icons.check_circle_rounded : Icons.arrow_forward_ios_rounded),
                                color: isLocked 
                                    ? Colors.grey.withValues(alpha: 0.3) 
                                    : (isRead ? Colors.green.withValues(alpha: 0.7) : accentColor.withValues(alpha: 0.7)),
                                size: isRead ? 16 : 14,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
      ],
    );
  }

  Widget _buildDetailStat(IconData icon, String text, bool isDark, {Color? color}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon,
            size: 11,
            color: color ?? (isDark ? Colors.white38 : Colors.black38)),
        const SizedBox(width: 4),
        Text(
          text,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 10,
            color: isDark ? Colors.white38 : Colors.black38,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildProgressCard(BuildContext context, int readCount, int totalChapters, double percent, int remainingMinutes, bool isDark, AppLocalizations l10n, Color accent) {
    final l10n = AppLocalizations.of(context)!;
    final String timeStr = remainingMinutes > 0
        ? l10n.readingTimeRemaining(remainingMinutes)
        : l10n.bookCompletedMessage;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.03) : Colors.black.withOpacity(0.01),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: accent.withOpacity(0.25), width: 0.8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.1 : 0.01),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.readingProgressUpper,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white60 : Colors.black87,
                  letterSpacing: 1.0,
                ),
              ),
              Text(
                "$readCount / $totalChapters (${(percent * 100).toInt()}%)",
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: accent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Elegant Double Hairline Progress Bar
          ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: Stack(
              children: [
                Container(
                  height: 4,
                  width: double.infinity,
                  color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.04),
                ),
                FractionallySizedBox(
                  widthFactor: percent,
                  child: Container(
                    height: 4,
                    color: accent,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(
                Icons.bookmark_outline_rounded,
                size: 13,
                color: accent,
              ),
              const SizedBox(width: 6),
              Text(
                timeStr,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  fontStyle: FontStyle.italic,
                  color: isDark ? Colors.white54 : Colors.black54,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

