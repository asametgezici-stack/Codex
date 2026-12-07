import 'package:codex_app/widgets/chat/refreshing_message_tile.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/services/channel_service.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'dart:async';
import 'package:codex_app/widgets/chat/channel_member_drawer.dart';
import 'package:codex_app/widgets/chat/channel_drawer.dart';
import 'package:codex_app/screens/chat/channels/channel_info_screen.dart';
import 'package:codex_app/screens/auth_screen.dart';
import 'package:codex_app/screens/public_profile_screen.dart';
import 'package:codex_app/theme/mobile_folio_theme.dart';
import 'package:codex_app/widgets/common/codex_cached_image.dart';
import 'package:codex_app/widgets/mobile/folio_bento.dart';
import 'package:codex_app/widgets/mobile/folio_buttons.dart';
import 'package:codex_app/widgets/skeleton/skeleton_loaders.dart';
import 'package:image_picker/image_picker.dart';

class ChannelChatScreen extends StatefulWidget {
  final String channelId;
  final String channelName;
  final String channelImage;
  final String ownerId;

  const ChannelChatScreen({
    super.key,
    required this.channelId,
    required this.channelName,
    required this.channelImage,
    required this.ownerId,
  });

  @override
  State<ChannelChatScreen> createState() => _ChannelChatScreenState();
}

class _ChannelChatScreenState extends State<ChannelChatScreen> {
  final ChannelService _channelService = ChannelService();
  final TextEditingController _messageController = TextEditingController();
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";
  final ScrollController _scrollController = ScrollController();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  String? _currentRoomId;
  String _currentRoomName = 'general';
  String _currentRoomType = 'text';

  bool _isMember = false;
  Timer? _heartbeatTimer;
  Map<String, dynamic>? _replyingTo;

  // Slow Mode
  int _slowModeCooldown = 0; // seconds
  DateTime? _lastMessageTime;
  Timer? _cooldownTimer;
  String _currentUserRole = 'member';
  String _channelType = 'general';
  // Search
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();
  List<DocumentSnapshot> _searchResults = [];

