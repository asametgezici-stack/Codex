import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';

class ChapterListView extends StatefulWidget {
  final List<DocumentSnapshot> chapters;
  final List<dynamic> readChapters;
  final Map<String, dynamic> unlockedChapters;
  final bool isOriginal;
  final bool isPaid;
  final int freeChapters;
  final String authorId;
  final String currentUserId;
  final bool isAuthorOrCoAuthor;
  final String storyId;
  final bool isDownloading;
  final bool isDownloaded;
  final Function(DocumentSnapshot chapter, int index) onChapterTap;
  final Function(String chapterId, String title) onUnlockingChapter;
  final VoidCallback onDownloadTap;
  final bool isSubscribedToAuthor;
  final bool hasActivePremium;
  final VoidCallback onPremiumLockedTap;
  final Color? dominantColor;
  final Color? vibrantColor;

  const ChapterListView({
    super.key,
    required this.chapters,
    required this.readChapters,
    required this.unlockedChapters,
    required this.isOriginal,
    this.isPaid = true,
    required this.freeChapters,
    required this.authorId,
    required this.currentUserId,
    this.isAuthorOrCoAuthor = false,
    required this.storyId,
    required this.isDownloading,
    required this.isDownloaded,
    required this.onChapterTap,
    required this.onUnlockingChapter,
    required this.onDownloadTap,
    required this.isSubscribedToAuthor,
    this.hasActivePremium = false,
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
    final t = context.folio;
    final Color accentColor = widget.dominantColor ?? t.signalCoral;

    final totalChapters = widget.chapters.length;
    final readCount =
        widget.chapters.where((c) => widget.readChapters.contains(c.id)).length;
    final double percent = totalChapters > 0 ? (readCount / totalChapters) : 0.0;

    int totalRemainingWords = 0;
    for (var cDoc in widget.chapters) {
      if (!widget.readChapters.contains(cDoc.id)) {
        final cData = cDoc.data() as Map<String, dynamic>?;
        totalRemainingWords += (cData?['wordCount'] as int?) ?? 0;
      }
    }
    final int remainingMinutes = (totalRemainingWords / 200).ceil();

    List<_IndexedChapter> indexedList = [];
    for (int i = 0; i < widget.chapters.length; i++) {
      indexedList.add(_IndexedChapter(widget.chapters[i], i));
    }

    if (_searchQuery.trim().isNotEmpty) {
      final q = _searchQuery.trim().toLowerCase();
      indexedList = indexedList.where((item) {
        final cData = item.doc.data() as Map<String, dynamic>?;
        final title = (cData?['title'] ?? "").toString().toLowerCase();
        final chNumber = (item.originalIndex + 1).toString();
        return title.contains(q) || chNumber == q;
      }).toList();
    }

    if (!_isAscending) {
      indexedList = indexedList.reversed.toList();
    }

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
                  "${l10n.chapterIndexPrefix} // ${totalChapters.toString().padLeft(2, '0')}",
                  style: FolioTypography.mono(
                    color: t.signalCoral,
                    letterSpacing: 1.0,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.tableOfContentsUpper,
                  style: FolioTypography.display(
                    fontSize: 18,
                    color: t.inkPrimary,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                _buildToolTile(
                  t: t,
                  icon: _isSearchOpen
                      ? Icons.close_rounded
                      : Icons.search_rounded,
                  tooltip: l10n.searchChaptersTooltip,
                  isActive: _isSearchOpen,
                  onTap: () {
                    HapticFeedback.selectionClick();
                    setState(() {
                      _isSearchOpen = !_isSearchOpen;
                      if (!_isSearchOpen) {
                        _searchController.clear();
                        _searchQuery = "";
                      }
                    });
                  },
                ),
                const SizedBox(width: 6),
                _buildToolTile(
                  t: t,
                  icon: Icons.swap_vert_rounded,
                  tooltip: _isAscending
                      ? l10n.sortNewestFirst
                      : l10n.sortOldestFirst,
                  isActive: !_isAscending,
                  onTap: () {
                    HapticFeedback.selectionClick();
                    setState(() => _isAscending = !_isAscending);
                  },
                ),
                const SizedBox(width: 6),
                _buildToolTile(
                  t: t,
                  icon: widget.isDownloaded
                      ? Icons.download_done_rounded
                      : Icons.download_rounded,
                  isActive: widget.isDownloaded,
                  activeColor: t.statusSuccess,
                  isLoading: widget.isDownloading,
                  onTap: widget.isDownloading ? null : widget.onDownloadTap,
                ),
              ],
            ),
          ],
        ),
        if (_isSearchOpen) ...[
          const SizedBox(height: 12),
          Container(
            height: 44,
            decoration: BoxDecoration(
              color: t.surfaceCard,
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
              border: Border.all(
                  color: t.signalCoral.withValues(alpha: 0.45),
                  width: FolioMetrics.hairline),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Icon(Icons.search_rounded, size: 17, color: t.signalCoral),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    onChanged: (val) => setState(() => _searchQuery = val),
                    style: FolioTypography.body(color: t.inkPrimary),
                    decoration: InputDecoration(
                      hintText: l10n.searchChapterHint,
                      hintStyle:
                          FolioTypography.body(fontSize: 13, color: t.inkMuted),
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
                    child: Icon(Icons.clear_rounded, size: 16, color: t.inkMuted),
                  ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 14),
        if (widget.chapters.isNotEmpty) ...[
          _buildProgressCard(
            context,
            t,
            readCount,
            totalChapters,
            percent,
            remainingMinutes,
            l10n,
          ),
          const SizedBox(height: 16),
        ],
        if (indexedList.isEmpty)
          FolioBentoCard(
            borderRadius: FolioMetrics.midRadius,
            padding: const EdgeInsets.all(32),
            backgroundColor: t.surfaceCard,
            borderColor: t.borderSubtle,
            child: Column(
              children: [
                Icon(Icons.search_off_rounded, size: 34, color: t.inkMuted),
                const SizedBox(height: 12),
                Text(
                  _searchQuery.isNotEmpty
                      ? l10n.noMatchingChapters
                      : l10n.noChapters,
                  style: FolioTypography.body(
                      fontWeight: FontWeight.w700, color: t.inkSecondary),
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
              final String authorVoiceNoteUrl =
                  (cData['authorNoteAudioUrl'] as String? ?? '').trim();
              final bool hasAuthorVoiceNote = authorVoiceNoteUrl.isNotEmpty;
              final bool hasAudio = cData['isAudioChapter'] == true ||
                  (cData['audioUrl'] as String? ?? '').trim().isNotEmpty;

              final bool isPremium = cData['isPremiumOnly'] == true;
              bool isLocked = false;
              bool isPremiumLocked = false;

              final bool isStoryStaff =
                  widget.isAuthorOrCoAuthor ||
                      widget.authorId == widget.currentUserId;
              if (isPremium &&
                  !isStoryStaff &&
                  !widget.isSubscribedToAuthor &&
                  !widget.hasActivePremium) {
                isLocked = true;
                isPremiumLocked = true;
              } else if (widget.isOriginal &&
                  widget.isPaid &&
                  originalIndex >= widget.freeChapters &&
                  !isStoryStaff) {
                String unlockKey = "${widget.storyId}_$cId";
                if (!widget.unlockedChapters.containsKey(unlockKey)) {
                  isLocked = true;
                }
              }

              final int likes = (cData['likes'] as num?)?.toInt() ?? 0;
              final int commentsCount =
                  (cData['comments'] as num?)?.toInt() ?? 0;
              final String chIndexStr =
                  (originalIndex + 1).toString().padLeft(2, '0');

              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: FolioBentoCard(
                  borderRadius: FolioMetrics.midRadius,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 14),
                  backgroundColor: isNextToRead
                      ? t.signalCoral.withValues(alpha: 0.06)
                      : t.surfaceCard,
                  borderColor: isNextToRead
                      ? t.signalCoral.withValues(alpha: 0.55)
                      : t.borderSubtle,
                  onTap: () {
                    HapticFeedback.lightImpact();
                    if (isPremiumLocked) {
                      widget.onPremiumLockedTap();
                    } else if (isLocked) {
                      widget.onUnlockingChapter(
                          cId, cData['title'] ?? l10n.chapter);
                    } else {
                      widget.onChapterTap(cDoc, originalIndex);
                    }
                  },
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: isNextToRead
                              ? t.signalCoral
                              : (isRead
                                  ? t.statusSuccess.withValues(alpha: 0.14)
                                  : t.surfaceElevated),
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.innerRadius),
                          border: Border.all(
                            color: isNextToRead
                                ? t.signalCoral
                                : t.borderSubtle,
                            width: FolioMetrics.hairline,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            chIndexStr,
                            style: FolioTypography.mono(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: isNextToRead
                                  ? Colors.white
                                  : (isLocked
                                      ? t.inkMuted
                                      : (isRead
                                          ? t.statusSuccess
                                          : t.inkPrimary)),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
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
                                    style: FolioTypography.body(
                                      fontSize: 14,
                                      fontWeight: isRead
                                          ? FontWeight.w500
                                          : FontWeight.w700,
                                      color: isRead
                                          ? t.inkSecondary
                                          : t.inkPrimary,
                                    ),
                                  ),
                                ),
                                if (hasAuthorVoiceNote) ...[
                                  const SizedBox(width: 6),
                                  FolioMonoBadge(
                                    label: l10n.webAuthorVoiceNoteTitle,
                                    icon: Icons.mic_rounded,
                                    backgroundColor:
                                        t.signalCoral.withValues(alpha: 0.14),
                                    textColor: t.signalCoral,
                                  ),
                                ],
                                if (hasAudio) ...[
                                  const SizedBox(width: 6),
                                  FolioMonoBadge(
                                    label: folioUpper(context, l10n.audioUpper),
                                    icon: Icons.graphic_eq_rounded,
                                    backgroundColor:
                                        t.petrolTeal.withValues(alpha: 0.14),
                                    textColor: t.petrolTeal,
                                  ),
                                ],
                                if (isNextToRead && !isRead) ...[
                                  const SizedBox(width: 6),
                                  FolioMonoBadge(
                                    label: l10n.nextUpper,
                                    backgroundColor:
                                        t.signalCoral.withValues(alpha: 0.14),
                                    textColor: t.signalCoral,
                                  ),
                                ],
                                if (isPremiumLocked) ...[
                                  const SizedBox(width: 6),
                                  Icon(Icons.workspace_premium_rounded,
                                      color: t.statusWarning, size: 15),
                                ] else if (isLocked) ...[
                                  const SizedBox(width: 6),
                                  Icon(Icons.lock_outline_rounded,
                                      color: accentColor, size: 15),
                                ],
                              ],
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                _buildDetailStat(
                                    Icons.hourglass_empty_rounded,
                                    "$minutes ${l10n.minute}",
                                    t),
                                const SizedBox(width: 12),
                                _buildDetailStat(Icons.favorite_rounded,
                                    "$likes", t,
                                    color: t.signalCoral),
                                const SizedBox(width: 12),
                                _buildDetailStat(Icons.chat_bubble_rounded,
                                    "$commentsCount", t,
                                    color: t.petrolTeal),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        isLocked
                            ? Icons.lock_outline_rounded
                            : (isRead
                                ? Icons.check_circle_rounded
                                : Icons.arrow_forward_rounded),
                        color: isLocked
                            ? t.inkMuted
                            : (isRead ? t.statusSuccess : t.signalCoral),
                        size: isRead ? 18 : 16,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
      ],
    );
  }

  Widget _buildToolTile({
    required FolioTokens t,
    required IconData icon,
    String? tooltip,
    bool isActive = false,
    Color? activeColor,
    bool isLoading = false,
    VoidCallback? onTap,
  }) {
    final Color fg = isActive ? (activeColor ?? t.signalCoral) : t.inkPrimary;
    final button = GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: isActive ? fg.withValues(alpha: 0.12) : t.surfaceCard,
          borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
          border: Border.all(
            color: isActive ? fg.withValues(alpha: 0.45) : t.borderSubtle,
            width: FolioMetrics.hairline,
          ),
        ),
        child: Center(
          child: isLoading
              ? SizedBox(
                  width: 15,
                  height: 15,
                  child: CircularProgressIndicator(
                    strokeWidth: 1.6,
                    color: t.signalCoral,
                  ),
                )
              : Icon(icon, size: 18, color: fg),
        ),
      ),
    );
    if (tooltip != null && tooltip.isNotEmpty) {
      return Tooltip(message: tooltip, child: button);
    }
    return button;
  }

  Widget _buildDetailStat(
    IconData icon,
    String text,
    FolioTokens t, {
    Color? color,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 11, color: color ?? t.inkMuted),
        const SizedBox(width: 4),
        Text(
          text,
          style: FolioTypography.mono(
            fontSize: 10,
            color: t.inkMuted,
          ),
        ),
      ],
    );
  }

  Widget _buildProgressCard(
    BuildContext context,
    FolioTokens t,
    int readCount,
    int totalChapters,
    double percent,
    int remainingMinutes,
    AppLocalizations l10n,
  ) {
    final String timeStr = remainingMinutes > 0
        ? l10n.readingTimeRemaining(remainingMinutes)
        : l10n.bookCompletedMessage;

    return FolioBentoCard(
      borderRadius: FolioMetrics.midRadius,
      padding: const EdgeInsets.all(16),
      backgroundColor: t.contrastBlock,
      borderColor: t.contrastBlock,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.readingProgressUpper,
                style: FolioTypography.mono(
                  fontSize: 10.5,
                  color: t.contrastInk.withValues(alpha: 0.72),
                  letterSpacing: 1.0,
                ),
              ),
              Text(
                "$readCount / $totalChapters (${(percent * 100).toInt()}%)",
                style: FolioTypography.mono(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: t.signalCoral,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: Stack(
              children: [
                Container(
                  height: 5,
                  width: double.infinity,
                  color: t.contrastInk.withValues(alpha: 0.14),
                ),
                FractionallySizedBox(
                  widthFactor: percent.clamp(0.0, 1.0),
                  child: Container(
                    height: 5,
                    color: t.signalCoral,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Icon(
                Icons.bookmark_outline_rounded,
                size: 14,
                color: t.signalCoral,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  timeStr,
                  style: FolioTypography.body(
                    fontSize: 12.5,
                    color: t.contrastInk.withValues(alpha: 0.8),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

