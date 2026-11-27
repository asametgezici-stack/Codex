import 'dart:async';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:photo_view/photo_view.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/chat_service.dart';
import '../../services/discussion_service.dart';
import '../../utils/image_operation_helper.dart';
import '../../widgets/chat/gradient_chat_bubble.dart';
import '../../widgets/chat/glass_message_input.dart';
import 'dart:ui';
import '../public_profile_screen.dart';
import '../../services/message_cache_service.dart';
import 'package:codex_app/models/chat_message.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../web/web_chat_screen.dart';

class ChatDetailScreen extends StatefulWidget {
  final String chatId;
  final String otherUserId;
  final String otherUserName;
  final String? otherUserImg;
  final String? initialImage;

  const ChatDetailScreen({
    super.key,
    required this.chatId,
    required this.otherUserId,
    required this.otherUserName,
    this.otherUserImg,
    this.initialImage,
  });

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final TextEditingController _messageController = TextEditingController();
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? '';
  final ScrollController _scrollController = ScrollController();
  final ChatService _chatService = ChatService();
  final DiscussionService _discussionService = DiscussionService();
  final ImageOperationHelper _imageHelper = ImageOperationHelper();

  bool _isUploading = false;
  bool _isBlocked = false;
  bool _isLoadingBlockStatus = true;
  Timer? _typingTimer;
  Map<String, dynamic>? _replyMessage;
  bool _isEditing = false;
  String? _editingMessageId;
  int _messageLimit = 20;
  final int _messageIncrement = 20;
  bool _isLoadingMore = false;
  bool _isSelectionMode = false;
  final List<String> _selectedMessages = [];
  StreamSubscription? _messageSubscription;
  bool _isInitialized = false;
  final ValueNotifier<double> _dragOffset = ValueNotifier<double>(0.0);
  static const double _maxRevealWidth = 90.0;
  final ValueNotifier<List<ChatMessage>> _messagesNotifier = ValueNotifier([]);
  final MessageCacheService _cacheService = MessageCacheService.instance;

