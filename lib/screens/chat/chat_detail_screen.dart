import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:photo_view/photo_view.dart';
import 'package:record/record.dart';
import 'package:share_plus/share_plus.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/models/chat_message.dart';
import 'package:codex_app/models/chat_summary.dart';
import '../../services/chat_service.dart';
import '../../services/discussion_service.dart';
import '../../services/message_cache_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../../utils/image_operation_helper.dart';
import '../../widgets/chat/gradient_chat_bubble.dart';
import '../../widgets/chat/glass_message_input.dart';
import '../../widgets/common/codex_cached_image.dart';
import '../../widgets/mobile/folio_bento.dart';
import '../../widgets/mobile/folio_buttons.dart';
import '../../widgets/skeleton/skeleton_loaders.dart';
import '../public_profile_screen.dart';
import '../story_detail_screen.dart';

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
  static const List<String> _quickEmojis = ['❤️', '😂', '😮', '😢', '🔥', '👍'];
  static const int _pageSize = 30;

  final TextEditingController _messageController = TextEditingController();
  final TextEditingController _searchController = TextEditingController();
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? '';
  final ScrollController _scrollController = ScrollController();
  final ChatService _chatService = ChatService();
  final DiscussionService _discussionService = DiscussionService();
  final ImageOperationHelper _imageHelper = ImageOperationHelper();
  final MessageCacheService _cacheService = MessageCacheService.instance;
  final AudioRecorder _audioRecorder = AudioRecorder();

  bool _isUploading = false;
  bool _isBlocked = false;
  String? _restrictionCode;
  bool _isLoadingBlockStatus = true;

  // Throttled typing indicator (98% fewer Firestore ops!)
  Timer? _typingTimer;
  bool _isTypingActive = false;

  // Reply / Edit / Multi-select
  Map<String, dynamic>? _replyMessage;
  bool _isEditing = false;
  String? _editingMessageId;
  bool _isSelectionMode = false;
  final List<String> _selectedMessages = [];

  // True cursor pagination state
  StreamSubscription<QuerySnapshot>? _messageSubscription;
  StreamSubscription<DocumentSnapshot>? _chatDocSub;
  DocumentSnapshot? _oldestLiveDoc;
  DocumentSnapshot? _olderCursorDoc;
  final List<ChatMessage> _olderMessages = [];
  final Map<String, ChatMessage> _optimisticPending = {};
  bool _isLoadingMore = false;
  bool _hasMoreHistory = true;
  bool _isInitialized = false;

  // Chat metadata (typing, request status, mute, pin, soft-delete watermark)
  ChatSummary? _chatSummary;
  bool _otherIsTyping = false;
  DateTime? _deletedBeforeAt;

  // Cached sender profile (zero double reads!)
  String? _cachedSenderName;
  String? _cachedSenderImg;
  bool? _cachedSenderVerified;

  // Scroll-to-bottom & jump-to-replied highlight
  bool _showScrollToBottom = false;
  int _unseenWhileScrolledUp = 0;
  String? _lastSeenNewestId;
  String? _highlightedMessageId;
  Timer? _highlightTimer;
  final Map<String, GlobalKey> _messageKeys = {};

  // In-chat search with match counter & next/prev navigation
  bool _isSearching = false;
  String _searchQuery = '';
  int _activeSearchMatchIdx = 0;

  // Voice recording state
  bool _isRecording = false;
  int _recordingSeconds = 0;
  Timer? _recordTimer;
  Timer? _ampTimer;
  String? _activeRecordingPath;
  final List<double> _recordedWaveform = [];

  final ValueNotifier<double> _dragOffset = ValueNotifier<double>(0.0);
  static const double _maxRevealWidth = 90.0;
  final ValueNotifier<List<ChatMessage>> _messagesNotifier = ValueNotifier([]);

  List<ChatMessage> _latestLiveMessages = [];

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
    final cached = await _cacheService.getCachedMessages(widget.chatId);
    if (mounted && cached.isNotEmpty) {
      _messagesNotifier.value =
          cached.where((m) => !m.isHiddenFor(currentUserId)).toList();
    }
    await _initializeChat();
    if (mounted) setState(() => _isInitialized = true);
  }

  Future<void> _initializeChat() async {
    try {
      await _chatService.ensureChatExists(
        widget.chatId,
        currentUserId,
        widget.otherUserId,
        currentUserName: _cachedSenderName,
        currentUserImg: _cachedSenderImg,
        currentUserVerified: _cachedSenderVerified,
        otherUserName: widget.otherUserName,
        otherUserImg: widget.otherUserImg,
      );
    } on ChatRestrictedException catch (e) {
      if (mounted) {
        setState(() {
          _restrictionCode = e.code;
          _isBlocked = e.code == 'blocked';
          _isLoadingBlockStatus = false;
        });
      }
      return;
    } catch (_) {}

    _checkBlockStatus();

    // Listen to chat document ONCE for typing, requestStatus, mute, pin, deletedAtMap
    _chatDocSub = FirebaseFirestore.instance
        .collection('chats')
        .doc(widget.chatId)
        .snapshots()
        .listen((snap) {
      if (!snap.exists || !mounted) return;
      final rawData = snap.data() as Map<String, dynamic>;
      final summary = ChatSummary.fromFirestore(snap.id, rawData);
      DateTime? deletedBefore;
      final rawDeletedAt = rawData['deletedAtMap'];
      if (rawDeletedAt is Map && rawDeletedAt[currentUserId] != null) {
        final v = rawDeletedAt[currentUserId];
        if (v is Timestamp) {
          deletedBefore = v.toDate();
        } else if (v is int) {
          deletedBefore = DateTime.fromMillisecondsSinceEpoch(v);
        }
      }
      final bool watermarkChanged = _deletedBeforeAt != deletedBefore;
      final isReq = summary.isPendingRequestFor(currentUserId);
      setState(() {
        _chatSummary = summary;
        _otherIsTyping = summary.isOtherTyping(currentUserId);
        _deletedBeforeAt = deletedBefore;
      });
      if (watermarkChanged) {
        _publishMergedMessages();
      }
      if (!isReq && summary.unreadFor(currentUserId) > 0) {
        _chatService.markMessagesAsRead(widget.chatId, currentUserId);
      }
    });

    // Listen ONLY to newest _pageSize messages
    _messageSubscription = _chatService
        .streamMessages(widget.chatId, limit: _pageSize)
        .listen((snapshot) {
      final liveMsgs = snapshot.docs.map((doc) {
        final parsed = ChatMessage.fromFirestore(
            doc.id, doc.data() as Map<String, dynamic>);
        final rawData = doc.data() as Map<String, dynamic>;
        final bool pendingServer =
            doc.metadata.hasPendingWrites && rawData['timestamp'] == null;
        return parsed.copyWith(
          localStatus: pendingServer ? 'sending' : 'delivered',
        );
      }).toList();

      if (snapshot.docs.isNotEmpty) {
        _oldestLiveDoc = snapshot.docs.last;
        if (snapshot.docs.length < _pageSize && _olderMessages.isEmpty) {
          _hasMoreHistory = false;
        }
      } else {
        _hasMoreHistory = false;
      }

      // Reconcile optimistic messages that are now persisted
      for (final m in liveMsgs) {
        _optimisticPending.remove(m.id);
      }

      // Track unseen messages while scrolled up
      if (liveMsgs.isNotEmpty) {
        final newestId = liveMsgs.first.id;
        if (_lastSeenNewestId != null &&
            newestId != _lastSeenNewestId &&
            _showScrollToBottom &&
            liveMsgs.first.senderId != currentUserId) {
          if (mounted) setState(() => _unseenWhileScrolledUp += 1);
        }
        _lastSeenNewestId = newestId;
      }

      _latestLiveMessages = liveMsgs;
      _cacheService.saveMessages(widget.chatId, liveMsgs);
      _publishMergedMessages();

      // Mark read only if NOT a pending message request
      final isPendingReq =
          _chatSummary?.isPendingRequestFor(currentUserId) ?? false;
      if (!isPendingReq &&
          snapshot.docs.any((d) {
            final map = d.data() as Map<String, dynamic>;
            return map['receiverId'] == currentUserId && map['isRead'] != true;
          })) {
        _chatService.markMessagesAsRead(widget.chatId, currentUserId);
      }
    });
  }

  bool _isVisibleAfterDeleteWatermark(ChatMessage m) {
    if (m.isHiddenFor(currentUserId)) return false;
    if (_deletedBeforeAt != null && !m.timestamp.isAfter(_deletedBeforeAt!)) {
      return false;
    }
    return true;
  }

  void _publishMergedMessages() {
    final seenIds = <String>{};
    final merged = <ChatMessage>[];

    // 1. Optimistic pending/failed messages (newest)
    final pendingList = _optimisticPending.values.toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
    for (final m in pendingList) {
      if (_isVisibleAfterDeleteWatermark(m) && seenIds.add(m.id)) {
        merged.add(m);
      }
    }
    // 2. Live newest page
    for (final m in _latestLiveMessages) {
      if (_isVisibleAfterDeleteWatermark(m) && seenIds.add(m.id)) {
        merged.add(m);
      }
    }
    // 3. Cursor-paginated older history
    for (final m in _olderMessages) {
      if (_isVisibleAfterDeleteWatermark(m) && seenIds.add(m.id)) {
        merged.add(m);
      }
    }

    if (mounted) {
      _messagesNotifier.value = merged;
    }
  }

  @override
  void dispose() {
    _messageController.dispose();
    _searchController.dispose();
    _scrollController.dispose();
    _typingTimer?.cancel();
    _highlightTimer?.cancel();
    _recordTimer?.cancel();
    _ampTimer?.cancel();
    if (_activeRecordingPath != null) {
      final leftover = _activeRecordingPath;
      _activeRecordingPath = null;
      GlassMessageInput.cleanupTempVoiceFile(leftover);
    }
    _audioRecorder.dispose();
    _messageSubscription?.cancel();
    _chatDocSub?.cancel();
    _messagesNotifier.dispose();
    _dragOffset.dispose();
    if (_isTypingActive) {
      _chatService.setTypingStatus(widget.chatId, currentUserId, false);
    }
    super.dispose();
  }

  /// Throttled typing indicator: writes ONCE on start, ONCE after 3.5s idle.
  void _onTextChanged(String text) {
    final hasText = text.trim().isNotEmpty;
    if (!hasText) {
      _stopTypingNow();
      return;
    }
    if (!_isTypingActive) {
      _isTypingActive = true;
      _chatService.setTypingStatus(widget.chatId, currentUserId, true);
    }
    _typingTimer?.cancel();
    _typingTimer = Timer(const Duration(milliseconds: 3500), _stopTypingNow);
  }

  void _stopTypingNow() {
    _typingTimer?.cancel();
    if (_isTypingActive) {
      _isTypingActive = false;
      _chatService.setTypingStatus(widget.chatId, currentUserId, false);
    }
  }

  void _scrollListener() {
    if (!_scrollController.hasClients) return;
    final pixels = _scrollController.position.pixels;
    final maxExtent = _scrollController.position.maxScrollExtent;

    final shouldShowJump = pixels > 260;
    if (shouldShowJump != _showScrollToBottom) {
      setState(() {
        _showScrollToBottom = shouldShowJump;
        if (!shouldShowJump) _unseenWhileScrolledUp = 0;
      });
    }

    if (pixels >= maxExtent - 180 && !_isLoadingMore && _hasMoreHistory) {
      _loadOlderMessages();
    }
  }

  Future<void> _loadOlderMessages() async {
    final cursor = _olderCursorDoc ?? _oldestLiveDoc;
    if (_isLoadingMore || !_hasMoreHistory || cursor == null) return;
    setState(() => _isLoadingMore = true);
    try {
      final snap = await _chatService.fetchOlderMessages(
        widget.chatId,
        startAfterDoc: cursor,
        limit: _pageSize,
      );
      if (snap.docs.isEmpty) {
        _hasMoreHistory = false;
      } else {
        _olderCursorDoc = snap.docs.last;
        if (snap.docs.length < _pageSize) _hasMoreHistory = false;
        final batch = snap.docs
            .map((doc) => ChatMessage.fromFirestore(
                doc.id, doc.data() as Map<String, dynamic>))
            .toList();
        _olderMessages.addAll(batch);
        _publishMergedMessages();
      }
    } catch (e) {
      debugPrint('fetchOlderMessages error: $e');
    } finally {
      if (mounted) setState(() => _isLoadingMore = false);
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
    } catch (_) {
      if (mounted) setState(() => _isLoadingBlockStatus = false);
    }
  }

  Future<void> _loadSenderProfile() async {
    if (currentUserId.isEmpty) return;
    try {
      final data = await ChatService.getCachedUserProfile(currentUserId);
      if (data != null) {
        _cachedSenderName =
            data['name']?.toString() ?? data['username']?.toString();
        _cachedSenderImg = data['profilePic']?.toString();
        _cachedSenderVerified = data['isVerified'] == true;
      }
    } catch (_) {}
  }

  String _restrictionMessage(String code, AppLocalizations l10n) {
    if (code == 'minor_unsafe_contact') {
      return l10n.chatV2MinorUnsafeContactNotice;
    }
    if (code == 'blocked') return l10n.cantMessage;
    return l10n.chatV2MinorWallNotice;
  }

  Future<void> _sendMessage() async {
    final content = _messageController.text.trim();
    if (content.isEmpty || _isBlocked || _restrictionCode != null) return;

    _messageController.clear();
    _stopTypingNow();

    if (_isEditing && _editingMessageId != null) {
      final editId = _editingMessageId!;
      setState(() {
        _isEditing = false;
        _editingMessageId = null;
      });
      await _chatService.updateMessage(widget.chatId, editId, content);
      return;
    }

    final replySnapshot = _replyMessage;
    setState(() => _replyMessage = null);

    await _dispatchRichMessage(
      type: 'text',
      content: content,
      replyTo: replySnapshot,
    );
  }

  Future<void> _dispatchRichMessage({
    required String type,
    required String content,
    Map<String, dynamic>? replyTo,
    String? caption,
    String? audioUrl,
    int? audioDurationMs,
    List<double>? waveform,
    String? storyId,
    String? storyTitle,
    String? storyCover,
    String? storyAuthor,
    String? quoteText,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    if (_cachedSenderName == null) {
      await _loadSenderProfile();
    }

    final tempId = _chatService.generateMessageId(widget.chatId);
    final optimistic = ChatMessage(
      id: tempId,
      senderId: currentUserId,
      receiverId: widget.otherUserId,
      content: content,
      timestamp: DateTime.now(),
      type: type,
      isRead: false,
      replyTo: replyTo,
      caption: caption,
      audioUrl: audioUrl,
      audioDurationMs: audioDurationMs,
      waveform: waveform ?? const [],
      storyId: storyId,
      storyTitle: storyTitle,
      storyCover: storyCover,
      storyAuthor: storyAuthor,
      quoteText: quoteText,
      localStatus: 'sending',
    );

    _optimisticPending[tempId] = optimistic;
    _publishMergedMessages();
    _scrollToBottom();

    final bool autoAccept =
        _chatSummary?.isPendingRequestFor(currentUserId) ?? false;

    try {
      await _chatService.sendMessage(
        chatId: widget.chatId,
        senderId: currentUserId,
        receiverId: widget.otherUserId,
        content: content,
        type: type,
        replyTo: replyTo,
        caption: caption,
        audioUrl: audioUrl,
        audioDurationMs: audioDurationMs,
        waveform: waveform,
        storyId: storyId,
        storyTitle: storyTitle,
        storyCover: storyCover,
        storyAuthor: storyAuthor,
        quoteText: quoteText,
        senderName:
            _cachedSenderName ?? FirebaseAuth.instance.currentUser?.displayName,
        senderImg:
            _cachedSenderImg ?? FirebaseAuth.instance.currentUser?.photoURL,
        senderVerified: _cachedSenderVerified,
        receiverName: widget.otherUserName,
        receiverImg: widget.otherUserImg,
        customMessageId: tempId,
        autoAcceptRequest: autoAccept,
      );
    } on ChatRestrictedException catch (e) {
      _optimisticPending.remove(tempId);
      _publishMergedMessages();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(_restrictionMessage(e.code, l10n))),
        );
      }
    } catch (e) {
      _optimisticPending[tempId] = optimistic.copyWith(localStatus: 'failed');
      _publishMergedMessages();
    }
  }

  Future<void> _retryFailedMessage(ChatMessage failedMsg) async {
    _optimisticPending.remove(failedMsg.id);
    _publishMergedMessages();
    await _dispatchRichMessage(
      type: failedMsg.type,
      content: failedMsg.content,
      replyTo: failedMsg.replyTo,
      caption: failedMsg.caption,
      audioUrl: failedMsg.audioUrl,
      audioDurationMs: failedMsg.audioDurationMs,
      waveform: failedMsg.waveform.isNotEmpty ? failedMsg.waveform : null,
      storyId: failedMsg.storyId,
      storyTitle: failedMsg.storyTitle,
      storyCover: failedMsg.storyCover,
      storyAuthor: failedMsg.storyAuthor,
      quoteText: failedMsg.quoteText,
    );
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
      );
    }
  }

  List<String> _computeSearchMatches(List<ChatMessage> allMessages) {
    final needle = _searchQuery.trim().toLowerCase();
    if (needle.isEmpty) return const [];
    final ids = <String>[];
    for (final m in allMessages) {
      if (m.isDeleted) continue;
      if (m.content.toLowerCase().contains(needle) ||
          (m.caption?.toLowerCase().contains(needle) ?? false) ||
          (m.storyTitle?.toLowerCase().contains(needle) ?? false) ||
          (m.quoteText?.toLowerCase().contains(needle) ?? false)) {
        ids.add(m.id);
      }
    }
    return ids;
  }

  void _stepSearchMatch(int delta) {
    final matches = _computeSearchMatches(_messagesNotifier.value);
    if (matches.isEmpty) return;
    final nextIdx =
        (_activeSearchMatchIdx + delta + matches.length) % matches.length;
    setState(() => _activeSearchMatchIdx = nextIdx);
    _jumpToMessage(matches[nextIdx]);
  }

  void _jumpToMessage(String targetId) {
    final key = _messageKeys[targetId];
    if (key?.currentContext != null) {
      Scrollable.ensureVisible(
        key!.currentContext!,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOutCubic,
        alignment: 0.45,
      );
    } else if (_scrollController.hasClients) {
      final list = _messagesNotifier.value;
      final msgIndex = list.indexWhere((m) => m.id == targetId);
      if (msgIndex >= 0) {
        final approxOffset = (msgIndex * 78.0)
            .clamp(0.0, _scrollController.position.maxScrollExtent);
        _scrollController
            .animateTo(
          approxOffset,
          duration: const Duration(milliseconds: 320),
          curve: Curves.easeOutCubic,
        )
            .then((_) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            final resolvedKey = _messageKeys[targetId];
            if (resolvedKey?.currentContext != null && mounted) {
              Scrollable.ensureVisible(
                resolvedKey!.currentContext!,
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                alignment: 0.45,
              );
            }
          });
        });
      }
    }
    setState(() => _highlightedMessageId = targetId);
    _highlightTimer?.cancel();
    _highlightTimer = Timer(const Duration(milliseconds: 1600), () {
      if (mounted) setState(() => _highlightedMessageId = null);
    });
  }

  // --- Photo picker with Caption preview ---
  Future<void> _pickAndSendImage() async {
    if (_isBlocked || _restrictionCode != null) return;
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    try {
      final file = await _imageHelper.pickImage();
      if (file == null || !mounted) return;

      final captionController = TextEditingController();
      final bool? confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: t.surfaceCard,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
            side: BorderSide(color: t.borderSubtle),
          ),
          contentPadding: const EdgeInsets.all(14),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.file(
                  file,
                  height: 230,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: captionController,
                style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
                decoration: InputDecoration(
                  hintText: l10n.chatV2CaptionHint,
                  hintStyle:
                      FolioTypography.body(color: t.inkMuted, fontSize: 14),
                  filled: true,
                  fillColor: t.surfaceElevated,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: t.borderSubtle),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.cancel,
                  style: FolioTypography.body(color: t.inkSecondary)),
            ),
            FolioTactileButton(
              label: l10n.send,
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              onPressed: () => Navigator.pop(ctx, true),
            ),
          ],
        ),
      );

      final captionText = captionController.text.trim();
      captionController.dispose();
      if (confirmed != true || !mounted) return;

      setState(() => _isUploading = true);
      final url = await _imageHelper.uploadImage(
        imageFile: file,
        folderName: 'chat_images/${widget.chatId}',
      );
      if (url != null) {
        await _dispatchRichMessage(
          type: 'image',
          content: url,
          caption: captionText.isNotEmpty ? captionText : null,
          replyTo: _replyMessage,
        );
        if (mounted) setState(() => _replyMessage = null);
      }
    } catch (_) {
    } finally {
      if (mounted) setState(() => _isUploading = false);
    }
  }

  Future<void> _sendImageMessageFromUrl(String url) async {
    await _dispatchRichMessage(type: 'image', content: url);
  }

  // --- Voice note recording ---
  Future<void> _startVoiceRecording() async {
    if (_isBlocked || _restrictionCode != null || _isRecording) return;
    final l10n = AppLocalizations.of(context)!;

    try {
      final hasPerm = await _audioRecorder.hasPermission();
      if (!hasPerm) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.chatV2VoicePermissionDenied)),
          );
        }
        return;
      }

      final tempDir = await getTemporaryDirectory();
      final path =
          '${tempDir.path}/codex_voice_${DateTime.now().millisecondsSinceEpoch}.m4a';
      _activeRecordingPath = path;
      await _audioRecorder.start(
        const RecordConfig(
          encoder: AudioEncoder.aacLc,
          bitRate: 64000,
          sampleRate: 44100,
        ),
        path: path,
      );

      HapticFeedback.mediumImpact();
      _recordedWaveform.clear();
      setState(() {
        _isRecording = true;
        _recordingSeconds = 0;
      });

      _recordTimer?.cancel();
      _recordTimer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!mounted) return;
        setState(() => _recordingSeconds += 1);
        if (_recordingSeconds >= 180) {
          _stopAndSendVoice();
        }
      });

      _ampTimer?.cancel();
      _ampTimer = Timer.periodic(const Duration(milliseconds: 160), (_) async {
        if (!_isRecording) return;
        try {
          final amp = await _audioRecorder.getAmplitude();
          // Normalize dBFS (-55..0) -> (0.12..1.0)
          final norm = ((amp.current + 55.0) / 55.0).clamp(0.12, 1.0);
          if (mounted) {
            setState(() {
              _recordedWaveform.add(norm);
              if (_recordedWaveform.length > 64) {
                _recordedWaveform.removeAt(0);
              }
            });
          }
        } catch (_) {}
      });
    } catch (e) {
      final failedPath = _activeRecordingPath;
      _activeRecordingPath = null;
      await GlassMessageInput.cleanupTempVoiceFile(failedPath);
      debugPrint('Voice start error: $e');
    }
  }

  Future<void> _cancelVoiceRecording() async {
    _recordTimer?.cancel();
    _ampTimer?.cancel();
    final pathToClean = _activeRecordingPath;
    _activeRecordingPath = null;
    try {
      await _audioRecorder.cancel();
    } catch (_) {}
    await GlassMessageInput.cleanupTempVoiceFile(pathToClean);
    if (mounted) {
      setState(() {
        _isRecording = false;
        _recordingSeconds = 0;
        _recordedWaveform.clear();
      });
    }
  }

  Future<void> _stopAndSendVoice() async {
    if (!_isRecording) return;
    _recordTimer?.cancel();
    _ampTimer?.cancel();
    final durationMs = (_recordingSeconds * 1000).clamp(1000, 180000);
    final waveSnapshot = _downsampleWaveform(_recordedWaveform, 26);
    final trackedPath = _activeRecordingPath;
    _activeRecordingPath = null;

    setState(() {
      _isRecording = false;
      _recordingSeconds = 0;
      _isUploading = true;
    });

    String? stoppedPath;
    try {
      stoppedPath = await _audioRecorder.stop();
      final effectivePath =
          (stoppedPath != null && stoppedPath.isNotEmpty)
              ? stoppedPath
              : trackedPath;
      if (effectivePath != null && effectivePath.isNotEmpty) {
        final audioUrl = await _chatService.uploadVoiceNote(
          chatId: widget.chatId,
          senderId: currentUserId,
          filePath: effectivePath,
        );
        await _dispatchRichMessage(
          type: 'audio',
          content: audioUrl,
          audioUrl: audioUrl,
          audioDurationMs: durationMs,
          waveform: waveSnapshot,
          replyTo: _replyMessage,
        );
        if (mounted) setState(() => _replyMessage = null);
      }
    } catch (e) {
      debugPrint('Voice send error: $e');
    } finally {
      await GlassMessageInput.cleanupTempVoiceFile(stoppedPath);
      if (trackedPath != null && trackedPath != stoppedPath) {
        await GlassMessageInput.cleanupTempVoiceFile(trackedPath);
      }
      if (mounted) setState(() => _isUploading = false);
    }
  }

  List<double> _downsampleWaveform(List<double> input, int targetCount) {
    if (input.isEmpty) {
      return List<double>.generate(
          targetCount, (i) => 0.25 + ((i * 7) % 10) * 0.06);
    }
    if (input.length <= targetCount) return List<double>.from(input);
    final step = input.length / targetCount;
    return List<double>.generate(
      targetCount,
      (i) => input[(i * step).floor().clamp(0, input.length - 1)],
    );
  }

  // --- Codex Attachment Sheet (Photo, Share Story, Share Quote) ---
  void _showAttachmentSheet() {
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
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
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
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _attachmentTile(
                      t: t,
                      icon: Icons.photo_library_outlined,
                      label: l10n.photoMessage,
                      color: t.signalCoral,
                      onTap: () {
                        Navigator.pop(ctx);
                        _pickAndSendImage();
                      },
                    ),
                    _attachmentTile(
                      t: t,
                      icon: Icons.auto_stories_outlined,
                      label: l10n.chatV2ShareStory,
                      color: t.petrolTeal,
                      onTap: () {
                        Navigator.pop(ctx);
                        _openStoryPickerSheet();
                      },
                    ),
                    _attachmentTile(
                      t: t,
                      icon: Icons.format_quote_rounded,
                      label: l10n.chatV2ShareQuote,
                      color: const Color(0xFFEA580C),
                      onTap: () {
                        Navigator.pop(ctx);
                        _openQuoteDialog();
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _attachmentTile({
    required FolioTokens t,
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: color.withValues(alpha: 0.35)),
            ),
            child: Icon(icon, color: color, size: 26),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: FolioTypography.body(
              color: t.inkPrimary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  void _openStoryPickerSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _StoryPickerBottomSheet(
        currentUserId: currentUserId,
        onSelectStory: (story) {
          Navigator.pop(ctx);
          _dispatchRichMessage(
            type: 'story',
            content: story.title,
            storyId: story.id,
            storyTitle: story.title,
            storyCover: story.cover,
            storyAuthor: story.authorName,
          );
        },
      ),
    );
  }

  void _openQuoteDialog() {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final quoteCtrl = TextEditingController();
    final sourceCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle),
        ),
        title: Text(
          l10n.chatV2ShareQuote,
          style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: quoteCtrl,
              maxLines: 4,
              style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
              decoration: InputDecoration(
                hintText: l10n.chatV2QuoteHint,
                hintStyle:
                    FolioTypography.body(color: t.inkMuted, fontSize: 13.5),
                filled: true,
                fillColor: t.surfaceElevated,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: t.borderSubtle),
                ),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: sourceCtrl,
              style: FolioTypography.body(color: t.inkPrimary, fontSize: 13.5),
              decoration: InputDecoration(
                hintText: l10n.chatBubbleStory,
                hintStyle:
                    FolioTypography.body(color: t.inkMuted, fontSize: 13),
                filled: true,
                fillColor: t.surfaceElevated,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: t.borderSubtle),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel,
                style: FolioTypography.body(color: t.inkSecondary)),
          ),
          FolioTactileButton(
            label: l10n.send,
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            onPressed: () {
              final q = quoteCtrl.text.trim();
              final s = sourceCtrl.text.trim();
              Navigator.pop(ctx);
              if (q.isNotEmpty) {
                _dispatchRichMessage(
                  type: 'quote',
                  content: q,
                  quoteText: q,
                  storyTitle: s.isNotEmpty ? s : null,
                );
              }
            },
          ),
        ],
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        quoteCtrl.dispose();
        sourceCtrl.dispose();
      });
    });
  }

  // --- Chat Info Sheet (Profile, Mute/Pin, Shared Media & Stories, Block/Report) ---
  void _showChatInfoSheet() {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final allMsgs = _messagesNotifier.value;
    final mediaMsgs = allMsgs
        .where((m) =>
            !m.isDeleted &&
            (m.type == 'image' || m.type == 'story' || m.type == 'quote'))
        .toList();

    final isPinned = _chatSummary?.isPinnedBy(currentUserId) ?? false;
    final isMuted = _chatSummary?.isMutedBy(currentUserId) ?? false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        height: MediaQuery.of(context).size.height * 0.72,
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(FolioMetrics.outerRadius),
          ),
          border: Border.all(color: t.borderSubtle),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 10),
              Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: t.borderSubtle,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
                child: Column(
                  children: [
                    CodexAvatar(
                      imageUrl: widget.otherUserImg,
                      name: widget.otherUserName,
                      radius: 34,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      widget.otherUserName,
                      style: FolioTypography.display(
                        color: t.inkPrimary,
                        fontSize: 19,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _infoQuickBtn(
                          t: t,
                          icon: Icons.person_outline_rounded,
                          label: l10n.chatV2ChatInfo,
                          onTap: () {
                            Navigator.pop(ctx);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => PublicProfileScreen(
                                    userId: widget.otherUserId),
                              ),
                            );
                          },
                        ),
                        _infoQuickBtn(
                          t: t,
                          icon: isPinned
                              ? Icons.push_pin_rounded
                              : Icons.push_pin_outlined,
                          label: isPinned
                              ? l10n.chatV2UnpinChat
                              : l10n.chatV2PinChat,
                          active: isPinned,
                          onTap: () {
                            Navigator.pop(ctx);
                            _chatService.togglePinChat(
                                widget.chatId, currentUserId, !isPinned);
                          },
                        ),
                        _infoQuickBtn(
                          t: t,
                          icon: isMuted
                              ? Icons.notifications_off_rounded
                              : Icons.notifications_none_rounded,
                          label: isMuted
                              ? l10n.chatV2UnmuteChat
                              : l10n.chatV2MuteChat,
                          active: isMuted,
                          onTap: () {
                            Navigator.pop(ctx);
                            _chatService.toggleMuteChat(
                                widget.chatId, currentUserId, !isMuted);
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Divider(height: 1, color: t.borderSubtle),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    l10n.chatV2SharedMedia,
                    style: FolioTypography.mono(
                      color: t.inkSecondary,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: mediaMsgs.isEmpty
                    ? Center(
                        child: Text(
                          l10n.chatV2NoSharedMedia,
                          style: FolioTypography.body(
                            color: t.inkMuted,
                            fontSize: 13.5,
                          ),
                        ),
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                        ),
                        itemCount: mediaMsgs.length,
                        itemBuilder: (_, idx) {
                          final m = mediaMsgs[idx];
                          if (m.type == 'image') {
                            return GestureDetector(
                              onTap: () => _openFullscreenImage(m.content),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: CodexCachedImage(
                                  imageUrl: m.content,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            );
                          }
                          if (m.type == 'story') {
                            return GestureDetector(
                              onTap: () {
                                Navigator.pop(ctx);
                                if (m.storyId != null) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => StoryDetailScreen(
                                        storyId: m.storyId!,
                                        storyTitle: m.storyTitle ?? '',
                                        imageUrl: m.storyCover ?? '',
                                      ),
                                    ),
                                  );
                                }
                              },
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    CodexCachedImage(
                                      imageUrl: m.storyCover ?? '',
                                      fit: BoxFit.cover,
                                    ),
                                    Container(
                                      color:
                                          Colors.black.withValues(alpha: 0.45),
                                      alignment: Alignment.bottomLeft,
                                      padding: const EdgeInsets.all(6),
                                      child: Text(
                                        m.storyTitle ?? '',
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: FolioTypography.body(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }
                          return Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: t.surfaceElevated,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: t.borderSubtle),
                            ),
                            child: Text(
                              '❝ ${m.quoteText ?? m.content}',
                              maxLines: 4,
                              overflow: TextOverflow.ellipsis,
                              style: FolioTypography.body(
                                color: t.inkPrimary,
                                fontSize: 10.5,
                              ),
                            ),
                          );
                        },
                      ),
              ),
              Divider(height: 1, color: t.borderSubtle),
              Row(
                children: [
                  Expanded(
                    child: TextButton.icon(
                      onPressed: () {
                        Navigator.pop(ctx);
                        _toggleBlockUser();
                      },
                      icon: Icon(Icons.block_rounded,
                          size: 18, color: t.statusDanger),
                      label: Text(
                        _isBlocked ? l10n.unblockUser : l10n.blockUser,
                        style: FolioTypography.body(
                          color: t.statusDanger,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: TextButton.icon(
                      onPressed: () {
                        Navigator.pop(ctx);
                        _showReportDialog();
                      },
                      icon: Icon(Icons.flag_outlined,
                          size: 18, color: t.inkSecondary),
                      label: Text(
                        l10n.reportUser,
                        style: FolioTypography.body(
                          color: t.inkSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: SizedBox(
                  width: double.infinity,
                  child: TextButton.icon(
                    onPressed: () async {
                      Navigator.pop(ctx);
                      await _confirmAndDeleteCurrentChat();
                    },
                    icon: Icon(Icons.delete_outline_rounded,
                        size: 18, color: t.statusDanger),
                    label: Text(
                      l10n.deleteChatTitle,
                      style: FolioTypography.body(
                        color: t.statusDanger,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _confirmAndDeleteCurrentChat() async {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle),
        ),
        title: Text(
          l10n.deleteChatTitle,
          style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
        ),
        content: Text(
          l10n.deleteChatConfirm,
          style: FolioTypography.body(color: t.inkSecondary, fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel,
                style: FolioTypography.body(color: t.inkSecondary)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              l10n.delete,
              style: FolioTypography.body(
                color: t.statusDanger,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await _chatService.deleteChatForMe(widget.chatId, userId: currentUserId);
      if (mounted) Navigator.pop(context);
    }
  }

  Widget _infoQuickBtn({
    required FolioTokens t,
    required IconData icon,
    required String label,
    bool active = false,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: active
                  ? t.signalCoral.withValues(alpha: 0.16)
                  : t.surfaceElevated,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: active ? t.signalCoral : t.borderSubtle,
              ),
            ),
            child: Icon(
              icon,
              size: 20,
              color: active ? t.signalCoral : t.inkPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: FolioTypography.body(
              color: t.inkSecondary,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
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

  Future<void> _deleteSelectedMessages() async {
    final l10n = AppLocalizations.of(context)!;
    final all = _messagesNotifier.value;
    for (final id in List<String>.from(_selectedMessages)) {
      final msg = all.where((m) => m.id == id).firstOrNull;
      if (msg != null && msg.senderId == currentUserId) {
        await _chatService.deleteMessage(
            widget.chatId, id, l10n.messageDeleted);
      } else {
        await _chatService.deleteMessageForMe(widget.chatId, id, currentUserId);
      }
    }
    if (mounted) {
      setState(() {
        _isSelectionMode = false;
        _selectedMessages.clear();
      });
    }
  }

  void _replyToMessage(Map<String, dynamic> message, String messageId) {
    setState(() {
      _replyMessage = {
        'id': messageId,
        'senderId': message['senderId'],
        'senderName': message['senderId'] == currentUserId
            ? (_cachedSenderName ?? '')
            : widget.otherUserName,
        'content': message['content'] ?? '',
        'type': message['type'] ?? 'text',
        if (message['storyTitle'] != null) 'storyTitle': message['storyTitle'],
        if (message['quoteText'] != null) 'quoteText': message['quoteText'],
      };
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

  DateTime _toDateOnly(DateTime dt) => DateTime(dt.year, dt.month, dt.day);

  String _formatHeaderDate(DateTime dt) {
    final l10n = AppLocalizations.of(context)!;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final itemDate = DateTime(dt.year, dt.month, dt.day);

    if (itemDate == today) return l10n.today;
    if (itemDate == yesterday) return l10n.yesterday;
    return DateFormat(
            'd MMMM yyyy', Localizations.localeOf(context).toString())
        .format(dt);
  }

  Future<void> _saveOrShareImage(String imageUrl) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final resp = await http.get(Uri.parse(imageUrl));
      if (resp.statusCode == 200 && resp.bodyBytes.isNotEmpty) {
        final dir = await getTemporaryDirectory();
        final file = File(
            '${dir.path}/codex_chat_img_${DateTime.now().millisecondsSinceEpoch}.jpg');
        await file.writeAsBytes(resp.bodyBytes);
        await SharePlus.instance.share(
          ShareParams(files: [XFile(file.path)]),
        );
        try {
          if (await file.exists()) await file.delete();
        } catch (_) {}
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.errorGeneric)),
        );
      }
    }
  }

  void _openFullscreenImage(String imageUrl) {
    final l10n = AppLocalizations.of(context)!;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            iconTheme: const IconThemeData(color: Colors.white),
            actions: [
              IconButton(
                tooltip: l10n.shareImage,
                icon: const Icon(Icons.download_rounded, color: Colors.white),
                onPressed: () => _saveOrShareImage(imageUrl),
              ),
            ],
          ),
          body: Center(
            child: PhotoView(imageProvider: NetworkImage(imageUrl)),
          ),
        ),
      ),
    );
  }

  Widget _buildImageThumbnail(String imageUrl) => GestureDetector(
        onTap: () => _openFullscreenImage(imageUrl),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: CodexCachedImage(
            imageUrl: imageUrl,
            width: 224,
            height: 185,
            fit: BoxFit.cover,
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final isPendingRequest =
        _chatSummary?.isPendingRequestFor(currentUserId) ?? false;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: _isSelectionMode
          ? _buildSelectionAppBar(l10n)
          : _buildNormalAppBar(context),
      body: Column(
        children: [
          if (_isSearching)
            ValueListenableBuilder<List<ChatMessage>>(
              valueListenable: _messagesNotifier,
              builder: (context, allMsgs, _) {
                final matches = _computeSearchMatches(allMsgs);
                final safeIdx = matches.isEmpty
                    ? 0
                    : _activeSearchMatchIdx.clamp(0, matches.length - 1);
                return Container(
                  padding: const EdgeInsets.fromLTRB(12, 8, 10, 8),
                  decoration: BoxDecoration(
                    color: t.surfaceCard,
                    border: Border(
                      bottom: BorderSide(
                        color: t.borderSubtle,
                        width: FolioMetrics.hairline,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          autofocus: true,
                          onChanged: (v) {
                            final q = v.trim();
                            setState(() {
                              _searchQuery = q;
                              _activeSearchMatchIdx = 0;
                            });
                            if (q.isNotEmpty) {
                              final nextMatches =
                                  _computeSearchMatches(_messagesNotifier.value);
                              if (nextMatches.isNotEmpty) {
                                _jumpToMessage(nextMatches.first);
                              }
                            }
                          },
                          style: FolioTypography.body(
                              color: t.inkPrimary, fontSize: 14),
                          decoration: InputDecoration(
                            hintText: l10n.chatV2SearchInChatHint,
                            hintStyle: FolioTypography.body(
                                color: t.inkMuted, fontSize: 14),
                            prefixIcon: Icon(Icons.search_rounded,
                                size: 19, color: t.inkMuted),
                            suffixIcon: _searchQuery.isNotEmpty
                                ? Padding(
                                    padding: const EdgeInsets.only(right: 10),
                                    child: Center(
                                      widthFactor: 1.0,
                                      child: Text(
                                        '${matches.isEmpty ? 0 : safeIdx + 1}/${matches.length}',
                                        style: FolioTypography.mono(
                                          color: matches.isEmpty
                                              ? t.inkMuted
                                              : t.signalCoral,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  )
                                : null,
                            filled: true,
                            fillColor: t.bgCanvas,
                            contentPadding:
                                const EdgeInsets.symmetric(vertical: 8),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: t.borderSubtle),
                            ),
                          ),
                        ),
                      ),
                      if (_searchQuery.isNotEmpty) ...[
                        const SizedBox(width: 4),
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          icon: Icon(
                            Icons.keyboard_arrow_up_rounded,
                            color: matches.isNotEmpty
                                ? t.inkPrimary
                                : t.inkMuted,
                          ),
                          onPressed:
                              matches.isNotEmpty ? () => _stepSearchMatch(1) : null,
                        ),
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          icon: Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: matches.isNotEmpty
                                ? t.inkPrimary
                                : t.inkMuted,
                          ),
                          onPressed: matches.isNotEmpty
                              ? () => _stepSearchMatch(-1)
                              : null,
                        ),
                      ],
                      IconButton(
                        visualDensity: VisualDensity.compact,
                        icon: Icon(Icons.close_rounded,
                            size: 18, color: t.inkMuted),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _isSearching = false;
                            _searchQuery = '';
                            _activeSearchMatchIdx = 0;
                            _highlightedMessageId = null;
                          });
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          if (isPendingRequest) _buildRequestBanner(l10n, t),
          Expanded(
            child: Stack(
              children: [
                _buildMessageList(),
                if (_showScrollToBottom)
                  Positioned(
                    right: 16,
                    bottom: 14,
                    child: GestureDetector(
                      onTap: () {
                        _scrollToBottom();
                        setState(() => _unseenWhileScrolledUp = 0);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: _unseenWhileScrolledUp > 0 ? 12 : 10,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: t.surfaceCard,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: _unseenWhileScrolledUp > 0
                                ? t.signalCoral
                                : t.borderSubtle,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.16),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (_unseenWhileScrolledUp > 0) ...[
                              Text(
                                l10n.chatV2NewMessagesJump(
                                    _unseenWhileScrolledUp),
                                style: FolioTypography.mono(
                                  color: t.signalCoral,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(width: 5),
                            ],
                            Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: _unseenWhileScrolledUp > 0
                                  ? t.signalCoral
                                  : t.inkPrimary,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          if (_isUploading)
            LinearProgressIndicator(
              color: t.signalCoral,
              backgroundColor: t.surfaceElevated,
            ),
          if (_isLoadingBlockStatus)
            const SizedBox.shrink()
          else if (_isBlocked || _restrictionCode != null)
            _buildBlockedIndicator(l10n)
          else
            SafeArea(
              top: false,
              child: GlassMessageInput(
                controller: _messageController,
                isUploading: _isUploading,
                isEditing: _isEditing,
                isRecording: _isRecording,
                recordingSeconds: _recordingSeconds,
                liveAmplitudes: _recordedWaveform,
                replyMessage: _replyMessage,
                currentUserId: currentUserId,
                otherUserName: widget.otherUserName,
                onPickImage: _pickAndSendImage,
                onOpenAttachments: _showAttachmentSheet,
                onStartVoiceRecording: _startVoiceRecording,
                onStopAndSendVoice: _stopAndSendVoice,
                onCancelVoiceRecording: _cancelVoiceRecording,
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
    );
  }

  Widget _buildRequestBanner(AppLocalizations l10n, FolioTokens t) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: BoxDecoration(
        color: t.signalCoral.withValues(alpha: 0.09),
        border: Border(
          bottom: BorderSide(
            color: t.signalCoral.withValues(alpha: 0.3),
            width: FolioMetrics.hairline,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.chatV2RequestBannerTitle,
            style: FolioTypography.body(
              color: t.inkPrimary,
              fontSize: 13.5,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            l10n.chatV2RequestBannerDesc,
            style: FolioTypography.body(
              color: t.inkSecondary,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: FolioTactileButton(
                  label: l10n.chatV2AcceptRequest,
                  height: 36,
                  onPressed: () async {
                    await _chatService.acceptMessageRequest(widget.chatId);
                    await _chatService.markMessagesAsRead(
                        widget.chatId, currentUserId);
                  },
                ),
              ),
              const SizedBox(width: 8),
              OutlinedButton(
                onPressed: () async {
                  await _chatService.rejectMessageRequest(
                    widget.chatId,
                    userId: currentUserId,
                  );
                  if (mounted) Navigator.pop(context);
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: t.inkPrimary,
                  side: BorderSide(color: t.borderSubtle),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(l10n.chatV2DeclineRequest,
                    style: const TextStyle(fontSize: 12.5)),
              ),
              const SizedBox(width: 6),
              IconButton(
                icon: Icon(Icons.block_rounded,
                    size: 19, color: t.statusDanger),
                tooltip: l10n.blockUser,
                onPressed: _toggleBlockUser,
              ),
            ],
          ),
        ],
      ),
    );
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
    final l10n = AppLocalizations.of(context)!;

    return AppBar(
      backgroundColor: t.surfaceCard,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      toolbarHeight: 62,
      leadingWidth: 58,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: FolioMetrics.hairline, color: t.borderSubtle),
      ),
      leading: Padding(
        padding: const EdgeInsets.only(left: 10),
        child: Center(
          child: FolioIconButton(
            icon: Icons.arrow_back_rounded,
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
      title: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: _showChatInfoSheet,
        child: Row(
          children: [
            StreamBuilder<DocumentSnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('users')
                  .doc(widget.otherUserId)
                  .snapshots(),
              builder: (context, userSnap) {
                final userData =
                    userSnap.data?.data() as Map<String, dynamic>?;
                final Timestamp? lastSeen =
                    userData?['lastSeen'] as Timestamp?;
                final bool isOnline = lastSeen != null &&
                    DateTime.now().difference(lastSeen.toDate()).inMinutes < 10;

                String subtitle = '';
                Color subtitleColor = t.inkMuted;
                if (_otherIsTyping) {
                  subtitle = l10n.typing;
                  subtitleColor = t.signalCoral;
                } else if (isOnline) {
                  subtitle = l10n.chatV2Online;
                  subtitleColor = t.statusSuccess;
                } else if (lastSeen != null) {
                  subtitle = l10n.chatV2LastSeen(
                    timeago.format(lastSeen.toDate(), locale: 'en_short'),
                  );
                }

                return Expanded(
                  child: Row(
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(1.8),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isOnline
                                    ? t.statusSuccess
                                    : t.signalCoral,
                                width: 1.5,
                              ),
                            ),
                            child: CodexAvatar(
                              imageUrl: widget.otherUserImg,
                              name: widget.otherUserName,
                              radius: 18,
                            ),
                          ),
                          if (isOnline)
                            Positioned(
                              right: 0,
                              bottom: 0,
                              child: Container(
                                width: 11,
                                height: 11,
                                decoration: BoxDecoration(
                                  color: t.statusSuccess,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: t.surfaceCard, width: 1.8),
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              widget.otherUserName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: FolioTypography.body(
                                color: t.inkPrimary,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            if (subtitle.isNotEmpty)
                              Text(
                                subtitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: FolioTypography.mono(
                                  color: subtitleColor,
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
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
          ],
        ),
      ),
      actions: [
        IconButton(
          icon: Icon(
            _isSearching ? Icons.search_off_rounded : Icons.search_rounded,
            color: t.inkPrimary,
            size: 21,
          ),
          onPressed: () => setState(() {
            _isSearching = !_isSearching;
            if (!_isSearching) {
              _searchController.clear();
              _searchQuery = '';
            }
          }),
        ),
        IconButton(
          icon: Icon(Icons.info_outline_rounded, color: t.inkPrimary, size: 21),
          onPressed: _showChatInfoSheet,
        ),
      ],
    );
  }

  void _onHorizontalDragUpdate(DragUpdateDetails details) {
    final delta = details.primaryDelta ?? 0;
    if (delta < 0) {
      _dragOffset.value =
          (_dragOffset.value - delta).clamp(0.0, _maxRevealWidth);
    } else if (delta > 0 && _dragOffset.value > 0) {
      _dragOffset.value =
          (_dragOffset.value - delta).clamp(0.0, _maxRevealWidth);
    }
  }

  void _onHorizontalDragEnd(DragEndDetails details) {
    _dragOffset.value = 0.0;
  }

  Widget _buildTypingBubble(FolioTokens t) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.fromLTRB(12, 4, 12, 6),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: BorderRadius.circular(18).copyWith(
            bottomLeft: const Radius.circular(4),
          ),
          border: Border.all(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        child: const _BouncingTypingDots(),
      ),
    );
  }

  Widget _buildMessageList() => GestureDetector(
        onHorizontalDragUpdate: _onHorizontalDragUpdate,
        onHorizontalDragEnd: _onHorizontalDragEnd,
        child: ValueListenableBuilder<List<ChatMessage>>(
          valueListenable: _messagesNotifier,
          builder: (context, allMessages, child) {
            final t = context.folio;
            final l10n = AppLocalizations.of(context)!;

            if (allMessages.isEmpty && !_isInitialized) {
              return const SingleChildScrollView(
                child: NotificationListSkeleton(count: 6),
              );
            }

            final searchMatches = _computeSearchMatches(allMessages);
            final searchMatchSet = searchMatches.toSet();
            final activeSearchId = searchMatches.isNotEmpty
                ? searchMatches[
                    _activeSearchMatchIdx.clamp(0, searchMatches.length - 1)]
                : null;
            final messages = allMessages;

            if (messages.isEmpty) {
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

            // Build reverse-chronological items: optional typing bubble at 0, messages + date pills
            final List<dynamic> listItems = [];
            if (_otherIsTyping && _searchQuery.isEmpty) {
              listItems.add('__typing__');
            }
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
            if (_isLoadingMore) {
              listItems.add('__loading_more__');
            }

            return ListView.builder(
              controller: _scrollController,
              reverse: true,
              padding: const EdgeInsets.symmetric(vertical: 10),
              physics: const BouncingScrollPhysics(),
              cacheExtent: 1200,
              itemCount: listItems.length,
              itemBuilder: (context, index) {
                final item = listItems[index];

                if (item == '__typing__') {
                  return _buildTypingBubble(t);
                }
                if (item == '__loading_more__') {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: Center(
                      child: SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: t.signalCoral,
                        ),
                      ),
                    ),
                  );
                }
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
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 5),
                      ),
                    ),
                  );
                }

                final msg = item as ChatMessage;
                final isMe = msg.senderId == currentUserId;
                final data = msg.toMap();

                // Compute WhatsApp/Instagram grouping (note: list is reversed, index+1 is older, index-1 is newer)
                final ChatMessage? olderMsg =
                    (index + 1 < listItems.length && listItems[index + 1] is ChatMessage)
                        ? listItems[index + 1] as ChatMessage
                        : null;
                final ChatMessage? newerMsg =
                    (index - 1 >= 0 && listItems[index - 1] is ChatMessage)
                        ? listItems[index - 1] as ChatMessage
                        : null;

                final bool isFirstInGroup = olderMsg == null ||
                    olderMsg.senderId != msg.senderId ||
                    msg.timestamp.difference(olderMsg.timestamp).inMinutes.abs() > 2;
                final bool isLastInGroup = newerMsg == null ||
                    newerMsg.senderId != msg.senderId ||
                    newerMsg.timestamp.difference(msg.timestamp).inMinutes.abs() > 2;

                final msgKey =
                    _messageKeys.putIfAbsent(msg.id, () => GlobalKey());

                return KeyedSubtree(
                  key: msgKey,
                  child: GradientChatBubble(
                    messageId: msg.id,
                    data: data,
                    isMe: isMe,
                    isSelected: _selectedMessages.contains(msg.id),
                    isFirstInGroup: isFirstInGroup,
                    isLastInGroup: isLastInGroup,
                    isHighlighted: _highlightedMessageId == msg.id ||
                        activeSearchId == msg.id ||
                        searchMatchSet.contains(msg.id),
                    currentUserId: currentUserId,
                    otherUserName: widget.otherUserName,
                    revealOffset: _dragOffset,
                    onSwipeToReply: () => _replyToMessage(data, msg.id),
                    onReplyTap: msg.replyTo?['id'] != null
                        ? () => _jumpToMessage(msg.replyTo!['id'].toString())
                        : null,
                    onDoubleTap: (id, reactionsMap) {
                      final hasHeart = reactionsMap[currentUserId] == '❤️';
                      _chatService.setMessageReaction(
                        widget.chatId,
                        id,
                        currentUserId,
                        hasHeart ? null : '❤️',
                      );
                    },
                    onToggleReactionEmoji: (emoji) {
                      final myEmoji = msg.effectiveReactions[currentUserId];
                      _chatService.setMessageReaction(
                        widget.chatId,
                        msg.id,
                        currentUserId,
                        myEmoji == emoji ? null : emoji,
                      );
                    },
                    onShowReactionsDetail: () => _showWhoReactedSheet(msg),
                    onRetryFailed: msg.localStatus == 'failed'
                        ? () => _retryFailedMessage(msg)
                        : null,
                    onLongPress: (id, content, isMe) =>
                        _showMessageOptions(id, content, isMe, data, msg),
                    onTap: (id) {
                      if (_isSelectionMode) _toggleSelection(id);
                    },
                    imageThumbnailBuilder: _buildImageThumbnail,
                  ),
                );
              },
            );
          },
        ),
      );

  Widget _buildBlockedIndicator(AppLocalizations l10n) {
    final t = context.folio;
    final text = _restrictionCode != null
        ? _restrictionMessage(_restrictionCode!, l10n)
        : l10n.cantMessage;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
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
                text,
                style: FolioTypography.body(
                  color: t.statusDanger,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Instagram / WhatsApp floating emoji reaction row + contextual action sheet
  void _showMessageOptions(
    String messageId,
    String content,
    bool isMe,
    Map<String, dynamic> data,
    ChatMessage msg,
  ) {
    if (_isSelectionMode) return;
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final myEmoji = msg.effectiveReactions[currentUserId];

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
                const SizedBox(height: 12),
                // Quick Multi-Emoji Bar
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: t.surfaceElevated,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: t.borderSubtle),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: _quickEmojis.map((emoji) {
                      final active = myEmoji == emoji;
                      return GestureDetector(
                        onTap: () {
                          Navigator.pop(ctx);
                          HapticFeedback.selectionClick();
                          _chatService.setMessageReaction(
                            widget.chatId,
                            messageId,
                            currentUserId,
                            active ? null : emoji,
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: active
                                ? t.signalCoral.withValues(alpha: 0.2)
                                : Colors.transparent,
                            shape: BoxShape.circle,
                          ),
                          child: Text(emoji, style: const TextStyle(fontSize: 24)),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 8),
                ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  ),
                  leading: Icon(Icons.reply_rounded, color: t.signalCoral),
                  title: Text(
                    l10n.reply,
                    style: FolioTypography.body(
                        color: t.inkPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w600),
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    _replyToMessage(data, messageId);
                  },
                ),
                if (data['type'] == 'text' || data['type'] == 'quote')
                  ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                    leading: Icon(Icons.copy_rounded, color: t.inkSecondary),
                    title: Text(
                      l10n.copy,
                      style: FolioTypography.body(
                          color: t.inkPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.w600),
                    ),
                    onTap: () {
                      Clipboard.setData(ClipboardData(text: content));
                      Navigator.pop(ctx);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l10n.chatV2Copied)),
                      );
                    },
                  ),
                if (isMe && data['type'] == 'text')
                  ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                    leading: Icon(Icons.edit_outlined, color: t.petrolTeal),
                    title: Text(
                      l10n.edit,
                      style: FolioTypography.body(
                          color: t.inkPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.w600),
                    ),
                    onTap: () {
                      Navigator.pop(ctx);
                      _startEditing(messageId, content);
                    },
                  ),
                ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  ),
                  leading: Icon(Icons.visibility_off_outlined,
                      color: t.inkSecondary),
                  title: Text(
                    l10n.chatV2DeleteForMe,
                    style: FolioTypography.body(
                        color: t.inkPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w600),
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    _chatService.deleteMessageForMe(
                        widget.chatId, messageId, currentUserId);
                  },
                ),
                if (isMe)
                  ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                    leading: Icon(Icons.delete_outline_rounded,
                        color: t.statusDanger),
                    title: Text(
                      l10n.chatV2DeleteForEveryone,
                      style: FolioTypography.body(
                          color: t.statusDanger,
                          fontSize: 15,
                          fontWeight: FontWeight.w600),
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
                  leading:
                      Icon(Icons.select_all_rounded, color: t.inkSecondary),
                  title: Text(
                    l10n.select,
                    style: FolioTypography.body(
                        color: t.inkPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w600),
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    setState(() {
                      _isSelectionMode = true;
                      _selectedMessages.add(messageId);
                    });
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// "Who Reacted" bottom sheet showing emoji + user names with quick toggle/remove
  void _showWhoReactedSheet(ChatMessage msg) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final reactions = msg.effectiveReactions;
    if (reactions.isEmpty) return;
    final entries = reactions.entries.toList();
    final myEmoji = reactions[currentUserId];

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
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 36,
                    height: 4,
                    decoration: BoxDecoration(
                      color: t.borderSubtle,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Text(
                      l10n.reactionsLabel,
                      style: FolioTypography.display(
                        color: t.inkPrimary,
                        fontSize: 17,
                      ),
                    ),
                    const SizedBox(width: 8),
                    FolioMonoBadge(
                      label: '${entries.length}',
                      backgroundColor: t.signalCoral.withValues(alpha: 0.14),
                      textColor: t.signalCoral,
                      borderColor: t.signalCoral.withValues(alpha: 0.35),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Quick switch / toggle emoji bar
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                  decoration: BoxDecoration(
                    color: t.surfaceElevated,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: t.borderSubtle),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: _quickEmojis.map((emoji) {
                      final active = myEmoji == emoji;
                      return GestureDetector(
                        onTap: () {
                          Navigator.pop(ctx);
                          HapticFeedback.selectionClick();
                          _chatService.setMessageReaction(
                            widget.chatId,
                            msg.id,
                            currentUserId,
                            active ? null : emoji,
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: active
                                ? t.signalCoral.withValues(alpha: 0.2)
                                : Colors.transparent,
                            shape: BoxShape.circle,
                          ),
                          child: Text(emoji, style: const TextStyle(fontSize: 22)),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 10),
                ...entries.map((e) {
                  final isMine = e.key == currentUserId;
                  final displayName = isMine
                      ? l10n.you
                      : (e.key == widget.otherUserId
                          ? widget.otherUserName
                          : (ChatService.peekCachedUserProfile(e.key)?['name']
                                  ?.toString() ??
                              l10n.userColumn));
                  final avatarUrl = isMine
                      ? _cachedSenderImg
                      : (e.key == widget.otherUserId
                          ? widget.otherUserImg
                          : ChatService.peekCachedUserProfile(
                                  e.key)?['profilePic']
                              ?.toString());
                  return ListTile(
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                    leading: CodexAvatar(
                      imageUrl: avatarUrl,
                      name: displayName,
                      radius: 19,
                    ),
                    title: Text(
                      displayName,
                      style: FolioTypography.body(
                        color: t.inkPrimary,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    subtitle: isMine
                        ? Text(
                            l10n.remove,
                            style: FolioTypography.mono(
                              color: t.inkMuted,
                              fontSize: 10.5,
                            ),
                          )
                        : null,
                    trailing: Text(e.value, style: const TextStyle(fontSize: 22)),
                    onTap: isMine
                        ? () {
                            Navigator.pop(ctx);
                            _chatService.setMessageReaction(
                              widget.chatId,
                              msg.id,
                              currentUserId,
                              null,
                            );
                          }
                        : null,
                  );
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
      ChatService.invalidateAccessCache(currentUserId, widget.otherUserId);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_isBlocked ? l10n.userBlocked : l10n.userUnblocked),
          ),
        );
      }
    } catch (_) {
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
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              l10n.cancel,
              style: FolioTypography.body(
                  color: t.inkSecondary, fontWeight: FontWeight.w600),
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
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.reportSent)),
                );
              }
            },
          ),
        ],
      ),
    ).whenComplete(() {
      WidgetsBinding.instance
          .addPostFrameCallback((_) => reportController.dispose());
    });
  }
}

class _BouncingTypingDots extends StatefulWidget {
  const _BouncingTypingDots();

  @override
  State<_BouncingTypingDots> createState() => _BouncingTypingDotsState();
}

class _BouncingTypingDotsState extends State<_BouncingTypingDots>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = context.folio.signalCoral;
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (i) {
            final phase = ((_ctrl.value * 3) - i).clamp(0.0, 1.0);
            final bump = phase < 0.5 ? phase * 2 : (1 - phase) * 2;
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 2.5),
              width: 7,
              height: 7,
              transform: Matrix4.translationValues(0, -bump * 4.5, 0),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.45 + bump * 0.55),
                shape: BoxShape.circle,
              ),
            );
          }),
        );
      },
    );
  }
}

