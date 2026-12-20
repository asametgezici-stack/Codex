import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../../services/notification_service.dart';
import '../../services/xp_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../auth/login_dialog.dart';
import '../common/codex_cached_image.dart';

/// Unified chapter comment model supporting normal comments, quoted/inline passages,
/// likes, threaded reply counts, and backward-compatible legacy `inline_comments`.
class ChapterCommentItem {
  final String id;
  final String userId;
  final String userName;
  final String userPic;
  final String text;
  final String quote;
  final int? paragraphIndex;
  final DateTime createdAt;
  final bool isEdited;
  final bool isLegacyInline;
  final List<String> likes;
  final int likesCount;
  final int repliesCount;
  final String? replyToName;

  const ChapterCommentItem({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userPic,
    required this.text,
    this.quote = '',
    this.paragraphIndex,
    required this.createdAt,
    this.isEdited = false,
    this.isLegacyInline = false,
    this.likes = const [],
    this.likesCount = 0,
    this.repliesCount = 0,
    this.replyToName,
  });

  factory ChapterCommentItem.fromDoc(
    DocumentSnapshot<Map<String, dynamic>> doc, {
    bool isLegacyInline = false,
  }) {
    final data = doc.data() ?? const <String, dynamic>{};
    final rawLikes = data['likes'];
    final List<String> parsedLikes = rawLikes is List
        ? rawLikes.map((e) => e.toString()).toList()
        : const <String>[];
    final int parsedLikesCount = data['likesCount'] is num
        ? (data['likesCount'] as num).toInt()
        : parsedLikes.length;
    final int parsedRepliesCount = data['repliesCount'] is num
        ? (data['repliesCount'] as num).toInt()
        : 0;
    final dynamic ts = data['createdAt'] ?? data['timestamp'];
    DateTime parsedTime = DateTime.now();
    if (ts is Timestamp) {
      parsedTime = ts.toDate();
    } else if (ts is String) {
      parsedTime = DateTime.tryParse(ts) ?? DateTime.now();
    }
    final String body =
        (data['text'] ?? data['comment'] ?? data['content'] ?? '')
            .toString()
            .trim();
    final String quoteText =
        (data['quote'] ?? data['selection'] ?? '').toString().trim();
    final dynamic pRaw = data['paragraphIndex'];
    final int? pIdx = pRaw is num ? pRaw.toInt() : null;

    return ChapterCommentItem(
      id: doc.id,
      userId: (data['userId'] ?? '').toString(),
      userName: (data['userName'] ?? 'Okur').toString(),
      userPic: (data['userPic'] ?? data['userAvatar'] ?? '').toString(),
      text: body,
      quote: quoteText,
      paragraphIndex: pIdx,
      createdAt: parsedTime,
      isEdited: data['isEdited'] == true,
      isLegacyInline: isLegacyInline,
      likes: parsedLikes,
      likesCount: parsedLikesCount < 0 ? 0 : parsedLikesCount,
      repliesCount: parsedRepliesCount < 0 ? 0 : parsedRepliesCount,
      replyToName: data['replyToName']?.toString(),
    );
  }

  ChapterCommentItem copyWith({
    String? text,
    bool? isEdited,
    List<String>? likes,
    int? likesCount,
    int? repliesCount,
  }) {
    return ChapterCommentItem(
      id: id,
      userId: userId,
      userName: userName,
      userPic: userPic,
      text: text ?? this.text,
      quote: quote,
      paragraphIndex: paragraphIndex,
      createdAt: createdAt,
      isEdited: isEdited ?? this.isEdited,
      isLegacyInline: isLegacyInline,
      likes: likes ?? this.likes,
      likesCount: likesCount ?? this.likesCount,
      repliesCount: repliesCount ?? this.repliesCount,
      replyToName: replyToName,
    );
  }
}

class CachedChapterFeed {
  final List<ChapterCommentItem> items;
  final DocumentSnapshot<Map<String, dynamic>>? lastCommentDoc;
  final bool hasMore;
  final DateTime fetchedAt;

  CachedChapterFeed({
    required this.items,
    required this.lastCommentDoc,
    required this.hasMore,
    required this.fetchedAt,
  });

  bool get isFresh =>
      DateTime.now().difference(fetchedAt) < const Duration(seconds: 90);
}

class CachedUserMini {
  final String name;
  final String photo;
  final DateTime fetchedAt;

  CachedUserMini({
    required this.name,
    required this.photo,
    required this.fetchedAt,
  });

  bool get isFresh =>
      DateTime.now().difference(fetchedAt) < const Duration(minutes: 10);
}

class CachedRepliesPage {
  final List<ChapterCommentItem> items;
  final DocumentSnapshot<Map<String, dynamic>>? lastDoc;
  final bool hasMore;

  CachedRepliesPage({
    required this.items,
    required this.lastDoc,
    required this.hasMore,
  });
}

/// Billing-safe shared cache for chapter comments (90s TTL, zero live streams).
/// Allows `ReadingScreen` and `CommentsBottomSheet` to share ONE initial capped
/// query instead of making separate unbounded reads.
class ChapterCommentsCache {
  static const int pageSize = 20;
  static const int legacyLimit = 20;
  static const int repliesPageSize = 15;
  static const int maxCommentChars = 1000;
  static const int maxQuoteChars = 240;

  static final Map<String, CachedChapterFeed> _feeds = {};
  static final Map<String, CachedRepliesPage> _repliesCache = {};
  static final Map<String, CachedUserMini> _userCache = {};
  static final Set<String> _reportedIds = {};
  static DateTime? _lastPostAt;
  static int? _lastBadgeTapParagraph;
  static DateTime? _lastBadgeTapAt;

  static void markParagraphBadgeTap(int paragraphIndex) {
    _lastBadgeTapParagraph = paragraphIndex;
    _lastBadgeTapAt = DateTime.now();
  }

  static void clearParagraphBadgeTap() {
    _lastBadgeTapParagraph = null;
    _lastBadgeTapAt = null;
  }

  static bool consumeParagraphBadgeTap(int? paragraphIndex) {
    final tappedAt = _lastBadgeTapAt;
    final tappedPara = _lastBadgeTapParagraph;
    _lastBadgeTapParagraph = null;
    _lastBadgeTapAt = null;
    if (tappedAt == null) return false;
    if (DateTime.now().difference(tappedAt) > const Duration(seconds: 2)) {
      return false;
    }
    return paragraphIndex == null || tappedPara == paragraphIndex;
  }

  static String _key(String storyId, String chapterId) =>
      '$storyId::$chapterId';

  static Map<int, int> computeParagraphCounts(List<ChapterCommentItem> items) {
    final counts = <int, int>{};
    for (final item in items) {
      final idx = item.paragraphIndex;
      if (idx != null && idx >= 0) {
        counts[idx] = (counts[idx] ?? 0) + 1;
      }
    }
    return counts;
  }

