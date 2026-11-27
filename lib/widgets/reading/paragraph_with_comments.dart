import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';
import '../../services/notification_service.dart';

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
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Paragraf metni
          Expanded(
            child: SelectableText(
              text,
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
              style: _safeGoogleFont(
                fontFamily,
                fontSize: fontSize,
                color: textColor,
                height: 1.8,
              ),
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
                          onSelectionShareToCodys!(selectedText, paragraphIndex);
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
                          SnackBar(content: Text(l10n.metinKopyalandi), duration: Duration(seconds: 1)),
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
            onTap: onCommentTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              decoration: BoxDecoration(
                color: commentCount > 0 ? Colors.orange.withOpacity(0.1) : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(
                    commentCount > 0 ? Icons.chat_bubble : Icons.chat_bubble_outline,
                    size: 14,
                    color: commentCount > 0 ? Colors.orange : textColor.withOpacity(0.2),
                  ),
                  if (commentCount > 0) ...[
                    const SizedBox(width: 4),
                    Text(
                      '$commentCount',
                      style: GoogleFonts.outfit(
                        fontSize: 10,
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ],
              ),
            ),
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
            color: Colors.black.withOpacity(0.15),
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
        'quote': widget.paragraphText,
        'paragraphIndex': widget.paragraphIndex,
        'userId': currentUserId,
        'userName': userData['name'] ?? 'User',
        'userPic': userData['profilePic'] ?? '',
        'timestamp': FieldValue.serverTimestamp(),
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
        senderName: userData['name'] ?? "Bir Okur",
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
          SnackBar(content: Text('Error: $e')),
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

    return Container(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.7,
        child: Column(
          children: [
            // Handle bar
            Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            // Alıntılanan paragraf
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange.withOpacity(0.1)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 4,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.paragraphText,
                      style: GoogleFonts.outfit(
                        fontStyle: FontStyle.italic,
                        color: Colors.grey[600],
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
            // Yorumlar listesi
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
                      final l10n = AppLocalizations.of(context)!;
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.chat_bubble_outline,
                              size: 48, color: Colors.grey[200]),
                          const SizedBox(height: 16),
                          Text(l10n.beFirstToComment,
                              style: GoogleFonts.outfit(color: Colors.grey[400])),
                        ],
                      ),
                    );
                  }

                  final comments = snapshot.data!.docs;
                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: comments.length,
                    itemBuilder: (context, index) {
                      final l10n = AppLocalizations.of(context)!;
                      final comment =
                          comments[index].data() as Map<String, dynamic>;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 18,
                              backgroundColor: Colors.orange.withOpacity(0.1),
                              backgroundImage: comment['userPic'] != null &&
                                      comment['userPic'].isNotEmpty
                                  ? NetworkImage(comment['userPic'])
                                  : null,
                              child: comment['userPic'] == null ||
                                      comment['userPic'].isEmpty
                                  ? Text((comment['userName'] ?? 'U').substring(0, 1).toUpperCase(), 
                                      style: const TextStyle(color: Colors.orange, fontSize: 12, fontWeight: FontWeight.bold))
                                  : null,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    comment['userName'] ?? 'User',
                                    style: GoogleFonts.outfit(
                                        fontWeight: FontWeight.bold, fontSize: 14),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(comment['text'] ?? '', 
                                    style: GoogleFonts.outfit(fontSize: 14, color: Colors.black.withOpacity(0.7))),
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
            // Yorum input
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      style: GoogleFonts.outfit(fontSize: 14),
                      decoration: InputDecoration(
                        hintText: l10n.writeYourOpinion,
                        hintStyle: GoogleFonts.outfit(color: Colors.grey[400]),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Colors.grey[100],
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10),
                      ),
                      maxLines: null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  GestureDetector(
                    onTap: _isSubmitting ? null : _submitComment,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: const BoxDecoration(
                        color: Colors.orange,
                        shape: BoxShape.circle,
                      ),
                      child: _isSubmitting
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                            )
                          : const Icon(Icons.send_rounded, color: Colors.white, size: 20),
                    ),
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
