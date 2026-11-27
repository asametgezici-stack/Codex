import 'package:codex_app/widgets/chat/refreshing_message_tile.dart';
import 'package:codex_app/widgets/chat/voice_chat_overlay.dart';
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
import 'package:codex_app/theme/channel_theme.dart';
import 'package:google_fonts/google_fonts.dart';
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
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.black87,
          title: Text(l10n.pinnedMessages,
              style: const TextStyle(color: Colors.white)),
          content: SizedBox(
            width: double.maxFinite,
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('channels')
                  .doc(widget.channelId)
                  .collection(_currentRoomId != null ? 'rooms' : 'messages')
                  .doc(_currentRoomId ??
                      widget
                          .channelId) // Simplified for the sake of logic, need to be careful with paths
                  .collection('messages')
                  .where('isPinned', isEqualTo: true)
                  .snapshots(),
              builder: (context, snapshot) {
                // ... logic to show pinned messages (simplified for now)
                if (!snapshot.hasData)
                  return const Center(child: CircularProgressIndicator());
                final docs = snapshot.data!.docs;
                if (docs.isEmpty)
                  return Text(l10n.noPinnedMessages,
                      style: const TextStyle(color: Colors.white54));
                return ListView.builder(
                  shrinkWrap: true,
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final data = docs[index].data() as Map<String, dynamic>;
                    return ListTile(
                      title: Text(data['content'] ?? '',
                          style: const TextStyle(color: Colors.white)),
                      subtitle: Text(l10n.pinnedBy(data['senderName'] ?? ''),
                          style: const TextStyle(
                              color: Colors.white54, fontSize: 10)),
                    );
                  },
                );
              },
            ),
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(l10n.close)),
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
    final l10n = AppLocalizations.of(context)!;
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
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.black87,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.image, color: Colors.blueAccent),
            title: Text(l10n.shareImage,
                style: const TextStyle(color: Colors.white)),
            onTap: () {
              Navigator.pop(context);
              _pickAndSendMedia(ImageSource.gallery);
            },
          ),
          ListTile(
            leading: const Icon(Icons.videocam, color: Colors.blueAccent),
            title: Text(l10n.shareVideo,
                style: const TextStyle(color: Colors.white)),
            onTap: () {
              Navigator.pop(context);
              _pickAndSendMedia(ImageSource.gallery, isVideo: true);
            },
          ),
          ListTile(
            leading: const Icon(Icons.camera_alt, color: Colors.blueAccent),
            title:
                Text(l10n.camera, style: const TextStyle(color: Colors.white)),
            onTap: () {
              Navigator.pop(context);
              _pickAndSendMedia(ImageSource.camera);
            },
          ),
        ],
      ),
    );
  }

  void _showModerationSettings() {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.black87,
      builder: (context) {
        return StatefulBuilder(builder: (context, setModalState) {
          return Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.moderationSettings,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                Text(l10n.slowMode,
                    style: const TextStyle(color: Colors.white)),
                Slider(
                  value: _slowModeCooldown.toDouble(),
                  min: 0,
                  max: 3600,
                  divisions: 60,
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
                Text(l10n.slowModeCooldownDesc(_slowModeCooldown),
                    style:
                        const TextStyle(color: Colors.white54, fontSize: 12)),
                const SizedBox(height: 20),
              ],
            ),
          );
        });
      },
    );
  }

  void _showMuteDurationPicker(String userId) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      backgroundColor: ChannelTheme.matteSurface,
      builder: (context) {
        final durations = {
          "1 Hour": const Duration(hours: 1),
          "24 Hours": const Duration(days: 1),
          "1 Week": const Duration(days: 7),
          "Permanent (100 Years)": const Duration(days: 36500),
        };
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: durations.entries.map((entry) {
              return ListTile(
                title: Text(entry.key,
                    style: const TextStyle(color: Colors.white)),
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
            }).toList(),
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
    // We assume backend or upstream checks current user role properly,
    // but we can fetch it or trust 'isOwner' for now.
    // In a real app, we'd store currentUserRole in state.

    // For simplicity, let's assume if I'm owner I can do everything.
    // If I'm admin I can kick/ban members (but not owner).

    showModalBottomSheet(
      context: context,
      backgroundColor: ChannelTheme.matteSurface,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 40,
                backgroundImage: NetworkImage(user['profilePic'] ??
                    user['photoUrl'] ??
                    'https://picsum.photos/150'),
              ),
              const SizedBox(height: 10),
              Text(
                user['name'] ?? user['username'] ?? 'Unknown',
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              if (currentUserId == user['uid'])
                ListTile(
                  leading: const Icon(Icons.person, color: Colors.white70),
                  title: Text(l10n.myProfile,
                      style: const TextStyle(color: Colors.white)),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                PublicProfileScreen(userId: user['uid'])));
                  },
                )
              else ...[
                ListTile(
                  leading: const Icon(Icons.person, color: Colors.white70),
                  title: Text(l10n.viewProfile,
                      style: const TextStyle(color: Colors.white)),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                PublicProfileScreen(userId: user['uid'])));
                  },
                ),
                // Admin / Owner Actions
                if (isOwner) ...[
                  if (role != 'admin')
                    ListTile(
                        leading:
                            const Icon(Icons.shield, color: Color(0xFF57F287)),
                        title: Text(l10n.promoteToAdmin,
                            style: GoogleFonts.outfit(color: Colors.white)),
                        onTap: () async {
                          Navigator.pop(context);
                          await _channelService.updateMemberRole(
                              widget.channelId, user['uid'], 'admin');
                        }),
                  if (role == 'admin')
                    ListTile(
                        leading: const Icon(Icons.remove_moderator,
                            color: Colors.white54),
                        title: Text(l10n.demoteAdmin,
                            style: const TextStyle(color: Colors.white)),
                        onTap: () async {
                          Navigator.pop(context);
                          await _channelService.updateMemberRole(
                              widget.channelId, user['uid'], 'member');
                        }),
                ],

                // Check if current user has authority over target user
                if (isOwner ||
                    (_currentUserRole == 'admin' &&
                        role != 'admin' &&
                        role != 'owner')) ...[
                  ListTile(
                      leading: const Icon(Icons.volume_off,
                          color: Colors.amberAccent),
                      title: Text(l10n.muteUser,
                          style: const TextStyle(color: Colors.white)),
                      subtitle: Text(l10n.selectDuration,
                          style: const TextStyle(
                              color: Colors.white54, fontSize: 10)),
                      onTap: () {
                        Navigator.pop(context);
                        _showMuteDurationPicker(user['uid']);
                      }),
                  ListTile(
                      leading: const Icon(Icons.person_remove,
                          color: Colors.orangeAccent),
                      title: Text(l10n.kick,
                          style: const TextStyle(color: Colors.white)),
                      onTap: () async {
                        Navigator.pop(context);
                        await _channelService.kickMember(
                            widget.channelId, user['uid']);
                      }),
                  ListTile(
                      leading: const Icon(Icons.block, color: Colors.redAccent),
                      title: Text(l10n.ban,
                          style: const TextStyle(color: Colors.white)),
                      onTap: () async {
                        Navigator.pop(context);
                        await _channelService.banMember(
                            widget.channelId, user['uid']);
                      }),
                ]
              ]
            ],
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
    showModalBottomSheet(
      context: context,
      backgroundColor: ChannelTheme.matteSurface,
      builder: (context) {
        final isMyMessage = msgData['senderId'] == currentUserId;
        final isOwner = widget.ownerId == currentUserId;

        return Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Quick Reactions
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: ['👍', '❤️', '😂', '😮', '😢', '🔥'].map((emoji) {
                    return InkWell(
                      onTap: () {
                        Navigator.pop(context);
                        _channelService.addReaction(
                          channelId: widget.channelId,
                          messageId: msgId,
                          emoji: emoji,
                          roomId: _currentRoomId,
                        );
                      },
                      child: Text(emoji, style: const TextStyle(fontSize: 24)),
                    );
                  }).toList(),
                ),
              ),
              const Divider(color: Colors.white10),
              ListTile(
                leading: const Icon(Icons.reply, color: Colors.white70),
                title: Text(l10n.reply,
                    style: const TextStyle(color: Colors.white)),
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
                leading: Icon(Icons.push_pin,
                    color: msgData['isPinned'] == true
                        ? Colors.amberAccent
                        : Colors.white70),
                title: Text(
                    msgData['isPinned'] == true
                        ? l10n.unpinMessage
                        : l10n.pinMessage,
                    style: const TextStyle(color: Colors.white)),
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
                  leading: const Icon(Icons.delete, color: Colors.red),
                  title: Text(l10n.deleteMessage,
                      style: GoogleFonts.outfit(color: Colors.redAccent)),
                  onTap: () {
                    Navigator.pop(context);
                    // logic to delete message
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isOwner = widget.ownerId == currentUserId;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: ChannelTheme.darkBackground,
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
              expandedHeight: 180,
              floating: false,
              pinned: true,
              stretch: true,
              backgroundColor: ChannelTheme.darkBackground,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.menu_rounded, color: Colors.white),
                onPressed: () => _scaffoldKey.currentState?.openDrawer(),
              ),
              actions: [
                IconButton(
                  icon: Icon(_isSearching ? Icons.close : Icons.search_rounded, color: Colors.white),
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
                  color: ChannelTheme.matteSurface,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  onSelected: (val) {
                    if (val == 'pinned') _showPinnedMessages();
                    if (val == 'settings') _showModerationSettings();
                    if (val == 'info') _navigateToInfo();
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'info',
                      child: _buildPopupItem(Icons.info_outline_rounded, l10n.channelDesc),
                    ),
                    PopupMenuItem(
                      value: 'pinned',
                      child: _buildPopupItem(Icons.push_pin_outlined, l10n.pinnedMessages),
                    ),
                    if (isOwner || _currentUserRole == 'admin')
                      PopupMenuItem(
                        value: 'settings',
                        child: _buildPopupItem(Icons.settings_outlined, l10n.settings),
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
                        style: GoogleFonts.outfit(color: Colors.white, fontSize: 14),
                        decoration: InputDecoration(
                          hintText: l10n.searchMessagesHint,
                          hintStyle: GoogleFonts.outfit(color: Colors.white38),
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
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            widget.channelName,
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 6,
                                height: 6,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF57F287),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                _currentRoomName.toUpperCase(),
                                style: GoogleFonts.outfit(
                                  color: Colors.white70,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.0,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      widget.channelImage,
                      fit: BoxFit.cover,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.3),
                            ChannelTheme.darkBackground,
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
            if (_currentRoomType == 'voice')
              VoiceChatOverlay(
                roomName: _currentRoomName,
                roomId: _currentRoomId!,
                channelId: widget.channelId,
                onLeave: () => setState(() {
                  _currentRoomId = null;
                  _currentRoomName = 'general';
                  _currentRoomType = 'text';
                }),
              )
            else
              _buildFloatingInputArea(),
          ],
        ),
      ),
    );
  }

  Widget _buildPopupItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.white70, size: 20),
        const SizedBox(width: 12),
        Text(text, style: GoogleFonts.outfit(color: Colors.white)),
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
    final l10n = AppLocalizations.of(context)!;
    return StreamBuilder<QuerySnapshot>(
      stream: _channelService.streamMessages(widget.channelId, roomId: _currentRoomId),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
        final docs = snapshot.data!.docs;
        if (docs.isEmpty) {
            final l10n = AppLocalizations.of(context)!;
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.tag_rounded, size: 48, color: Colors.white10),
                const SizedBox(height: 16),
                Text(l10n.welcomeToRoom(_currentRoomName),
                    style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                const SizedBox(height: 8),
                Text(l10n.startConversation, style: GoogleFonts.outfit(color: Colors.white24)),
              ],
            ),
          );
        }

        return ListView.builder(
          controller: _scrollController,
          reverse: true,
          itemCount: docs.length,
          padding: const EdgeInsets.symmetric(vertical: 20),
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
    if (!_isMember) {
        final l10n = AppLocalizations.of(context)!;
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: ChannelTheme.matteSurface,
          border: Border(top: BorderSide(color: Colors.white.withValues(alpha: 0.05))),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: _joinChannel,
              style: ElevatedButton.styleFrom(
                backgroundColor: ChannelTheme.accentColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
              child: Text(l10n.joinChannel.toUpperCase(),
                  style: GoogleFonts.outfit(fontWeight: FontWeight.bold, letterSpacing: 1.1)),
            ),
          ),
        ),
      );
    }

    if (!_canSendMessages) {
        final l10n = AppLocalizations.of(context)!;
      return _buildPermanentInfoBar(l10n.onlyAdminsCanPostInRoom);
    }
    
    // Permission Check for Announcement Channels
    final isOwner = widget.ownerId == currentUserId;
    if (_channelType == 'announcement' && !isOwner && _currentUserRole != 'admin') {
        final l10n = AppLocalizations.of(context)!;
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
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      decoration: BoxDecoration(
        color: ChannelTheme.darkBackground,
        border: Border(top: BorderSide(color: Colors.white.withValues(alpha: 0.03))),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_replyingTo != null) _buildReplyPreview(l10n),
            Container(
              decoration: ChannelTheme.matteDecoration(borderRadius: 12),
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  IconButton(
                    icon: const Icon(Icons.add_circle_rounded, color: Colors.white54, size: 22),
                    onPressed: _showMediaOptions,
                  ),
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      maxLines: 5,
                      minLines: 1,
                      enabled: cooldownRemaining == 0,
                      style: GoogleFonts.outfit(color: Colors.white, fontSize: 15),
                      decoration: InputDecoration(
                        hintText: cooldownRemaining > 0
                            ? l10n.slowModeHint(cooldownRemaining)
                            : l10n.messageInRoomHint(_currentRoomName),
                        hintStyle: GoogleFonts.outfit(color: Colors.white24, fontSize: 14),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6, right: 4),
                    child: GestureDetector(
                      onTap: cooldownRemaining > 0 ? null : _sendMessage,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: ChannelTheme.accentColor,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.send_rounded, color: Colors.white, size: 18),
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
    return Container(
      padding: const EdgeInsets.all(20),
      color: ChannelTheme.matteSurface,
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock_outline_rounded, color: Colors.white24, size: 18),
            const SizedBox(width: 8),
            Text(text, style: GoogleFonts.outfit(color: Colors.white54, fontStyle: FontStyle.italic)),
          ],
        ),
      ),
    );
  }

  Widget _buildReplyPreview(AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(8),
        border: const Border(left: BorderSide(color: ChannelTheme.accentColor, width: 3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.reply_rounded, size: 16, color: ChannelTheme.accentColor),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              l10n.replyingTo(_replyingTo!['senderName']),
              style: GoogleFonts.outfit(color: Colors.white70, fontSize: 13),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close_rounded, size: 16, color: Colors.white38),
            onPressed: () => setState(() => _replyingTo = null),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults() {
    final l10n = AppLocalizations.of(context)!;
    if (_searchResults.isEmpty) {
        final l10n = AppLocalizations.of(context)!;
      return Center(
        child: Text(
          _searchController.text.isEmpty
              ? l10n.typeToSearch
              : l10n.noResultsFor(_searchController.text),
          style: const TextStyle(color: Colors.white54),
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
