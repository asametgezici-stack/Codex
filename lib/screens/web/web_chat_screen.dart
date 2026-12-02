import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/chat_service.dart';
import '../../services/channel_service.dart';
import '../../services/firestore_helper.dart';
import '../../services/message_cache_service.dart';
import '../../services/user_service.dart';
import '../../services/image_compression_service.dart';
import '../../models/chat_message.dart';
import '../../theme/app_theme.dart';
import '../../widgets/author_avatar.dart';
import '../../widgets/common/codex_cached_image.dart';
import '../../widgets/skeleton/skeleton_loaders.dart';
import '../../widgets/user_badge_widget.dart';
import '../../utils/author_resolver.dart';
import 'profile/web_public_profile_screen.dart';

class WebChatScreen extends StatefulWidget {
  final bool isDarkMode;
  final String? initialUserId;
  final String? initialChatId;

  const WebChatScreen({
    super.key,
    required this.isDarkMode,
    this.initialUserId,
    this.initialChatId,
  });

  @override
  State<WebChatScreen> createState() => _WebChatScreenState();
}

class _WebChatScreenState extends State<WebChatScreen> {
  final ChatService _chatService = ChatService();
  final ChannelService _channelService = ChannelService();
  final MessageCacheService _cacheService = MessageCacheService.instance;
  final String _currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

  // 0: Direct Messages, 1: Channels
  int _activeTab = 0;

  // Selected Direct Chat
  String? _selectedChatId;
  String? _selectedOtherUserId;
  String _selectedOtherUserName = "";
  String _selectedOtherUserHandle = "";
  String _selectedOtherUserImg = "";
  Map<String, dynamic>? _selectedOtherUserData;

  // Selected Channel
  String? _selectedChannelId;
  String _selectedChannelName = "";
  String _selectedChannelDesc = "";
  String _selectedChannelImg = "";

  // UI State
  bool _isRightPanelOpen = true;
  bool _isUploadingImage = false;
  final TextEditingController _messageController = TextEditingController();
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _messagesScrollController = ScrollController();
  final FocusNode _composerFocusNode = FocusNode();
  String _searchQuery = "";

  // Active Messages State for 0ms transition
  List<ChatMessage> _activeMessages = <ChatMessage>[];
  StreamSubscription<QuerySnapshot>? _messagesSubscription;

  // Static In-Memory Caches for 0ms instant loading
  static final Map<String, Map<String, dynamic>> _userCache = {};
  static final Map<String, List<ChatMessage>> _messageMemoryCache = {};
  static final Set<String> _pendingUserFetches = {};

  @override
  void initState() {
    super.initState();
    if (widget.initialUserId != null && widget.initialUserId!.isNotEmpty) {
      _selectUserDirectly(widget.initialUserId!);
    } else if (widget.initialChatId != null && widget.initialChatId!.isNotEmpty) {
      _selectedChatId = widget.initialChatId;
    }
  }

  @override
  void dispose() {
    _messagesSubscription?.cancel();
    _messageController.dispose();
    _searchController.dispose();
    _messagesScrollController.dispose();
    _composerFocusNode.dispose();
    super.dispose();
  }

  void _ensureUserCached(String uid) {
    if (uid.isEmpty || _userCache.containsKey(uid) || _pendingUserFetches.contains(uid)) {
      return;
    }
    _pendingUserFetches.add(uid);
    AuthorResolver.resolveAuthor(authorId: uid).then((data) {
      _pendingUserFetches.remove(uid);
      _userCache[uid] = data;
      if (mounted) setState(() {});
    }).catchError((_) {
      _pendingUserFetches.remove(uid);
    });
  }

  void _selectUserDirectly(String otherUid) async {
    final chatId = _chatService.getChatId(_currentUserId, otherUid);
    setState(() {
      _selectedChatId = chatId;
      _selectedOtherUserId = otherUid;
      _activeTab = 0;
    });

    if (_userCache.containsKey(otherUid)) {
      final u = _userCache[otherUid]!;
      setState(() {
        _selectedOtherUserName = u['name'] ?? 'Okur';
        _selectedOtherUserHandle = u['username'] ?? '';
        _selectedOtherUserImg = u['avatarUrl'] ?? u['profilePic'] ?? '';
        _selectedOtherUserData = u;
      });
    } else {
      AuthorResolver.resolveAuthor(authorId: otherUid).then((u) {
        _userCache[otherUid] = u;
        if (mounted) {
          setState(() {
            _selectedOtherUserName = u['name'] ?? 'Okur';
            _selectedOtherUserHandle = u['username'] ?? '';
            _selectedOtherUserImg = u['avatarUrl'] ?? u['profilePic'] ?? '';
            _selectedOtherUserData = u;
          });
        }
      });
    }

    _loadMessagesForChat(chatId);
  }