  /// One-shot capped initial load shared by reader badges & unified sheet.
  static Future<CachedChapterFeed> fetchInitial(
    String storyId,
    String chapterId, {
    bool forceRefresh = false,
  }) async {
    final k = _key(storyId, chapterId);
    final existing = _feeds[k];
    if (!forceRefresh && existing != null && existing.isFresh) {
      return existing;
    }

    final chapterRef = FirebaseFirestore.instance
        .collection('stories')
        .doc(storyId)
        .collection('chapters')
        .doc(chapterId);

    // Run ONE capped query on unified `comments` + ONE capped fallback on legacy `inline_comments`.
    final results = await Future.wait([
      chapterRef
          .collection('comments')
          .orderBy('createdAt', descending: true)
          .limit(pageSize)
          .get(),
      chapterRef
          .collection('inline_comments')
          .orderBy('timestamp', descending: true)
          .limit(legacyLimit)
          .get()
          .catchError(
            (_) => chapterRef
                .collection('inline_comments')
                .limit(legacyLimit)
                .get(),
          ),
    ]);

    final mainSnap = results[0];
    final legacySnap = results[1];

    final merged = <ChapterCommentItem>[
      ...mainSnap.docs.map((d) => ChapterCommentItem.fromDoc(d)),
      ...legacySnap.docs
          .map((d) => ChapterCommentItem.fromDoc(d, isLegacyInline: true)),
    ];

    // Deduplicate by ID just in case, then sort newest first
    final seen = <String>{};
    final deduped = <ChapterCommentItem>[];
    for (final item in merged) {
      final uniqueKey = '${item.isLegacyInline ? 'L' : 'M'}_${item.id}';
      if (seen.add(uniqueKey)) {
        deduped.add(item);
      }
    }
    deduped.sort((a, b) => b.createdAt.compareTo(a.createdAt));

    final feed = CachedChapterFeed(
      items: deduped,
      lastCommentDoc: mainSnap.docs.isNotEmpty ? mainSnap.docs.last : null,
      hasMore: mainSnap.docs.length >= pageSize,
      fetchedAt: DateTime.now(),
    );
    _feeds[k] = feed;
    return feed;
  }

  static void updateCachedItems(
    String storyId,
    String chapterId,
    List<ChapterCommentItem> items, {
    DocumentSnapshot<Map<String, dynamic>>? lastCommentDoc,
    bool? hasMore,
  }) {
    final k = _key(storyId, chapterId);
    final prev = _feeds[k];
    _feeds[k] = CachedChapterFeed(
      items: items,
      lastCommentDoc: lastCommentDoc ?? prev?.lastCommentDoc,
      hasMore: hasMore ?? prev?.hasMore ?? false,
      fetchedAt: DateTime.now(),
    );
  }

  static Future<CachedUserMini> getCurrentUserMini(String fallbackName) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return CachedUserMini(
        name: fallbackName,
        photo: '',
        fetchedAt: DateTime.now(),
      );
    }
    final cached = _userCache[user.uid];
    if (cached != null && cached.isFresh) return cached;
    try {
      final snap = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();
      final data = snap.data() ?? const <String, dynamic>{};
      final mini = CachedUserMini(
        name: (data['name'] ?? user.displayName ?? fallbackName).toString(),
        photo: (data['profilePic'] ?? user.photoURL ?? '').toString(),
        fetchedAt: DateTime.now(),
      );
      _userCache[user.uid] = mini;
      return mini;
    } catch (_) {
      return CachedUserMini(
        name: user.displayName ?? fallbackName,
        photo: user.photoURL ?? '',
        fetchedAt: DateTime.now(),
      );
    }
  }

  static bool isInCooldown() {
    if (_lastPostAt == null) return false;
    return DateTime.now().difference(_lastPostAt!) < const Duration(seconds: 3);
  }

  static void markPostedNow() {
    _lastPostAt = DateTime.now();
  }
}

enum _CommentFilterMode { all, quoted }

/// Unified, compact, refined Nocturnal Literary Chapter Comments Sheet.
/// Combines regular comments + selected-text inline quotes into ONE graceful screen
/// with Like, Reply (threaded), Report, Edit, Delete, Jump-to-Passage, and strict
/// Firebase billing protection (zero live streams, zero N+1 reads, 90s TTL cache).
class CommentsBottomSheet extends StatefulWidget {
  final String storyId;
  final String chapterId;
  final String? authorId;
  final String? storyTitle;
  final String? chapterTitle;

  /// Pre-selected passage from the chapter text to quote with the new comment.
  final String? initialQuote;

  /// Paragraph index corresponding to [initialQuote] or tapped paragraph badge.
  final int? initialParagraphIndex;

  /// Optional initial paragraph filter (when tapping a paragraph comment icon).
  final int? filterParagraphIndex;

  /// Optional legacy controller/callback retained for backward compatibility.
  final TextEditingController? controller;
  final VoidCallback? onSubmit;

  /// Called when a comment is added or deleted so reader paragraph badges stay synced.
  final void Function(int delta, int? paragraphIndex)? onCommentCountChanged;

  /// Called when the user taps a quoted passage inside a comment to jump back to it.
  final void Function(int paragraphIndex)? onJumpToParagraph;

  const CommentsBottomSheet({
    super.key,
    required this.storyId,
    required this.chapterId,
    this.authorId,
    this.storyTitle,
    this.chapterTitle,
    this.initialQuote,
    this.initialParagraphIndex,
    this.filterParagraphIndex,
    this.controller,
    this.onSubmit,
    this.onCommentCountChanged,
    this.onJumpToParagraph,
  });

  @override
  State<CommentsBottomSheet> createState() => _CommentsBottomSheetState();
}

class _CommentsBottomSheetState extends State<CommentsBottomSheet> {
  late final TextEditingController _inputController;
  late final bool _ownsController;
  final FocusNode _inputFocus = FocusNode();

  List<ChapterCommentItem> _comments = [];
  DocumentSnapshot<Map<String, dynamic>>? _lastDoc;
  bool _hasMore = false;
  bool _loading = true;
  bool _loadingMore = false;
  bool _submitting = false;

  _CommentFilterMode _filterMode = _CommentFilterMode.all;
  int? _activeParagraphFilter;

  String? _attachedQuote;
  int? _attachedParagraphIndex;
  ChapterCommentItem? _replyTarget;
  String? _replyToMentionName;

  // Lazy-loaded paginated replies per parent comment ID
  final Set<String> _expandedReplies = {};
  final Set<String> _loadingReplies = {};
  final Set<String> _loadingMoreReplies = {};
  final Map<String, List<ChapterCommentItem>> _repliesMap = {};
  final Map<String, DocumentSnapshot<Map<String, dynamic>>?> _repliesLastDoc = {};
  final Map<String, bool> _repliesHasMore = {};

  String get _uid => FirebaseAuth.instance.currentUser?.uid ?? '';

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _inputController = widget.controller ?? TextEditingController();

