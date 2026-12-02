import 'dart:convert';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../services/notification_service.dart';
import '../../../../services/xp_service.dart';
import '../../../../utils/web_url_helper.dart';
import '../../../../widgets/auth/login_dialog.dart';
import '../../../../widgets/skeleton/skeleton_loaders.dart';
import '../../../../widgets/story/add_to_playlist_sheet.dart';
import '../profile/web_public_profile_screen.dart';

enum ReadingTheme { light, dark, sepia, paper }

class WebReadingScreen extends StatefulWidget {
  final String? storyTitle;
  final String? chapterTitle;
  final String? chapterContent;
  final String storyId;
  final String chapterId;
  final String? imageUrl;
  final int? chapterIndex;
  final String? authorId;
  final String? authorName;

  const WebReadingScreen({
    super.key,
    this.storyTitle,
    this.chapterTitle,
    this.chapterContent,
    required this.storyId,
    required this.chapterId,
    this.imageUrl,
    this.chapterIndex,
    this.authorId,
    this.authorName,
  });

  @override
  State<WebReadingScreen> createState() => _WebReadingScreenState();
}

class _WebReadingScreenState extends State<WebReadingScreen> {
  String _title = "";
  String _content = "";
  String _storyTitle = "";
  String _authorId = "";
  String _authorName = "";
  String _currentChapterId = "";
  int _currentIndex = 0;
  bool _isLoading = true;

  // Settings & UI State
  double _fontSize = 20.0;
  bool _isSerif = true;
  double _lineHeight = 1.8;
  double _contentWidth = 740.0;
  ReadingTheme _theme = ReadingTheme.paper;

  bool _showLeftSidebar = true;
  // Right sidebar: null = closed, 'appearance' = settings, 'comments' = comments drawer
  String? _activeRightSidebar;

  final ValueNotifier<double> _scrollProgressNotifier = ValueNotifier(0.0);
  final ScrollController _scrollController = ScrollController();
  List<DocumentSnapshot> _allChapters = [];

  // Interactions State
  bool _isLiked = false;
  int _likesCount = 0;
  int _commentsCount = 0;
  bool _isLiking = false;
  bool _isInLibrary = false;
  bool _isTogglingLibrary = false;

  final TextEditingController _commentController = TextEditingController();
  final TextEditingController _sidebarCommentController = TextEditingController();
  bool _isSubmittingComment = false;

  String get _currentUserId => FirebaseAuth.instance.currentUser?.uid ?? "";

  @override
  void initState() {
    super.initState();
    _storyTitle = widget.storyTitle ?? "";
    _title = widget.chapterTitle ?? "";
    _content = _parseCleanContent(widget.chapterContent);
    _currentIndex = widget.chapterIndex ?? 0;
    _currentChapterId = widget.chapterId;
    _authorId = widget.authorId ?? "";
    _authorName = widget.authorName ?? "";

    _scrollController.addListener(_onScroll);
    _initData();
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _scrollProgressNotifier.dispose();
    _commentController.dispose();
    _sidebarCommentController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final max = _scrollController.position.maxScrollExtent;
    if (max <= 0) return;
    final progress = (_scrollController.offset / max).clamp(0.0, 1.0);
    if ((progress - _scrollProgressNotifier.value).abs() < 0.001) return;
    _scrollProgressNotifier.value = progress;
  }

  /// Clean string from JSON / Quill Delta / AppFlowy structures
  static String _parseCleanContent(dynamic raw) {
    if (raw == null) return "";
    String str = raw.toString().trim();
    if (str.isEmpty) return "";

    if (str.startsWith('{') || str.startsWith('[') || str.contains('"document"') || str.contains('"delta"')) {
      try {
        final dynamic decoded = jsonDecode(str);
        final buffer = StringBuffer();
        _extractTextFromDecoded(decoded, buffer);
        final extracted = buffer.toString().trim();
        if (extracted.isNotEmpty) {
          return extracted;
        }
      } catch (_) {
        // Regex cleanup fallback for unparsed JSON artifacts
        String cleaned = str
            .replaceAll(RegExp(r'\{"type":"paragraph"[^\}]*\}'), '')
            .replaceAll(RegExp(r'\{"delta":\[\]\}'), '')
            .replaceAll(RegExp(r'"\}\]\}\},?'), '')
            .replaceAll(RegExp(r'\\n'), '\n')
            .replaceAll(RegExp(r'\\"'), '"')
            .trim();
        return cleaned;
      }
    }
    return str;
  }

  static void _extractTextFromDecoded(dynamic node, StringBuffer buffer) {
    if (node == null) return;
    if (node is Map) {
      if (node.containsKey('document')) {
        _extractTextFromDecoded(node['document'], buffer);
        return;
      }
      if (node.containsKey('delta')) {
        _extractTextFromDecoded(node['delta'], buffer);
        buffer.writeln();
        return;
      }
      if (node.containsKey('insert') && node['insert'] is String) {
        buffer.write(node['insert']);
        return;
      }
      if (node.containsKey('children') && node['children'] is List) {
        for (final child in node['children']) {
          _extractTextFromDecoded(child, buffer);
        }
        return;
      }
    } else if (node is List) {
      for (final item in node) {
        _extractTextFromDecoded(item, buffer);
      }
    }
  }

  Future<void> _initData() async {
    await _fetchAllChapters();
    if (_title.isEmpty || _content.isEmpty || _storyTitle.isEmpty || _authorId.isEmpty) {
      await _loadInitialData();
    } else {
      if (mounted) setState(() => _isLoading = false);
      _markAsRead(_currentChapterId);
      _checkChapterInteractions(_currentChapterId);
      _checkLibraryStatus();
      WebUrlHelper.setUrl('/read?storyId=${widget.storyId}&chapterId=$_currentChapterId');
      if (_title.isNotEmpty) {
        WebUrlHelper.setTitle('$_title - $_storyTitle - Codex');
      }
    }
  }

  Future<void> _fetchAllChapters() async {
    try {
      final snap = await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('chapters')
          .orderBy('publishedDate')
          .get();
      if (mounted) setState(() => _allChapters = snap.docs);
    } catch (e) {
      debugPrint("Error fetching chapters: $e");
    }
  }