  void _onSelectDirectChat({
    required String chatId,
    required String otherUid,
    required String name,
    required String img,
    Map<String, dynamic>? userData,
  }) {
    if (_selectedChatId == chatId) return;

    setState(() {
      _selectedChatId = chatId;
      _selectedOtherUserId = otherUid;
      _selectedOtherUserName = name;
      _selectedOtherUserHandle = userData?['username'] ?? '';
      _selectedOtherUserImg = img;
      _selectedOtherUserData = userData;
    });

    _loadMessagesForChat(chatId);
  }

  Future<void> _loadMessagesForChat(String chatId) async {
    _messagesSubscription?.cancel();

    // 1. Instant 0ms Load from Static RAM Cache
    final ramCached = _messageMemoryCache[chatId] ?? <ChatMessage>[];
    if (mounted && _selectedChatId == chatId) {
      setState(() {
        _activeMessages = List<ChatMessage>.from(ramCached);
      });
    }

    // 2. Disk cache fallback
    if (ramCached.isEmpty) {
      try {
        final diskCached = await _cacheService.getCachedMessages(chatId);
        if (mounted && _selectedChatId == chatId && diskCached.isNotEmpty) {
          _messageMemoryCache[chatId] = diskCached;
          setState(() {
            _activeMessages = List<ChatMessage>.from(diskCached);
          });
        }
      } catch (_) {}
    }

    // 3. Mark read
    if (_selectedOtherUserId != null) {
      _chatService.ensureChatExists(chatId, _currentUserId, _selectedOtherUserId!);
      _chatService.markMessagesAsRead(chatId, _currentUserId);
    }

    // 4. Connect Live Firestore Stream
    _messagesSubscription = _chatService.streamMessages(chatId, limit: 50).listen((snapshot) {
      final List<ChatMessage> liveMessages = snapshot.docs
          .map((doc) => ChatMessage.fromFirestore(doc.id, doc.data() as Map<String, dynamic>))
          .toList();

      _messageMemoryCache[chatId] = liveMessages;
      _cacheService.saveMessages(chatId, liveMessages);

      if (mounted && _selectedChatId == chatId) {
        setState(() {
          _activeMessages = liveMessages;
        });
      }
    });
  }

