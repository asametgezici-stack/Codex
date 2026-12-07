import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';
import '../../services/notification_service.dart';
import '../../services/tts_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_buttons.dart';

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
                    final selectedText = selection.textInside(text);
                    onSelectionChanged!(selectedText, paragraphIndex);
                  } else {
                    onSelectionChanged!(null, paragraphIndex);
                  }
                }
              },
              contextMenuBuilder: (context, editableTextState) {
                final String selectedText = editableTextState
                    .textEditingValue.selection
                    .textInside(text);

                if (selectedText.isEmpty) return const SizedBox.shrink();

                return AdaptiveTextSelectionToolbar(
                  anchors: editableTextState.contextMenuAnchors,
                  children: [
                    // Yorum Yap İkonu
                    if (onSelectionComment != null)
                      _buildToolbarIcon(
                        icon: Icons.add_comment_rounded,
                        onPressed: () {
                          ContextMenuController.removeAny();
                          onSelectionComment!(selectedText, paragraphIndex);
                        },
                      ),

                    // Codys Paylaş İkonu
                    if (onSelectionShareToCodys != null)
                      _buildToolbarIcon(
                        icon: Icons.video_collection_rounded,
                        onPressed: () {
                          ContextMenuController.removeAny();
                          onSelectionShareToCodys!(
                              selectedText, paragraphIndex);
                        },
                      ),

                    // Alıntı Kartı Olarak Paylaş İkonu
                    if (onSelectionShare != null)
                      _buildToolbarIcon(
                        icon: Icons.auto_awesome_motion_rounded,
                        onPressed: () {
                          ContextMenuController.removeAny();
                          onSelectionShare!(selectedText, paragraphIndex);
                        },
                      ),

                    // Kopyala İkonu
                    _buildToolbarIcon(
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

  Widget _buildToolbarIcon({required IconData icon, required VoidCallback onPressed}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding: const EdgeInsets.all(10),
            child: Icon(icon, color: Colors.orange, size: 20),
          ),
        ),
      ),
    );
  }
}

/// Paragraf yorumlarını gösteren bottom sheet
class ParagraphCommentsSheet extends StatefulWidget {
  final String storyId;
  final String chapterId;
  final String authorId;
  final String storyTitle;
  final String chapterTitle;
  final int paragraphIndex;
  final String paragraphText;

  const ParagraphCommentsSheet({
    super.key,
    required this.storyId,
    required this.chapterId,
    required this.authorId,
    required this.storyTitle,
    required this.chapterTitle,
    required this.paragraphIndex,
    required this.paragraphText,
  });

  @override
  State<ParagraphCommentsSheet> createState() => _ParagraphCommentsSheetState();
}

