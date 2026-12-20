import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../models/story_teaser.dart';
import '../../services/age_eligibility_service.dart';
import '../../services/chat_service.dart';
import '../../services/notification_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../mobile/folio_buttons.dart';

class FriendSelectionSheet extends StatefulWidget {
  final StoryTeaser? teaser;
  final String? customQuoteText;
  final String? customStoryId;
  final String? customStoryTitle;
  final String? customAuthorName;

  const FriendSelectionSheet({
    super.key,
    this.teaser,
    this.customQuoteText,
    this.customStoryId,
    this.customStoryTitle,
    this.customAuthorName,
  }) : assert(
          teaser != null || customQuoteText != null,
          'Either teaser or customQuoteText must be provided.',
        );

  @override
  State<FriendSelectionSheet> createState() => _FriendSelectionSheetState();
}

class _FriendSelectionSheetState extends State<FriendSelectionSheet> {
  final String _currentUserId = FirebaseAuth.instance.currentUser?.uid ?? '';
  final TextEditingController _searchController = TextEditingController();
  final ChatService _chatService = ChatService();

  String _searchQuery = '';
  bool _isSending = false;
  bool _loadingFriends = true;
  bool _myIsMinor = false;
  String _myName = '';
  String? _myImg;
  List<Map<String, dynamic>> _friends = const [];

  @override
  void initState() {
    super.initState();
    _loadFriendsOnce();
  }