  Future<void> _sendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    try {
      bool sent = false;
      if (_activeTab == 0 && _selectedChatId != null && _selectedOtherUserId != null) {
        final user = FirebaseAuth.instance.currentUser;
        final senderName = user?.displayName ?? 'Okur';
        await _chatService.sendMessage(
          chatId: _selectedChatId!,
          senderId: _currentUserId,
          receiverId: _selectedOtherUserId!,
          content: text,
          type: 'text',
          senderName: senderName,
        );
        sent = true;
      } else if (_activeTab == 1 && _selectedChannelId != null) {
        final user = FirebaseAuth.instance.currentUser;
        await _channelService.sendMessage(
          channelId: _selectedChannelId!,
          content: text,
          type: 'text',
          senderName: user?.displayName ?? 'Okur',
          senderImage: user?.photoURL ?? '',
        );
        sent = true;
      }
      if (sent && mounted) {
        _messageController.clear();
      }
    } catch (e) {
      debugPrint('WebChat send error: $e');
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${l10n.error}: $e'), backgroundColor: Colors.redAccent),
        );
      }
    }
  }

  Future<void> _sendImage() async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(source: ImageSource.gallery, imageQuality: 85);
      if (image == null) return;

      setState(() => _isUploadingImage = true);

      final chatFolder = (_selectedChatId != null && _selectedChatId!.isNotEmpty)
          ? _selectedChatId!
          : 'general';
      final fileName = 'chat_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final downloadUrl = await ImageCompressionService.uploadImage(
        file: image,
        storagePath: 'chat_images/$chatFolder/$fileName',
        preset: ImageUploadPreset.post,
      );

      if (_activeTab == 0 && _selectedChatId != null && _selectedOtherUserId != null) {
        await _chatService.sendMessage(
          chatId: _selectedChatId!,
          senderId: _currentUserId,
          receiverId: _selectedOtherUserId!,
          content: downloadUrl,
          type: 'image',
          senderName: FirebaseAuth.instance.currentUser?.displayName ?? 'Okur',
        );
      } else if (_activeTab == 1 && _selectedChannelId != null) {
        final user = FirebaseAuth.instance.currentUser;
        await _channelService.sendMessage(
          channelId: _selectedChannelId!,
          content: downloadUrl,
          type: 'image',
          senderName: user?.displayName ?? 'Okur',
          senderImage: user?.photoURL ?? '',
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${l10n.fotografYuklenemediE}: $e')));
      }
    } finally {
      if (mounted) setState(() => _isUploadingImage = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = widget.isDarkMode;
    final tokens = CodexTokens.of(context);
    final bg = tokens.bgCanvas;
    final cardBg = tokens.surfaceCard;
    final borderColor = tokens.borderSubtle;

    return Scaffold(
      backgroundColor: bg,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isNarrow = constraints.maxWidth < 760;
          final showRightPanel = constraints.maxWidth >= 1120 &&
              _isRightPanelOpen &&
              _activeTab == 0 &&
              _selectedOtherUserId != null;

          if (isNarrow) {
            final hasSelection = (_activeTab == 0 && _selectedChatId != null) ||
                (_activeTab == 1 && _selectedChannelId != null);
            return hasSelection
                ? _buildChatWorkstation(isDark, cardBg, borderColor, l10n)
                : _buildConversationsColumn(isDark, cardBg, borderColor, l10n, width: constraints.maxWidth);
          }

          return Row(
            children: [
              // 1. Navigation Rail / Conversation List
              _buildConversationsColumn(isDark, cardBg, borderColor, l10n),

              // 2. Active Chat Canvas (Expanded)
              Expanded(
                child: _buildChatWorkstation(isDark, cardBg, borderColor, l10n),
              ),

              // 3. Collapsible Right Info Sidebar (300px)
              if (showRightPanel)
                _buildUserInfoSidebar(isDark, cardBg, borderColor, l10n),
            ],
          );
        },
      ),
    );
  }

  // ─── 1. CONVERSATIONS & CHANNELS COLUMN ───
  Widget _buildConversationsColumn(
    bool isDark,
    Color cardBg,
    Color borderColor,
    AppLocalizations l10n, {
    double width = 360,
  }) {
    return Container(
      width: width,
      decoration: BoxDecoration(
        color: cardBg,
        border: Border(right: BorderSide(color: borderColor)),
      ),
      child: Column(
        children: [
          // Header Strip & New Message Action
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.mesajlar,
                      style: GoogleFonts.outfit(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.edit_note_rounded, size: 24, color: Colors.orange),
                      tooltip: l10n.yeniSohbetBaslat,
                      onPressed: () => _showNewChatDialog(context, isDark, l10n),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Tab Switch: Direkt Mesajlar vs Kanallar
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _tabButton(0, l10n.direktMesajlar, Icons.chat_bubble_outline_rounded, isDark),
                      ),
                      Expanded(
                        child: _tabButton(1, l10n.kanallar, Icons.tag_rounded, isDark),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // Instant Search Input
                TextField(
                  controller: _searchController,
                  onChanged: (val) => setState(() => _searchQuery = val.trim().toLowerCase()),
                  style: GoogleFonts.outfit(fontSize: 13.5),
                  decoration: InputDecoration(
                    hintText: _activeTab == 0 ? l10n.sohbetlerdeAra : l10n.kanallardaAra,
                    hintStyle: TextStyle(color: isDark ? Colors.grey[500] : Colors.grey[400], fontSize: 13),
                    prefixIcon: const Icon(Icons.search_rounded, size: 18, color: Colors.grey),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear, size: 16),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _searchQuery = "");
                            },
                          )
                        : null,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                    filled: true,
                    fillColor: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey.withValues(alpha: 0.08),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  ),
                ),
              ],
            ),
          ),
          Divider(height: 1, color: borderColor),

          // Conversation List Items
          Expanded(
            child: _activeTab == 0
                ? _buildDirectChatsList(isDark, borderColor, l10n)
                : _buildChannelsList(isDark, borderColor, l10n),
          ),
        ],
      ),
    );
  }

  Widget _tabButton(int index, String label, IconData icon, bool isDark) {
    final isSelected = _activeTab == index;
    return InkWell(
      borderRadius: BorderRadius.circular(9),
      onTap: () => setState(() => _activeTab = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.orange : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.orange.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 15, color: isSelected ? Colors.white : (isDark ? Colors.grey[400] : Colors.grey[600])),
            const SizedBox(width: 6),
            Text(
              label,
              style: GoogleFonts.outfit(
                fontSize: 12.5,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: isSelected ? Colors.white : (isDark ? Colors.grey[400] : Colors.grey[700]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── DIRECT CHATS LIST ───
  Widget _buildDirectChatsList(bool isDark, Color borderColor, AppLocalizations l10n) {
    return StreamBuilder<QuerySnapshot>(
      stream: _chatService.streamChats(_currentUserId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting && snapshot.data == null) {
          return const NotificationListSkeleton(count: 6);
        }

        final docs = snapshot.data?.docs ?? [];
        if (docs.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.orange.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.chat_bubble_outline_rounded, size: 36, color: Colors.orange),
                  ),
                  const SizedBox(height: 12),
                  Text(l10n.henuzMesajinizYok, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(height: 6),
                  Text(l10n.yeniBirSohbetBaslatin, style: TextStyle(color: Colors.grey, fontSize: 12), textAlign: TextAlign.center),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () => _showNewChatDialog(context, isDark, l10n),
                    icon: const Icon(Icons.add, size: 16),
                    label: Text(l10n.yeniSohbetBaslat),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return ListView.separated(
          itemCount: docs.length,
          separatorBuilder: (_, __) => Divider(height: 1, color: borderColor),
          itemBuilder: (context, index) {
            final chatData = docs[index].data() as Map<String, dynamic>;
            final List participants = (chatData['participants'] as List?) ?? [];
            final otherUid = participants.firstWhere((id) => id != _currentUserId, orElse: () => '');
            final chatId = docs[index].id;
            final isSelected = _selectedChatId == chatId;

            _ensureUserCached(otherUid);

            final cachedUser = _userCache[otherUid];
            final name = cachedUser?['name'] ?? 'Okur';
            final username = cachedUser?['username'] ?? '';
            final img = cachedUser?['avatarUrl'] ?? cachedUser?['profilePic'] ?? '';
            final lastMsg = chatData['lastMessage'] ?? '';
            final lastSenderId = chatData['lastSenderId'] ?? '';
            final isLastMsgMine = lastSenderId == _currentUserId;

            if (_searchQuery.isNotEmpty) {
              final query = _searchQuery;
              final matchName = name.toLowerCase().contains(query);
              final matchHandle = username.toLowerCase().contains(query);
              final matchMsg = lastMsg.toLowerCase().contains(query);
              if (!matchName && !matchHandle && !matchMsg) {
                return const SizedBox.shrink();
              }
            }

            String timeStr = "";
            final ts = chatData['lastMessageTimestamp'];
            if (ts is Timestamp) {
              final dt = ts.toDate();
              final now = DateTime.now();
              if (dt.day == now.day && dt.month == now.month && dt.year == now.year) {
                timeStr = DateFormat.Hm().format(dt);
              } else {
                timeStr = DateFormat.MMMd().format(dt);
              }
            }

            return InkWell(
              onTap: () => _onSelectDirectChat(
                chatId: chatId,
                otherUid: otherUid,
                name: name,
                img: img,
                userData: cachedUser,
              ),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.orange.withValues(alpha: 0.12) : Colors.transparent,
                  border: isSelected ? const Border(left: BorderSide(color: Colors.orange, width: 3.5)) : null,
                ),
                child: Row(
                  children: [
                    Stack(
                      children: [
                        AuthorAvatar(name: name, imageUrl: img, radius: 22, showName: false),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: Colors.green,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isDark ? const Color(0xFF151422) : Colors.white,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  name,
                                  style: GoogleFonts.outfit(
                                    fontSize: 14.5,
                                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                                    color: isSelected ? Colors.orange : (isDark ? Colors.white : Colors.black87),
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              if (timeStr.isNotEmpty)
                                Text(
                                  timeStr,
                                  style: GoogleFonts.outfit(
                                    fontSize: 11,
                                    color: isSelected ? Colors.orange : Colors.grey,
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text(
                            isLastMsgMine ? "${l10n.sen}: $lastMsg" : lastMsg,
                            style: TextStyle(
                              fontSize: 12.5,
                              color: isDark ? Colors.grey[400] : Colors.grey[600],
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // ─── CHANNELS LIST ───
  Widget _buildChannelsList(bool isDark, Color borderColor, AppLocalizations l10n) {
    return StreamBuilder<QuerySnapshot>(
      stream: _channelService.streamChannels(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting && snapshot.data == null) {
          return const NotificationListSkeleton(count: 6);
        }

        var docs = snapshot.data?.docs ?? [];
        if (_searchQuery.isNotEmpty) {
          docs = docs.where((doc) {
            final data = doc.data() as Map<String, dynamic>;
            final name = (data['name'] ?? '').toString().toLowerCase();
            return name.contains(_searchQuery);
          }).toList();
        }

        if (docs.isEmpty) {
          return Center(
            child: Text(l10n.kanalBulunamadi, style: GoogleFonts.outfit(color: Colors.grey)),
          );
        }

        return ListView.separated(
          itemCount: docs.length,
          separatorBuilder: (_, __) => Divider(height: 1, color: borderColor),
          itemBuilder: (context, index) {
            final channel = docs[index].data() as Map<String, dynamic>;
            final channelId = docs[index].id;
            final name = channel['name'] ?? 'Kanal';
            final desc = channel['description'] ?? '';
            final img = channel['imageUrl'] ?? '';
            final isSelected = _selectedChannelId == channelId;

            return InkWell(
              onTap: () {
                setState(() {
                  _selectedChannelId = channelId;
                  _selectedChannelName = name;
                  _selectedChannelDesc = desc;
                  _selectedChannelImg = img;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.orange.withValues(alpha: 0.12) : Colors.transparent,
                  border: isSelected ? const Border(left: BorderSide(color: Colors.orange, width: 3.5)) : null,
                ),
                child: Row(
                  children: [
                    Builder(
                      builder: (context) {
                        final provider = CodexCachedImage.safeProvider(img);
                        return CircleAvatar(
                          radius: 20,
                          backgroundColor: Colors.orange.withValues(alpha: 0.15),
                          backgroundImage: provider,
                          child: provider == null ? const Icon(Icons.tag, color: Colors.orange, size: 18) : null,
                        );
                      },
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "# $name",
                            style: GoogleFonts.outfit(
                              fontSize: 14.5,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                              color: isSelected ? Colors.orange : (isDark ? Colors.white : Colors.black87),
                            ),
                          ),
                          if (desc.isNotEmpty) ...[
                            const SizedBox(height: 2),
                            Text(
                              desc,
                              style: TextStyle(fontSize: 11.5, color: isDark ? Colors.grey[400] : Colors.grey[600]),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // ─── 2. ACTIVE CHAT WORKSTATION ───
  Widget _buildChatWorkstation(
    bool isDark,
    Color cardBg,
    Color borderColor,
    AppLocalizations l10n,
  ) {
    if ((_activeTab == 0 && _selectedChatId == null) || (_activeTab == 1 && _selectedChannelId == null)) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: Colors.orange.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.forum_outlined, size: 54, color: Colors.orange),
            ),
            const SizedBox(height: 18),
            Text(
              _activeTab == 0 ? l10n.birSohbetSecin : l10n.birKanalSecin,
              style: GoogleFonts.outfit(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.mesajlasmayaBaslamakVeyaYeni,
              style: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey[600], fontSize: 13.5),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => _showNewChatDialog(context, isDark, l10n),
              icon: const Icon(Icons.add_comment_rounded, size: 16),
              label: Text(l10n.yeniMesajYaz),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        // Top Header
        _buildActiveChatHeader(isDark, cardBg, borderColor, l10n),

        // Message Flow Canvas
        Expanded(
          child: _activeTab == 0
              ? _buildDirectMessagesView(isDark, l10n)
              : _buildChannelMessagesView(isDark),
        ),

        // Bottom Glass Input Bar
        _buildMessageInputBar(isDark, cardBg, borderColor, l10n),
      ],
    );
  }

  Widget _buildActiveChatHeader(
    bool isDark,
    Color cardBg,
    Color borderColor,
    AppLocalizations l10n,
  ) {
    final otherName = _selectedOtherUserName.isNotEmpty ? _selectedOtherUserName : l10n.author;
    final otherImg = _selectedOtherUserImg;
    final otherHandle = _selectedOtherUserHandle;
    final channelName = _selectedChannelName.isNotEmpty ? _selectedChannelName : 'Kanal';
    final channelImg = _selectedChannelImg;
    final channelDesc = _selectedChannelDesc;

    return Container(
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: cardBg,
        border: Border(bottom: BorderSide(color: borderColor)),
      ),
      child: Row(
        children: [
          if (_activeTab == 0) ...[
            InkWell(
              onTap: () {
                if (_selectedOtherUserId != null && _selectedOtherUserId!.isNotEmpty) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (c) => WebPublicProfileScreen(userId: _selectedOtherUserId!),
                    ),
                  );
                }
              },
              child: Row(
                children: [
                  AuthorAvatar(name: otherName, imageUrl: otherImg, radius: 21, showName: false),
                  const SizedBox(width: 14),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            otherName,
                            style: GoogleFonts.outfit(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : Colors.black87,
                            ),
                          ),
                          const SizedBox(width: 6),
                          UserBadgeWidget(
                            userData: _selectedOtherUserData ?? {},
                          ),
                        ],
                      ),
                      if (otherHandle.isNotEmpty || _selectedOtherUserData?['isOnline'] == true)
                        Text(
                          _selectedOtherUserData?['isOnline'] == true
                              ? (otherHandle.isNotEmpty
                                  ? "@${otherHandle.replaceAll('@', '')} • ${l10n.cevrimici}"
                                  : l10n.cevrimici)
                              : "@${otherHandle.replaceAll('@', '')}",
                          style: GoogleFonts.outfit(
                            fontSize: 12,
                            color: _selectedOtherUserData?['isOnline'] == true
                                ? Colors.green
                                : (isDark ? Colors.white54 : Colors.black54),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ] else ...[
            Builder(
              builder: (context) {
                final provider = CodexCachedImage.safeProvider(channelImg);
                return CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.orange.withValues(alpha: 0.15),
                  backgroundImage: provider,
                  child: provider == null ? const Icon(Icons.tag, color: Colors.orange, size: 18) : null,
                );
              },
            ),
            const SizedBox(width: 14),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "# $channelName",
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                if (channelDesc.isNotEmpty)
                  Text(
                    channelDesc,
                    style: TextStyle(fontSize: 11.5, color: isDark ? Colors.grey[400] : Colors.grey[600]),
                  ),
              ],
            ),
          ],
          const Spacer(),
          // Action Buttons
          if (_activeTab == 0 && _selectedOtherUserId != null && _selectedOtherUserId!.isNotEmpty) ...[
            IconButton(
              icon: const Icon(Icons.person_outline_rounded, size: 20),
              tooltip: l10n.profiliGoruntule,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (c) => WebPublicProfileScreen(userId: _selectedOtherUserId!),
                  ),
                );
              },
            ),
            IconButton(
              icon: Icon(_isRightPanelOpen ? Icons.info_rounded : Icons.info_outline_rounded, size: 20),
              tooltip: l10n.detayPaneli,
              color: _isRightPanelOpen ? Colors.orange : null,
              onPressed: () => setState(() => _isRightPanelOpen = !_isRightPanelOpen),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDirectMessagesView(bool isDark, AppLocalizations l10n) {
    final messages = _activeMessages;
    if (messages.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.chat_outlined, size: 48, color: Colors.grey.withValues(alpha: 0.3)),
            const SizedBox(height: 12),
            Text(l10n.henuzBirMesajlasmaGecmisi, style: GoogleFonts.outfit(color: Colors.grey, fontSize: 14)),
            const SizedBox(height: 4),
            Text(l10n.ilkMesajiGondererekSohbeti, style: GoogleFonts.outfit(color: Colors.orange, fontSize: 13, fontWeight: FontWeight.bold)),
          ],
        ),
      );
    }

    return ListView.builder(
      controller: _messagesScrollController,
      reverse: true,
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
      itemCount: _activeMessages.length,
      itemBuilder: (context, index) {
        final msg = _activeMessages[index];
        final isMe = msg.senderId == _currentUserId;
        return _buildMessageBubble(msg, isMe, isDark);
      },
    );
  }

  Widget _buildChannelMessagesView(bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('channels')
          .doc(_selectedChannelId!)
          .collection('messages')
          .orderBy('timestamp', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Center(
            child: Text(l10n.kanalaHenuzMesajGonderilmemis, style: GoogleFonts.outfit(color: Colors.grey)),
          );
        }

        final docs = snapshot.data!.docs;
        return ListView.builder(
          reverse: true,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
          itemCount: docs.length,
          itemBuilder: (context, index) {
            final data = docs[index].data() as Map<String, dynamic>;
            final isMe = data['senderId'] == _currentUserId;
            final senderName = data['senderName'] ?? l10n.author;
            final content = data['content'] ?? '';

            return Align(
              alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                constraints: const BoxConstraints(maxWidth: 580),
                decoration: BoxDecoration(
                  color: isMe ? Colors.orange : (isDark ? const Color(0xFF1E1D2E) : Colors.white),
                  borderRadius: BorderRadius.only(
                    topLeft: const Radius.circular(16),
                    topRight: const Radius.circular(16),
                    bottomLeft: Radius.circular(isMe ? 16 : 4),
                    bottomRight: Radius.circular(isMe ? 4 : 16),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (!isMe)
                      Text(
                        senderName,
                        style: GoogleFonts.outfit(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange,
                        ),
                      ),
                    Text(
                      content,
                      style: GoogleFonts.outfit(
                        color: isMe ? Colors.white : (isDark ? Colors.white : Colors.black87),
                        fontSize: 14.5,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildMessageBubble(ChatMessage msg, bool isMe, bool isDark) {
    final timeStr = DateFormat.Hm().format(msg.timestamp);

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        constraints: const BoxConstraints(maxWidth: 580),
        child: Column(
          crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Container(
              padding: msg.type == 'image'
                  ? const EdgeInsets.all(4)
                  : const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              decoration: BoxDecoration(
                gradient: isMe
                    ? const LinearGradient(
                        colors: [Color(0xFFFF8A00), Color(0xFFFF5E00)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : null,
                color: isMe ? null : CodexTokens.of(context).surfaceCard,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(18),
                  topRight: const Radius.circular(18),
                  bottomLeft: Radius.circular(isMe ? 18 : 4),
                  bottomRight: Radius.circular(isMe ? 4 : 18),
                ),
                boxShadow: [
                  BoxShadow(
                    color: isMe ? Colors.orange.withValues(alpha: 0.25) : Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: msg.type == 'image'
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: CodexCachedImage(
                        imageUrl: msg.content,
                        width: 320,
                        fit: BoxFit.cover,
                        memCacheWidth: 640,
                        errorWidget: Container(
                          width: 240,
                          height: 160,
                          color: Colors.grey.shade900,
                          child: const Center(child: Icon(Icons.broken_image, color: Colors.white54)),
                        ),
                      ),
                    )
                  : Text(
                      msg.content,
                      style: GoogleFonts.outfit(
                        color: isMe ? Colors.white : (isDark ? Colors.white : Colors.black87),
                        fontSize: 14.5,
                        height: 1.4,
                      ),
                    ),
            ),
            const SizedBox(height: 3),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  timeStr,
                  style: GoogleFonts.outfit(fontSize: 11, color: Colors.grey),
                ),
                if (isMe) ...[
                  const SizedBox(width: 4),
                  Icon(
                    msg.isRead ? Icons.done_all_rounded : Icons.done_rounded,
                    size: 14,
                    color: msg.isRead ? Colors.orange : Colors.grey,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ─── BOTTOM INPUT BAR ───
  Widget _buildMessageInputBar(bool isDark, Color cardBg, Color borderColor, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      decoration: BoxDecoration(
        color: cardBg,
        border: Border(top: BorderSide(color: borderColor)),
      ),
      child: Row(
        children: [
          // Image attachment
          IconButton(
            icon: _isUploadingImage
                ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.orange))
                : const Icon(Icons.image_outlined, color: Colors.orange, size: 24),
            tooltip: l10n.gorselGonder,
            onPressed: _isUploadingImage ? null : _sendImage,
          ),
          const SizedBox(width: 8),

          // Message input field
          Expanded(
            child: KeyboardListener(
              focusNode: _composerFocusNode,
              onKeyEvent: (event) {
                if (event is KeyDownEvent &&
                    event.logicalKey == LogicalKeyboardKey.enter &&
                    !HardwareKeyboard.instance.isShiftPressed) {
                  _sendMessage();
                }
              },
              child: TextField(
                controller: _messageController,
                maxLines: 4,
                minLines: 1,
                style: GoogleFonts.outfit(fontSize: 14.5),
                decoration: InputDecoration(
                  hintText: l10n.birMesajYazinGondermek,
                  hintStyle: GoogleFonts.outfit(fontSize: 13.5, color: Colors.grey),
                  filled: true,
                  fillColor: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey.withValues(alpha: 0.08),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),

          // Send Button
          InkWell(
            onTap: _sendMessage,
            borderRadius: BorderRadius.circular(24),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFF8A00), Color(0xFFFF5E00)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.orange.withValues(alpha: 0.35),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const Icon(Icons.send_rounded, color: Colors.white, size: 18),
            ),
          ),
        ],
      ),
    );
  }

  // ─── 3. RIGHT USER INFO SIDEBAR (COLLAPSIBLE) ───
  Widget _buildUserInfoSidebar(
    bool isDark,
    Color cardBg,
    Color borderColor,
    AppLocalizations l10n,
  ) {
    final userData = _selectedOtherUserData ?? {};
    final name = userData['name'] ?? _selectedOtherUserName;
    final username = userData['username'] ?? '';
    final bio = userData['bio'] ?? '';
    final profilePic = userData['profilePic'] ?? userData['profileImageUrl'] ?? userData['avatarUrl'] ?? _selectedOtherUserImg;
    final bannerUrl = (userData['bannerUrl'] ?? '').toString();
    final bannerProvider = CodexCachedImage.safeProvider(bannerUrl);

    return Container(
      width: 300,
      decoration: BoxDecoration(
        color: cardBg,
        border: Border(left: BorderSide(color: borderColor)),
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            // User Header Banner & Avatar
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 110,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.orange.withValues(alpha: 0.2),
                    image: bannerProvider != null
                        ? DecorationImage(image: bannerProvider, fit: BoxFit.cover)
                        : null,
                  ),
                ),
                Positioned(
                  bottom: -36,
                  left: 20,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: cardBg,
                        width: 3.5,
                      ),
                    ),
                    child: AuthorAvatar(name: name, imageUrl: profilePic, radius: 36, showName: false),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 44),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: GoogleFonts.outfit(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  if (username.isNotEmpty)
                    Text(
                      "@${username.replaceAll('@', '')}",
                      style: TextStyle(fontSize: 12.5, color: isDark ? Colors.grey[400] : Colors.grey[600]),
                    ),
                  const SizedBox(height: 14),
                  if (bio.isNotEmpty) ...[
                    Text(
                      bio,
                      style: TextStyle(fontSize: 13, height: 1.4, color: isDark ? Colors.white70 : Colors.black87),
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 16),
                  ],
                  Divider(color: borderColor),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        if (_selectedOtherUserId != null) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (c) => WebPublicProfileScreen(userId: _selectedOtherUserId!),
                            ),
                          );
                        }
                      },
                      icon: const Icon(Icons.person, size: 16),
                      label: Text(l10n.profiliGoruntule),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.orange,
                        side: const BorderSide(color: Colors.orange),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        padding: const EdgeInsets.symmetric(vertical: 12),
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

  // ─── NEW CHAT MODAL ───
  void _showNewChatDialog(BuildContext context, bool isDark, AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (ctx) {
        String query = "";
        Timer? debounce;
        List<Map<String, dynamic>>? searchedUsers;
        bool isSearching = false;
        final Future<QuerySnapshot> initialUsersFuture =
            FirestoreHelper.getSmartData(
          FirebaseFirestore.instance.collection('users').limit(25),
          refreshInterval: const Duration(minutes: 10),
        );

        return StatefulBuilder(
          builder: (dialogCtx, setDialogState) {
            return Dialog(
              backgroundColor: CodexTokens.of(context).surfaceCard,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: Container(
                width: 480,
                height: 520,
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          l10n.yeniSohbetBaslat,
                          style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () {
                            debounce?.cancel();
                            Navigator.pop(dialogCtx);
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      autofocus: true,
                      onChanged: (v) {
                        final clean = v.trim();
                        debounce?.cancel();
                        setDialogState(() {
                          query = clean.toLowerCase();
                          if (clean.isEmpty) {
                            searchedUsers = null;
                            isSearching = false;
                          }
                        });
                        if (clean.isEmpty) return;
                        debounce = Timer(const Duration(milliseconds: 300), () async {
                          setDialogState(() => isSearching = true);
                          final results =
                              await UserService.instance.searchUsers(clean);
                          if (!dialogCtx.mounted) return;
                          setDialogState(() {
                            searchedUsers = results
                                .where((u) => u['uid'] != _currentUserId)
                                .toList();
                            isSearching = false;
                          });
                        });
                      },
                      decoration: InputDecoration(
                        hintText: l10n.yazarVeyaKullaniciAra,
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: FutureBuilder<QuerySnapshot>(
                        future: initialUsersFuture,
                        builder: (c, snap) {
                          if ((query.isEmpty && !snap.hasData) || isSearching) {
                            return const NotificationListSkeleton(count: 6);
                          }

                          List<Map<String, dynamic>> users;
                          if (query.isNotEmpty && searchedUsers != null) {
                            users = searchedUsers!;
                          } else {
                            users = (snap.data?.docs ?? [])
                                .where((d) => d.id != _currentUserId)
                                .map((d) => {'uid': d.id, ...(d.data() as Map<String, dynamic>)})
                                .toList();
                            if (query.isNotEmpty) {
                              users = users.where((u) {
                                final name = (u['displayName'] ?? u['fullName'] ?? u['name'] ?? '').toString().toLowerCase();
                                final handle = (u['username'] ?? '').toString().toLowerCase();
                                return name.contains(query) || handle.contains(query);
                              }).toList();
                            }
                          }

                          if (users.isEmpty) {
                            return Center(
                              child: Text(l10n.userNotFound, style: GoogleFonts.outfit(color: Colors.grey)),
                            );
                          }

                          return ListView.separated(
                            itemCount: users.length,
                            separatorBuilder: (_, __) => const Divider(height: 1),
                            itemBuilder: (context, idx) {
                              final u = users[idx];
                              final uId = u['uid'] ?? '';
                              final name = u['displayName'] ?? u['fullName'] ?? u['name'] ?? l10n.author;
                              final handle = u['username'] ?? '';
                              final img = (u['profilePic'] ?? u['profileImageUrl'] ?? u['avatarUrl'] ?? '').toString();

                              return ListTile(
                                leading: AuthorAvatar(name: name, imageUrl: img, radius: 20, showName: false),
                                title: Text(name, style: GoogleFonts.outfit(fontWeight: FontWeight.w600)),
                                subtitle: handle.isNotEmpty
                                    ? Text("@${handle.replaceAll('@', '')}", style: GoogleFonts.outfit(fontSize: 12))
                                    : null,
                                trailing: const Icon(Icons.send_rounded, color: Colors.orange, size: 20),
                                onTap: () {
                                  debounce?.cancel();
                                  Navigator.pop(dialogCtx);
                                  _userCache[uId] = u;
                                  _selectUserDirectly(uId);
                                },
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
