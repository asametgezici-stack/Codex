import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';
import '../../services/tts_service.dart';
import '../../theme/mobile_folio_theme.dart';
import 'comments_bottom_sheet.dart';

/// Safely try GoogleFonts; maps known aesthetic font names directly to GoogleFonts constructors
/// so that font style changes apply reliably to reading text without falling back to system default.
TextStyle _safeGoogleFont(
  String family, {
  double? fontSize,
  Color? color,
  double? height,
  FontWeight? fontWeight,
  FontStyle? fontStyle,
}) {
  switch (family) {
    case 'Playfair Display':
      return GoogleFonts.playfairDisplay(
        fontSize: fontSize,
        color: color,
        height: height,
        fontWeight: fontWeight,
        fontStyle: fontStyle,
      );
    case 'Cormorant Garamond':
      return GoogleFonts.cormorantGaramond(
        fontSize: fontSize,
        color: color,
        height: height,
        fontWeight: fontWeight,
        fontStyle: fontStyle,
      );
    case 'Lora':
      return GoogleFonts.lora(
        fontSize: fontSize,
        color: color,
        height: height,
        fontWeight: fontWeight,
        fontStyle: fontStyle,
      );
    case 'Merriweather':
      return GoogleFonts.merriweather(
        fontSize: fontSize,
        color: color,
        height: height,
        fontWeight: fontWeight,
        fontStyle: fontStyle,
      );
    case 'Outfit':
      return GoogleFonts.outfit(
        fontSize: fontSize,
        color: color,
        height: height,
        fontWeight: fontWeight,
        fontStyle: fontStyle,
      );
    case 'Montserrat':
      return GoogleFonts.montserrat(
        fontSize: fontSize,
        color: color,
        height: height,
        fontWeight: fontWeight,
        fontStyle: fontStyle,
      );
    case 'Lato':
      return GoogleFonts.lato(
        fontSize: fontSize,
        color: color,
        height: height,
        fontWeight: fontWeight,
        fontStyle: fontStyle,
      );
    case 'Roboto':
      return GoogleFonts.roboto(
        fontSize: fontSize,
        color: color,
        height: height,
        fontWeight: fontWeight,
        fontStyle: fontStyle,
      );
    default:
      try {
        return GoogleFonts.getFont(
          family,
          fontSize: fontSize,
          color: color,
          height: height,
          fontWeight: fontWeight,
          fontStyle: fontStyle,
        );
      } catch (_) {
        return GoogleFonts.merriweather(
          fontSize: fontSize,
          color: color,
          height: height,
          fontWeight: fontWeight,
          fontStyle: fontStyle,
        );
      }
  }
}

class ParagraphWithComments extends StatelessWidget {
  final String text;
  final int paragraphIndex;
  final int commentCount;
  final double fontSize;
  final String fontFamily;
  final Color textColor;
  final String storyId;
  final String chapterId;
  final String authorId;
  final String storyTitle;
  final String chapterTitle;
  final VoidCallback onCommentTap;
  final Function(String selectedText, int paragraphIndex)? onSelectionComment;
  final Function(String selectedText, int paragraphIndex)? onSelectionShare;
  final Function(String selectedText, int paragraphIndex)? onSelectionShareToCodys;
  final Function(String? selectedText, int paragraphIndex)? onSelectionChanged;
  final ValueListenable<TtsHighlightState?>? ttsHighlightNotifier;
  final Color? coAuthorColor;
  final String? coAuthorLabel;

  const ParagraphWithComments({
    super.key,
    required this.text,
    required this.paragraphIndex,
    required this.commentCount,
    required this.fontSize,
    required this.fontFamily,
    required this.textColor,
    required this.storyId,
    required this.chapterId,
    required this.authorId,
    required this.storyTitle,
    required this.chapterTitle,
    required this.onCommentTap,
    this.onSelectionComment,
    this.onSelectionShare,
    this.onSelectionShareToCodys,
    this.onSelectionChanged,
    this.ttsHighlightNotifier,
    this.coAuthorColor,
    this.coAuthorLabel,
  });