  void _showPinnedMessages() {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: t.surfaceCard,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
            side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
          ),
          title: Text(
            l10n.pinnedMessages,
            style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
          ),
          content: SizedBox(
            width: double.maxFinite,
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('channels')
                  .doc(widget.channelId)
                  .collection(_currentRoomId != null ? 'rooms' : 'messages')
                  .doc(_currentRoomId ?? widget.channelId)
                  .collection('messages')
                  .where('isPinned', isEqualTo: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const CommentListSkeleton(count: 3);
                }
                final docs = snapshot.data!.docs;
                if (docs.isEmpty) {
                  return Text(
                    l10n.noPinnedMessages,
                    style: FolioTypography.body(color: t.inkSecondary, fontSize: 14),
                  );
                }
                return ListView.builder(
                  shrinkWrap: true,
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final data = docs[index].data() as Map<String, dynamic>;
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.push_pin_rounded, color: t.signalCoral, size: 18),
                      title: Text(
                        data['content'] ?? '',
                        style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
                      ),
                      subtitle: Text(
                        l10n.pinnedBy(data['senderName'] ?? ''),
                        style: FolioTypography.mono(color: t.inkMuted, fontSize: 10.5),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                l10n.close,
                style: FolioTypography.body(color: t.signalCoral, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        );
      },
    );
  }

  bool get _canSendMessages {
    if (_currentRoomId == null) return true; // General channel
    if (_currentRoomType != 'broadcast') return true;

    // In broadcast room, only admin or owner can send
    return _currentUserRole == 'admin' ||
        _currentUserRole == 'owner' ||
        widget.ownerId == currentUserId;
  }

  @override
  void initState() {
    super.initState();
    _checkMembership();
    _startHeartbeat();
  }

  @override
  void dispose() {
    _messageController.dispose();
    _searchController.dispose();
    _scrollController.dispose();
    _heartbeatTimer?.cancel();
    _cooldownTimer?.cancel();
    super.dispose();
  }

  void _startHeartbeat() {
    _updatePresence();
    _heartbeatTimer =
        Timer.periodic(const Duration(minutes: 2), (_) => _updatePresence());
  }

  void _updatePresence() {
    if (currentUserId.isEmpty) return;
    FirebaseFirestore.instance.collection('users').doc(currentUserId).update({
      'lastSeen': FieldValue.serverTimestamp(),
    });
  }

  void _checkMembership() {
    _channelService.streamIsMember(widget.channelId).listen((isMember) {
      if (mounted) {
        setState(() {
          _isMember = isMember;
        });
      }
    });

    // Listen to settings (for slow mode etc)
    FirebaseFirestore.instance
        .collection('channels')
        .doc(widget.channelId)
        .snapshots()
        .listen((snap) {
      if (snap.exists && mounted) {
        final data = snap.data();
        if (data != null) {
          setState(() {
            if (data['settings'] != null) {
              _slowModeCooldown = data['settings']['slowMode'] ?? 0;
            }
            _channelType = data['type'] ?? 'general';
          });
        }
      }
    });

    // Listen to current user role
    FirebaseFirestore.instance
        .collection('channels')
        .doc(widget.channelId)
        .collection('members')
        .doc(currentUserId)
        .snapshots()
        .listen((snap) {
      if (snap.exists && mounted) {
        setState(() {
          _currentUserRole = snap.data()?['role'] ?? 'member';
        });
      }
    });
  }

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) {
      return;
    }

    if (!_canSendMessages) return;

    // Slow Mode Check
    if (_slowModeCooldown > 0 && _lastMessageTime != null) {
        final l10n = AppLocalizations.of(context)!;
      final diff = DateTime.now().difference(_lastMessageTime!).inSeconds;
      if (diff < _slowModeCooldown) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.slowModeActive(_slowModeCooldown - diff))));
        return;
      }
    }

    FirebaseFirestore.instance
        .collection('users')
        .doc(currentUserId)
        .get()
        .then((doc) {
      if (!mounted) return;
      if (doc.exists) {
        final userData = doc.data()!;
        try {
          _channelService.sendMessage(
            channelId: widget.channelId,
            content: _messageController.text.trim(),
            type: 'text',
            senderName: userData['name'] ?? userData['username'] ?? 'User',
            senderImage: userData['profilePic'] ?? userData['photoUrl'] ?? '',
            roomId: _currentRoomId,
            replyTo: _replyingTo,
            metadata: null,
          );

          _lastMessageTime = DateTime.now();
          if (_slowModeCooldown > 0) {
            _startCooldownTimer();
          }

          _messageController.clear();
          setState(() {
            _replyingTo = null;
          });
          if (_scrollController.hasClients) {
            _scrollController.animateTo(0,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOut);
          }
        } catch (e) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text(e.toString()), backgroundColor: Colors.red));
          }
        }
      }
    });
  }

  void _startCooldownTimer() {
    _cooldownTimer?.cancel();
    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {}); // Refresh UI for cooldown
      final diff = DateTime.now().difference(_lastMessageTime!).inSeconds;
      if (diff >= _slowModeCooldown) {
        timer.cancel();
      }
    });
  }

  void _joinChannel() async {
    if (currentUserId.isEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              AuthScreen(isDarkMode: false, toggleTheme: () {}),
        ),
      );
      return;
    }
    await _channelService.joinChannel(widget.channelId);
  }

  Future<void> _pickAndSendMedia(ImageSource source,
      {bool isVideo = false}) async {
    final l10n = AppLocalizations.of(context)!;
    final picker = ImagePicker();
    final file = isVideo
        ? await picker.pickVideo(source: source)
        : await picker.pickImage(source: source, imageQuality: 70);

    if (file == null) return;

    try {
      // Show loading indicator
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.uploadingMedia)));

      final url = await _channelService.uploadFile(
        channelId: widget.channelId,
        filePath: file.path,
        fileName: "${DateTime.now().millisecondsSinceEpoch}_${file.name}",
      );

      final userDataSnap = await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .get();
      final userData = userDataSnap.data()!;

      await _channelService.sendMessage(
        channelId: widget.channelId,
        content: url,
        type: isVideo ? 'video' : 'image',
        senderName: userData['name'] ?? userData['username'] ?? 'User',
        senderImage: userData['profilePic'] ?? userData['photoUrl'] ?? '',
        roomId: _currentRoomId,
        metadata: null,
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(l10n.uploadFailed(e.toString())),
          backgroundColor: Colors.red));
    }
  }

  void _showMediaOptions() {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    showModalBottomSheet(
      context: context,
      backgroundColor: t.surfaceCard,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(FolioMetrics.outerRadius),
        ),
        side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 36,
                height: 4,
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: t.borderSubtle,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                ),
                leading: Icon(Icons.image_outlined, color: t.signalCoral),
                title: Text(
                  l10n.shareImage,
                  style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _pickAndSendMedia(ImageSource.gallery);
                },
              ),
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                ),
                leading: Icon(Icons.videocam_outlined, color: t.petrolTeal),
                title: Text(
                  l10n.shareVideo,
                  style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _pickAndSendMedia(ImageSource.gallery, isVideo: true);
                },
              ),
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                ),
                leading: Icon(Icons.camera_alt_outlined, color: t.inkPrimary),
                title: Text(
                  l10n.camera,
                  style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _pickAndSendMedia(ImageSource.camera);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showModerationSettings() {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    showModalBottomSheet(
      context: context,
      backgroundColor: t.surfaceCard,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(FolioMetrics.outerRadius),
        ),
        side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      builder: (context) {
        return StatefulBuilder(builder: (context, setModalState) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 36,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 14),
                      decoration: BoxDecoration(
                        color: t.borderSubtle,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  Text(
                    l10n.moderationSettings,
                    style: FolioTypography.display(color: t.inkPrimary, fontSize: 19),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        l10n.slowMode,
                        style: FolioTypography.body(
                          color: t.inkPrimary,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      FolioMonoBadge(label: "${_slowModeCooldown}s"),
                    ],
                  ),
                  Slider(
                    value: _slowModeCooldown.toDouble(),
                    min: 0,
                    max: 3600,
                    divisions: 60,
                    activeColor: t.signalCoral,
                    inactiveColor: t.surfaceElevated,
                    label: "${_slowModeCooldown}s",
                    onChanged: (val) {
                      setModalState(() => _slowModeCooldown = val.toInt());
                      setState(() {});
                    },
                    onChangeEnd: (val) {
                      _channelService.updateChannelSettings(widget.channelId, {
                        'slowMode': val.toInt(),
                      });
                    },
                  ),
                  Text(
                    l10n.slowModeCooldownDesc(_slowModeCooldown),
                    style: FolioTypography.body(color: t.inkSecondary, fontSize: 12.5),
                  ),
                ],
              ),
            ),
          );
        });
      },
    );
  }

  void _showMuteDurationPicker(String userId) {
    final t = context.folio;
    showModalBottomSheet(
      context: context,
      backgroundColor: t.surfaceCard,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(FolioMetrics.outerRadius),
        ),
        side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      builder: (context) {
        final durations = {
          "1 Hour": const Duration(hours: 1),
          "24 Hours": const Duration(days: 1),
          "1 Week": const Duration(days: 7),
          "Permanent (100 Years)": const Duration(days: 36500),
        };
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 36,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: t.borderSubtle,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                ...durations.entries.map((entry) {
                  return ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                    leading: Icon(Icons.timer_outlined, color: t.signalCoral, size: 20),
                    title: Text(
                      entry.key,
                      style: FolioTypography.body(
                        color: t.inkPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    onTap: () async {
                      Navigator.pop(context);
                      await _channelService.muteMember(
                          widget.channelId, userId, entry.value);
                      if (mounted) {
                        final l10n = AppLocalizations.of(context)!;
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(l10n.userMutedFor(entry.key))));
                      }
                    },
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showUserOptions(Map<String, dynamic> user, String? role) {
    final l10n = AppLocalizations.of(context)!;
    if (!_isMember || user['uid'] == null) return;
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;
    final isOwner = currentUserId == widget.ownerId;
    final t = context.folio;

    showModalBottomSheet(
      context: context,
      backgroundColor: t.surfaceCard,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(FolioMetrics.outerRadius),
        ),
        side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 36,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: BoxDecoration(
                    color: t.borderSubtle,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                CodexAvatar(
                  imageUrl: (user['profilePic'] ?? user['photoUrl'] ?? '').toString(),
                  name: (user['name'] ?? user['username'] ?? '').toString(),
                  radius: 36,
                ),
                const SizedBox(height: 10),
                Text(
                  user['name'] ?? user['username'] ?? AppLocalizations.of(context)!.statusUnknown,
                  style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
                ),
                const SizedBox(height: 16),
                if (currentUserId == user['uid'])
                  ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                    leading: Icon(Icons.person_outline_rounded, color: t.inkPrimary),
                    title: Text(
                      l10n.myProfile,
                      style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PublicProfileScreen(userId: user['uid']),
                        ),
                      );
                    },
                  )
                else ...[
                  ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                    leading: Icon(Icons.person_outline_rounded, color: t.inkPrimary),
                    title: Text(
                      l10n.viewProfile,
                      style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PublicProfileScreen(userId: user['uid']),
                        ),
                      );
                    },
                  ),
                  if (isOwner) ...[
                    if (role != 'admin')
                      ListTile(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                        ),
                        leading: Icon(Icons.shield_rounded, color: t.statusSuccess),
                        title: Text(
                          l10n.promoteToAdmin,
                          style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                        ),
                        onTap: () async {
                          Navigator.pop(context);
                          await _channelService.updateMemberRole(
                              widget.channelId, user['uid'], 'admin');
                        },
                      ),
                    if (role == 'admin')
                      ListTile(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                        ),
                        leading: Icon(Icons.remove_moderator_outlined, color: t.inkSecondary),
                        title: Text(
                          l10n.demoteAdmin,
                          style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                        ),
                        onTap: () async {
                          Navigator.pop(context);
                          await _channelService.updateMemberRole(
                              widget.channelId, user['uid'], 'member');
                        },
                      ),
                  ],
                  if (isOwner ||
                      (_currentUserRole == 'admin' &&
                          role != 'admin' &&
                          role != 'owner')) ...[
                    ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                      ),
                      leading: Icon(Icons.volume_off_rounded, color: t.statusWarning),
                      title: Text(
                        l10n.muteUser,
                        style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        l10n.selectDuration,
                        style: FolioTypography.mono(color: t.inkMuted, fontSize: 10.5),
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        _showMuteDurationPicker(user['uid']);
                      },
                    ),
                    ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                      ),
                      leading: Icon(Icons.person_remove_rounded, color: t.signalCoral),
                      title: Text(
                        l10n.kick,
                        style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                      ),
                      onTap: () async {
                        Navigator.pop(context);
                        await _channelService.kickMember(
                            widget.channelId, user['uid']);
                      },
                    ),
                    ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                      ),
                      leading: Icon(Icons.block_rounded, color: t.statusDanger),
                      title: Text(
                        l10n.ban,
                        style: FolioTypography.body(color: t.statusDanger, fontSize: 15, fontWeight: FontWeight.w600),
                      ),
                      onTap: () async {
                        Navigator.pop(context);
                        await _channelService.banMember(
                            widget.channelId, user['uid']);
                      },
                    ),
                  ],
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  void _handleMessageHeaderTap(Map<String, dynamic> msgData, String? role) {
    final userId = msgData['senderId'];
    FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .get()
        .then((doc) {
      if (doc.exists) {
        final userData = doc.data()!;
        userData['uid'] = userId;
        _showUserOptions(userData, role);
      }
    });
  }

  void _showMessageOptions(Map<String, dynamic> msgData, String msgId) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    showModalBottomSheet(
      context: context,
      backgroundColor: t.surfaceCard,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(FolioMetrics.outerRadius),
        ),
        side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      builder: (context) {
        final isMyMessage = msgData['senderId'] == currentUserId;
        final isOwner = widget.ownerId == currentUserId;

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 36,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: t.borderSubtle,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: ['👍', '❤️', '😂', '😮', '😢', '🔥'].map((emoji) {
                      return InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () {
                          Navigator.pop(context);
                          _channelService.addReaction(
                            channelId: widget.channelId,
                            messageId: msgId,
                            emoji: emoji,
                            roomId: _currentRoomId,
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: t.surfaceElevated,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: t.borderSubtle),
                          ),
                          child: Text(emoji, style: const TextStyle(fontSize: 22)),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                Divider(color: t.borderSubtle),
                ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  ),
                  leading: Icon(Icons.reply_rounded, color: t.signalCoral),
                  title: Text(
                    l10n.reply,
                    style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    setState(() {
                      _replyingTo = {
                        'messageId': msgId,
                        'content': msgData['content'],
                        'senderName': msgData['senderName'],
                      };
                    });
                  },
                ),
                ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  ),
                  leading: Icon(
                    Icons.push_pin_rounded,
                    color: msgData['isPinned'] == true ? t.signalCoral : t.inkSecondary,
                  ),
                  title: Text(
                    msgData['isPinned'] == true ? l10n.unpinMessage : l10n.pinMessage,
                    style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    _channelService.togglePinMessage(
                      channelId: widget.channelId,
                      messageId: msgId,
                      isPinned: !(msgData['isPinned'] == true),
                      roomId: _currentRoomId,
                    );
                  },
                ),
                if (isMyMessage || isOwner)
                  ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                    leading: Icon(Icons.delete_outline_rounded, color: t.statusDanger),
                    title: Text(
                      l10n.deleteMessage,
                      style: FolioTypography.body(color: t.statusDanger, fontSize: 15, fontWeight: FontWeight.w600),
                    ),
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final isOwner = widget.ownerId == currentUserId;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: t.bgCanvas,
      drawer: ChannelDrawer(
        channelId: widget.channelId,
        currentRoomId: _currentRoomId,
        isOwner: isOwner,
        onRoomSelected: (roomId, roomName, roomType) {
          setState(() {
            _currentRoomId = roomId;
            _currentRoomName = roomName;
            _currentRoomType = roomType;
          });
        },
      ),
      endDrawer: ChannelMemberDrawer(
        channelId: widget.channelId,
        ownerId: widget.ownerId,
        roomId: _currentRoomId,
        onUserTap: (user, role) {
          _showUserOptions(user, role);
        },
      ),
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              expandedHeight: 168,
              floating: false,
              pinned: true,
              stretch: true,
              backgroundColor: t.surfaceCard,
              surfaceTintColor: Colors.transparent,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.menu_rounded, color: Colors.white),
                onPressed: () => _scaffoldKey.currentState?.openDrawer(),
              ),
              actions: [
                IconButton(
                  icon: Icon(
                    _isSearching ? Icons.close_rounded : Icons.search_rounded,
                    color: Colors.white,
                  ),
                  onPressed: () => setState(() {
                    _isSearching = !_isSearching;
                    if (!_isSearching) {
                      _searchController.clear();
                      _searchResults = [];
                    }
                  }),
                ),
                IconButton(
                  icon: const Icon(Icons.people_alt_rounded, color: Colors.white),
                  onPressed: () => _scaffoldKey.currentState?.openEndDrawer(),
                ),
                PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert_rounded, color: Colors.white),
                  color: t.surfaceCard,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
                  ),
                  onSelected: (val) {
                    if (val == 'pinned') _showPinnedMessages();
                    if (val == 'settings') _showModerationSettings();
                    if (val == 'info') _navigateToInfo();
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'info',
                      child: _buildPopupItem(t, Icons.info_outline_rounded, l10n.channelDesc),
                    ),
                    PopupMenuItem(
                      value: 'pinned',
                      child: _buildPopupItem(t, Icons.push_pin_outlined, l10n.pinnedMessages),
                    ),
                    if (isOwner || _currentUserRole == 'admin')
                      PopupMenuItem(
                        value: 'settings',
                        child: _buildPopupItem(t, Icons.settings_outlined, l10n.settings),
                      ),
                  ],
                ),
              ],
              flexibleSpace: FlexibleSpaceBar(
                stretchModes: const [StretchMode.zoomBackground, StretchMode.blurBackground],
                titlePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                centerTitle: true,
                title: _isSearching
                    ? TextField(
                        controller: _searchController,
                        autofocus: true,
                        style: FolioTypography.body(color: Colors.white, fontSize: 14),
                        decoration: InputDecoration(
                          hintText: l10n.searchMessagesHint,
                          hintStyle: FolioTypography.body(color: Colors.white60, fontSize: 14),
                          border: InputBorder.none,
                        ),
                        onSubmitted: (val) async {
                          if (val.trim().isEmpty) return;
                          final results = await _channelService.searchMessages(
                              widget.channelId, val.trim(),
                              roomId: _currentRoomId);
                          setState(() => _searchResults = results);
                        },
                      )
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            widget.channelName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: FolioTypography.display(
                              color: Colors.white,
                              fontSize: 17.5,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 6,
                                height: 6,
                                decoration: BoxDecoration(
                                  color: t.statusSuccess,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                _currentRoomName.toUpperCase(),
                                style: FolioTypography.mono(
                                  color: Colors.white70,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (widget.channelImage.isNotEmpty)
                      Image.network(
                        widget.channelImage,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(color: t.contrastBlock),
                      )
                    else
                      Container(color: t.contrastBlock),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.45),
                            Colors.black.withValues(alpha: 0.78),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ];
        },
        body: Column(
          children: [
            Expanded(
              child: _isSearching && _searchController.text.isNotEmpty
                  ? _buildSearchResults()
                  : _buildMessageList(),
            ),
            _buildFloatingInputArea(),
          ],
        ),
      ),
    );
  }

  Widget _buildPopupItem(FolioTokens t, IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: t.inkSecondary, size: 19),
        const SizedBox(width: 12),
        Text(
          text,
          style: FolioTypography.body(color: t.inkPrimary, fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  void _navigateToInfo() async {
    final navigator = Navigator.of(context);
    final doc = await FirebaseFirestore.instance
        .collection('channels')
        .doc(widget.channelId)
        .get();
    if (!mounted) return;
    final desc = doc.data()?['description'] ?? '';

    navigator.push(
      MaterialPageRoute(
        builder: (_) => ChannelInfoScreen(
          channelId: widget.channelId,
          channelName: widget.channelName,
          channelImage: widget.channelImage,
          ownerId: widget.ownerId,
          description: desc,
        ),
      ),
    );
  }

  Widget _buildMessageList() {
    final t = context.folio;
    return StreamBuilder<QuerySnapshot>(
      stream: _channelService.streamMessages(widget.channelId, roomId: _currentRoomId),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const NotificationListSkeleton();
        final docs = snapshot.data!.docs;
        if (docs.isEmpty) {
          final l10n = AppLocalizations.of(context)!;
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: FolioBentoCard(
                padding: const EdgeInsets.all(26),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: t.signalCoral.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: t.signalCoral.withValues(alpha: 0.25)),
                      ),
                      child: Icon(Icons.tag_rounded, size: 28, color: t.signalCoral),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      l10n.welcomeToRoom(_currentRoomName),
                      textAlign: TextAlign.center,
                      style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.startConversation,
                      textAlign: TextAlign.center,
                      style: FolioTypography.body(color: t.inkSecondary, fontSize: 13.5),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        return ListView.builder(
          controller: _scrollController,
          reverse: true,
          itemCount: docs.length,
          padding: const EdgeInsets.symmetric(vertical: 16),
          itemBuilder: (context, index) {
            final data = docs[index].data() as Map<String, dynamic>;
            bool isSameAuthor = false;
            if (index < docs.length - 1) {
              final prevData = docs[index + 1].data() as Map<String, dynamic>;
              if (prevData['senderId'] == data['senderId']) {
                isSameAuthor = true;
              }
            }

            return RefreshingMessageTile(
              data: data,
              isSameAuthor: isSameAuthor,
              onHeaderTap: () => _handleMessageHeaderTap(data, null),
              onLongPress: () => _showMessageOptions(data, docs[index].id),
            );
          },
        );
      },
    );
  }

  Widget _buildFloatingInputArea() {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    if (!_isMember) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: t.surfaceCard,
          border: Border(
            top: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
          ),
        ),
        child: SafeArea(
          top: false,
          child: FolioTactileButton(
            label: l10n.joinChannel.toUpperCase(),
            expanded: true,
            height: 50,
            onPressed: _joinChannel,
          ),
        ),
      );
    }

    if (!_canSendMessages) {
      return _buildPermanentInfoBar(l10n.onlyAdminsCanPostInRoom);
    }

    final isOwner = widget.ownerId == currentUserId;
    if (_channelType == 'announcement' && !isOwner && _currentUserRole != 'admin') {
      return _buildPermanentInfoBar(l10n.onlyAdminsCanPost);
    }

    int cooldownRemaining = 0;
    if (_slowModeCooldown > 0 && _lastMessageTime != null) {
      final diff = DateTime.now().difference(_lastMessageTime!).inSeconds;
      if (diff < _slowModeCooldown) {
        cooldownRemaining = _slowModeCooldown - diff;
      }
    }

    return Container(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
      decoration: BoxDecoration(
        color: t.bgCanvas,
        border: Border(
          top: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_replyingTo != null) _buildReplyPreview(l10n),
            Container(
              decoration: BoxDecoration(
                color: t.surfaceCard,
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                border: Border.all(
                  color: t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  IconButton(
                    icon: Icon(Icons.add_circle_outline_rounded, color: t.inkSecondary, size: 22),
                    onPressed: _showMediaOptions,
                  ),
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      maxLines: 5,
                      minLines: 1,
                      enabled: cooldownRemaining == 0,
                      style: FolioTypography.body(color: t.inkPrimary, fontSize: 14.5),
                      decoration: InputDecoration(
                        hintText: cooldownRemaining > 0
                            ? l10n.slowModeHint(cooldownRemaining)
                            : l10n.messageInRoomHint(_currentRoomName),
                        hintStyle: FolioTypography.body(color: t.inkMuted, fontSize: 14),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 5, right: 4),
                    child: GestureDetector(
                      onTap: cooldownRemaining > 0 ? null : _sendMessage,
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: cooldownRemaining > 0 ? t.surfaceElevated : t.signalCoral,
                          borderRadius: BorderRadius.circular(11),
                          border: Border.all(
                            color: cooldownRemaining > 0 ? t.borderSubtle : t.contrastBlock,
                          ),
                        ),
                        child: Icon(
                          Icons.arrow_upward_rounded,
                          color: cooldownRemaining > 0 ? t.inkMuted : Colors.white,
                          size: 20,
                        ),
                      ),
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

  Widget _buildPermanentInfoBar(String text) {
    final t = context.folio;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        border: Border(
          top: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.lock_outline_rounded, color: t.inkMuted, size: 17),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                text,
                style: FolioTypography.body(color: t.inkSecondary, fontSize: 13.5)
                    .copyWith(fontStyle: FontStyle.italic),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReplyPreview(AppLocalizations l10n) {
    final t = context.folio;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      child: Row(
        children: [
          Container(width: 3, height: 22, color: t.signalCoral),
          const SizedBox(width: 8),
          Icon(Icons.reply_rounded, size: 16, color: t.signalCoral),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              l10n.replyingTo(_replyingTo!['senderName']),
              style: FolioTypography.body(color: t.inkSecondary, fontSize: 13),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          IconButton(
            icon: Icon(Icons.close_rounded, size: 16, color: t.inkMuted),
            onPressed: () => setState(() => _replyingTo = null),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults() {
    final t = context.folio;
    if (_searchResults.isEmpty) {
      final l10n = AppLocalizations.of(context)!;
      return Center(
        child: Text(
          _searchController.text.isEmpty
              ? l10n.typeToSearch
              : l10n.noResultsFor(_searchController.text),
          style: FolioTypography.body(color: t.inkSecondary, fontSize: 14),
        ),
      );
    }

    return ListView.builder(
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        final data = _searchResults[index].data() as Map<String, dynamic>;
        return RefreshingMessageTile(
          data: data,
          isSameAuthor: false,
          onHeaderTap: () => _handleMessageHeaderTap(data, null),
          onLongPress: () =>
              _showMessageOptions(data, _searchResults[index].id),
        );
      },
    );
  }

// Methods removed as they are now integrated or renamed in the new build logic.

}
