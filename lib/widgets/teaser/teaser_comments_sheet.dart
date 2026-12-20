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
  final String _currentUserId = FirebaseAuth.instance.currentUser?.uid ?? '';

  bool _loading = true;
  bool _submitting = false;
  List<Map<String, dynamic>> _comments = [];
  final Map<String, Map<String, dynamic>> _userBadges = {};

  @override
  void initState() {
    super.initState();
    _loadCommentsOnce();
  }

  /// BILLING-SAFE:
  /// Single one-shot `.limit(40).get()` + chunked `whereIn` badge fetch
  /// (eliminates live `.snapshots()` + up to 60 individual N+1 `.get()` calls).
  Future<void> _loadCommentsOnce() async {
    try {
      final db = FirebaseFirestore.instance;
      final snap = await db
          .collection('story_teasers')
          .doc(widget.teaserId)
          .collection('comments')
          .orderBy('createdAt', descending: true)
          .limit(40)
          .get();

      final list = snap.docs.map((d) {
        final data = Map<String, dynamic>.from(d.data());
        data['id'] = d.id;
        return data;
      }).toList();

      final uidsToFetch = list
          .map((c) => (c['userId'] ?? '').toString().trim())
          .where((uid) => uid.isNotEmpty && !_userBadges.containsKey(uid))
          .toSet()
          .toList();

      if (uidsToFetch.isNotEmpty) {
        final chunks = <List<String>>[];
        for (var i = 0; i < uidsToFetch.length; i += 10) {
          final end =
              (i + 10 > uidsToFetch.length) ? uidsToFetch.length : i + 10;
          chunks.add(uidsToFetch.sublist(i, end));
        }
        final userSnaps = await Future.wait(
          chunks.map(
            (chunk) => db
                .collection('users')
                .where(FieldPath.documentId, whereIn: chunk)
                .get()
                .catchError((_) => db
                    .collection('users')
                    .where(FieldPath.documentId, isEqualTo: '__none__')
                    .get()),
          ),
        );
        for (final uSnap in userSnaps) {
          for (final uDoc in uSnap.docs) {
            _userBadges[uDoc.id] = Map<String, dynamic>.from(uDoc.data());
          }
        }
      }

      if (mounted) {
        setState(() {
          _comments = list;
          _loading = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _submitComment() async {
    final commentText = _commentController.text.trim();
    if (commentText.isEmpty || _submitting) return;

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    final unknownUser = AppLocalizations.of(context)!.bilinmeyenKullanici;
    final displayName =
        (user.displayName ?? '').trim().isNotEmpty ? user.displayName! : unknownUser;

    setState(() => _submitting = true);
    _commentController.clear();

    try {
      final docRef = await FirebaseFirestore.instance
          .collection('story_teasers')
          .doc(widget.teaserId)
          .collection('comments')
          .add({
        'userId': user.uid,
        'userName': displayName,
        'userPic': user.photoURL,
        'text': commentText,
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (mounted) {
        setState(() {
          _comments.insert(0, {
            'id': docRef.id,
            'userId': user.uid,
            'userName': displayName,
            'userPic': user.photoURL,
            'text': commentText,
          });
          _submitting = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

  Future<void> _deleteComment(String commentId) async {
    if (commentId.isEmpty) return;
    try {
      await FirebaseFirestore.instance
          .collection('story_teasers')
          .doc(widget.teaserId)
          .collection('comments')
          .doc(commentId)
          .delete();
      if (mounted) {
        setState(() {
          _comments.removeWhere((c) => c['id'] == commentId);
        });
      }
    } catch (_) {}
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
                  child: _loading
                      ? Center(
                          child: CircularProgressIndicator(color: t.signalCoral),
                        )
                      : _comments.isEmpty
                          ? Center(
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
                            )
                          : ListView.separated(
                              padding: const EdgeInsets.all(14),
                              itemCount: _comments.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 10),
                              itemBuilder: (context, index) {
                                final comment = _comments[index];
                                final commentId =
                                    (comment['id'] ?? '').toString();
                                final uid =
                                    (comment['userId'] ?? '').toString();
                                final userPic =
                                    comment['userPic']?.toString() ?? '';
                                final hasValidPic =
                                    userPic.startsWith('http') &&
                                        !userPic.contains('picsum.photos');
                                final badgeData = _userBadges[uid];
                                final canDelete = _currentUserId.isNotEmpty &&
                                    uid == _currentUserId;

                                return FolioBentoCard(
                                  padding: const EdgeInsets.all(12),
                                  borderRadius: FolioMetrics.midRadius,
                                  backgroundColor: t.surfaceElevated,
                                  enableHaptics: false,
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                                              children: [
                                                Flexible(
                                                  child: Text(
                                                    (comment['userName'] ??
                                                            l10n.userColumn)
                                                        .toString(),
                                                    style: FolioTypography.body(
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      fontSize: 13.5,
                                                      color: t.inkPrimary,
                                                    ),
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                if (badgeData != null) ...[
                                                  const SizedBox(width: 4),
                                                  UserBadgeWidget(
                                                    userData: badgeData,
                                                    userId: uid,
                                                    iconSize: 14,
                                                  ),
                                                ],
                                                if (canDelete) ...[
                                                  const Spacer(),
                                                  GestureDetector(
                                                    onTap: () => _deleteComment(
                                                        commentId),
                                                    child: Icon(
                                                      Icons
                                                          .delete_outline_rounded,
                                                      size: 16,
                                                      color: t.inkMuted,
                                                    ),
                                                  ),
                                                ],
                                              ],
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              (comment['text'] ?? '')
                                                  .toString(),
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
                        onPressed: _submitting ? null : _submitComment,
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