class _ParagraphCommentsSheetState extends State<ParagraphCommentsSheet> {
  final TextEditingController _controller = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submitComment() async {
    if (_controller.text.trim().isEmpty) return;

    setState(() => _isSubmitting = true);
    final l10n = AppLocalizations.of(context)!;

    try {
      final user = await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .get();

      final userData = user.data() ?? {};
      final String commentText = _controller.text.trim();

      await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('chapters')
          .doc(widget.chapterId)
          .collection('inline_comments')
          .add({
        'text': commentText,
        'comment': commentText,
        'quote': widget.paragraphText,
        'selection': widget.paragraphText,
        'paragraphIndex': widget.paragraphIndex,
        'userId': currentUserId,
        'userName': userData['name'] ?? l10n.user,
        'userPic': userData['profilePic'] ?? '',
        'timestamp': FieldValue.serverTimestamp(),
        'createdAt': FieldValue.serverTimestamp(),
      });

      // Send Notification to author
      await NotificationService.sendInAppNotification(
          targetUserId: widget.authorId,
          title: l10n.commentNotificationTitle,
          body: l10n.quoteCommentNotificationBody(
              userData['name'] ?? l10n.userColumn, widget.paragraphText),
          type: 'inline_comment',
          relatedId: widget.storyId,
          chapterId: widget.chapterId,
          storyTitle: widget.storyTitle,
          chapterTitle: widget.chapterTitle,
          senderName: userData['name'],
          senderImg: userData['profilePic'],
          data: {
            'paragraphIndex': widget.paragraphIndex,
            'quote': widget.paragraphText,
            'comment': commentText,
          });

      // MENTION: Kullanıcılardan bahsedilmişse bildir
      NotificationService.handleMentions(
        content: commentText,
        type: 'inline_comment',
        senderId: currentUserId,
        senderName: userData['name'] ?? l10n.birOkur,
        senderImg: userData['profilePic'],
        relatedId: widget.storyId,
      );

      _controller.clear();
      if (mounted) {
          final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.commentSent)),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.hataOlustu(e.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  String get currentUserId => FirebaseAuth.instance.currentUser?.uid ?? '';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return Container(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: const BorderRadius.vertical(
            top: Radius.circular(FolioMetrics.outerRadius)),
        border:
            Border.all(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.72,
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: t.borderSubtle,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: t.bgCanvas,
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                border: Border.all(
                    color: t.borderSubtle, width: FolioMetrics.hairline),
              ),
              child: Row(
                children: [
                  Container(
                    width: 4,
                    height: 38,
                    decoration: BoxDecoration(
                      color: t.signalCoral,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.paragraphText,
                      style: GoogleFonts.merriweather(
                        fontStyle: FontStyle.italic,
                        color: t.inkSecondary,
                        fontSize: 13,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('stories')
                    .doc(widget.storyId)
                    .collection('chapters')
                    .doc(widget.chapterId)
                    .collection('inline_comments')
                    .where('paragraphIndex', isEqualTo: widget.paragraphIndex)
                    .orderBy('timestamp', descending: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.chat_bubble_outline_rounded,
                              size: 44, color: t.inkMuted),
                          const SizedBox(height: 14),
                          Text(
                            l10n.beFirstToComment,
                            style: FolioTypography.body(color: t.inkMuted),
                          ),
                        ],
                      ),
                    );
                  }

                  final comments = snapshot.data!.docs;
                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: comments.length,
                    itemBuilder: (context, index) {
                      final comment =
                          comments[index].data() as Map<String, dynamic>;
                      final String commentBody =
                          (comment['text'] ?? comment['comment'] ?? '')
                              .toString();
                      final String rawName =
                          (comment['userName'] ?? 'U').toString().trim();
                      final String initial =
                          rawName.isNotEmpty ? rawName[0].toUpperCase() : 'U';
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 18,
                              backgroundColor:
                                  t.signalCoral.withValues(alpha: 0.14),
                              backgroundImage: comment['userPic'] != null &&
                                      comment['userPic'].isNotEmpty
                                  ? NetworkImage(comment['userPic'])
                                  : null,
                              child: comment['userPic'] == null ||
                                      comment['userPic'].isEmpty
                                  ? Text(
                                      initial,
                                      style: FolioTypography.mono(
                                        color: t.signalCoral,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    )
                                  : null,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    comment['userName'] ?? AppLocalizations.of(context)!.user,
                                    style: FolioTypography.body(
                                      fontWeight: FontWeight.w700,
                                      color: t.inkPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    commentBody,
                                    style: FolioTypography.body(
                                        color: t.inkSecondary),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: t.bgCanvas,
                border: Border(
                  top: BorderSide(
                      color: t.borderSubtle, width: FolioMetrics.hairline),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      style: FolioTypography.body(color: t.inkPrimary),
                      decoration: InputDecoration(
                        hintText: l10n.writeYourOpinion,
                        hintStyle: FolioTypography.body(
                            fontSize: 13, color: t.inkMuted),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.midRadius),
                          borderSide: BorderSide(
                              color: t.borderSubtle,
                              width: FolioMetrics.hairline),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.midRadius),
                          borderSide: BorderSide(
                              color: t.borderSubtle,
                              width: FolioMetrics.hairline),
                        ),
                        filled: true,
                        fillColor: t.surfaceCard,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                      ),
                      maxLines: null,
                    ),
                  ),
                  const SizedBox(width: 8),
                  FolioIconButton(
                    icon: Icons.send_rounded,
                    onPressed: _isSubmitting ? null : _submitComment,
                    size: 44,
                    backgroundColor: t.signalCoral,
                    iconColor: Colors.white,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
