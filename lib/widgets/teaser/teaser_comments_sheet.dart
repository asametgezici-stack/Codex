import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../mobile/folio_buttons.dart';
import '../user_badge_widget.dart';

class TeaserCommentsSheet extends StatefulWidget {
  final String teaserId;

  const TeaserCommentsSheet({
    super.key,
    required this.teaserId,
  });

  @override
  State<TeaserCommentsSheet> createState() => _TeaserCommentsSheetState();
}

class _TeaserCommentsSheetState extends State<TeaserCommentsSheet> {
  final TextEditingController _commentController = TextEditingController();
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _submitComment() async {
    if (_commentController.text.trim().isEmpty) return;

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    final unknownUser = AppLocalizations.of(context)!.bilinmeyenKullanici;

    final commentText = _commentController.text.trim();
    _commentController.clear();

    await FirebaseFirestore.instance
        .collection('story_teasers')
        .doc(widget.teaserId)
        .collection('comments')
        .add({
      'userId': user.uid,
      'userName': user.displayName ?? unknownUser,
      'userPic': user.photoURL,
      'text': commentText,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;
    final keyboardPadding = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(FolioMetrics.outerRadius),
        ),
        border: Border(
          top: BorderSide(color: t.borderSubtle),
          left: BorderSide(color: t.borderSubtle),
          right: BorderSide(color: t.borderSubtle),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.only(bottom: keyboardPadding),
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.75,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                  child: Column(
                    children: [
                      Container(
                        width: 38,
                        height: 4,
                        decoration: BoxDecoration(
                          color: t.borderSubtle,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: FolioMonoBadge(
                                label: folioUpper(context, l10n.comments),
                                backgroundColor:
                                    t.petrolTeal.withValues(alpha: 0.14),
                                textColor: t.petrolTeal,
                                fontSize: 12.5,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 5,
                                ),
                              ),
                            ),
                          ),
                          FolioIconButton(
                            icon: Icons.close_rounded,
                            size: 36,
                            onPressed: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Divider(height: 1, color: t.borderSubtle),
                Expanded(
                  child: StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection('story_teasers')
                        .doc(widget.teaserId)
                        .collection('comments')
                        .orderBy('createdAt', descending: true)
                        .snapshots(),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                        final l10n = AppLocalizations.of(context)!;
                        return Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.chat_bubble_outline_rounded,
                                size: 36,
                                color: t.inkMuted,
                              ),
                              const SizedBox(height: 10),
                              Text(
                                l10n.beFirstToComment,
                                style: FolioTypography.body(
                                  color: t.inkSecondary,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        );
                      }
                      final comments = snapshot.data!.docs;
                      return ListView.separated(
                        padding: const EdgeInsets.all(14),
                        itemCount: comments.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final comment =
                              comments[index].data() as Map<String, dynamic>;
                          final userPic = comment['userPic']?.toString() ?? '';
                          final hasValidPic = userPic.startsWith('http') &&
                              !userPic.contains('picsum.photos');
                          return FolioBentoCard(
                            padding: const EdgeInsets.all(12),
                            borderRadius: FolioMetrics.midRadius,
                            backgroundColor: t.surfaceElevated,
                            enableHaptics: false,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CircleAvatar(
                                  radius: 18,
                                  backgroundColor: t.surfaceCard,
                                  backgroundImage: hasValidPic
                                      ? NetworkImage(userPic)
                                      : null,
                                  child: !hasValidPic
                                      ? Icon(
                                          Icons.person_rounded,
                                          size: 18,
                                          color: t.inkSecondary,
                                        )
                                      : null,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Flexible(
                                            child: Text(
                                              comment['userName'] ??
                                                  l10n.userColumn,
                                              style: FolioTypography.body(
                                                fontWeight: FontWeight.w700,
                                                fontSize: 13.5,
                                                color: t.inkPrimary,
                                              ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          if (comment['userId'] != null) ...[
                                            const SizedBox(width: 4),
                                            FutureBuilder<DocumentSnapshot>(
                                              future: FirebaseFirestore.instance
                                                  .collection('users')
                                                  .doc(comment['userId'])
                                                  .get(),
                                              builder: (context, snap) {
                                                if (snap.hasData &&
                                                    snap.data?.data() != null) {
                                                  return UserBadgeWidget(
                                                    userData: snap.data!.data()
                                                        as Map<String, dynamic>,
                                                    userId: comment['userId']?.toString(),
                                                    iconSize: 14,
                                                  );
                                                }
                                                return const SizedBox.shrink();
                                              },
                                            ),
                                          ],
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        comment['text'] ?? "",
                                        style: FolioTypography.body(
                                          color: t.inkPrimary,
                                          fontSize: 13.5,
                                          height: 1.4,
                                        ),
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
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                  decoration: BoxDecoration(
                    color: t.surfaceCard,
                    border: Border(top: BorderSide(color: t.borderSubtle)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          decoration: BoxDecoration(
                            color: t.surfaceElevated,
                            borderRadius:
                                BorderRadius.circular(FolioMetrics.midRadius),
                            border: Border.all(color: t.borderSubtle),
                          ),
                          child: TextField(
                            controller: _commentController,
                            style: FolioTypography.body(
                              color: t.inkPrimary,
                              fontSize: 14,
                            ),
                            decoration: InputDecoration(
                              hintText: l10n.writeChapterComment,
                              hintStyle:
                                  FolioTypography.body(color: t.inkMuted),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FolioIconButton(
                        icon: Icons.send_rounded,
                        size: 44,
                        backgroundColor: t.signalCoral,
                        borderColor: t.signalCoral,
                        iconColor: Colors.white,
                        onPressed: _submitComment,
                      ),
                    ],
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