class _PickableStory {
  final String id;
  final String title;
  final String authorName;
  final String cover;

  const _PickableStory({
    required this.id,
    required this.title,
    required this.authorName,
    required this.cover,
  });
}

class _StoryPickerBottomSheet extends StatefulWidget {
  final String currentUserId;
  final ValueChanged<_PickableStory> onSelectStory;

  const _StoryPickerBottomSheet({
    required this.currentUserId,
    required this.onSelectStory,
  });

  @override
  State<_StoryPickerBottomSheet> createState() =>
      _StoryPickerBottomSheetState();
}

class _StoryPickerBottomSheetState extends State<_StoryPickerBottomSheet> {
  final TextEditingController _searchCtrl = TextEditingController();
  int _tabIdx = 0; // 0 = Discover, 1 = My Library
  String _query = '';

  List<_PickableStory> _discoverStories = [];
  List<_PickableStory> _libraryStories = [];
  bool _loadingDiscover = true;
  bool _loadingLibrary = false;
  bool _libraryLoaded = false;

  @override
  void initState() {
    super.initState();
    _loadDiscover();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadDiscover() async {
    try {
      final snap = await FirebaseFirestore.instance
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .orderBy('reads', descending: true)
          .limit(30)
          .get();
      final list = snap.docs.map((doc) {
        final d = doc.data();
        return _PickableStory(
          id: doc.id,
          title: d['title']?.toString() ?? '',
          authorName: d['authorName']?.toString() ?? '',
          cover:
              d['coverImage']?.toString() ?? d['imageUrl']?.toString() ?? '',
        );
      }).where((s) => s.title.isNotEmpty).toList();
      if (mounted) {
        setState(() {
          _discoverStories = list;
          _loadingDiscover = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loadingDiscover = false);
    }
  }

  Future<void> _loadLibrary() async {
    if (_libraryLoaded || widget.currentUserId.isEmpty) return;
    setState(() => _loadingLibrary = true);
    try {
      final snap = await FirebaseFirestore.instance
          .collection('users')
          .doc(widget.currentUserId)
          .collection('library')
          .limit(40)
          .get();

      int hydrations = 0;
      final list = <_PickableStory>[];
      for (final doc in snap.docs) {
        final d = doc.data();
        final storyId = (d['storyId']?.toString().isNotEmpty == true)
            ? d['storyId'].toString()
            : doc.id;
        String title = d['title']?.toString().trim() ?? '';
        String author = d['authorName']?.toString().trim() ?? '';
        String cover = (d['coverUrl'] ?? d['coverImage'] ?? d['imageUrl'] ?? '')
            .toString()
            .trim();

        if (title.isEmpty && hydrations < 15) {
          hydrations++;
          try {
            final sDoc = await FirebaseFirestore.instance
                .collection('stories')
                .doc(storyId)
                .get();
            final sd = sDoc.data();
            if (sd != null && sd['isPublished'] != false) {
              title = sd['title']?.toString().trim() ?? '';
              author = sd['authorName']?.toString().trim() ?? '';
              cover = (sd['coverImage'] ?? sd['imageUrl'] ?? sd['coverUrl'] ?? '')
                  .toString()
                  .trim();
            }
          } catch (_) {}
        }

        if (title.isNotEmpty) {
          list.add(_PickableStory(
            id: storyId,
            title: title,
            authorName: author,
            cover: cover,
          ));
        }
      }

      if (mounted) {
        setState(() {
          _libraryStories = list;
          _libraryLoaded = true;
          _loadingLibrary = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loadingLibrary = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final bool isLoading = _tabIdx == 0 ? _loadingDiscover : _loadingLibrary;
    final source = _tabIdx == 0 ? _discoverStories : _libraryStories;
    final needle = _query.toLowerCase();
    final filtered = needle.isEmpty
        ? source
        : source
            .where((s) =>
                s.title.toLowerCase().contains(needle) ||
                s.authorName.toLowerCase().contains(needle))
            .toList();

    return Container(
      height: MediaQuery.of(context).size.height * 0.72,
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(FolioMetrics.outerRadius),
        ),
        border: Border.all(color: t.borderSubtle),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 12, 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.chatV2PickStoryTitle,
                    style: FolioTypography.display(
                      color: t.inkPrimary,
                      fontSize: 17,
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.close_rounded, color: t.inkMuted),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
          // Tabs: Discover | My Library
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _tabIdx = 0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: _tabIdx == 0 ? t.contrastBlock : t.bgCanvas,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: _tabIdx == 0 ? t.contrastBlock : t.borderSubtle,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          l10n.discover,
                          style: FolioTypography.mono(
                            color: _tabIdx == 0
                                ? t.contrastInk
                                : t.inkSecondary,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() => _tabIdx = 1);
                      _loadLibrary();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: _tabIdx == 1 ? t.contrastBlock : t.bgCanvas,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: _tabIdx == 1 ? t.contrastBlock : t.borderSubtle,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          l10n.library,
                          style: FolioTypography.mono(
                            color: _tabIdx == 1
                                ? t.contrastInk
                                : t.inkSecondary,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Search input
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: t.bgCanvas,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: t.borderSubtle),
              ),
              child: TextField(
                controller: _searchCtrl,
                onChanged: (v) => setState(() => _query = v.trim()),
                style: FolioTypography.body(color: t.inkPrimary, fontSize: 13.5),
                decoration: InputDecoration(
                  hintText: l10n.searchBook,
                  hintStyle:
                      FolioTypography.body(color: t.inkMuted, fontSize: 13.5),
                  prefixIcon: Icon(Icons.search_rounded,
                      size: 18, color: t.inkMuted),
                  suffixIcon: _query.isNotEmpty
                      ? IconButton(
                          icon: Icon(Icons.close_rounded,
                              size: 16, color: t.inkMuted),
                          onPressed: () {
                            _searchCtrl.clear();
                            setState(() => _query = '');
                          },
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 9),
                ),
              ),
            ),
          ),
          Divider(height: 1, color: t.borderSubtle),
          Expanded(
            child: isLoading
                ? Center(
                    child: CircularProgressIndicator(color: t.signalCoral),
                  )
                : filtered.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            _tabIdx == 1 && _query.isEmpty
                                ? l10n.libraryEmpty
                                : l10n.noResultsFound,
                            textAlign: TextAlign.center,
                            style: FolioTypography.body(
                              color: t.inkMuted,
                              fontSize: 13.5,
                            ),
                          ),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.all(12),
                        itemCount: filtered.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (_, i) {
                          final st = filtered[i];
                          return FolioBentoCard(
                            padding: const EdgeInsets.all(10),
                            onTap: () => widget.onSelectStory(st),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: CodexCachedImage(
                                    imageUrl: st.cover,
                                    width: 44,
                                    height: 60,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        st.title,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: FolioTypography.body(
                                          color: t.inkPrimary,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        st.authorName,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: FolioTypography.mono(
                                          color: t.inkMuted,
                                          fontSize: 11,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(Icons.send_rounded,
                                    size: 18, color: t.signalCoral),
                              ],
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}