  /// BILLING-SAFE + MINOR-SAFE:
  /// Replaces the old 60x N+1 per-friend `.get()` fan-out with:
  /// 1) 1 read for current user + 1 read for private age declaration + 1 query (`limit(30)`) for following IDs
  /// 2) Chunked `whereIn` (size 10 -> max 3 queries total) on `users`
  /// 3) Strict 13-17 <-> 18+ age-wall filtering via `AgeEligibilityService.isMinorProfileData`
  Future<void> _loadFriendsOnce() async {
    if (_currentUserId.isEmpty) {
      if (mounted) setState(() => _loadingFriends = false);
      return;
    }
    try {
      final db = FirebaseFirestore.instance;
      final baseResults = await Future.wait([
        db.collection('users').doc(_currentUserId).get(),
        db
            .collection('users')
            .doc(_currentUserId)
            .collection('private')
            .doc('account')
            .get()
            .catchError((_) => db.collection('users').doc(_currentUserId).get()),
        db
            .collection('users')
            .doc(_currentUserId)
            .collection('following')
            .limit(30)
            .get(),
      ]);

      final mySnap = baseResults[0] as DocumentSnapshot<Map<String, dynamic>>;
      final myPrivateSnap =
          baseResults[1] as DocumentSnapshot<Map<String, dynamic>>;
      final followSnap =
          baseResults[2] as QuerySnapshot<Map<String, dynamic>>;

      final myData = mySnap.data();
      final myPrivateData = myPrivateSnap.data();
      _myName = (myData?['name'] ??
              FirebaseAuth.instance.currentUser?.displayName ??
              '')
          .toString();
      _myImg = myData?['profilePic']?.toString();
      _myIsMinor = AgeEligibilityService.isMinorProfileData(myData) ||
          AgeEligibilityService.isMinorProfileData(myPrivateData);

      final friendIds = followSnap.docs
          .map((d) => d.id.trim())
          .where((id) => id.isNotEmpty && id != _currentUserId)
          .toSet()
          .toList();

      if (friendIds.isEmpty) {
        if (mounted) {
          setState(() {
            _friends = const [];
            _loadingFriends = false;
          });
        }
        return;
      }

      // Chunked whereIn (10 IDs per query -> at most 3 batched queries for 30 friends)
      final chunks = <List<String>>[];
      for (var i = 0; i < friendIds.length; i += 10) {
        final end = (i + 10 > friendIds.length) ? friendIds.length : i + 10;
        chunks.add(friendIds.sublist(i, end));
      }

      final chunkSnaps = await Future.wait(
        chunks.map(
          (chunk) => db
              .collection('users')
              .where(FieldPath.documentId, whereIn: chunk)
              .get(),
        ),
      );

      final loaded = <Map<String, dynamic>>[];
      for (final snap in chunkSnaps) {
        for (final doc in snap.docs) {
          final data = Map<String, dynamic>.from(doc.data());
          // Strict 13-17 <-> 18+ minor DM wall
          final targetIsMinor = AgeEligibilityService.isMinorProfileData(data);
          if (targetIsMinor != _myIsMinor) continue;
          if (data['dmPolicy']?.toString().trim().toLowerCase() == 'none') {
            continue;
          }
          data['uid'] = doc.id;
          loaded.add(data);
        }
      }

      if (mounted) {
        setState(() {
          _friends = loaded;
          _loadingFriends = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loadingFriends = false);
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _getChatId(String user1, String user2) {
    final ids = [user1, user2]..sort();
    return ids.join('_');
  }

  Future<void> _sendToFriend(
    String targetUserId,
    String targetName,
    String? targetImg,
  ) async {
    if (_isSending || _currentUserId.isEmpty || targetUserId.isEmpty) return;
    setState(() => _isSending = true);

    try {
      // Double-check 13-17 minor wall, mutual block wall & target dmPolicy before write
      final access = await _chatService.checkDirectMessageAccess(
        _currentUserId,
        targetUserId,
      );
      if (access.reason != null) {
        if (!mounted) return;
        final l10n = AppLocalizations.of(context)!;
        final msg = access.reason == 'minor_restricted'
            ? l10n.ageRestrictionError
            : access.reason == 'blocked'
                ? l10n.userBlocked
                : l10n.unknownError;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(msg)),
        );
        setState(() => _isSending = false);
        return;
      }

      final db = FirebaseFirestore.instance;
      final chatId = _getChatId(_currentUserId, targetUserId);
      final senderName = _myName.isNotEmpty
          ? _myName
          : (mounted ? AppLocalizations.of(context)!.unknown : 'Codex');

      final teaser = widget.teaser;
      final String content;
      final Map<String, dynamic> messageData;

      if (teaser != null) {
        content = '🎬 ${teaser.storyTitle?.trim().isNotEmpty == true ? teaser.storyTitle : "Cody's"}';
        messageData = {
          'senderId': _currentUserId,
          'content': content,
          'type': 'teaser',
          'teaserId': teaser.id,
          'storyId': teaser.storyId,
          'timestamp': FieldValue.serverTimestamp(),
          'isRead': false,
          'isDeleted': false,
        };
      } else {
        final rawQuote = (widget.customQuoteText ?? '').replaceAll('*', '').trim();
        final sTitle = (widget.customStoryTitle ?? '').trim();
        final sAuthor = (widget.customAuthorName ?? '').trim();
        final attribution = [
          if (sTitle.isNotEmpty) sTitle,
          if (sAuthor.isNotEmpty) sAuthor,
        ].join(' — ');
        content = attribution.isNotEmpty
            ? '“$rawQuote”\n— $attribution'
            : '“$rawQuote”';
        messageData = {
          'senderId': _currentUserId,
          'content': content,
          'type': 'text',
          if ((widget.customStoryId ?? '').isNotEmpty)
            'storyId': widget.customStoryId,
          'timestamp': FieldValue.serverTimestamp(),
          'isRead': false,
          'isDeleted': false,
        };
      }

      final chatRef = db.collection('chats').doc(chatId);
      final chatSnap = await chatRef.get();

      if (!chatSnap.exists) {
        await chatRef.set({
          'participants': [_currentUserId, targetUserId],
          'lastMessage': content,
          'lastMessageTimestamp': FieldValue.serverTimestamp(),
          'lastSenderId': _currentUserId,
          'createdAt': FieldValue.serverTimestamp(),
        });
      } else {
        await chatRef.update({
          'lastMessage': content,
          'lastMessageTimestamp': FieldValue.serverTimestamp(),
          'lastSenderId': _currentUserId,
        });
      }

      await chatRef.collection('messages').add(messageData);

      NotificationService.sendInAppNotification(
        targetUserId: targetUserId,
        title: senderName,
        body: content,
        type: 'chat',
        senderName: senderName,
        senderImg: _myImg,
        relatedId: chatId,
      );

      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.sentTo(targetName))),
        );
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        setState(() => _isSending = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.error(e.toString()))),
        );
      }
    }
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
            height: MediaQuery.of(context).size.height * 0.65,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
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
                                label: folioUpper(context, l10n.sendToFriend),
                                backgroundColor:
                                    t.signalCoral.withValues(alpha: 0.14),
                                textColor: t.signalCoral,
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
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  child: Container(
                    decoration: BoxDecoration(
                      color: t.surfaceElevated,
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.midRadius),
                      border: Border.all(color: t.borderSubtle),
                    ),
                    child: TextField(
                      controller: _searchController,
                      onChanged: (val) =>
                          setState(() => _searchQuery = val.toLowerCase()),
                      style: FolioTypography.body(
                        color: t.inkPrimary,
                        fontSize: 14,
                      ),
                      decoration: InputDecoration(
                        hintText: l10n.searchFriend,
                        hintStyle: FolioTypography.body(color: t.inkMuted),
                        prefixIcon:
                            Icon(Icons.search_rounded, color: t.inkSecondary),
                        border: InputBorder.none,
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Expanded(
                  child: _loadingFriends
                      ? Center(
                          child: CircularProgressIndicator(color: t.signalCoral),
                        )
                      : () {
                          final filtered = _friends.where((u) {
                            if (_searchQuery.isEmpty) return true;
                            final n = (u['name'] ?? '').toString().toLowerCase();
                            return n.contains(_searchQuery);
                          }).toList();
                          if (filtered.isEmpty) {
                            return Center(
                              child: Text(
                                l10n.noResults,
                                style:
                                    FolioTypography.body(color: t.inkSecondary),
                              ),
                            );
                          }
                          return ListView.builder(
                            padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                            itemCount: filtered.length,
                            itemBuilder: (context, index) {
                              final userData = filtered[index];
                              final friendId =
                                  (userData['uid'] ?? '').toString();
                              final name = (userData['name'] ?? l10n.unknown)
                                  .toString();
                              final profilePic =
                                  (userData['profilePic'] ?? '').toString();
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: FolioBentoCard(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 10),
                                  borderRadius: FolioMetrics.midRadius,
                                  backgroundColor: t.surfaceElevated,
                                  enableHaptics: false,
                                  child: Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 20,
                                        backgroundColor: t.surfaceCard,
                                        backgroundImage:
                                            profilePic.startsWith('http')
                                                ? NetworkImage(profilePic)
                                                : null,
                                        child: !profilePic.startsWith('http')
                                            ? Icon(
                                                Icons.person_rounded,
                                                color: t.inkSecondary,
                                                size: 18,
                                              )
                                            : null,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          name,
                                          style: FolioTypography.body(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 14,
                                            color: t.inkPrimary,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      FolioTactileButton(
                                        label: l10n.sendToFriend,
                                        height: 36,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 14),
                                        borderRadius: FolioMetrics.midRadius,
                                        variant:
                                            FolioButtonVariant.primaryCoral,
                                        onPressed: _isSending
                                            ? null
                                            : () => _sendToFriend(
                                                  friendId,
                                                  name,
                                                  profilePic,
                                                ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        }(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