  Future<String> _resolveChapterContent(
    DocumentReference<Map<String, dynamic>> chapterRef,
    Map<String, dynamic> cData,
  ) async {
    final direct = _parseCleanContent(cData['content']);
    if (direct.isNotEmpty) return direct;
    final bool hasPrivate =
        cData['hasPrivateContent'] == true || cData['isPaidLocked'] == true;
    if (!hasPrivate) return direct;
    try {
      final privateDoc =
          await chapterRef.collection('private').doc('content').get();
      final resolved = _parseCleanContent(privateDoc.data()?['content']);
      if (resolved.isNotEmpty) return resolved;
    } catch (_) {
      try {
        final res = await FirebaseFunctions.instance
            .httpsCallable('getChapterContent')
            .call({
          'storyId': widget.storyId,
          'chapterId': chapterRef.id,
        });
        return _parseCleanContent((res.data as Map?)?['content']);
      } catch (_) {}
    }
    return '';
  }

  Future<void> _loadInitialData() async {
    try {
      if (_storyTitle.isEmpty || _authorId.isEmpty) {
        final storyDoc = await FirebaseFirestore.instance.collection('stories').doc(widget.storyId).get();
        if (!mounted) return;
        if (storyDoc.exists) {
          final sData = storyDoc.data() ?? {};
          setState(() {
            _storyTitle = sData['title'] ?? _storyTitle;
            _authorId = sData['authorId'] ?? _authorId;
            _authorName = sData['authorName'] ?? sData['author'] ?? _authorName;
          });
        }
      }

      if (_title.isEmpty || _content.isEmpty) {
        final chapterDoc = await FirebaseFirestore.instance
            .collection('stories').doc(widget.storyId)
            .collection('chapters').doc(_currentChapterId).get();
        if (chapterDoc.exists) {
          final cData = chapterDoc.data() ?? {};
          final resolvedContent =
              await _resolveChapterContent(chapterDoc.reference, cData);
          if (!mounted) return;
          setState(() {
            _title = cData['title'] ?? "";
            _content = resolvedContent;
            _likesCount = (cData['likes'] as num?)?.toInt() ?? 0;
            _commentsCount = (cData['comments'] as num?)?.toInt() ?? 0;
          });
        }
      }

      if (widget.chapterIndex == null && _allChapters.isNotEmpty) {
        for (int i = 0; i < _allChapters.length; i++) {
          if (_allChapters[i].id == _currentChapterId) {
            if (mounted) setState(() => _currentIndex = i);
            break;
          }
        }
      }
    } catch (e) {
      debugPrint("Error loading data: $e");
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
        _markAsRead(_currentChapterId);
        _checkChapterInteractions(_currentChapterId);
        _checkLibraryStatus();
      }
    }
  }

  Future<void> _loadChapter(int index) async {
    if (index < 0 || index >= _allChapters.length) return;
    setState(() => _isLoading = true);
    if (_scrollController.hasClients) {
      _scrollController.animateTo(0, duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
    }

    try {
      final doc = _allChapters[index];
      final data = doc.data() as Map<String, dynamic>;
      final newChapterId = doc.id;
      final resolvedContent = await _resolveChapterContent(
        doc.reference as DocumentReference<Map<String, dynamic>>,
        data,
      );
      if (!mounted) return;
      setState(() {
        _currentIndex = index;
        _currentChapterId = newChapterId;
        _title = data['title'] ?? "";
        _content = resolvedContent;
        _likesCount = (data['likes'] as num?)?.toInt() ?? 0;
        _commentsCount = (data['comments'] as num?)?.toInt() ?? 0;
      });
      WebUrlHelper.replaceUrl('/read?storyId=${widget.storyId}&chapterId=$newChapterId');
      WebUrlHelper.setTitle('${data['title'] ?? ""} - $_storyTitle - Codex');
      _markAsRead(newChapterId);
      _checkChapterInteractions(newChapterId);
    } catch (e) {
      debugPrint("Error loading chapter: $e");
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _checkChapterInteractions(String chapterId) async {
    if (_currentUserId.isEmpty || chapterId.isEmpty) return;
    try {
      final storyRef = FirebaseFirestore.instance.collection('stories').doc(widget.storyId);
      final chapterRef = storyRef.collection('chapters').doc(chapterId);

      // 1. Check if user liked this chapter
      final likeDoc = await chapterRef.collection('chapter_likes').doc(_currentUserId).get();

      // 2. Refresh likes and comments count
      final cDoc = await chapterRef.get();
      if (mounted && cDoc.exists) {
        final cData = cDoc.data() ?? {};
        setState(() {
          _isLiked = likeDoc.exists;
          _likesCount = (cData['likes'] as num?)?.toInt() ?? 0;
          _commentsCount = (cData['comments'] as num?)?.toInt() ?? 0;
        });
      }
    } catch (e) {
      debugPrint("Error checking chapter interactions: $e");
    }
  }

  Future<void> _checkLibraryStatus() async {
    if (_currentUserId.isEmpty || widget.storyId.isEmpty) return;
    try {
      final libDoc = await FirebaseFirestore.instance
          .collection('users').doc(_currentUserId)
          .collection('library').doc(widget.storyId)
          .get();
      if (mounted) {
        setState(() => _isInLibrary = libDoc.exists);
      }
    } catch (e) {
      debugPrint("Error checking library status: $e");
    }
  }

  void _markAsRead(String currentChapterId) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    try {
      final firestore = FirebaseFirestore.instance;
      firestore.collection('stories').doc(widget.storyId).update({
        'stats.views': FieldValue.increment(1),
      });

      firestore
          .collection('stories').doc(widget.storyId)
          .collection('chapters').doc(currentChapterId)
          .update({'views': FieldValue.increment(1)});

      await firestore
          .collection('users').doc(user.uid)
          .collection('library').doc(widget.storyId)
          .set({
            'lastReadAt': FieldValue.serverTimestamp(),
            'lastChapterId': currentChapterId,
            'lastChapterTitle': _title,
            'lastChapterIndex': _currentIndex,
          }, SetOptions(merge: true));
    } catch (e) {
      debugPrint("Error marking as read: $e");
    }
  }

  // ─── Library Toggle Feature ────────────────────────────────
  Future<void> _toggleLibrary() async {
    if (_currentUserId.isEmpty) {
      LoginDialog.show(context);
      return;
    }
    if (_isTogglingLibrary) return;

    final l10n = AppLocalizations.of(context)!;
    final isAdding = !_isInLibrary;

    setState(() {
      _isTogglingLibrary = true;
      _isInLibrary = isAdding;
    });

    try {
      final libRef = FirebaseFirestore.instance
          .collection('users').doc(_currentUserId)
          .collection('library').doc(widget.storyId);

      if (isAdding) {
        await libRef.set({
          'addedAt': FieldValue.serverTimestamp(),
          'storyId': widget.storyId,
          'lastReadAt': FieldValue.serverTimestamp(),
          'lastChapterId': _currentChapterId,
          'lastChapterTitle': _title,
          'lastChapterIndex': _currentIndex,
        }, SetOptions(merge: true));

        await FirebaseFirestore.instance.collection('stories').doc(widget.storyId).update({
          'stats.library_count': FieldValue.increment(1),
        }).catchError((_) {});
      } else {
        await libRef.delete();
        await FirebaseFirestore.instance.collection('stories').doc(widget.storyId).update({
          'stats.library_count': FieldValue.increment(-1),
        }).catchError((_) {});
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(isAdding ? l10n.addedToLibrary : l10n.removedFromLibrary),
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      debugPrint("Error toggling library: $e");
      if (mounted) {
        setState(() => _isInLibrary = !isAdding);
      }
    } finally {
      if (mounted) setState(() => _isTogglingLibrary = false);
    }
  }

  // ─── Reading List Dialog ───────────────────────────────────
  void _openAddToReadingListDialog() {
    if (_currentUserId.isEmpty) {
      LoginDialog.show(context);
      return;
    }

    final isDark = _theme == ReadingTheme.dark;
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480, maxHeight: 560),
          child: Container(
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1E1E2C) : Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            clipBehavior: Clip.antiAlias,
            child: AddToPlaylistSheet(
              storyId: widget.storyId,
              currentUserId: _currentUserId,
            ),
          ),
        ),
      ),
    );
  }

  // ─── Like Feature ──────────────────────────────────────────
  Future<void> _toggleLike() async {
    if (_currentUserId.isEmpty) {
      LoginDialog.show(context);
      return;
    }
    if (_isLiking) return;

    final l10n = AppLocalizations.of(context)!;
    final newLikeStatus = !_isLiked;

    setState(() {
      _isLiking = true;
      _isLiked = newLikeStatus;
      _likesCount += newLikeStatus ? 1 : -1;
      if (_likesCount < 0) _likesCount = 0;
    });

    try {
      final storyRef = FirebaseFirestore.instance.collection('stories').doc(widget.storyId);
      final chapterRef = storyRef.collection('chapters').doc(_currentChapterId);
      final batch = FirebaseFirestore.instance.batch();

      if (newLikeStatus) {
        batch.set(chapterRef.collection('chapter_likes').doc(_currentUserId), {
          'timestamp': FieldValue.serverTimestamp(),
        });
        batch.update(chapterRef, {'likes': FieldValue.increment(1)});
        batch.update(storyRef, {'stats.likes': FieldValue.increment(1)});
      } else {
        batch.delete(chapterRef.collection('chapter_likes').doc(_currentUserId));
        batch.update(chapterRef, {'likes': FieldValue.increment(-1)});
        batch.update(storyRef, {'stats.likes': FieldValue.increment(-1)});
      }

      await batch.commit();

      if (newLikeStatus) {
        XpService().awardXp(XpAction.likeStory);
        final user = FirebaseAuth.instance.currentUser;
        final name = user?.displayName ?? l10n.anonymous;

        if (_authorId.isNotEmpty && _authorId != _currentUserId) {
          NotificationService.sendInAppNotification(
            targetUserId: _authorId,
            title: l10n.newLikeTitle,
            body: l10n.likedStoryNotif(name, _title.isNotEmpty ? _title : _storyTitle),
            type: 'like',
            relatedId: widget.storyId,
            chapterId: _currentChapterId,
            storyTitle: _storyTitle,
            senderName: name,
            senderImg: user?.photoURL,
          );
        }
      }
    } catch (e) {
      debugPrint("Error toggling like: $e");
      if (mounted) {
        setState(() {
          _isLiked = !newLikeStatus;
          _likesCount += newLikeStatus ? -1 : 1;
        });
      }
    } finally {
      if (mounted) setState(() => _isLiking = false);
    }
  }

  // ─── Comment Feature ───────────────────────────────────────
  Future<void> _submitComment(TextEditingController controller) async {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    if (_currentUserId.isEmpty) {
      LoginDialog.show(context);
      return;
    }

    final l10n = AppLocalizations.of(context)!;
    setState(() => _isSubmittingComment = true);

    try {
      final userDoc = await FirebaseFirestore.instance.collection('users').doc(_currentUserId).get();
      final userData = userDoc.data() ?? {};

      final storyRef = FirebaseFirestore.instance.collection('stories').doc(widget.storyId);
      final chapterRef = storyRef.collection('chapters').doc(_currentChapterId);

      final commentData = {
        'text': text,
        'userId': _currentUserId,
        'userName': userData['name'] ?? userData['username'] ?? l10n.userColumn,
        'userPic': userData['profilePic'],
        'isVerified': userData['isVerified'] ?? false,
        'isFounder': userData['isFounder'] ?? false,
        'createdAt': FieldValue.serverTimestamp(),
        'likes': <String>[],
      };

      final commentId = chapterRef.collection('comments').doc().id;

      // 1. Chapter comments subcollection
      await chapterRef.collection('comments').doc(commentId).set(commentData);

      // 2. Story aggregated comments subcollection
      await storyRef.collection('comments').doc(commentId).set({
        ...commentData,
        'chapterId': _currentChapterId,
        'chapterTitle': _title,
      });

      // 3. Increment counters
      await chapterRef.update({'comments': FieldValue.increment(1)});
      await storyRef.update({'stats.comments': FieldValue.increment(1)});

      // 4. Award XP
      XpService().awardXp(XpAction.writeComment);

      // 5. Notify author
      if (_authorId.isNotEmpty && _authorId != _currentUserId) {
        NotificationService.sendInAppNotification(
          targetUserId: _authorId,
          title: l10n.commentNotificationTitle,
          body: "${userData['name'] ?? l10n.userColumn}: $text",
          type: 'comment',
          relatedId: widget.storyId,
          chapterId: _currentChapterId,
          storyTitle: _storyTitle,
          senderName: userData['name'],
          senderImg: userData['profilePic'],
        );
      }

      // 6. Handle mentions
      NotificationService.handleMentions(
        content: text,
        type: 'story_comment',
        senderId: _currentUserId,
        senderName: userData['name'] ?? l10n.anonymous,
        senderImg: userData['profilePic'],
        relatedId: widget.storyId,
      );

      controller.clear();
      if (mounted) {
        setState(() => _commentsCount += 1);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.commentSent),
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      debugPrint("Error submitting comment: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.errorOccurred(e.toString())),
            backgroundColor: Colors.redAccent,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSubmittingComment = false);
    }
  }

  Future<void> _toggleCommentLike(String commentId, List<dynamic> likesList) async {
    if (_currentUserId.isEmpty) {
      LoginDialog.show(context);
      return;
    }
    final isLiked = likesList.contains(_currentUserId);
    final chapterRef = FirebaseFirestore.instance
        .collection('stories').doc(widget.storyId)
        .collection('chapters').doc(_currentChapterId)
        .collection('comments').doc(commentId);

    try {
      if (isLiked) {
        await chapterRef.update({'likes': FieldValue.arrayRemove([_currentUserId])});
      } else {
        await chapterRef.update({'likes': FieldValue.arrayUnion([_currentUserId])});
      }
    } catch (e) {
      debugPrint("Error toggling comment like: $e");
    }
  }

  Future<void> _deleteComment(String commentId) async {
    try {
      final storyRef = FirebaseFirestore.instance.collection('stories').doc(widget.storyId);
      final chapterRef = storyRef.collection('chapters').doc(_currentChapterId);

      await chapterRef.collection('comments').doc(commentId).delete();
      await storyRef.collection('comments').doc(commentId).delete().catchError((_) {});

      await chapterRef.update({'comments': FieldValue.increment(-1)});
      await storyRef.update({'stats.comments': FieldValue.increment(-1)});

      if (mounted) {
        setState(() {
          _commentsCount = (_commentsCount - 1).clamp(0, 999999);
        });
      }
    } catch (e) {
      debugPrint("Error deleting comment: $e");
    }
  }

  // ─── Theme Colors ──────────────────────────────────────────
  Color get _bgColor {
    switch (_theme) {
      case ReadingTheme.light: return const Color(0xFFFFFFFF);
      case ReadingTheme.dark: return const Color(0xFF0F0F0F);
      case ReadingTheme.sepia: return const Color(0xFFF4ECD8);
      case ReadingTheme.paper: return const Color(0xFFF8F5F2);
    }
  }

  Color get _textColor {
    switch (_theme) {
      case ReadingTheme.light: return const Color(0xFF1A1A1A);
      case ReadingTheme.dark: return const Color(0xFFE0E0E0);
      case ReadingTheme.sepia: return const Color(0xFF5B4636);
      case ReadingTheme.paper: return const Color(0xFF2C2C2C);
    }
  }

  Color get _sidebarColor {
    switch (_theme) {
      case ReadingTheme.light: return const Color(0xFFF9FAFB);
      case ReadingTheme.dark: return const Color(0xFF161616);
      case ReadingTheme.sepia: return const Color(0xFFE8DFC8);
      case ReadingTheme.paper: return const Color(0xFFF0EDE9);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return _buildLoginRequiredView();
    }

    return Focus(
      autofocus: true,
      onKeyEvent: (_, event) {
        if (event is KeyDownEvent &&
            FocusManager.instance.primaryFocus?.context?.widget is! EditableText) {
          if (event.logicalKey == LogicalKeyboardKey.arrowLeft && _currentIndex > 0) {
            _loadChapter(_currentIndex - 1);
            return KeyEventResult.handled;
          }
          if (event.logicalKey == LogicalKeyboardKey.arrowRight &&
              _currentIndex + 1 < _allChapters.length) {
            _loadChapter(_currentIndex + 1);
            return KeyEventResult.handled;
          }
        }
        return KeyEventResult.ignored;
      },
      child: Scaffold(
        backgroundColor: _bgColor,
        body: _isLoading
            ? Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 740),
                  child: const Padding(
                    padding: EdgeInsets.all(32),
                    child: ChapterListSkeleton(count: 6),
                  ),
                ),
              )
            : Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1600),
                  child: Row(
                    children: [
                      // 1. LEFT SIDEBAR: Navigation / Chapters List
                      _buildNavigationSidebar(),

                      // 2. MAIN READER COLUMN
                      Expanded(
                        child: Column(
                          children: [
                            _buildProgressBar(),
                            _buildToolbar(),
                            Expanded(
                              child: _buildReaderArea(),
                            ),
                          ],
                        ),
                      ),

                      // 3. RIGHT SIDEBAR: Appearance or Comments
                      _buildRightSidebar(),
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  Widget _buildLoginRequiredView() {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F0F14) : const Color(0xFFF7F7FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Text(
          widget.storyTitle ?? "Codex",
          style: GoogleFonts.outfit(
            color: isDark ? Colors.white : Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Container(
            margin: const EdgeInsets.all(24),
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1A1A24) : Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.06),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.15),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: Colors.orange.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.lock_person_rounded,
                    color: Colors.orange,
                    size: 38,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  l10n.okumakIcinGirisYapin,
                  style: GoogleFonts.outfit(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.buHikayeyiVeDiger,
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    color: isDark ? Colors.white70 : Colors.black54,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 28),
                ElevatedButton.icon(
                  onPressed: () => LoginDialog.show(context),
                  icon: const Icon(Icons.login_rounded, size: 20),
                  label: Text(
                    l10n.girisYapKayitOl,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProgressBar() {
    return LayoutBuilder(
      builder: (context, constraints) {
        return ValueListenableBuilder<double>(
          valueListenable: _scrollProgressNotifier,
          builder: (context, progress, _) {
            return Container(
              height: 3,
              width: double.infinity,
              alignment: Alignment.centerLeft,
              color: Colors.black.withValues(alpha: 0.05),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 100),
                width: constraints.maxWidth * progress.clamp(0.0, 1.0),
                color: Colors.orange,
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildToolbar() {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: _bgColor,
        border: Border(bottom: BorderSide(color: _textColor.withValues(alpha: 0.08))),
      ),
      child: Row(
        children: [
          // Left Sidebar Toggle
          _toolbarIcon(
            _showLeftSidebar ? Icons.menu_open_rounded : Icons.menu_rounded,
            () => setState(() => _showLeftSidebar = !_showLeftSidebar),
            l10n.chaptersHeader,
          ),
          const SizedBox(width: 20),

          // Story & Chapter Title
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _storyTitle,
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: _textColor.withValues(alpha: 0.6),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  _title,
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    color: _textColor.withValues(alpha: 0.4),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),

          // 1. LIKE ACTION BUTTON
          InkWell(
            onTap: _toggleLike,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: _isLiked ? Colors.redAccent.withValues(alpha: 0.12) : _textColor.withValues(alpha: 0.04),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _isLiked ? Colors.redAccent.withValues(alpha: 0.3) : _textColor.withValues(alpha: 0.06),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    _isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                    color: _isLiked ? Colors.redAccent : _textColor.withValues(alpha: 0.5),
                    size: 18,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    "$_likesCount",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: _isLiked ? Colors.redAccent : _textColor.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),

          // 2. LIBRARY BUTTON (Kütüphaneye Ekle)
          Tooltip(
            message: _isInLibrary
                ? (l10n.inLibrary)
                : (l10n.addToLibrary),
            child: InkWell(
              onTap: _toggleLibrary,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: _isInLibrary ? Colors.orange.withValues(alpha: 0.12) : _textColor.withValues(alpha: 0.04),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _isInLibrary ? Colors.orange.withValues(alpha: 0.3) : _textColor.withValues(alpha: 0.06),
                  ),
                ),
                child: Icon(
                  _isInLibrary ? Icons.bookmark_added_rounded : Icons.bookmark_add_outlined,
                  color: _isInLibrary ? Colors.orange : _textColor.withValues(alpha: 0.5),
                  size: 20,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),

          // 3. READING LIST BUTTON (Listeye Ekle)
          Tooltip(
            message: l10n.addToReadingList,
            child: InkWell(
              onTap: _openAddToReadingListDialog,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: _textColor.withValues(alpha: 0.04),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: _textColor.withValues(alpha: 0.06)),
                ),
                child: Icon(
                  Icons.playlist_add_rounded,
                  color: _textColor.withValues(alpha: 0.6),
                  size: 20,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),

          // 4. COMMENTS SIDEBAR TOGGLE
          InkWell(
            onTap: () {
              setState(() {
                _activeRightSidebar = _activeRightSidebar == 'comments' ? null : 'comments';
              });
            },
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: _activeRightSidebar == 'comments'
                    ? Colors.orange.withValues(alpha: 0.12)
                    : _textColor.withValues(alpha: 0.04),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _activeRightSidebar == 'comments'
                      ? Colors.orange.withValues(alpha: 0.3)
                      : _textColor.withValues(alpha: 0.06),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.chat_bubble_outline_rounded,
                    color: _activeRightSidebar == 'comments' ? Colors.orange : _textColor.withValues(alpha: 0.5),
                    size: 18,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    "$_commentsCount",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: _activeRightSidebar == 'comments' ? Colors.orange : _textColor.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),

          // 5. APPEARANCE SETTINGS TOGGLE
          _toolbarIcon(
            Icons.format_size_rounded,
            () {
              setState(() {
                _activeRightSidebar = _activeRightSidebar == 'appearance' ? null : 'appearance';
              });
            },
            l10n.appearanceHeader,
            isActive: _activeRightSidebar == 'appearance',
          ),
        ],
      ),
    );
  }

  Widget _toolbarIcon(IconData icon, VoidCallback onTap, String tooltip, {bool isActive = false}) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: isActive ? Colors.orange.withValues(alpha: 0.1) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: isActive ? Colors.orange : _textColor.withValues(alpha: 0.5), size: 22),
        ),
      ),
    );
  }

  Widget _buildReaderArea() {
    final l10n = AppLocalizations.of(context)!;
    final hPad = MediaQuery.sizeOf(context).width < 700 ? 20.0 : 48.0;
    return SingleChildScrollView(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(vertical: 60),
      child: Center(
        child: Container(
          constraints: BoxConstraints(maxWidth: _contentWidth),
          padding: EdgeInsets.symmetric(horizontal: hPad),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Chapter counter
              Text(
                l10n.storyChapter(_currentIndex + 1).toUpperCase(),
                style: GoogleFonts.outfit(
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                  color: Colors.orange,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 16),

              // Chapter Title
              Text(
                _title,
                style: GoogleFonts.outfit(
                  fontSize: 40,
                  fontWeight: FontWeight.w900,
                  color: _textColor,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 48),

              // Chapter Clean Content
              SelectionArea(
                child: Text(
                  _content,
                  style: (_isSerif ? GoogleFonts.merriweather() : GoogleFonts.outfit()).copyWith(
                    fontSize: _fontSize,
                    height: _lineHeight,
                    color: _textColor,
                    letterSpacing: _isSerif ? 0.2 : 0,
                  ),
                ),
              ),
              const SizedBox(height: 70),

              // ─── BOTTOM ACTION BAR (Like, Library, Reading List, Comments, Share) ───
              _buildBottomActionBar(),
              const SizedBox(height: 48),

              // ─── IN-PAGE COMMENTS SECTION ───
              _buildInPageCommentsSection(),
              const SizedBox(height: 60),

              // ─── PREVIOUS / NEXT CHAPTER NAVIGATION ───
              _buildNavigationFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomActionBar() {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: _textColor.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _textColor.withValues(alpha: 0.06)),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceAround,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 12,
        runSpacing: 12,
        children: [
          // 1. Like Button
          InkWell(
            onTap: _toggleLike,
            borderRadius: BorderRadius.circular(14),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedScale(
                    scale: _isLiked ? 1.15 : 1.0,
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      _isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                      color: _isLiked ? Colors.redAccent : _textColor.withValues(alpha: 0.6),
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _isLiked ? "${l10n.begen} ($_likesCount)" : "${l10n.like} ($_likesCount)",
                    style: GoogleFonts.outfit(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: _isLiked ? Colors.redAccent : _textColor.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 2. Kütüphaneye Ekle Button
          InkWell(
            onTap: _toggleLibrary,
            borderRadius: BorderRadius.circular(14),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _isInLibrary ? Icons.bookmark_added_rounded : Icons.bookmark_add_outlined,
                    color: _isInLibrary ? Colors.orange : _textColor.withValues(alpha: 0.6),
                    size: 22,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _isInLibrary
                        ? (l10n.inLibrary)
                        : (l10n.addToLibrary),
                    style: GoogleFonts.outfit(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: _isInLibrary ? Colors.orange : _textColor.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 3. Listeye Ekle Button
          InkWell(
            onTap: _openAddToReadingListDialog,
            borderRadius: BorderRadius.circular(14),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.playlist_add_rounded,
                    color: Colors.orange,
                    size: 22,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    l10n.addToReadingList,
                    style: GoogleFonts.outfit(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: _textColor.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 4. Comments Button
          InkWell(
            onTap: () {
              setState(() {
                _activeRightSidebar = _activeRightSidebar == 'comments' ? null : 'comments';
              });
            },
            borderRadius: BorderRadius.circular(14),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.chat_bubble_outline_rounded,
                    color: Colors.orange,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "${l10n.comments} ($_commentsCount)",
                    style: GoogleFonts.outfit(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: _textColor.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 5. Share Button
          InkWell(
            onTap: () {
              Clipboard.setData(ClipboardData(text: Uri.base.toString()));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(l10n.linkCopied),
                  behavior: SnackBarBehavior.floating,
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            borderRadius: BorderRadius.circular(14),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.share_outlined, color: _textColor.withValues(alpha: 0.6), size: 20),
                  const SizedBox(width: 8),
                  Text(
                    l10n.share,
                    style: GoogleFonts.outfit(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: _textColor.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInPageCommentsSection() {
    final l10n = AppLocalizations.of(context)!;
    final currentUser = FirebaseAuth.instance.currentUser;

    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: _textColor.withValues(alpha: 0.02),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _textColor.withValues(alpha: 0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.forum_rounded, color: Colors.orange, size: 18),
              ),
              const SizedBox(width: 12),
              Text(
                "${l10n.comments} ($_commentsCount)",
                style: GoogleFonts.outfit(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: _textColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Comment Input Box
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _bgColor,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: _textColor.withValues(alpha: 0.1)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                TextField(
                  controller: _commentController,
                  maxLines: 3,
                  minLines: 2,
                  style: GoogleFonts.outfit(color: _textColor, fontSize: 14),
                  decoration: InputDecoration(
                    hintText: l10n.yorumunuzuYazin,
                    hintStyle: TextStyle(color: _textColor.withValues(alpha: 0.35), fontSize: 14),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Author info badge
                    if (currentUser != null)
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 12,
                            backgroundImage: currentUser.photoURL != null
                                ? NetworkImage(currentUser.photoURL!)
                                : null,
                            child: currentUser.photoURL == null
                                ? const Icon(Icons.person, size: 14)
                                : null,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            currentUser.displayName ?? l10n.userColumn,
                            style: GoogleFonts.outfit(
                              fontSize: 12,
                              color: _textColor.withValues(alpha: 0.5),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      )
                    else
                      const SizedBox(),

                    // Submit Button
                    ElevatedButton.icon(
                      onPressed: _isSubmittingComment ? null : () => _submitComment(_commentController),
                      icon: _isSubmittingComment
                          ? const SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                            )
                          : const Icon(Icons.send_rounded, size: 14),
                      label: Text(
                        l10n.send,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),

          // Live Comments List Stream
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('stories').doc(widget.storyId)
                .collection('chapters').doc(_currentChapterId)
                .collection('comments')
                .orderBy('createdAt', descending: true)
                .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: CommentListSkeleton(count: 4),
                );
              }

              final docs = snapshot.data?.docs ?? [];
              if (docs.isEmpty) {
                return Container(
                  padding: const EdgeInsets.symmetric(vertical: 36),
                  alignment: Alignment.center,
                  child: Column(
                    children: [
                      Icon(Icons.chat_bubble_outline_rounded, size: 40, color: _textColor.withValues(alpha: 0.2)),
                      const SizedBox(height: 12),
                      Text(
                        l10n.henuzYorumYoknilkYorumu,
                        style: GoogleFonts.outfit(color: _textColor.withValues(alpha: 0.5), fontSize: 13),
                      ),
                    ],
                  ),
                );
              }

              return ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: docs.length,
                separatorBuilder: (ctx, i) => const SizedBox(height: 12),
                itemBuilder: (ctx, i) {
                  final doc = docs[i];
                  final data = doc.data() as Map<String, dynamic>;
                  return _buildCommentTile(doc.id, data);
                },
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCommentTile(String commentId, Map<String, dynamic> data) {
    final l10n = AppLocalizations.of(context)!;
    final userName = data['userName'] ?? l10n.userColumn;
    final userPic = data['userPic'];
    final text = data['text'] ?? "";
    final createdAt = data['createdAt'] as Timestamp?;
    final likes = (data['likes'] as List<dynamic>?) ?? [];
    final isLiked = likes.contains(_currentUserId);
    final userId = data['userId'] ?? "";
    final isMyComment = userId == _currentUserId;

    String timeStr = "";
    if (createdAt != null) {
      final dt = createdAt.toDate();
      final diff = DateTime.now().difference(dt);
      if (diff.inMinutes < 1) {
        timeStr = l10n.azOnce;
      } else if (diff.inHours < 1) {
        timeStr = "${diff.inMinutes} dk";
      } else if (diff.inDays < 1) {
        timeStr = "${diff.inHours} sa";
      } else if (diff.inDays < 7) {
        timeStr = "${diff.inDays} g";
      } else {
        timeStr = "${dt.day}.${dt.month}.${dt.year}";
      }
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _textColor.withValues(alpha: 0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Avatar
              InkWell(
                onTap: () {
                  if (userId.isNotEmpty) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => WebPublicProfileScreen(userId: userId),
                      ),
                    );
                  }
                },
                child: CircleAvatar(
                  radius: 16,
                  backgroundImage: userPic != null && userPic.toString().isNotEmpty
                      ? NetworkImage(userPic)
                      : null,
                  child: userPic == null || userPic.toString().isEmpty
                      ? const Icon(Icons.person, size: 16)
                      : null,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      userName,
                      style: GoogleFonts.outfit(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: _textColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (timeStr.isNotEmpty)
                      Text(
                        timeStr,
                        style: TextStyle(
                          fontSize: 11,
                          color: _textColor.withValues(alpha: 0.4),
                        ),
                      ),
                  ],
                ),
              ),
              // Comment Like Button
              InkWell(
                onTap: () => _toggleCommentLike(commentId, likes),
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: Row(
                    children: [
                      Icon(
                        isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                        size: 14,
                        color: isLiked ? Colors.redAccent : _textColor.withValues(alpha: 0.4),
                      ),
                      if (likes.isNotEmpty) ...[
                        const SizedBox(width: 4),
                        Text(
                          "${likes.length}",
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: isLiked ? Colors.redAccent : _textColor.withValues(alpha: 0.5),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              // Delete Button (if my comment)
              if (isMyComment)
                IconButton(
                  icon: Icon(Icons.delete_outline_rounded, size: 16, color: _textColor.withValues(alpha: 0.4)),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  tooltip: l10n.remove,
                  onPressed: () => _deleteComment(commentId),
                ),
            ],
          ),
          const SizedBox(height: 10),
          SelectableText(
            text,
            style: GoogleFonts.outfit(
              fontSize: 14,
              color: _textColor.withValues(alpha: 0.9),
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationFooter() {
    return Row(
      children: [
        if (_currentIndex > 0)
          Expanded(child: _navFooterBtn(false, () => _loadChapter(_currentIndex - 1)))
        else
          const Spacer(),
        const SizedBox(width: 24),
        if (_currentIndex < _allChapters.length - 1)
          Expanded(child: _navFooterBtn(true, () => _loadChapter(_currentIndex + 1)))
        else
          const Spacer(),
      ],
    );
  }

  Widget _navFooterBtn(bool isNext, VoidCallback onTap) {
    final l10n = AppLocalizations.of(context)!;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: _textColor.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _textColor.withValues(alpha: 0.06)),
        ),
        child: Column(
          crossAxisAlignment: isNext ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Text(
              isNext ? l10n.nextChapter : l10n.prevChapter,
              style: GoogleFonts.outfit(
                fontSize: 11,
                fontWeight: FontWeight.w900,
                color: _textColor.withValues(alpha: 0.4),
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: isNext ? MainAxisAlignment.end : MainAxisAlignment.start,
              children: [
                if (!isNext) Icon(Icons.arrow_back_rounded, size: 18, color: _textColor),
                if (!isNext) const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    isNext
                        ? (_currentIndex + 1 < _allChapters.length ? (_allChapters[_currentIndex + 1].data() as Map)['title'] ?? "" : "")
                        : (_currentIndex > 0 ? (_allChapters[_currentIndex - 1].data() as Map)['title'] ?? "" : ""),
                    style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.w700, color: _textColor),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (isNext) const SizedBox(width: 8),
                if (isNext) Icon(Icons.arrow_forward_rounded, size: 18, color: _textColor),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationSidebar() {
    final l10n = AppLocalizations.of(context)!;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: _showLeftSidebar ? 300 : 0,
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: _sidebarColor,
        border: Border(right: BorderSide(color: _textColor.withValues(alpha: 0.06))),
      ),
      child: ClipRect(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 40, 24, 24),
              child: Row(
                children: [
                  Text(
                    l10n.chaptersHeader,
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                      color: _textColor.withValues(alpha: 0.4),
                      letterSpacing: 2,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    "${_allChapters.length}",
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: Colors.orange,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: _allChapters.length,
                itemBuilder: (context, index) {
                  final d = _allChapters[index].data() as Map<String, dynamic>;
                  final isSel = _currentIndex == index;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: ListTile(
                      onTap: () => _loadChapter(index),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      selected: isSel,
                      selectedTileColor: Colors.orange.withValues(alpha: 0.1),
                      leading: Text(
                        "${index + 1}",
                        style: GoogleFonts.outfit(
                          fontSize: 13,
                          fontWeight: isSel ? FontWeight.w900 : FontWeight.w500,
                          color: isSel ? Colors.orange : _textColor.withValues(alpha: 0.3),
                        ),
                      ),
                      title: Text(
                        d['title'] ?? "",
                        style: GoogleFonts.outfit(
                          fontSize: 14,
                          fontWeight: isSel ? FontWeight.w700 : FontWeight.w500,
                          color: isSel ? Colors.orange : _textColor.withValues(alpha: 0.8),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRightSidebar() {
    final isCommentsOpen = _activeRightSidebar == 'comments';
    final isAppearanceOpen = _activeRightSidebar == 'appearance';
    final isOpen = isCommentsOpen || isAppearanceOpen;
    final width = isCommentsOpen ? 380.0 : (isAppearanceOpen ? 320.0 : 0.0);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: isOpen ? width : 0,
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: _sidebarColor,
        border: Border(left: BorderSide(color: _textColor.withValues(alpha: 0.06))),
      ),
      child: ClipRect(
        child: isCommentsOpen
            ? _buildCommentsSidebarContent()
            : (isAppearanceOpen ? _buildAppearanceSidebarContent() : const SizedBox()),
      ),
    );
  }

  Widget _buildCommentsSidebarContent() {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        // Sidebar Header
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 28, 16, 16),
          child: Row(
            children: [
              const Icon(Icons.chat_bubble_rounded, color: Colors.orange, size: 18),
              const SizedBox(width: 8),
              Text(
                "${l10n.comments} ($_commentsCount)",
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                  color: _textColor,
                  letterSpacing: 1,
                ),
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.close_rounded, size: 18),
                onPressed: () => setState(() => _activeRightSidebar = null),
              ),
            ],
          ),
        ),
        const Divider(height: 1),

        // Comments List
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('stories').doc(widget.storyId)
                .collection('chapters').doc(_currentChapterId)
                .collection('comments')
                .orderBy('createdAt', descending: true)
                .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: CommentListSkeleton(count: 4),
                );
              }

              final docs = snapshot.data?.docs ?? [];
              if (docs.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.chat_bubble_outline_rounded, size: 36, color: _textColor.withValues(alpha: 0.2)),
                        const SizedBox(height: 8),
                        Text(
                          l10n.henuzYorumYoknilkYorumu,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.outfit(color: _textColor.withValues(alpha: 0.5), fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                );
              }

              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: docs.length,
                separatorBuilder: (ctx, i) => const SizedBox(height: 10),
                itemBuilder: (ctx, i) {
                  final doc = docs[i];
                  final data = doc.data() as Map<String, dynamic>;
                  return _buildCommentTile(doc.id, data);
                },
              );
            },
          ),
        ),

        // Pinned Bottom Input Bar
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: _bgColor,
            border: Border(top: BorderSide(color: _textColor.withValues(alpha: 0.06))),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _sidebarCommentController,
                  style: GoogleFonts.outfit(color: _textColor, fontSize: 13),
                  decoration: InputDecoration(
                    hintText: l10n.yorumunuzuYazin,
                    hintStyle: TextStyle(color: _textColor.withValues(alpha: 0.35), fontSize: 13),
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    filled: true,
                    fillColor: _textColor.withValues(alpha: 0.04),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onSubmitted: (_) => _submitComment(_sidebarCommentController),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                icon: _isSubmittingComment
                    ? const SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.orange),
                      )
                    : const Icon(Icons.send_rounded, color: Colors.orange, size: 20),
                onPressed: _isSubmittingComment ? null : () => _submitComment(_sidebarCommentController),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAppearanceSidebarContent() {
    final l10n = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.appearanceHeader,
                style: GoogleFonts.outfit(
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                  color: _textColor.withValues(alpha: 0.4),
                  letterSpacing: 2,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close_rounded, size: 18),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                onPressed: () => setState(() => _activeRightSidebar = null),
              ),
            ],
          ),
          const SizedBox(height: 32),

          // Themes
          _label(l10n.themeTitle),
          const SizedBox(height: 16),
          _buildThemeGrid(),
          const SizedBox(height: 36),

          // Font Type
          _label(l10n.fontType),
          const SizedBox(height: 16),
          Row(
            children: [
              _toggleBtn(l10n.serifFont, _isSerif, () => setState(() => _isSerif = true)),
              const SizedBox(width: 12),
              _toggleBtn(l10n.defaultFont, !_isSerif, () => setState(() => _isSerif = false)),
            ],
          ),
          const SizedBox(height: 36),

          // Font Size
          _sliderLabel(l10n.fontSize, "${_fontSize.toInt()}px"),
          Slider(
            value: _fontSize,
            min: 14,
            max: 36,
            activeColor: Colors.orange,
            onChanged: (v) => setState(() => _fontSize = v),
          ),
          const SizedBox(height: 24),

          // Line Height
          _sliderLabel(
            l10n.localeName == 'tr' ? 'Satır Aralığı' : 'Line Spacing',
            _lineHeight.toStringAsFixed(1),
          ),
          Slider(
            value: _lineHeight,
            min: 1.2,
            max: 2.8,
            activeColor: Colors.orange,
            onChanged: (v) => setState(() => _lineHeight = v),
          ),
          const SizedBox(height: 24),

          // Content Width
          _sliderLabel(
            l10n.localeName == 'tr' ? 'Okuma Alanı Genişliği' : 'Reading Width',
            "${_contentWidth.toInt()}px",
          ),
          Slider(
            value: _contentWidth,
            min: 500,
            max: 1100,
            activeColor: Colors.orange,
            onChanged: (v) => setState(() => _contentWidth = v),
          ),
        ],
      ),
    );
  }

  Widget _label(String t) => Text(
        t,
        style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w700, color: _textColor),
      );

  Widget _sliderLabel(String t, String v) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _label(t),
          Text(v, style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w800, color: Colors.orange)),
        ],
      );

  Widget _buildThemeGrid() {
    final l10n = AppLocalizations.of(context)!;
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 2,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 2.2,
      children: [
        _themeBtn(l10n.themeLight, ReadingTheme.light, const Color(0xFFFFFFFF), Colors.black87),
        _themeBtn(l10n.kagit1, ReadingTheme.paper, const Color(0xFFF8F5F2), const Color(0xFF2C2C2C)),
        _themeBtn(l10n.sepiaTheme, ReadingTheme.sepia, const Color(0xFFF4ECD8), const Color(0xFF5B4636)),
        _themeBtn(l10n.nightTheme, ReadingTheme.dark, const Color(0xFF1A1A1A), Colors.white70),
      ],
    );
  }

  Widget _themeBtn(String name, ReadingTheme theme, Color bg, Color text) {
    final isSelected = _theme == theme;
    return InkWell(
      onTap: () => setState(() => _theme = theme),
      borderRadius: BorderRadius.circular(10),
      child: Container(
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? Colors.orange : _textColor.withValues(alpha: 0.12),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [BoxShadow(color: Colors.orange.withValues(alpha: 0.1), blurRadius: 8)]
              : null,
        ),
        alignment: Alignment.center,
        child: Text(name, style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.w700, color: text)),
      ),
    );
  }

  Widget _toggleBtn(String label, bool isSel, VoidCallback onTap) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSel ? Colors.orange : _textColor.withValues(alpha: 0.03),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: isSel ? Colors.orange : _textColor.withValues(alpha: 0.08)),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: GoogleFonts.outfit(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: isSel ? Colors.white : _textColor.withValues(alpha: 0.6),
            ),
          ),
        ),
      ),
    );
  }
}