    final bool openedFromBadge = widget.filterParagraphIndex != null ||
        ChapterCommentsCache.consumeParagraphBadgeTap(
            widget.initialParagraphIndex);
    if (openedFromBadge) {
      // Tapping a paragraph comment badge filters to that paragraph WITHOUT
      // stuffing the full paragraph into the quote composer or auto-popping the keyboard.
      _activeParagraphFilter =
          widget.filterParagraphIndex ?? widget.initialParagraphIndex;
    } else {
      _activeParagraphFilter = widget.filterParagraphIndex;
      final cleanQuote = (widget.initialQuote ?? '').trim();
      if (cleanQuote.isNotEmpty) {
        _attachedQuote = cleanQuote.length > ChapterCommentsCache.maxQuoteChars
            ? '${cleanQuote.substring(0, ChapterCommentsCache.maxQuoteChars - 1)}…'
            : cleanQuote;
        _attachedParagraphIndex = widget.initialParagraphIndex;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _inputFocus.requestFocus();
        });
      }
    }
    _loadInitial();
  }

  @override
  void dispose() {
    _inputFocus.dispose();
    if (_ownsController) {
      _inputController.dispose();
    }
    super.dispose();
  }

  Future<void> _loadInitial({bool force = false}) async {
    if (!mounted) return;
    setState(() => _loading = true);
    try {
      final feed = await ChapterCommentsCache.fetchInitial(
        widget.storyId,
        widget.chapterId,
        forceRefresh: force,
      );
      if (!mounted) return;
      setState(() {
        _comments = List<ChapterCommentItem>.from(feed.items);
        _lastDoc = feed.lastCommentDoc;
        _hasMore = feed.hasMore;
        _loading = false;
      });
    } catch (e) {
      debugPrint('Comments load error: $e');
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _loadMore() async {
    if (_loadingMore || !_hasMore || _lastDoc == null) return;
    setState(() => _loadingMore = true);
    try {
      final snap = await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('chapters')
          .doc(widget.chapterId)
          .collection('comments')
          .orderBy('createdAt', descending: true)
          .startAfterDocument(_lastDoc!)
          .limit(ChapterCommentsCache.pageSize)
          .get();

      final more = snap.docs.map((d) => ChapterCommentItem.fromDoc(d)).toList();
      if (!mounted) return;
      final existingIds = _comments
          .where((c) => !c.isLegacyInline)
          .map((c) => c.id)
          .toSet();
      final merged = [
        ..._comments,
        ...more.where((m) => !existingIds.contains(m.id)),
      ];
      final nextLast = snap.docs.isNotEmpty ? snap.docs.last : _lastDoc;
      final nextHasMore = snap.docs.length >= ChapterCommentsCache.pageSize;
      ChapterCommentsCache.updateCachedItems(
        widget.storyId,
        widget.chapterId,
        merged,
        lastCommentDoc: nextLast,
        hasMore: nextHasMore,
      );
      setState(() {
        _comments = merged;
        _lastDoc = nextLast;
        _hasMore = nextHasMore;
        _loadingMore = false;
      });
    } catch (e) {
      debugPrint('Load more comments error: $e');
      if (mounted) setState(() => _loadingMore = false);
    }
  }

  List<ChapterCommentItem> get _filteredComments {
    return _comments.where((c) {
      if (_activeParagraphFilter != null &&
          c.paragraphIndex != _activeParagraphFilter) {
        return false;
      }
      if (_filterMode == _CommentFilterMode.quoted && c.quote.isEmpty) {
        return false;
      }
      return true;
    }).toList();
  }

  Future<void> _handleSend() async {
    final l10n = AppLocalizations.of(context)!;
    final rawText = _inputController.text.trim();
    if (rawText.isEmpty || _submitting) return;

    if (_uid.isEmpty) {
      await LoginDialog.show(context);
      return;
    }

    if (ChapterCommentsCache.isInCooldown()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.commentV2CooldownNotice),
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    final text = rawText.length > ChapterCommentsCache.maxCommentChars
        ? rawText.substring(0, ChapterCommentsCache.maxCommentChars)
        : rawText;

    setState(() => _submitting = true);
    try {
      final me = await ChapterCommentsCache.getCurrentUserMini(l10n.user);
      final storyRef =
          FirebaseFirestore.instance.collection('stories').doc(widget.storyId);
      final chapterRef = storyRef.collection('chapters').doc(widget.chapterId);

      // CASE 1: Posting a Reply under an existing comment
      if (_replyTarget != null && !_replyTarget!.isLegacyInline) {
        final parent = _replyTarget!;
        final replyRef =
            chapterRef.collection('comments').doc(parent.id).collection('replies').doc();
        final replyData = <String, dynamic>{
          'userId': _uid,
          'userName': me.name,
          'userPic': me.photo,
          'text': text,
          'parentId': parent.id,
          if (_replyToMentionName != null && _replyToMentionName!.isNotEmpty)
            'replyToName': _replyToMentionName,
          'likes': <String>[],
          'likesCount': 0,
          'createdAt': FieldValue.serverTimestamp(),
        };
        await replyRef.set(replyData);
        await chapterRef.collection('comments').doc(parent.id).update({
          'repliesCount': FieldValue.increment(1),
        }).catchError((_) {});

        ChapterCommentsCache.markPostedNow();

        final newReply = ChapterCommentItem(
          id: replyRef.id,
          userId: _uid,
          userName: me.name,
          userPic: me.photo,
          text: text,
          createdAt: DateTime.now(),
          replyToName: _replyToMentionName,
        );

        final updatedList = _comments
            .map((c) => c.id == parent.id && !c.isLegacyInline
                ? c.copyWith(repliesCount: c.repliesCount + 1)
                : c)
            .toList();
        ChapterCommentsCache.updateCachedItems(
          widget.storyId,
          widget.chapterId,
          updatedList,
        );

        final replyCacheKey = '${widget.storyId}::${widget.chapterId}::${parent.id}';
        final prevPage = ChapterCommentsCache._repliesCache[replyCacheKey];
        final existingReplies = List<ChapterCommentItem>.from(
          _repliesMap[parent.id] ?? prevPage?.items ?? const [],
        )..add(newReply);
        ChapterCommentsCache._repliesCache[replyCacheKey] = CachedRepliesPage(
          items: existingReplies,
          lastDoc: _repliesLastDoc[parent.id] ?? prevPage?.lastDoc,
          hasMore: _repliesHasMore[parent.id] ?? prevPage?.hasMore ?? false,
        );

        // Notify parent comment author if not replying to self
        if (parent.userId.isNotEmpty && parent.userId != _uid) {
          NotificationService.sendInAppNotification(
            targetUserId: parent.userId,
            title: l10n.commentNotificationTitle,
            body: '${me.name}: $text',
            type: 'comment',
            relatedId: widget.storyId,
            chapterId: widget.chapterId,
            storyTitle: widget.storyTitle,
            chapterTitle: widget.chapterTitle,
            senderName: me.name,
            senderImg: me.photo,
          );
        }

        _inputController.clear();
        HapticFeedback.lightImpact();
        if (mounted) {
          setState(() {
            _comments = updatedList;
            _repliesMap[parent.id] = existingReplies;
            _expandedReplies.add(parent.id);
            _replyTarget = null;
            _replyToMentionName = null;
          });
        }
        return;
      }

      // CASE 2: Posting a top-level comment (optionally with an attached quote passage!)
      final String cleanQuote = (_attachedQuote ?? '').trim();
      final int? pIdx = _attachedParagraphIndex ?? _activeParagraphFilter;
      final commentRef = chapterRef.collection('comments').doc();
      final commentData = <String, dynamic>{
        'userId': _uid,
        'userName': me.name,
        'userPic': me.photo,
        'text': text,
        if (cleanQuote.isNotEmpty) 'quote': cleanQuote,
        if (pIdx != null && pIdx >= 0) 'paragraphIndex': pIdx,
        'likes': <String>[],
        'likesCount': 0,
        'repliesCount': 0,
        'createdAt': FieldValue.serverTimestamp(),
      };

      await commentRef.set(commentData);
      // Mirror lightweight copy to story comments for aggregation (best-effort)
      storyRef.collection('comments').doc(commentRef.id).set({
        'userId': _uid,
        'userName': me.name,
        'userPic': me.photo,
        'text': text,
        if (cleanQuote.isNotEmpty) 'quote': cleanQuote,
        if (pIdx != null && pIdx >= 0) 'paragraphIndex': pIdx,
        'chapterId': widget.chapterId,
        if (widget.chapterTitle != null) 'chapterTitle': widget.chapterTitle,
        'createdAt': FieldValue.serverTimestamp(),
      }).catchError((_) {});
      chapterRef.update({'comments': FieldValue.increment(1)}).catchError((_) {});
      storyRef.update({'stats.comments': FieldValue.increment(1)}).catchError((_) {});

      XpService().awardXp(XpAction.writeComment);
      ChapterCommentsCache.markPostedNow();

      if (widget.authorId != null &&
          widget.authorId!.isNotEmpty &&
          widget.authorId != _uid) {
        NotificationService.sendInAppNotification(
          targetUserId: widget.authorId!,
          title: l10n.commentNotificationTitle,
          body: cleanQuote.isNotEmpty
              ? l10n.quoteCommentNotificationBody(me.name, cleanQuote)
              : '${me.name}: $text',
          type: cleanQuote.isNotEmpty ? 'inline_comment' : 'comment',
          relatedId: widget.storyId,
          chapterId: widget.chapterId,
          storyTitle: widget.storyTitle,
          chapterTitle: widget.chapterTitle,
          senderName: me.name,
          senderImg: me.photo,
          notificationId: 'story_comment_${commentRef.id}',
          data: {
            if (pIdx != null) 'paragraphIndex': pIdx,
            if (cleanQuote.isNotEmpty) 'quote': cleanQuote,
          },
        );
      }
      NotificationService.handleMentions(
        content: text,
        type: 'comment',
        senderId: _uid,
        senderName: me.name,
        senderImg: me.photo,
        relatedId: widget.storyId,
      );

      final created = ChapterCommentItem(
        id: commentRef.id,
        userId: _uid,
        userName: me.name,
        userPic: me.photo,
        text: text,
        quote: cleanQuote,
        paragraphIndex: pIdx,
        createdAt: DateTime.now(),
      );

      final updated = [created, ..._comments];
      ChapterCommentsCache.updateCachedItems(
        widget.storyId,
        widget.chapterId,
        updated,
      );
      widget.onCommentCountChanged?.call(1, pIdx);

      _inputController.clear();
      HapticFeedback.lightImpact();
      if (mounted) {
        setState(() {
          _comments = updated;
          _attachedQuote = null;
          _attachedParagraphIndex = null;
        });
      }
    } catch (e) {
      debugPrint('Submit comment error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.hataOlustu(e.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Future<void> _toggleLike(
    ChapterCommentItem item, {
    String? parentCommentId,
  }) async {
    if (_uid.isEmpty) {
      await LoginDialog.show(context);
      return;
    }
    HapticFeedback.selectionClick();
    final alreadyLiked = item.likes.contains(_uid);
    final nextLikes = List<String>.from(item.likes);
    if (alreadyLiked) {
      nextLikes.remove(_uid);
    } else {
      nextLikes.add(_uid);
    }
    final nextCount =
        (item.likesCount + (alreadyLiked ? -1 : 1)).clamp(0, 1000000);
    final updatedItem = item.copyWith(likes: nextLikes, likesCount: nextCount);

    // Optimistic UI update
    if (parentCommentId != null) {
      final list = List<ChapterCommentItem>.from(_repliesMap[parentCommentId] ?? const [])
          .map((r) => r.id == item.id ? updatedItem : r)
          .toList();
      setState(() => _repliesMap[parentCommentId] = list);
      final rKey = '${widget.storyId}::${widget.chapterId}::$parentCommentId';
      final prevPage = ChapterCommentsCache._repliesCache[rKey];
      ChapterCommentsCache._repliesCache[rKey] = CachedRepliesPage(
        items: list,
        lastDoc: _repliesLastDoc[parentCommentId] ?? prevPage?.lastDoc,
        hasMore: _repliesHasMore[parentCommentId] ?? prevPage?.hasMore ?? false,
      );
    } else {
      final list = _comments
          .map((c) => c.id == item.id && c.isLegacyInline == item.isLegacyInline
              ? updatedItem
              : c)
          .toList();
      setState(() => _comments = list);
      ChapterCommentsCache.updateCachedItems(
          widget.storyId, widget.chapterId, list);
    }

    try {
      final chapterRef = FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('chapters')
          .doc(widget.chapterId);
      final DocumentReference<Map<String, dynamic>> docRef =
          parentCommentId != null
              ? chapterRef
                  .collection('comments')
                  .doc(parentCommentId)
                  .collection('replies')
                  .doc(item.id)
              : chapterRef
                  .collection(item.isLegacyInline ? 'inline_comments' : 'comments')
                  .doc(item.id);
      await docRef.update({
        'likes': alreadyLiked
            ? FieldValue.arrayRemove([_uid])
            : FieldValue.arrayUnion([_uid]),
        'likesCount': nextCount,
      });
    } catch (e) {
      debugPrint('Like toggle error: $e');
    }
  }

  Future<void> _toggleReplies(ChapterCommentItem parent) async {
    if (parent.isLegacyInline) return;
    if (_expandedReplies.contains(parent.id)) {
      setState(() => _expandedReplies.remove(parent.id));
      return;
    }
    setState(() => _expandedReplies.add(parent.id));
    final cacheKey = '${widget.storyId}::${widget.chapterId}::${parent.id}';
    if (_repliesMap.containsKey(parent.id)) return;
    final cached = ChapterCommentsCache._repliesCache[cacheKey];
    if (cached != null) {
      setState(() {
        _repliesMap[parent.id] = List<ChapterCommentItem>.from(cached.items);
        _repliesLastDoc[parent.id] = cached.lastDoc;
        _repliesHasMore[parent.id] = cached.hasMore;
      });
      return;
    }
    setState(() => _loadingReplies.add(parent.id));
    try {
      final snap = await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('chapters')
          .doc(widget.chapterId)
          .collection('comments')
          .doc(parent.id)
          .collection('replies')
          .orderBy('createdAt', descending: false)
          .limit(ChapterCommentsCache.repliesPageSize)
          .get();
      final list = snap.docs.map((d) => ChapterCommentItem.fromDoc(d)).toList();
      final nextLast = snap.docs.isNotEmpty ? snap.docs.last : null;
      final nextHasMore =
          snap.docs.length >= ChapterCommentsCache.repliesPageSize;
      ChapterCommentsCache._repliesCache[cacheKey] = CachedRepliesPage(
        items: list,
        lastDoc: nextLast,
        hasMore: nextHasMore,
      );
      if (mounted) {
        setState(() {
          _repliesMap[parent.id] = list;
          _repliesLastDoc[parent.id] = nextLast;
          _repliesHasMore[parent.id] = nextHasMore;
          _loadingReplies.remove(parent.id);
        });
      }
    } catch (e) {
      debugPrint('Load replies error: $e');
      if (mounted) setState(() => _loadingReplies.remove(parent.id));
    }
  }

  Future<void> _loadMoreReplies(ChapterCommentItem parent) async {
    if (parent.isLegacyInline || _loadingMoreReplies.contains(parent.id)) return;
    final cursor = _repliesLastDoc[parent.id];
    if (cursor == null) return;
    setState(() => _loadingMoreReplies.add(parent.id));
    try {
      final snap = await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('chapters')
          .doc(widget.chapterId)
          .collection('comments')
          .doc(parent.id)
          .collection('replies')
          .orderBy('createdAt', descending: false)
          .startAfterDocument(cursor)
          .limit(ChapterCommentsCache.repliesPageSize)
          .get();
      final more = snap.docs.map((d) => ChapterCommentItem.fromDoc(d)).toList();
      final existing =
          List<ChapterCommentItem>.from(_repliesMap[parent.id] ?? const []);
      final existingIds = existing.map((r) => r.id).toSet();
      final merged = [
        ...existing,
        ...more.where((m) => !existingIds.contains(m.id)),
      ];
      final nextLast = snap.docs.isNotEmpty ? snap.docs.last : cursor;
      final nextHasMore =
          snap.docs.length >= ChapterCommentsCache.repliesPageSize;
      final cacheKey = '${widget.storyId}::${widget.chapterId}::${parent.id}';
      ChapterCommentsCache._repliesCache[cacheKey] = CachedRepliesPage(
        items: merged,
        lastDoc: nextLast,
        hasMore: nextHasMore,
      );
      if (mounted) {
        setState(() {
          _repliesMap[parent.id] = merged;
          _repliesLastDoc[parent.id] = nextLast;
          _repliesHasMore[parent.id] = nextHasMore;
          _loadingMoreReplies.remove(parent.id);
        });
      }
    } catch (e) {
      debugPrint('Load more replies error: $e');
      if (mounted) setState(() => _loadingMoreReplies.remove(parent.id));
    }
  }

  void _startReply(ChapterCommentItem parent, {String? mentionName}) {
    if (parent.isLegacyInline) {
      // Legacy inline comments live in inline_comments without replies subcollection;
      // pre-fill @mention as a unified comment quoting the same passage!
      setState(() {
        _replyTarget = null;
        _attachedQuote = parent.quote.isNotEmpty ? parent.quote : null;
        _attachedParagraphIndex = parent.paragraphIndex;
        _inputController.text = '@${parent.userName} ';
        _inputController.selection = TextSelection.fromPosition(
          TextPosition(offset: _inputController.text.length),
        );
      });
      _inputFocus.requestFocus();
      return;
    }
    setState(() {
      _replyTarget = parent;
      _replyToMentionName = mentionName ?? parent.userName;
      _attachedQuote = null;
    });
    _inputFocus.requestFocus();
  }

  Future<void> _showReportSheet(
    ChapterCommentItem item, {
    String? parentCommentId,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    if (_uid.isEmpty) {
      await LoginDialog.show(context);
      return;
    }
    if (ChapterCommentsCache._reportedIds.contains(item.id)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.commentV2ReportSuccess)),
      );
      return;
    }

    final t = context.folio;
    final reasons = [
      l10n.commentV2ReportReasonSpam,
      l10n.commentV2ReportReasonHarassment,
      l10n.commentV2ReportReasonSpoiler,
      l10n.commentV2ReportReasonInappropriate,
    ];
    String selectedReason = reasons.first;
    final noteCtrl = TextEditingController();

    final submitted = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Container(
          padding: EdgeInsets.fromLTRB(
            18,
            12,
            18,
            MediaQuery.of(ctx).viewInsets.bottom +
                MediaQuery.of(ctx).padding.bottom +
                16,
          ),
          decoration: BoxDecoration(
            color: t.surfaceCard,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
            border: Border.all(color: t.borderSubtle, width: 0.8),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 34,
                  height: 3.5,
                  decoration: BoxDecoration(
                    color: t.borderSubtle,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.flag_outlined, size: 17, color: t.statusDanger),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.commentV2ReportTitle,
                      style: FolioTypography.body(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: t.inkPrimary,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.close_rounded, size: 18, color: t.inkMuted),
                    onPressed: () => Navigator.pop(ctx, false),
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: reasons.map((reason) {
                  final active = selectedReason == reason;
                  return ChoiceChip(
                    label: Text(
                      reason,
                      style: FolioTypography.body(
                        fontSize: 12,
                        fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                        color: active ? Colors.white : t.inkSecondary,
                      ),
                    ),
                    selected: active,
                    selectedColor: t.statusDanger,
                    backgroundColor: t.surfaceElevated,
                    side: BorderSide(
                      color: active ? t.statusDanger : t.borderSubtle,
                      width: 0.8,
                    ),
                    onSelected: (_) => setModalState(() => selectedReason = reason),
                  );
                }).toList(),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: noteCtrl,
                maxLines: 2,
                maxLength: 300,
                style: FolioTypography.body(fontSize: 13, color: t.inkPrimary),
                decoration: InputDecoration(
                  hintText: l10n.reportReason,
                  hintStyle: FolioTypography.body(fontSize: 12.5, color: t.inkMuted),
                  filled: true,
                  fillColor: t.surfaceElevated,
                  counterText: '',
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: t.borderSubtle, width: 0.8),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: t.borderSubtle, width: 0.8),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: t.statusDanger,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 11),
                  ),
                  onPressed: () => Navigator.pop(ctx, true),
                  child: Text(
                    l10n.commentV2ActionReport,
                    style: FolioTypography.body(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    final extraNote = noteCtrl.text.trim();
    WidgetsBinding.instance.addPostFrameCallback((_) => noteCtrl.dispose());

    if (submitted != true || !mounted) return;
    try {
      await FirebaseFirestore.instance.collection('reports').add({
        'reporterId': _uid,
        'userId': _uid,
        'targetType': parentCommentId != null ? 'comment_reply' : 'chapter_comment',
        'targetId': item.id,
        'targetUserId': item.userId,
        'targetName': item.userName,
        'storyId': widget.storyId,
        'chapterId': widget.chapterId,
        if (parentCommentId != null) 'parentCommentId': parentCommentId,
        'reason': selectedReason,
        'details': extraNote.isNotEmpty ? extraNote : item.text,
        'text': item.text,
        'status': 'pending',
        'createdAt': FieldValue.serverTimestamp(),
      });
      ChapterCommentsCache._reportedIds.add(item.id);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.commentV2ReportSuccess)),
        );
      }
    } catch (e) {
      debugPrint('Report comment error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.unknownError)),
        );
      }
    }
  }

  Future<void> _showEditDialog(
    ChapterCommentItem item, {
    String? parentCommentId,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final ctrl = TextEditingController(text: item.text);
    final updatedText = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: t.borderSubtle, width: 0.8),
        ),
        title: Text(
          l10n.editComment,
          style: FolioTypography.body(
            fontWeight: FontWeight.w700,
            fontSize: 15,
            color: t.inkPrimary,
          ),
        ),
        content: TextField(
          controller: ctrl,
          maxLines: 4,
          maxLength: ChapterCommentsCache.maxCommentChars,
          style: FolioTypography.body(fontSize: 13.5, color: t.inkPrimary),
          decoration: InputDecoration(
            filled: true,
            fillColor: t.surfaceElevated,
            counterText: '',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: t.borderSubtle, width: 0.8),
            ),
            contentPadding: const EdgeInsets.all(12),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel, style: TextStyle(color: t.inkSecondary)),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: t.signalCoral),
            onPressed: () => Navigator.pop(ctx, ctrl.text.trim()),
            child: Text(l10n.save),
          ),
        ],
      ),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => ctrl.dispose());
    if (updatedText == null || updatedText.isEmpty || updatedText == item.text) {
      return;
    }

    try {
      final storyRef =
          FirebaseFirestore.instance.collection('stories').doc(widget.storyId);
      final chapterRef = storyRef.collection('chapters').doc(widget.chapterId);
      final updates = <String, dynamic>{
        'text': updatedText,
        if (item.isLegacyInline) 'comment': updatedText,
        'isEdited': true,
        'updatedAt': FieldValue.serverTimestamp(),
      };
      if (parentCommentId != null) {
        await chapterRef
            .collection('comments')
            .doc(parentCommentId)
            .collection('replies')
            .doc(item.id)
            .update(updates);
        final list = List<ChapterCommentItem>.from(_repliesMap[parentCommentId] ?? const [])
            .map((r) => r.id == item.id
                ? r.copyWith(text: updatedText, isEdited: true)
                : r)
            .toList();
        final rKey = '${widget.storyId}::${widget.chapterId}::$parentCommentId';
        final prevPage = ChapterCommentsCache._repliesCache[rKey];
        ChapterCommentsCache._repliesCache[rKey] = CachedRepliesPage(
          items: list,
          lastDoc: _repliesLastDoc[parentCommentId] ?? prevPage?.lastDoc,
          hasMore: _repliesHasMore[parentCommentId] ?? prevPage?.hasMore ?? false,
        );
        if (mounted) setState(() => _repliesMap[parentCommentId] = list);
      } else {
        await chapterRef
            .collection(item.isLegacyInline ? 'inline_comments' : 'comments')
            .doc(item.id)
            .update(updates);
        if (!item.isLegacyInline) {
          storyRef.collection('comments').doc(item.id).update({
            'text': updatedText,
            'isEdited': true,
            'updatedAt': FieldValue.serverTimestamp(),
          }).catchError((_) {});
        }
        final list = _comments
            .map((c) => c.id == item.id && c.isLegacyInline == item.isLegacyInline
                ? c.copyWith(text: updatedText, isEdited: true)
                : c)
            .toList();
        ChapterCommentsCache.updateCachedItems(
            widget.storyId, widget.chapterId, list);
        if (mounted) setState(() => _comments = list);
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.commentUpdated)),
        );
      }
    } catch (e) {
      debugPrint('Update comment error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.hataOlustu(e.toString()))),
        );
      }
    }
  }

  Future<void> _deleteItem(
    ChapterCommentItem item, {
    String? parentCommentId,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final storyRef =
          FirebaseFirestore.instance.collection('stories').doc(widget.storyId);
      final chapterRef = storyRef.collection('chapters').doc(widget.chapterId);

      if (parentCommentId != null) {
        await chapterRef
            .collection('comments')
            .doc(parentCommentId)
            .collection('replies')
            .doc(item.id)
            .delete();
        await chapterRef.collection('comments').doc(parentCommentId).update({
          'repliesCount': FieldValue.increment(-1),
        }).catchError((_) {});

        final nextReplies = List<ChapterCommentItem>.from(
                _repliesMap[parentCommentId] ?? const [])
            .where((r) => r.id != item.id)
            .toList();
        final rKey = '${widget.storyId}::${widget.chapterId}::$parentCommentId';
        final prevPage = ChapterCommentsCache._repliesCache[rKey];
        ChapterCommentsCache._repliesCache[rKey] = CachedRepliesPage(
          items: nextReplies,
          lastDoc: _repliesLastDoc[parentCommentId] ?? prevPage?.lastDoc,
          hasMore: _repliesHasMore[parentCommentId] ?? prevPage?.hasMore ?? false,
        );

        final nextParents = _comments
            .map((c) => c.id == parentCommentId && !c.isLegacyInline
                ? c.copyWith(
                    repliesCount: (c.repliesCount - 1).clamp(0, 1000000),
                  )
                : c)
            .toList();
        ChapterCommentsCache.updateCachedItems(
            widget.storyId, widget.chapterId, nextParents);
        if (mounted) {
          setState(() {
            _repliesMap[parentCommentId] = nextReplies;
            _comments = nextParents;
          });
        }
      } else {
        await chapterRef
            .collection(item.isLegacyInline ? 'inline_comments' : 'comments')
            .doc(item.id)
            .delete();
        if (!item.isLegacyInline) {
          storyRef.collection('comments').doc(item.id).delete().catchError((_) {});
          chapterRef.update({'comments': FieldValue.increment(-1)}).catchError((_) {});
          storyRef.update({'stats.comments': FieldValue.increment(-1)}).catchError((_) {});
        }
        final nextList = _comments
            .where((c) => !(c.id == item.id && c.isLegacyInline == item.isLegacyInline))
            .toList();
        ChapterCommentsCache.updateCachedItems(
            widget.storyId, widget.chapterId, nextList);
        widget.onCommentCountChanged?.call(-1, item.paragraphIndex);
        if (mounted) setState(() => _comments = nextList);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.commentDeleted)),
        );
      }
    } catch (e) {
      debugPrint('Delete comment error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.hataOlustu(e.toString()))),
        );
      }
    }
  }

  void _showItemMenu(
    ChapterCommentItem item, {
    String? parentCommentId,
  }) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;
    final bool isOwner = _uid.isNotEmpty && item.userId == _uid;
    final bool isStoryAuthor =
        _uid.isNotEmpty && widget.authorId != null && widget.authorId == _uid;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        margin: const EdgeInsets.fromLTRB(12, 0, 12, 14),
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: t.borderSubtle, width: 0.8),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 8),
              Container(
                width: 32,
                height: 3.5,
                decoration: BoxDecoration(
                  color: t.borderSubtle,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              if (isOwner)
                ListTile(
                  dense: true,
                  leading: Icon(Icons.edit_outlined, size: 18, color: t.inkPrimary),
                  title: Text(
                    l10n.edit,
                    style: FolioTypography.body(fontSize: 13.5, color: t.inkPrimary),
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    _showEditDialog(item, parentCommentId: parentCommentId);
                  },
                ),
              if (!isOwner)
                ListTile(
                  dense: true,
                  leading: Icon(Icons.flag_outlined, size: 18, color: t.statusDanger),
                  title: Text(
                    l10n.commentV2ActionReport,
                    style: FolioTypography.body(fontSize: 13.5, color: t.statusDanger),
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    _showReportSheet(item, parentCommentId: parentCommentId);
                  },
                ),
              if (isOwner || isStoryAuthor)
                ListTile(
                  dense: true,
                  leading: Icon(Icons.delete_outline_rounded,
                      size: 18, color: t.statusDanger),
                  title: Text(
                    l10n.delete,
                    style: FolioTypography.body(fontSize: 13.5, color: t.statusDanger),
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    _deleteItem(item, parentCommentId: parentCommentId);
                  },
                ),
              const SizedBox(height: 6),
            ],
          ),
        ),
      ),
    );
  }

  String _relativeTime(DateTime dt) {
    final localeCode = Localizations.localeOf(context).languageCode;
    return timeago.format(dt, locale: localeCode == 'tr' ? 'tr' : 'en_short');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final visible = _filteredComments;
    final quotedCount = _comments.where((c) => c.quote.isNotEmpty).length;

    return Container(
      height: MediaQuery.of(context).size.height * 0.74,
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
        border: Border(
          top: BorderSide(color: t.borderSubtle, width: 0.8),
          left: BorderSide(color: t.borderSubtle, width: 0.8),
          right: BorderSide(color: t.borderSubtle, width: 0.8),
        ),
      ),
      child: Column(
        children: [
          // Compact handle + refined header
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 10, 6),
            child: Column(
              children: [
                Container(
                  width: 34,
                  height: 3.5,
                  decoration: BoxDecoration(
                    color: t.borderSubtle,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.chat_bubble_outline_rounded,
                        size: 16, color: t.signalCoral),
                    const SizedBox(width: 7),
                    Text(
                      l10n.commentV2Title,
                      style: FolioTypography.body(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: t.inkPrimary,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${visible.length}',
                      style: FolioTypography.mono(
                        fontSize: 11.5,
                        color: t.inkMuted,
                      ),
                    ),
                    const Spacer(),
                    // Delicate filter pills
                    _buildFilterPill(
                      t: t,
                      label: l10n.commentV2FilterAll,
                      selected: _filterMode == _CommentFilterMode.all &&
                          _activeParagraphFilter == null,
                      onTap: () => setState(() {
                        _filterMode = _CommentFilterMode.all;
                        _activeParagraphFilter = null;
                      }),
                    ),
                    if (quotedCount > 0) ...[
                      const SizedBox(width: 5),
                      _buildFilterPill(
                        t: t,
                        label: '${l10n.commentV2FilterQuoted} ($quotedCount)',
                        selected: _filterMode == _CommentFilterMode.quoted &&
                            _activeParagraphFilter == null,
                        onTap: () => setState(() {
                          _filterMode = _CommentFilterMode.quoted;
                          _activeParagraphFilter = null;
                        }),
                      ),
                    ],
                    const SizedBox(width: 4),
                    IconButton(
                      icon: Icon(Icons.close_rounded, size: 19, color: t.inkMuted),
                      visualDensity: VisualDensity.compact,
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                if (_activeParagraphFilter != null) ...[
                  const SizedBox(height: 4),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: InkWell(
                      onTap: () => setState(() => _activeParagraphFilter = null),
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 9, vertical: 3),
                        decoration: BoxDecoration(
                          color: t.signalCoral.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              l10n.commentV2ParagraphLabel(
                                  _activeParagraphFilter! + 1),
                              style: FolioTypography.mono(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                color: t.signalCoral,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Icon(Icons.close_rounded,
                                size: 12, color: t.signalCoral),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          Divider(height: 0.8, thickness: 0.6, color: t.borderSubtle),

          // Unified Comments List
          Expanded(
            child: _loading
                ? Center(
                    child: SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: t.signalCoral,
                      ),
                    ),
                  )
                : visible.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 28),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.format_quote_rounded,
                                  size: 28,
                                  color: t.inkMuted.withValues(alpha: 0.55)),
                              const SizedBox(height: 8),
                              Text(
                                l10n.commentV2SelectHint,
                                textAlign: TextAlign.center,
                                style: FolioTypography.body(
                                  fontSize: 12.5,
                                  color: t.inkMuted,
                                  height: 1.45,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : RefreshIndicator(
                        color: t.signalCoral,
                        onRefresh: () => _loadInitial(force: true),
                        child: ListView.separated(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 6),
                          itemCount: visible.length + (_hasMore ? 1 : 0),
                          separatorBuilder: (_, __) => Divider(
                            height: 0.6,
                            thickness: 0.5,
                            color: t.borderSubtle.withValues(alpha: 0.7),
                          ),
                          itemBuilder: (context, idx) {
                            if (idx >= visible.length) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                child: Center(
                                  child: TextButton(
                                    onPressed: _loadingMore ? null : _loadMore,
                                    child: _loadingMore
                                        ? SizedBox(
                                            width: 16,
                                            height: 16,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 1.8,
                                              color: t.signalCoral,
                                            ),
                                          )
                                        : Text(
                                            l10n.commentV2LoadMore,
                                            style: FolioTypography.body(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                              color: t.signalCoral,
                                            ),
                                          ),
                                  ),
                                ),
                              );
                            }
                            return _buildCommentRow(visible[idx], t, l10n);
                          },
                        ),
                      ),
          ),

          // Refined Sticky Composer (with delicate quote / reply chip)
          _buildComposer(t, l10n),
        ],
      ),
    );
  }

  Widget _buildFilterPill({
    required FolioTokens t,
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
        decoration: BoxDecoration(
          color: selected
              ? t.signalCoral.withValues(alpha: 0.14)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected
                ? t.signalCoral.withValues(alpha: 0.45)
                : t.borderSubtle,
            width: 0.7,
          ),
        ),
        child: Text(
          label,
          style: FolioTypography.body(
            fontSize: 11,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? t.signalCoral : t.inkMuted,
          ),
        ),
      ),
    );
  }

  Widget _buildCommentRow(
    ChapterCommentItem item,
    FolioTokens t,
    AppLocalizations l10n,
  ) {
    final bool isLiked = _uid.isNotEmpty && item.likes.contains(_uid);
    final bool isAuthor =
        widget.authorId != null && item.userId == widget.authorId;
    final bool repliesOpen = _expandedReplies.contains(item.id);
    final bool loadingReplies = _loadingReplies.contains(item.id);
    final replies = _repliesMap[item.id] ?? const <ChapterCommentItem>[];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CodexAvatar(
                imageUrl: item.userPic,
                name: item.userName,
                radius: 14,
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Single compact header line
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            item.userName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: FolioTypography.body(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                              color: t.inkPrimary,
                            ),
                          ),
                        ),
                        if (isAuthor) ...[
                          const SizedBox(width: 5),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 5, vertical: 1),
                            decoration: BoxDecoration(
                              color: t.signalCoral.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              l10n.commentV2AuthorBadge,
                              style: FolioTypography.mono(
                                fontSize: 9,
                                fontWeight: FontWeight.w700,
                                color: t.signalCoral,
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(width: 6),
                        Text(
                          _relativeTime(item.createdAt),
                          style: FolioTypography.mono(
                            fontSize: 10,
                            color: t.inkMuted,
                          ),
                        ),
                        if (item.isEdited) ...[
                          const SizedBox(width: 4),
                          Text(
                            '· ${l10n.messageEdited}',
                            style: FolioTypography.mono(
                              fontSize: 9.5,
                              color: t.inkMuted,
                            ),
                          ),
                        ],
                        const Spacer(),
                        InkWell(
                          onTap: () => _showItemMenu(item),
                          borderRadius: BorderRadius.circular(12),
                          child: Padding(
                            padding: const EdgeInsets.all(2),
                            child: Icon(Icons.more_horiz_rounded,
                                size: 16, color: t.inkMuted),
                          ),
                        ),
                      ],
                    ),

                    // Delicate compact quoted passage bar (if selected text exists)
                    if (item.quote.isNotEmpty) ...[
                      const SizedBox(height: 5),
                      GestureDetector(
                        onTap: item.paragraphIndex != null &&
                                widget.onJumpToParagraph != null
                            ? () {
                                Navigator.pop(context);
                                widget.onJumpToParagraph!(item.paragraphIndex!);
                              }
                            : null,
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 5),
                          decoration: BoxDecoration(
                            color: t.signalCoral.withValues(alpha: 0.06),
                            borderRadius: const BorderRadius.only(
                              topRight: Radius.circular(7),
                              bottomRight: Radius.circular(7),
                            ),
                            border: Border(
                              left: BorderSide(
                                  color: t.signalCoral.withValues(alpha: 0.75),
                                  width: 2),
                            ),
                          ),
                          child: Text(
                            '“${item.quote}”',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.merriweather(
                              fontSize: 11,
                              fontStyle: FontStyle.italic,
                              color: t.inkSecondary,
                              height: 1.35,
                            ),
                          ),
                        ),
                      ),
                    ],

                    const SizedBox(height: 4),
                    Text(
                      item.text,
                      style: FolioTypography.body(
                        fontSize: 13.5,
                        color: t.inkPrimary,
                        height: 1.45,
                      ),
                    ),

                    // Subtle micro-action row: Like · Reply · Report
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        InkWell(
                          onTap: () => _toggleLike(item),
                          borderRadius: BorderRadius.circular(10),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 2, vertical: 2),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  isLiked
                                      ? Icons.favorite_rounded
                                      : Icons.favorite_border_rounded,
                                  size: 13.5,
                                  color: isLiked ? t.signalCoral : t.inkMuted,
                                ),
                                if (item.likesCount > 0) ...[
                                  const SizedBox(width: 3),
                                  Text(
                                    '${item.likesCount}',
                                    style: FolioTypography.mono(
                                      fontSize: 10.5,
                                      color:
                                          isLiked ? t.signalCoral : t.inkMuted,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        InkWell(
                          onTap: () => _startReply(item),
                          borderRadius: BorderRadius.circular(10),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 2, vertical: 2),
                            child: Text(
                              l10n.commentV2ActionReply,
                              style: FolioTypography.body(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color: t.inkMuted,
                              ),
                            ),
                          ),
                        ),
                        if (_uid != item.userId) ...[
                          const SizedBox(width: 14),
                          InkWell(
                            onTap: () => _showReportSheet(item),
                            borderRadius: BorderRadius.circular(10),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 2, vertical: 2),
                              child: Text(
                                l10n.commentV2ActionReport,
                                style: FolioTypography.body(
                                  fontSize: 11,
                                  color: t.inkMuted.withValues(alpha: 0.75),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),

                    // Collapsible Replies Thread Toggle
                    if (!item.isLegacyInline && item.repliesCount > 0) ...[
                      const SizedBox(height: 6),
                      GestureDetector(
                        onTap: () => _toggleReplies(item),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 16,
                              height: 1,
                              color: t.borderSubtle,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              repliesOpen
                                  ? l10n.commentV2HideReplies
                                  : l10n.commentV2ViewReplies(item.repliesCount),
                              style: FolioTypography.body(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: t.signalCoral,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],

                    if (repliesOpen) ...[
                      const SizedBox(height: 6),
                      if (loadingReplies)
                        Padding(
                          padding: const EdgeInsets.only(left: 10, top: 4),
                          child: SizedBox(
                            width: 14,
                            height: 14,
                            child: CircularProgressIndicator(
                              strokeWidth: 1.6,
                              color: t.signalCoral,
                            ),
                          ),
                        )
                      else
                        Container(
                          margin: const EdgeInsets.only(left: 4),
                          padding: const EdgeInsets.only(left: 10),
                          decoration: BoxDecoration(
                            border: Border(
                              left: BorderSide(
                                color: t.borderSubtle,
                                width: 1.4,
                              ),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ...replies.map((reply) =>
                                  _buildReplyRow(item, reply, t, l10n)),
                              if (_repliesHasMore[item.id] == true)
                                Padding(
                                  padding: const EdgeInsets.only(top: 4),
                                  child: InkWell(
                                    onTap: _loadingMoreReplies.contains(item.id)
                                        ? null
                                        : () => _loadMoreReplies(item),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 4),
                                      child: _loadingMoreReplies
                                              .contains(item.id)
                                          ? SizedBox(
                                              width: 12,
                                              height: 12,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 1.5,
                                                color: t.signalCoral,
                                              ),
                                            )
                                          : Text(
                                              l10n.loadMore,
                                              style: FolioTypography.body(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w600,
                                                color: t.signalCoral,
                                              ),
                                            ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReplyRow(
    ChapterCommentItem parent,
    ChapterCommentItem reply,
    FolioTokens t,
    AppLocalizations l10n,
  ) {
    final bool isLiked = _uid.isNotEmpty && reply.likes.contains(_uid);
    final bool isAuthor =
        widget.authorId != null && reply.userId == widget.authorId;

    return Padding(
      padding: const EdgeInsets.only(top: 6, bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CodexAvatar(
            imageUrl: reply.userPic,
            name: reply.userName,
            radius: 11,
          ),
          const SizedBox(width: 7),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        reply.userName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.body(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: t.inkPrimary,
                        ),
                      ),
                    ),
                    if (isAuthor) ...[
                      const SizedBox(width: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 4, vertical: 0.5),
                        decoration: BoxDecoration(
                          color: t.signalCoral.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: Text(
                          l10n.commentV2AuthorBadge,
                          style: FolioTypography.mono(
                            fontSize: 8.5,
                            fontWeight: FontWeight.w700,
                            color: t.signalCoral,
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(width: 5),
                    Text(
                      _relativeTime(reply.createdAt),
                      style: FolioTypography.mono(
                        fontSize: 9.5,
                        color: t.inkMuted,
                      ),
                    ),
                    if (reply.isEdited) ...[
                      const SizedBox(width: 4),
                      Text(
                        '· ${l10n.messageEdited}',
                        style: FolioTypography.mono(
                          fontSize: 9,
                          color: t.inkMuted,
                        ),
                      ),
                    ],
                    const Spacer(),
                    InkWell(
                      onTap: () =>
                          _showItemMenu(reply, parentCommentId: parent.id),
                      child: Icon(Icons.more_horiz_rounded,
                          size: 14, color: t.inkMuted),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text.rich(
                  TextSpan(
                    style: FolioTypography.body(
                      fontSize: 12.5,
                      color: t.inkPrimary,
                      height: 1.4,
                    ),
                    children: [
                      if (reply.replyToName != null &&
                          reply.replyToName!.isNotEmpty)
                        TextSpan(
                          text: '@${reply.replyToName} ',
                          style: TextStyle(
                            color: t.signalCoral,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      TextSpan(text: reply.text),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    InkWell(
                      onTap: () =>
                          _toggleLike(reply, parentCommentId: parent.id),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isLiked
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            size: 12,
                            color: isLiked ? t.signalCoral : t.inkMuted,
                          ),
                          if (reply.likesCount > 0) ...[
                            const SizedBox(width: 3),
                            Text(
                              '${reply.likesCount}',
                              style: FolioTypography.mono(
                                fontSize: 10,
                                color: isLiked ? t.signalCoral : t.inkMuted,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    InkWell(
                      onTap: () =>
                          _startReply(parent, mentionName: reply.userName),
                      child: Text(
                        l10n.commentV2ActionReply,
                        style: FolioTypography.body(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                          color: t.inkMuted,
                        ),
                      ),
                    ),
                    if (_uid != reply.userId) ...[
                      const SizedBox(width: 12),
                      InkWell(
                        onTap: () => _showReportSheet(reply,
                            parentCommentId: parent.id),
                        child: Text(
                          l10n.commentV2ActionReport,
                          style: FolioTypography.body(
                            fontSize: 10,
                            color: t.inkMuted.withValues(alpha: 0.75),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComposer(FolioTokens t, AppLocalizations l10n) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        12,
        8,
        12,
        MediaQuery.of(context).viewInsets.bottom +
            MediaQuery.of(context).padding.bottom +
            10,
      ),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        border: Border(top: BorderSide(color: t.borderSubtle, width: 0.7)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Attached selected text preview (delicate, slim, removable)
          if (_attachedQuote != null && _attachedQuote!.isNotEmpty)
            Container(
              margin: const EdgeInsets.only(bottom: 7),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: t.signalCoral.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(10),
                border: Border(
                  left: BorderSide(color: t.signalCoral, width: 2.2),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.commentV2SelectedPassage,
                          style: FolioTypography.mono(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w700,
                            color: t.signalCoral,
                          ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          '“$_attachedQuote”',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.merriweather(
                            fontSize: 11,
                            fontStyle: FontStyle.italic,
                            color: t.inkSecondary,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 6),
                  InkWell(
                    onTap: () => setState(() {
                      _attachedQuote = null;
                      _attachedParagraphIndex = null;
                    }),
                    borderRadius: BorderRadius.circular(12),
                    child: Icon(Icons.close_rounded, size: 15, color: t.inkMuted),
                  ),
                ],
              ),
            ),

          // Active Reply Banner
          if (_replyTarget != null)
            Container(
              margin: const EdgeInsets.only(bottom: 6),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: t.surfaceElevated,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(Icons.subdirectory_arrow_right_rounded,
                      size: 13, color: t.signalCoral),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      l10n.commentV2ReplyingTo(
                          _replyToMentionName ?? _replyTarget!.userName),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FolioTypography.body(
                        fontSize: 11.5,
                        color: t.inkSecondary,
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () => setState(() {
                      _replyTarget = null;
                      _replyToMentionName = null;
                    }),
                    child: Icon(Icons.close_rounded, size: 14, color: t.inkMuted),
                  ),
                ],
              ),
            ),

          // Compact Pill Input Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: t.surfaceElevated,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: t.borderSubtle, width: 0.7),
                  ),
                  child: TextField(
                    controller: _inputController,
                    focusNode: _inputFocus,
                    minLines: 1,
                    maxLines: 3,
                    maxLength: ChapterCommentsCache.maxCommentChars,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _handleSend(),
                    style: FolioTypography.body(
                        fontSize: 13.5, color: t.inkPrimary),
                    decoration: InputDecoration(
                      counterText: '',
                      hintText: _replyTarget != null
                          ? l10n.commentV2ReplyPlaceholder(
                              _replyToMentionName ?? _replyTarget!.userName)
                          : l10n.commentV2WritePlaceholder,
                      hintStyle: FolioTypography.body(
                          fontSize: 13, color: t.inkMuted),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 9),
                      isDense: true,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 7),
              Material(
                color: t.signalCoral,
                shape: const CircleBorder(),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: _submitting ? null : _handleSend,
                  child: SizedBox(
                    width: 36,
                    height: 36,
                    child: Center(
                      child: _submitting
                          ? const SizedBox(
                              width: 15,
                              height: 15,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(
                              Icons.arrow_upward_rounded,
                              size: 18,
                              color: Colors.white,
                            ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