  @override
  void initState() {
    super.initState();
    _loadCacheAndInit();
    _scrollController.addListener(_scrollListener);

    if (widget.initialImage != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _sendImageMessageFromUrl(widget.initialImage!);
      });
    }
  }

  Future<void> _loadCacheAndInit() async {
    // 1. Load from cache immediately
    final cached = await _cacheService.getCachedMessages(widget.chatId);
    if (mounted) _messagesNotifier.value = cached;

    // 2. Initialize Firebase
    await _initializeChat();
    
    if (mounted) setState(() => _isInitialized = true);
  }

  Future<void> _initializeChat() async {
    // Ensure chat document exists before any other operations
    await _chatService.ensureChatExists(
        widget.chatId, currentUserId, widget.otherUserId);
    _checkBlockStatus();
    _chatService.markMessagesAsRead(widget.chatId, currentUserId);

    // 3. Listen for Firestore updates
    _messageSubscription = _chatService
        .streamMessages(widget.chatId, limit: _messageLimit)
        .listen((snapshot) {
      final List<ChatMessage> newMessages = snapshot.docs
          .map((doc) => ChatMessage.fromFirestore(
              doc.id, doc.data() as Map<String, dynamic>))
          .toList();

      // Update Local Cache
      _cacheService.saveMessages(widget.chatId, newMessages);

      // Update UI Notifier (Merge with existing cache for better transition if needed, 
      // but Firestore stream with limit is authoritative for the 'top' messages)
      if (mounted) {
        _messagesNotifier.value = newMessages;
      }
      
      // Mark read status for incoming
      if (snapshot.docs.any((d) => (d.data() as Map)['receiverId'] == currentUserId && !(d.data() as Map)['isRead'])) {
         _chatService.markMessagesAsRead(widget.chatId, currentUserId);
      }
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    _typingTimer?.cancel();
    _messageSubscription?.cancel();
    _messagesNotifier.dispose();
    _chatService.setTypingStatus(widget.chatId, currentUserId, false);
    _chatService.markMessagesAsRead(widget.chatId, currentUserId);
    super.dispose();
  }

  void _onTextChanged(String text) {
    if (_typingTimer?.isActive ?? false) _typingTimer!.cancel();
    _chatService.setTypingStatus(widget.chatId, currentUserId, true);
    _typingTimer = Timer(const Duration(milliseconds: 1500), () {
      _chatService.setTypingStatus(widget.chatId, currentUserId, false);
    });
  }

  void _scrollListener() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent &&
        !_scrollController.position.outOfRange) {
      _loadMoreMessages();
    }
  }

  void _loadMoreMessages() {
    if (!_isLoadingMore) {
      setState(() {
        _isLoadingMore = true;
        _messageLimit += _messageIncrement;
      });
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) setState(() => _isLoadingMore = false);
      });
    }
  }

  Future<void> _checkBlockStatus() async {
    try {
      final isBlocked =
          await _discussionService.isUserBlocked(widget.otherUserId);
      if (mounted) {
        setState(() {
          _isBlocked = isBlocked;
          _isLoadingBlockStatus = false;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _isLoadingBlockStatus = false);
    }
  }

  Future<void> _sendMessage() async {
    final content = _messageController.text;
    if (content.trim().isEmpty || _isBlocked) return;
    final text = content.trim();
    _messageController.clear();

    // Klavyeyi kapatma isteğe bağlı, chat uygulamalarında genelde açık kalır.

    if (_isEditing && _editingMessageId != null) {
      await _chatService.updateMessage(widget.chatId, _editingMessageId!, text);
      setState(() {
        _isEditing = false;
        _editingMessageId = null;
      });
    } else {
      final senderName = (await FirebaseFirestore.instance
              .collection('users')
              .doc(currentUserId)
              .get())
          .data()?['name'];
      final senderImg = (await FirebaseFirestore.instance
              .collection('users')
              .doc(currentUserId)
              .get())
          .data()?['profilePic'];

      await _chatService.sendMessage(
        chatId: widget.chatId,
        senderId: currentUserId,
        receiverId: widget.otherUserId,
        content: text,
        type: 'text',
        replyTo: _replyMessage,
        senderName: senderName,
        senderImg: senderImg,
      );
      setState(() {
        _replyMessage = null;
      });
    }
    _scrollController.animateTo(0,
        duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
  }

  Future<void> _pickAndSendImage() async {
    if (_isBlocked) return;
    try {
      final file = await _imageHelper.pickImage();
      if (file != null) {
        setState(() => _isUploading = true);
        final url = await _imageHelper.uploadImage(
            imageFile: file, folderName: "chat_images/${widget.chatId}");
        if (url != null) await _sendMessageLogic(url, 'image');
        setState(() => _isUploading = false);
      }
    } catch (e) {
      setState(() => _isUploading = false);
    }
  }

  Future<void> _sendImageMessageFromUrl(String url) async {
    await _sendMessageLogic(url, 'image');
  }

  Future<void> _sendMessageLogic(String content, String type) async {
    final senderName = (await FirebaseFirestore.instance
            .collection('users')
            .doc(currentUserId)
            .get())
        .data()?['name'];
    final senderImg = (await FirebaseFirestore.instance
            .collection('users')
            .doc(currentUserId)
            .get())
        .data()?['profilePic'];

    await _chatService.sendMessage(
      chatId: widget.chatId,
      senderId: currentUserId,
      receiverId: widget.otherUserId,
      content: content,
      type: type,
      senderName: senderName,
      senderImg: senderImg,
    );
  }

  void _toggleSelection(String messageId) {
    setState(() {
      if (_selectedMessages.contains(messageId)) {
        _selectedMessages.remove(messageId);
      } else {
        _selectedMessages.add(messageId);
      }
      if (_selectedMessages.isEmpty) _isSelectionMode = false;
    });
  }

  void _deleteSelectedMessages() async {
    final l10n = AppLocalizations.of(context)!;
    for (var id in _selectedMessages) {
        final l10n = AppLocalizations.of(context)!;
      await _chatService.deleteMessage(widget.chatId, id, l10n.messageDeleted);
    }
    setState(() {
      _isSelectionMode = false;
      _selectedMessages.clear();
    });
  }

  void _replyToMessage(Map<String, dynamic> message, String messageId) {
    setState(() {
      _replyMessage = {...message, 'id': messageId};
      _isEditing = false;
      _editingMessageId = null;
    });
  }

  void _startEditing(String messageId, String currentContent) {
    setState(() {
      _isEditing = true;
      _editingMessageId = messageId;
      _messageController.text = currentContent;
      _replyMessage = null;
    });
  }

  DateTime _toDateOnly(DateTime dt) {
    return DateTime(dt.year, dt.month, dt.day);
  }

  String _formatHeaderDate(DateTime dt) {
    final l10n = AppLocalizations.of(context)!;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final itemDate = DateTime(dt.year, dt.month, dt.day);

    if (itemDate == today) {
        final l10n = AppLocalizations.of(context)!;
      return l10n.today;
    } else if (itemDate == yesterday) {
      return l10n.yesterday;
    } else {
      return DateFormat('d MMMM yyyy', Localizations.localeOf(context).toString()).format(dt);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    if (kIsWeb) {
      return WebChatScreen(
        isDarkMode: isDarkMode,
        initialUserId: widget.otherUserId,
        initialChatId: widget.chatId,
      );
    }
    
    return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: _isSelectionMode
            ? _buildSelectionAppBar(l10n)
            : _buildNormalAppBar(context),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF0A0A1E), // Deep Cinematic Dark Blue
                Color(0xFF0F0F2D), // Rich Space Indigo
                Color(0xFF15153A),
              ],
            ),
          ),
          child: Column(
            children: [
              Expanded(child: _buildMessageList()),
              if (_isUploading) const LinearProgressIndicator(),
              if (_isLoadingBlockStatus)
                const SizedBox.shrink()
              else if (_isBlocked)
                _buildBlockedIndicator(l10n)
              else
                SafeArea(
                  top: false,
                  child: GlassMessageInput(
                    controller: _messageController,
                    isUploading: _isUploading,
                    isEditing: _isEditing,
                    replyMessage: _replyMessage,
                    currentUserId: currentUserId,
                    otherUserName: widget.otherUserName,
                    onPickImage: _pickAndSendImage,
                    onSendMessage: _sendMessage,
                    onCancelReplyOrEdit: () => setState(() {
                      _replyMessage = null;
                      _isEditing = false;
                      _editingMessageId = null;
                      _messageController.clear();
                    }),
                    onChanged: _onTextChanged,
                  ),
                ),
            ],
          ),
        ));
  }

  AppBar _buildSelectionAppBar(AppLocalizations l10n) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      flexibleSpace: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFFDD2476).withValues(alpha: 0.25), // Elegant translucent crimson tint
              border: Border(
                bottom: BorderSide(
                  color: const Color(0xFFDD2476).withValues(alpha: 0.4),
                  width: 1,
                ),
              ),
            ),
          ),
        ),
      ),
      iconTheme: const IconThemeData(color: Colors.white),
      title: Text('${_selectedMessages.length} ${l10n.selected}',
          style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.w600)),
      leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => setState(() {
                _isSelectionMode = false;
                _selectedMessages.clear();
              })),
      actions: [
        IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: _deleteSelectedMessages)
      ],
    );
  }

  AppBar _buildNormalAppBar(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      flexibleSpace: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(
            decoration: BoxDecoration(
              color: isDarkMode ? Colors.black.withValues(alpha: 0.35) : Colors.white.withValues(alpha: 0.2),
              border: Border(
                bottom: BorderSide(
                  color: isDarkMode ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.05),
                  width: 1,
                ),
              ),
            ),
          ),
        ),
      ),
      iconTheme: const IconThemeData(color: Colors.white),
      leading: IconButton(
        icon: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withValues(alpha: 0.1),
          ),
          child: const Icon(Icons.arrow_back_ios_new, size: 16),
        ),
        onPressed: () => Navigator.pop(context),
      ),
      title: InkWell(
        onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (c) =>
                    PublicProfileScreen(userId: widget.otherUserId))),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(1.5),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Color(0xFF7C4DFF), Color(0xFFDD2476)],
                ),
              ),
              child: CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.black26,
                  backgroundImage: widget.otherUserImg != null
                      ? NetworkImage(widget.otherUserImg!)
                      : null,
                  child: widget.otherUserImg == null
                      ? const Icon(Icons.person, color: Colors.white)
                      : null),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.otherUserName,
                      style: GoogleFonts.outfit(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white)),
                  StreamBuilder<DocumentSnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection('chats')
                        .doc(widget.chatId)
                        .snapshots(),
                    builder: (context, snapshot) {
                      final l10n = AppLocalizations.of(context)!;
                      final data =
                          snapshot.data?.data() as Map<String, dynamic>?;
                      final typingUsers = data?['typingUsers'] as List? ?? [];
                      if (typingUsers.contains(widget.otherUserId))
                        return Text(l10n.typing,
                            style: GoogleFonts.outfit(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF00E5FF)));
                      return const SizedBox.shrink();
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      actions: [
        PopupMenuButton(
          itemBuilder: (ctx) => [
            PopupMenuItem(
                value: 'block',
                child: Text(_isBlocked
                    ? AppLocalizations.of(context)!.unblockUser
                    : AppLocalizations.of(context)!.blockUser)),
            PopupMenuItem(
                value: 'report',
                child: Text(AppLocalizations.of(context)!.reportUser)),
          ],
          onSelected: (val) {
            if (val == 'block') {
              _toggleBlockUser();
            } else if (val == 'report') _showReportDialog();
          },
        ),
      ],
    );
  }

  void _onHorizontalDragUpdate(DragUpdateDetails details) {
    if (details.primaryDelta! < 0) {
      // Swiping left
      _dragOffset.value = (_dragOffset.value - details.primaryDelta!)
          .clamp(0.0, _maxRevealWidth);
    } else if (details.primaryDelta! > 0 && _dragOffset.value > 0) {
      // Swiping right to close time
      _dragOffset.value = (_dragOffset.value - details.primaryDelta!)
          .clamp(0.0, _maxRevealWidth);
    }
  }

  void _onHorizontalDragEnd(DragEndDetails details) {
    // Always snap back to 0.0 when released
    _dragOffset.value = 0.0;
  }

  Widget _buildMessageList() => GestureDetector(
        onHorizontalDragUpdate: _onHorizontalDragUpdate,
        onHorizontalDragEnd: _onHorizontalDragEnd,
        child: ValueListenableBuilder<List<ChatMessage>>(
          valueListenable: _messagesNotifier,
          builder: (context, messages, child) {
            final l10n = AppLocalizations.of(context)!;
            if (messages.isEmpty && !_isInitialized) {
              return const Center(child: CircularProgressIndicator());
            }
            if (messages.isEmpty) {
                final l10n = AppLocalizations.of(context)!;
              return Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 32),
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color(0xFF7C4DFF).withValues(alpha: 0.1),
                            ),
                            child: const Icon(
                              Icons.forum_outlined,
                              size: 40,
                              color: Color(0xFFDD2476),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            widget.otherUserName,
                            style: GoogleFonts.outfit(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            l10n.startChatConversation,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.outfit(
                              fontSize: 14,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }

            // Client-side Date Grouping Headers preprocessor
            final List<dynamic> listItems = [];
            for (int i = 0; i < messages.length; i++) {
              listItems.add(messages[i]);
              if (i == messages.length - 1) {
                listItems.add(messages[i].timestamp);
              } else {
                final currentDay = _toDateOnly(messages[i].timestamp);
                final olderDay = _toDateOnly(messages[i + 1].timestamp);
                if (currentDay != olderDay) {
                  listItems.add(messages[i].timestamp);
                }
              }
            }

            return ListView.builder(
              controller: _scrollController,
              reverse: true,
              physics: const BouncingScrollPhysics(),
              cacheExtent: 1500, // Optimize scrolling performance for heavy chat bubbles
              itemCount: listItems.length,
              itemBuilder: (context, index) {
                final item = listItems[index];

                if (item is DateTime) {
                  final String dateStr = _formatHeaderDate(item);
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.07),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
                            ),
                            child: Text(
                              dateStr,
                              style: GoogleFonts.outfit(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                color: Colors.white70,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }

                final msg = item as ChatMessage;
                final isMe = msg.senderId == currentUserId;
                
                // Map ChatMessage model back to the format the bubble expects 
                final data = msg.toMap();
                data['id'] = msg.id;

                return GradientChatBubble(
                  messageId: msg.id,
                  data: data,
                  isMe: isMe,
                  isSelected: _selectedMessages.contains(msg.id),
                  currentUserId: currentUserId,
                  otherUserName: widget.otherUserName,
                  revealOffset: _dragOffset,
                  onSwipeToReply: () => _replyToMessage(data, msg.id),
                  onDoubleTap: (id, reactions) => _chatService.toggleReaction(
                      widget.chatId, id, currentUserId, reactions),
                  onLongPress: (id, content, isMe) =>
                      _showMessageOptions(id, content, isMe, data),
                  onTap: (id) {
                    if (_isSelectionMode) _toggleSelection(id);
                  },
                  imageThumbnailBuilder: (url) => _buildImageThumbnail(url),
                );
              },
            );
          },
        ),
      );

  Widget _buildBlockedIndicator(AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          decoration: BoxDecoration(
            color: Colors.red.withValues(alpha: 0.06),
            border: Border(
              top: BorderSide(
                color: Colors.red.withValues(alpha: 0.15),
                width: 1,
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.lock_outline_rounded, color: Colors.redAccent, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  l10n.cantMessage,
                  style: GoogleFonts.outfit(
                    color: isDarkMode ? Colors.red.shade200 : Colors.red.shade800,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImageThumbnail(String imageUrl) => GestureDetector(
        onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => Scaffold(
                    backgroundColor: Colors.black,
                    appBar: AppBar(
                        backgroundColor: Colors.transparent,
                        elevation: 0,
                        iconTheme: const IconThemeData(color: Colors.white)),
                    body: Center(
                        child: PhotoView(
                            imageProvider: NetworkImage(imageUrl)))))),
        child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              imageUrl,
              width: 200,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  width: 200,
                  height: 150,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFFDD2476),
                      strokeWidth: 2,
                    ),
                  ),
                );
              },
              errorBuilder: (context, error, stackTrace) => Container(
                width: 200,
                height: 150,
                color: Colors.white10,
                child: const Icon(Icons.broken_image_outlined, color: Colors.white30),
              ),
            )),
      );

  void _showMessageOptions(
      String messageId, String content, bool isMe, Map<String, dynamic> data) {
    if (_isSelectionMode) return;
    final l10n = AppLocalizations.of(context)!;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          decoration: BoxDecoration(
            color: isDarkMode ? Colors.black.withValues(alpha: 0.55) : Colors.white.withValues(alpha: 0.7),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            border: Border.all(color: isDarkMode ? Colors.white.withValues(alpha: 0.12) : Colors.black.withValues(alpha: 0.08)),
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 8),
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: isDarkMode ? Colors.white24 : Colors.black12,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 8),
                ListTile(
                    leading: const Icon(Icons.reply_rounded, color: Color(0xFF7C4DFF)),
                    title: Text(l10n.reply, style: GoogleFonts.outfit(fontWeight: FontWeight.w500)),
                    onTap: () {
                      Navigator.pop(ctx);
                      _replyToMessage(data, messageId);
                    }),
                if (isMe && data['type'] != 'image')
                  ListTile(
                      leading: const Icon(Icons.edit_outlined, color: Colors.orangeAccent),
                      title: Text(l10n.edit, style: GoogleFonts.outfit(fontWeight: FontWeight.w500)),
                      onTap: () {
                        Navigator.pop(ctx);
                        _startEditing(messageId, content);
                      }),
                if (isMe)
                  ListTile(
                      leading: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent),
                      title: Text(l10n.delete,
                          style: GoogleFonts.outfit(color: Colors.redAccent, fontWeight: FontWeight.w500)),
                      onTap: () {
                        Navigator.pop(ctx);
                        _chatService.deleteMessage(
                            widget.chatId, messageId, l10n.messageDeleted);
                      }),
                ListTile(
                    leading: const Icon(Icons.select_all_rounded, color: Colors.blueAccent),
                    title: Text(l10n.select, style: GoogleFonts.outfit(fontWeight: FontWeight.w500)),
                    onTap: () {
                      Navigator.pop(ctx);
                      setState(() {
                        _isSelectionMode = true;
                        _selectedMessages.add(messageId);
                      });
                    }),
                ListTile(
                    leading: const Icon(Icons.copy_rounded, color: Colors.tealAccent),
                    title: Text(l10n.copy, style: GoogleFonts.outfit(fontWeight: FontWeight.w500)),
                    onTap: () {
                      Clipboard.setData(ClipboardData(text: content));
                      Navigator.pop(ctx);
                    }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _toggleBlockUser() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _isBlocked = !_isBlocked);
    try {
      if (_isBlocked) {
        await _discussionService.blockUser(
            widget.otherUserId, widget.otherUserName, widget.otherUserImg);
      } else {
        await _discussionService.unblockUser(widget.otherUserId);
      }
      if (mounted)
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(_isBlocked ? l10n.userBlocked : l10n.userUnblocked)));
    } catch (e) {
      setState(() => _isBlocked = !_isBlocked);
    }
  }

  void _showReportDialog() {
    final l10n = AppLocalizations.of(context)!;
    final reportController = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.reportUser),
        content: TextField(
            controller: reportController,
            decoration: InputDecoration(hintText: l10n.reason)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
          ElevatedButton(
              onPressed: () async {
                Navigator.pop(ctx);
                if (reportController.text.isNotEmpty)
                  await _discussionService.reportUser(
                      widget.otherUserId, reportController.text);
                if (mounted)
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(l10n.reportSent)));
              },
              child: Text(l10n.send)),
        ],
      ),
    );
  }
}
