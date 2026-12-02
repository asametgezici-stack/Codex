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
import '../../theme/mobile_folio_theme.dart';
import '../../utils/image_operation_helper.dart';
import '../../widgets/chat/gradient_chat_bubble.dart';
import '../../widgets/chat/glass_message_input.dart';
import '../../widgets/common/codex_cached_image.dart';
import '../../widgets/mobile/folio_bento.dart';
import '../../widgets/mobile/folio_buttons.dart';
import '../../widgets/skeleton/skeleton_loaders.dart';
import '../public_profile_screen.dart';
import '../../services/message_cache_service.dart';
import 'package:codex_app/models/chat_message.dart';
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
  String? _cachedSenderName;
  String? _cachedSenderImg;
  final ValueNotifier<double> _dragOffset = ValueNotifier<double>(0.0);
  static const double _maxRevealWidth = 90.0;
  final ValueNotifier<List<ChatMessage>> _messagesNotifier = ValueNotifier([]);
  final MessageCacheService _cacheService = MessageCacheService.instance;

  @override
  void initState() {
    super.initState();
    _loadSenderProfile();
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

  Future<void> _loadSenderProfile() async {
    if (currentUserId.isEmpty) return;
    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .get();
      final data = doc.data();
      if (data != null) {
        _cachedSenderName = data['name']?.toString();
        _cachedSenderImg = data['profilePic']?.toString();
      }
    } catch (_) {}
  }

  Future<void> _sendMessageLogic(String content, String type) async {
    if (_cachedSenderName == null) {
      await _loadSenderProfile();
    }

    await _chatService.sendMessage(
      chatId: widget.chatId,
      senderId: currentUserId,
      receiverId: widget.otherUserId,
      content: content,
      type: type,
      senderName: _cachedSenderName ?? FirebaseAuth.instance.currentUser?.displayName,
      senderImg: _cachedSenderImg ?? FirebaseAuth.instance.currentUser?.photoURL,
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
    
    final t = context.folio;

    return Scaffold(
        backgroundColor: t.bgCanvas,
        extendBodyBehindAppBar: false,
        appBar: _isSelectionMode
            ? _buildSelectionAppBar(l10n)
            : _buildNormalAppBar(context),
        body: Container(
          color: t.bgCanvas,
          child: Column(
            children: [
              Expanded(child: _buildMessageList()),
              if (_isUploading)
                LinearProgressIndicator(
                  color: t.signalCoral,
                  backgroundColor: t.surfaceElevated,
                ),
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
    final t = context.folio;
    return AppBar(
      backgroundColor: t.contrastBlock,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      iconTheme: IconThemeData(color: t.contrastInk),
      title: Text(
        '${_selectedMessages.length} ${l10n.selected}',
        style: FolioTypography.display(color: t.contrastInk, fontSize: 18),
      ),
      leading: IconButton(
        icon: Icon(Icons.close_rounded, color: t.contrastInk),
        onPressed: () => setState(() {
          _isSelectionMode = false;
          _selectedMessages.clear();
        }),
      ),
      actions: [
        IconButton(
          icon: Icon(Icons.delete_outline_rounded, color: t.signalCoral),
          onPressed: _deleteSelectedMessages,
        ),
      ],
    );
  }

  AppBar _buildNormalAppBar(BuildContext context) {
    final t = context.folio;
    return AppBar(
      backgroundColor: t.surfaceCard,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      toolbarHeight: 62,
      leadingWidth: 64,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: FolioMetrics.hairline, color: t.borderSubtle),
      ),
      leading: Padding(
        padding: const EdgeInsets.only(left: 12),
        child: Center(
          child: FolioIconButton(
            icon: Icons.arrow_back_rounded,
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
      title: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (c) => PublicProfileScreen(userId: widget.otherUserId),
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: t.signalCoral, width: 1.5),
              ),
              child: CodexAvatar(
                imageUrl: widget.otherUserImg,
                name: widget.otherUserName,
                radius: 17,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.otherUserName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: FolioTypography.body(
                      color: t.inkPrimary,
                      fontSize: 15.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  StreamBuilder<DocumentSnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection('chats')
                        .doc(widget.chatId)
                        .snapshots(),
                    builder: (context, snapshot) {
                      final l10n = AppLocalizations.of(context)!;
                      final data = snapshot.data?.data() as Map<String, dynamic>?;
                      final typingUsers = data?['typingUsers'] as List? ?? [];
                      if (typingUsers.contains(widget.otherUserId)) {
                        return Text(
                          l10n.typing,
                          style: FolioTypography.mono(
                            color: t.petrolTeal,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        );
                      }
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
          icon: Icon(Icons.more_horiz_rounded, color: t.inkPrimary),
          color: t.surfaceCard,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
            side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
          ),
          itemBuilder: (ctx) => [
            PopupMenuItem(
              value: 'block',
              child: Text(
                _isBlocked
                    ? AppLocalizations.of(context)!.unblockUser
                    : AppLocalizations.of(context)!.blockUser,
                style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
              ),
            ),
            PopupMenuItem(
              value: 'report',
              child: Text(
                AppLocalizations.of(context)!.reportUser,
                style: FolioTypography.body(color: t.statusDanger, fontSize: 14),
              ),
            ),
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
            final t = context.folio;
            if (messages.isEmpty && !_isInitialized) {
              return const SingleChildScrollView(child: NotificationListSkeleton(count: 6));
            }
            if (messages.isEmpty) {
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
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: t.signalCoral.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: t.signalCoral.withValues(alpha: 0.25),
                            ),
                          ),
                          child: Icon(
                            Icons.forum_outlined,
                            size: 28,
                            color: t.signalCoral,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          widget.otherUserName,
                          style: FolioTypography.display(
                            color: t.inkPrimary,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l10n.startChatConversation,
                          textAlign: TextAlign.center,
                          style: FolioTypography.body(
                            color: t.inkSecondary,
                            fontSize: 14,
                            height: 1.4,
                          ),
                        ),
                      ],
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
              padding: const EdgeInsets.symmetric(vertical: 10),
              physics: const BouncingScrollPhysics(),
              cacheExtent: 1500, // Optimize scrolling performance for heavy chat bubbles
              itemCount: listItems.length,
              itemBuilder: (context, index) {
                final item = listItems[index];

                if (item is DateTime) {
                  final String dateStr = _formatHeaderDate(item);
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: FolioMonoBadge(
                        label: dateStr,
                        backgroundColor: t.surfaceCard,
                        textColor: t.inkSecondary,
                        borderColor: t.borderSubtle,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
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
    final t = context.folio;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        color: t.statusDanger.withValues(alpha: 0.1),
        border: Border(
          top: BorderSide(
            color: t.statusDanger.withValues(alpha: 0.35),
            width: FolioMetrics.hairline,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.lock_outline_rounded, color: t.statusDanger, size: 18),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                l10n.cantMessage,
                style: FolioTypography.body(
                  color: t.statusDanger,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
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
          borderRadius: BorderRadius.circular(14),
          child: CodexCachedImage(
            imageUrl: imageUrl,
            width: 200,
            height: 160,
            fit: BoxFit.cover,
          ),
        ),
      );

  void _showMessageOptions(
      String messageId, String content, bool isMe, Map<String, dynamic> data) {
    if (_isSelectionMode) return;
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(FolioMetrics.outerRadius),
          ),
          border: Border.all(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: t.borderSubtle,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 10),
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
                    Navigator.pop(ctx);
                    _replyToMessage(data, messageId);
                  },
                ),
                if (isMe && data['type'] != 'image')
                  ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                    leading: Icon(Icons.edit_outlined, color: t.petrolTeal),
                    title: Text(
                      l10n.edit,
                      style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                    ),
                    onTap: () {
                      Navigator.pop(ctx);
                      _startEditing(messageId, content);
                    },
                  ),
                if (isMe)
                  ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                    leading: Icon(Icons.delete_outline_rounded, color: t.statusDanger),
                    title: Text(
                      l10n.delete,
                      style: FolioTypography.body(color: t.statusDanger, fontSize: 15, fontWeight: FontWeight.w600),
                    ),
                    onTap: () {
                      Navigator.pop(ctx);
                      _chatService.deleteMessage(
                          widget.chatId, messageId, l10n.messageDeleted);
                    },
                  ),
                ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  ),
                  leading: Icon(Icons.select_all_rounded, color: t.inkSecondary),
                  title: Text(
                    l10n.select,
                    style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    setState(() {
                      _isSelectionMode = true;
                      _selectedMessages.add(messageId);
                    });
                  },
                ),
                ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  ),
                  leading: Icon(Icons.copy_rounded, color: t.inkSecondary),
                  title: Text(
                    l10n.copy,
                    style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                  onTap: () {
                    Clipboard.setData(ClipboardData(text: content));
                    Navigator.pop(ctx);
                  },
                ),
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
    final t = context.folio;
    final reportController = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        title: Text(
          l10n.reportUser,
          style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
        ),
        content: TextField(
          controller: reportController,
          style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
          decoration: InputDecoration(
            hintText: l10n.reason,
            hintStyle: FolioTypography.body(color: t.inkMuted, fontSize: 14),
            filled: true,
            fillColor: t.surfaceElevated,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
              borderSide: BorderSide(color: t.borderSubtle),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
              borderSide: BorderSide(color: t.borderSubtle),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              l10n.cancel,
              style: FolioTypography.body(color: t.inkSecondary, fontWeight: FontWeight.w600),
            ),
          ),
          FolioTactileButton(
            label: l10n.send,
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            onPressed: () async {
              Navigator.pop(ctx);
              if (reportController.text.isNotEmpty) {
                await _discussionService.reportUser(
                    widget.otherUserId, reportController.text);
              }
              if (mounted) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(l10n.reportSent)));
              }
            },
          ),
        ],
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) => reportController.dispose());
    });
  }
}