  TextSpan _buildHighlightedSpan(
    TextStyle baseStyle,
    TtsHighlightState? highlight,
    FolioTokens t,
  ) {
    if (highlight == null || highlight.paragraphIndex != paragraphIndex) {
      return TextSpan(text: text, style: baseStyle);
    }
    final len = text.length;
    final start = highlight.wordStart.clamp(0, len);
    final end = highlight.wordEnd.clamp(start, len);
    if (end <= start) {
      return TextSpan(text: text, style: baseStyle);
    }
    return TextSpan(
      style: baseStyle,
      children: [
        if (start > 0) TextSpan(text: text.substring(0, start)),
        TextSpan(
          text: text.substring(start, end),
          style: TextStyle(
            backgroundColor: t.signalCoral.withValues(alpha: 0.25),
            color: t.signalCoral,
            fontWeight: FontWeight.w700,
          ),
        ),
        if (end < len) TextSpan(text: text.substring(end)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final notifier = ttsHighlightNotifier;
    if (notifier == null) {
      return _buildParagraphRow(context, l10n, null);
    }
    return ValueListenableBuilder<TtsHighlightState?>(
      valueListenable: notifier,
      builder: (context, highlight, _) =>
          _buildParagraphRow(context, l10n, highlight),
    );
  }

  Widget _buildParagraphRow(
    BuildContext context,
    AppLocalizations l10n,
    TtsHighlightState? highlight,
  ) {
    final t = context.folio;
    final bool isActiveParagraph =
        highlight != null && highlight.paragraphIndex == paragraphIndex;
    final TextStyle baseStyle = _safeGoogleFont(
      fontFamily,
      fontSize: fontSize,
      color: textColor,
      height: 1.8,
    );

    final Color? accentColor = isActiveParagraph ? t.signalCoral : coAuthorColor;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isActiveParagraph
            ? t.signalCoral.withValues(alpha: 0.09)
            : (coAuthorColor != null
                ? coAuthorColor!.withValues(alpha: 0.065)
                : Colors.transparent),
        borderRadius: BorderRadius.circular(12),
        border: accentColor != null
            ? Border(
                left: BorderSide(color: accentColor, width: 3),
              )
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (coAuthorColor != null &&
              coAuthorLabel != null &&
              coAuthorLabel!.trim().isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: coAuthorColor,
                    ),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    coAuthorLabel!,
                    style: FolioTypography.mono(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: coAuthorColor!,
                    ),
                  ),
                ],
              ),
            ),
          ],
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Paragraf metni
              Expanded(
                child: SelectableText.rich(
              _buildHighlightedSpan(baseStyle, highlight, t),
              onSelectionChanged: (selection, cause) {
                if (onSelectionChanged != null) {
                  if (!selection.isCollapsed) {
                    final int s = selection.start.clamp(0, text.length);
                    final int e = selection.end.clamp(0, text.length);
                    final int lo = s < e ? s : e;
                    final int hi = s < e ? e : s;
                    final selectedText = hi > lo ? text.substring(lo, hi).trim() : '';
                    onSelectionChanged!(
                        selectedText.isNotEmpty ? selectedText : null,
                        paragraphIndex);
                  } else {
                    onSelectionChanged!(null, paragraphIndex);
                  }
                }
              },
              contextMenuBuilder: (context, editableTextState) {
                final sel = editableTextState.textEditingValue.selection;
                if (sel.isCollapsed) return const SizedBox.shrink();
                final int s = sel.start.clamp(0, text.length);
                final int e = sel.end.clamp(0, text.length);
                final int lo = s < e ? s : e;
                final int hi = s < e ? e : s;
                final String selectedText =
                    hi > lo ? text.substring(lo, hi).trim() : '';

                if (selectedText.isEmpty) return const SizedBox.shrink();

                return AdaptiveTextSelectionToolbar(
                  anchors: editableTextState.contextMenuAnchors,
                  children: [
                    // Yorum Yap (Labeled primary pill!)
                    if (onSelectionComment != null)
                      _buildToolbarPill(
                        t: t,
                        icon: Icons.chat_bubble_outline_rounded,
                        label: l10n.commentV2ActionQuoteComment,
                        primary: true,
                        onPressed: () {
                          ContextMenuController.removeAny();
                          ChapterCommentsCache.clearParagraphBadgeTap();
                          onSelectionComment!(selectedText, paragraphIndex);
                        },
                      ),

                    // Alıntı Kartı Olarak Paylaş
                    if (onSelectionShare != null)
                      _buildToolbarPill(
                        t: t,
                        icon: Icons.format_quote_rounded,
                        onPressed: () {
                          ContextMenuController.removeAny();
                          onSelectionShare!(selectedText, paragraphIndex);
                        },
                      ),

                    // Codys Paylaş
                    if (onSelectionShareToCodys != null)
                      _buildToolbarPill(
                        t: t,
                        icon: Icons.video_collection_outlined,
                        onPressed: () {
                          ContextMenuController.removeAny();
                          onSelectionShareToCodys!(
                              selectedText, paragraphIndex);
                        },
                      ),

                    // Kopyala
                    _buildToolbarPill(
                      t: t,
                      icon: Icons.content_copy_rounded,
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: selectedText));
                        ContextMenuController.removeAny();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content: Text(l10n.metinKopyalandi),
                              duration: const Duration(seconds: 1)),
                        );
                      },
                    ),
                  ],
                );
              },
            ),
          ),
          // Yorum göstergesi
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () {
              HapticFeedback.selectionClick();
              ChapterCommentsCache.markParagraphBadgeTap(paragraphIndex);
              onCommentTap();
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              decoration: BoxDecoration(
                color: commentCount > 0
                    ? context.folio.signalCoral.withValues(alpha: 0.12)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
              ),
              child: Row(
                children: [
                  Icon(
                    commentCount > 0
                        ? Icons.chat_bubble_rounded
                        : Icons.chat_bubble_outline_rounded,
                    size: 14,
                    color: commentCount > 0
                        ? context.folio.signalCoral
                        : textColor.withValues(alpha: 0.25),
                  ),
                  if (commentCount > 0) ...[
                    const SizedBox(width: 4),
                    Text(
                      '$commentCount',
                      style: FolioTypography.mono(
                        fontSize: 10,
                        color: context.folio.signalCoral,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
        ],
      ),
    );
  }

  Widget _buildToolbarPill({
    required FolioTokens t,
    required IconData icon,
    String? label,
    bool primary = false,
    required VoidCallback onPressed,
  }) {
    final bg = primary ? t.signalCoral : const Color(0xFF141722);
    final fg = primary ? Colors.white : const Color(0xFFFAF7F2);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 3, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: primary
              ? t.signalCoral
              : Colors.white.withValues(alpha: 0.14),
          width: 0.8,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.28),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: label != null ? 11 : 9,
              vertical: 7,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: primary ? Colors.white : t.signalCoral, size: 15),
                if (label != null) ...[
                  const SizedBox(width: 5),
                  Text(
                    label,
                    style: FolioTypography.body(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: fg,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Legacy wrapper delegating directly to the unified [CommentsBottomSheet]
/// so there is only ONE refined, billing-safe comments experience.
class ParagraphCommentsSheet extends StatelessWidget {
  final String storyId;
  final String chapterId;
  final String authorId;
  final String storyTitle;
  final String chapterTitle;
  final int paragraphIndex;
  final String paragraphText;
  final void Function(int delta, int? paragraphIndex)? onCommentCountChanged;
  final void Function(int paragraphIndex)? onJumpToParagraph;

  const ParagraphCommentsSheet({
    super.key,
    required this.storyId,
    required this.chapterId,
    required this.authorId,
    required this.storyTitle,
    required this.chapterTitle,
    required this.paragraphIndex,
    required this.paragraphText,
    this.onCommentCountChanged,
    this.onJumpToParagraph,
  });

  @override
  Widget build(BuildContext context) {
    return CommentsBottomSheet(
      storyId: storyId,
      chapterId: chapterId,
      authorId: authorId,
      storyTitle: storyTitle,
      chapterTitle: chapterTitle,
      initialParagraphIndex: paragraphIndex,
      filterParagraphIndex: paragraphIndex,
      onCommentCountChanged: onCommentCountChanged,
      onJumpToParagraph: onJumpToParagraph,
    );
  }
}
