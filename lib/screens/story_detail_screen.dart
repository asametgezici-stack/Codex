import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:palette_generator/palette_generator.dart';

import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../theme/app_theme.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/common/codex_cached_image.dart';
import '../widgets/common/report_content_dialog.dart';
import '../widgets/skeleton/skeleton_loaders.dart';
import '../services/notification_service.dart';
import 'story_world_screen.dart';
import 'reading_screen.dart';
import 'interactive_story_reader_screen.dart';
import 'narration_player_screen.dart';
import 'public_profile_screen.dart';
import '../services/podcast_service.dart';
import 'coin_store_screen.dart';
import '../services/offline_service.dart';
import '../services/firestore_helper.dart';
import '../utils/co_author_helper.dart';
import '../utils/micro_interaction_helper.dart';
import '../services/ad_helper.dart';
import '../services/age_eligibility_service.dart';
import '../providers/story_provider.dart';
import '../providers/premium_provider.dart';
import '../widgets/banner_ad_widget.dart';
import '../widgets/story/story_detail_header.dart';
import '../widgets/story/story_stats_row.dart';
import '../widgets/story/story_information_section.dart';
import '../widgets/story/chapter_list_view.dart';
import '../widgets/story/add_to_playlist_sheet.dart';
import '../widgets/story/tip_dialog.dart';
import '../widgets/story/also_read_section.dart';
import '../widgets/podcast/mini_player_widget.dart';
import 'dart:async';
import '../services/hive_cache_service.dart';
import '../services/reading_habit_service.dart';
import 'character_quiz_screen.dart';
import '../services/purchase_service.dart';
import '../services/export_service.dart';
import '../services/patronage_service.dart';
import '../widgets/story/story_patronage_dialog.dart';
import '../widgets/auth/login_dialog.dart';
import '../widgets/mobile/folio_bento.dart';

class StoryDetailScreen extends ConsumerStatefulWidget {
  final String storyTitle;
  final String imageUrl;
  final String storyId;
  final bool isAdminModerationPreview;

  const StoryDetailScreen({
    super.key,
    required this.storyTitle,
    required this.imageUrl,
    required this.storyId,
    this.isAdminModerationPreview = false,
  });

  @override
  ConsumerState<StoryDetailScreen> createState() => _StoryDetailScreenState();
}

class _StoryDetailScreenState extends ConsumerState<StoryDetailScreen> {
  bool _isLoading = true;
  String get currentUserId => FirebaseAuth.instance.currentUser?.uid ?? "";
  late Future<QuerySnapshot> _chaptersFuture;

  // Cache-first: instant UI data
  Map<String, dynamic> _cachedStoryData = {};
  bool _hasCachedData = false;
  String? _lastCachedDataHash; // Prevent redundant Hive writes

  Color? _dominantColor;
  Color? _vibrantColor;
  Offset? _lastTapPosition;
  Future<bool>? _matureAccessFuture;
  String? _matureAccessUserId;

  Future<bool> _getMatureAccessFuture(String uid) {
    if (_matureAccessFuture == null || _matureAccessUserId != uid) {
      _matureAccessUserId = uid;
      _matureAccessFuture = AgeEligibilityService.canAccessMatureContent(uid);
    }
    return _matureAccessFuture!;
  }

  Widget _buildMatureContentBlockedView(AppLocalizations l10n) {
    final t = context.folio;
    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        title: Text(l10n.adultContentWarning),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.lock_rounded, size: 46, color: t.signalCoral),
              const SizedBox(height: 14),
              Text(
                l10n.adultContentWarning,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(l10n.ageBadgeUpper('18')),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() => _isLoading = false);
    });
    _loadCachedData();
    _loadChapters();
    _updatePalette();
  }

  Future<void> _updatePalette() async {
    if (!CodexCachedImage.isValidUrl(widget.imageUrl)) {
      return;
    }
    try {
      final PaletteGenerator generator =
          await PaletteGenerator.fromImageProvider(
        CachedNetworkImageProvider(
          widget.imageUrl,
          errorListener: (err) {
            debugPrint("Palette image load error (e.g. 404): $err");
          },
        ),
        maximumColorCount: 16,
        timeout: const Duration(milliseconds: 1500),
      );
      if (mounted) {
        setState(() {
          _dominantColor = generator.dominantColor?.color;
          _vibrantColor = generator.vibrantColor?.color ??
              generator.lightVibrantColor?.color;
        });
      }
    } catch (e) {
      debugPrint("Error generating palette: $e");
    }
  }

  void _loadCachedData() {
    final cached = HiveCacheService.get(
      '${HiveCacheService.keyStoryDetail}${widget.storyId}',
      maxAgeMinutes: 60, // Cache story detail for 1 hour
    );
    if (cached != null && mounted) {
      setState(() {
        _cachedStoryData = cached;
        _hasCachedData = true;
      });
    }
  }

  void _cacheStoryData(Map<String, dynamic> data) {
    try {
      // Create a more comprehensive hash to detect real changes
      final String currentHash = [
        data['title'],
        data['summary'],
        data['authorId'],
        data['coAuthorIds']?.toString(),
        data['mainCharacters']?.toString(),
        data['isCompleted']?.toString(),
      ].join("|");

      if (_lastCachedDataHash == currentHash) return;
      _lastCachedDataHash = currentHash;

      // Filter serializable data
      final serializable = <String, dynamic>{};
      data.forEach((key, value) {
        if (value is String ||
            value is num ||
            value is bool ||
            value == null ||
            value is List ||
            value is Map) {
          serializable[key] = value;
        }
      });

      // Avoid blocking the build phase with Hive writes
      Future.delayed(Duration.zero, () {
        if (mounted) {
          HiveCacheService.put(
            '${HiveCacheService.keyStoryDetail}${widget.storyId}',
            serializable,
          );
        }
      });
    } catch (e) {
      debugPrint("Caching error: $e");
    }
  }

  void _loadChapters() {
    setState(() {
      _chaptersFuture = FirestoreHelper.getSmartData(
        FirebaseFirestore.instance
            .collection('stories')
            .doc(widget.storyId)
            .collection('chapters')
            .orderBy('publishedDate'),
      );
    });
  }

  void _incrementViewCount() {
    ref
        .read(storyDetailsProvider(widget.storyId).notifier)
        .incrementViewCount();
  }

  void _recordHabit(String eventType, {List<dynamic>? fallbackCategories}) {
    final stats = _cachedStoryData['stats'] as Map<String, dynamic>?;
    final storyFormat = _cachedStoryData['storyFormat']?.toString();
    final hasAudio = (_cachedStoryData['podcast'] is Map &&
            (_cachedStoryData['podcast'] as Map)['isEnabled'] == true) ||
        storyFormat == 'audio';
    final categories = _cachedStoryData['categories'] is List
        ? (_cachedStoryData['categories'] as List)
        : (fallbackCategories ?? const []);
    final tags = _cachedStoryData['tags'] is List
        ? (_cachedStoryData['tags'] as List)
        : const [];
    unawaited(
      ReadingHabitService.instance.recordStorySignal(
        storyId: widget.storyId,
        authorId: _cachedStoryData['authorId']?.toString(),
        categories: categories,
        tags: tags,
        storyFormat: storyFormat,
        isCompletedStory: _cachedStoryData['isCompleted'] == true,
        hasAudio: hasAudio,
        wordCount: (stats?['totalWords'] as num?)?.toInt(),
        eventType: eventType,
      ),
    );
  }

  Future<void> _updateUserStats(List<dynamic> categories) async {
    _recordHabit('open', fallbackCategories: categories);
    if (categories.isEmpty || currentUserId.isEmpty) return;
    final userRef =
        FirebaseFirestore.instance.collection('users').doc(currentUserId);
    try {
      // Track per-genre affinity and distinct read_genres_list (never blindly inflate genre_count on repeated clicks)
      final Map<String, dynamic> updates = {};
      for (var cat in categories) {
        final safeCat =
            cat.toString().replaceAll(RegExp(r'[.~*/\[\]]'), '_').trim();
        if (safeCat.isNotEmpty) {
          updates['stats.genre_affinity.$safeCat'] = FieldValue.increment(1);
        }
      }

      await userRef.update(
          {'read_genres_list': FieldValue.arrayUnion(categories), ...updates});
    } catch (e) {
      debugPrint("Stats update error: $e");
    }
  }

  void _showAddToPlaylistBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => AddToPlaylistSheet(
        storyId: widget.storyId,
        currentUserId: currentUserId,
      ),
    );
  }

  Future<void> _handleDownloadAction(String authorName, int freeChapters,
      bool isOriginal, String authorId) async {
    final state = ref.read(storyDetailsProvider(widget.storyId));
    final l10n = AppLocalizations.of(context)!;

    if (state.isDownloaded) {
      final l10n = AppLocalizations.of(context)!;
      final confirm = await showDialog<bool>(
            context: context,
            builder: (ctx) => AlertDialog(
              title: Text(l10n.deleteConfirmationTitle),
              content: Text(l10n.deleteConfirmationBody),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(ctx, false),
                    child: Text(l10n.cancel)),
                ElevatedButton(
                  onPressed: () => Navigator.pop(ctx, true),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: Text(l10n.delete,
                      style: const TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ) ??
          false;

      if (confirm) {
        await ref
            .read(storyDetailsProvider(widget.storyId).notifier)
            .deleteDownload();
        if (mounted)
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(l10n.downloadsDeleted)));
      }
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.storyDownloading)));
      try {
        await ref
            .read(storyDetailsProvider(widget.storyId).notifier)
            .downloadStory(
              title: widget.storyTitle,
              coverUrl: widget.imageUrl,
              authorName: authorName,
              freeChapters: freeChapters,
              isOriginal: isOriginal,
              authorId: authorId,
              defaultChapterTitle: l10n.chapterUpper,
            );
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text(l10n.downloadComplete),
              backgroundColor: Colors.green));
        }
      } catch (e) {
        if (mounted)
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text(l10n.error(e.toString())),
              backgroundColor: Colors.red));
      }
    }
  }

  Future<void> _toggleLibrary() async {
    if (widget.storyId.startsWith('static_')) return;
    final l10n = AppLocalizations.of(context)!;
    final notifier = ref.read(storyDetailsProvider(widget.storyId).notifier);
    try {
      await notifier.toggleLibrary(widget.storyTitle, widget.imageUrl);
      final newState = ref.read(storyDetailsProvider(widget.storyId));
      if (mounted) {
        if (newState.isInLibrary) {
          _recordHabit('bookmark');
        }

        // Trigger micro-interaction animation & haptics
        if (newState.isInLibrary) {
          final tapPos = _lastTapPosition ?? const Offset(200, 400);
          MicroInteractionHelper.triggerLibrary(context, tapPos);
        } else {
          MicroInteractionHelper.triggerHaptic();
        }

        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(newState.isInLibrary
                ? l10n.addedToLibrary
                : l10n.removedFromLibrary)));
      }
    } catch (e) {
      debugPrint("Library toggle error: $e");
    }
  }

  void _startReadingAction(String authorId, String authorName,
      {List<dynamic>? categories}) async {
    if (currentUserId.isEmpty) {
      LoginDialog.show(context);
      return;
    }
    final l10n = AppLocalizations.of(context)!;
    final conn = await Connectivity().checkConnectivity();
    final isOffline = conn.isEmpty || conn.contains(ConnectivityResult.none);
    if (isOffline) {
      final state = ref.read(storyDetailsProvider(widget.storyId));
      if (state.isDownloaded) {
        final offlineChapters =
            OfflineService.getDownloadedChaptersForStory(widget.storyId);
        if (offlineChapters.isNotEmpty) {
          final first = offlineChapters.first;
          _openChapterOffline(
            first['chapterId'].toString(),
            (first['title'] ?? '').toString(),
            0,
            authorId,
            authorName,
          );
          return;
        }
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(state.isDownloaded
              ? l10n.offlineSelectChapter
              : l10n.offlineWarning)));
      return;
    }
    _updateUserStats(categories ?? []);

    // İnteraktif hikaye kontrolü: format 'interactive' ise özel okuma ekranına yönlendir
    FirebaseFirestore.instance
        .collection('stories')
        .doc(widget.storyId)
        .get()
        .then((doc) {
      if (doc.exists) {
        final data = doc.data() as Map<String, dynamic>;
        if (data['storyFormat'] == 'interactive') {
          _incrementViewCount();
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => InteractiveStoryReaderScreen(
                      storyData: data, storyId: widget.storyId)));
          return;
        }
      }
      _onlineStartReading(authorId, authorName);
    });
  }

  void _onlineStartReading(String authorId, String authorName) async {
    final l10n = AppLocalizations.of(context)!;
    FirebaseFirestore.instance
        .collection('users')
        .doc(currentUserId)
        .update({'currentBookId': widget.storyId});
    _incrementViewCount();
    try {
      final libDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .collection('library')
          .doc(widget.storyId)
          .get();
      final userData = libDoc.data();
      String? lastChapterId = userData?['lastChapterId'];

      final chaptersSnapshot = await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('chapters')
          .orderBy('publishedDate')
          .get();
      if (chaptersSnapshot.docs.isEmpty) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.noChapters)));
        return;
      }

      int targetIndex = lastChapterId != null
          ? chaptersSnapshot.docs.indexWhere((doc) => doc.id == lastChapterId)
          : 0;
      if (targetIndex == -1) targetIndex = 0;
      _openReadingScreen(chaptersSnapshot.docs[targetIndex], targetIndex,
          authorId, authorName);
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.error(e.toString()))));
    }
  }

  void _openReadingScreen(DocumentSnapshot chapterDoc, int index,
      String authorId, String authorName) {
    final data = chapterDoc.data() as Map<String, dynamic>;
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => ReadingScreen(
                  storyTitle: widget.storyTitle,
                  chapterTitle:
                      data['title'] ?? AppLocalizations.of(context)!.chapter,
                  chapterContent: data['content'] ?? "",
                  storyId: widget.storyId,
                  chapterId: chapterDoc.id,
                  imageUrl: widget.imageUrl,
                  authorId: authorId,
                  authorName: authorName,
                  chapterIndex: index,
                  authorNoteAudioUrl: data['authorNoteAudioUrl'] as String?,
                )));
  }

  void _showLockedDialog(
      String authorId, String chapterId, String chapterTitle) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Row(children: [
          const Icon(Icons.lock, color: Colors.orange),
          const SizedBox(width: 10),
          Text(l10n.lockedChapter)
        ]),
        content: Text("${l10n.lockedContentWarning}\n\n${l10n.unlockCost}"),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(ctx);
              _unlockChapter(authorId, chapterId, chapterTitle);
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange, foregroundColor: Colors.white),
            child: Text(l10n.unlock),
          ),
        ],
      ),
    );
  }

  Future<void> _unlockChapter(
      String authorId, String chapterId, String chapterTitle) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      await ref
          .read(storyDetailsProvider(widget.storyId).notifier)
          .unlockChapter(
            chapterId: chapterId,
            authorId: authorId,
            chapterTitle: chapterTitle,
            storyTitle: widget.storyTitle,
          );
      if (mounted)
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.chapterUnlockedEnjoy),
            backgroundColor: Colors.green));
    } catch (e) {
      if (e.toString().contains("INSUFFICIENT_BALANCE") ||
          e.toString().contains("YETERSİZ")) {
        _showLowBalanceDialog();
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.error(e.toString())),
            backgroundColor: Colors.red));
      }
    }
  }

  void _showLowBalanceDialog() {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.insufficientCoins),
        content: Text(l10n.insufficientCoinsBody),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const CoinStoreScreen()));
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange, foregroundColor: Colors.white),
            child: Text(l10n.goToStore),
          ),
        ],
      ),
    );
  }

  void _showPremiumRequiredDialog(String authorId) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Row(children: [
          const Icon(Icons.workspace_premium, color: Colors.amber),
          const SizedBox(width: 10),
          Text(l10n.seckinIcerik)
        ]),
        content: Text(l10n.buBolumSadeceYazarin),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (c) => PublicProfileScreen(userId: authorId)));
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber, foregroundColor: Colors.black),
            child: Text(l10n.yazarProfilineGit),
          ),
        ],
      ),
    );
  }

  void _showTipDialog(String authorId, String authorName) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => TipDialog(
          onTipSelected: (amount) => _sendTip(amount, authorId, authorName)),
    );
  }

  Future<void> _sendTip(int amount, String authorId, String authorName) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      await ref.read(storyDetailsProvider(widget.storyId).notifier).sendTip(
          authorId: authorId, amount: amount, storyTitle: widget.storyTitle);
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        _recordHabit('tip');
        FirebaseFirestore.instance.collection('users').doc(currentUserId).set({
          'stats': {'gifts_sent': FieldValue.increment(1)}
        }, SetOptions(merge: true));
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.tipSent), backgroundColor: Colors.green));

        // Send Notification to Author
        final currentUser = FirebaseAuth.instance.currentUser;
        if (currentUser != null) {
          final senderName = currentUser.displayName ?? l10n.anonymousLabel;

          // Notify Author
          await NotificationService.sendInAppNotification(
            targetUserId: authorId,
            title: l10n.giftReceivedTitle,
            body: l10n.giftReceivedBody(senderName, widget.storyTitle, amount),
            type: "gift",
            senderName: senderName,
            senderImg: currentUser.photoURL,
            relatedId: widget.storyId,
            storyTitle: widget.storyTitle,
          );

          // Notify Sender (Self) - Using allowSelfNotification
          await NotificationService.sendInAppNotification(
            targetUserId: currentUserId,
            title: l10n.giftSentTitle,
            body: l10n.giftSentBody(authorName, amount),
            type: "system",
            relatedId: widget.storyId,
            allowSelfNotification: true,
          );
        }
      }
    } catch (e) {
      if (e.toString().contains("INSUFFICIENT_BALANCE") ||
          e.toString().contains("YETERSİZ")) {
        if (mounted) _showLowBalanceDialog();
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.error(e.toString())),
            backgroundColor: Colors.red));
      }
    }
  }

  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final storyState = ref.watch(storyDetailsProvider(widget.storyId));
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final codex = CodexTokens.of(context);

    if (_isLoading || storyState.isLoading) {
      return Scaffold(
        backgroundColor: codex.bgCanvas,
        body: const SingleChildScrollView(child: StoryDetailSkeleton()),
      );
    }

    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .snapshots(),
      builder: (context, snapshot) {
        // Use cached data while Firestore is loading
        Map<String, dynamic> resolvedData;
        bool hasRealData = snapshot.hasData && snapshot.data!.exists;

        if (!hasRealData && !_hasCachedData) {
          final l10n = AppLocalizations.of(context)!;
          if (storyState.isDownloaded) return _buildOfflineModeView(l10n);
          if (!snapshot.hasData) {
            // Still loading and no cache
            return Scaffold(
              backgroundColor: codex.bgCanvas,
              body: const SingleChildScrollView(child: StoryDetailSkeleton()),
            );
          }
          // Loaded but empty/error
          return Scaffold(
              backgroundColor: codex.bgCanvas,
              appBar: AppBar(title: Text(l10n.offlineWarning)),
              body: Center(child: Text(l10n.noInternetOrStoryNotFound)));
        }

        if (hasRealData) {
          resolvedData = snapshot.data!.data() as Map<String, dynamic>;
          // Optimization: Update cache after build frame to keep UI smooth
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _cacheStoryData(resolvedData);
          });
        } else {
          resolvedData = _cachedStoryData;
        }

        if (resolvedData.isEmpty) {
          return Scaffold(
            backgroundColor: codex.bgCanvas,
            body: const SingleChildScrollView(child: StoryDetailSkeleton()),
          );
        }

        final data = resolvedData;
        final Color dominant = _dominantColor ?? const Color(0xFFC5A059);
        final Color vibrant = _vibrantColor ?? const Color(0xFFAB8640);

        // Robust data extraction for Co-Authored stories (handles both List & Map coAuthorNames)
        final List<String> coAuthorIds = CoAuthorHelper.parseCoAuthorIds(data);
        final List<String> coAuthorNames =
            CoAuthorHelper.parseCoAuthorNamesList(data['coAuthorNames']);
        final Map<String, String> coAuthorColors =
            CoAuthorHelper.resolveColorHexMap(data);
        final bool isAuthorOrCoAuthor =
            CoAuthorHelper.isAuthorOrCoAuthor(data, currentUserId);
        final String authorName = data['authorName'] ?? l10n.author;
        final String? realAuthorName = data['realAuthorName'];
        final String authorId = data['authorId'] ?? "";
        final String summary = data['summary'] ?? l10n.noSummary;
        final bool isOriginal = data['isOriginal'] ?? false;
        final int freeChapters = data['freeChapters'] ?? 3;
        final String copyright = data['copyright'] ?? l10n.copyrightUnknown;
        final List<dynamic> tags = data['tags'] ?? [];
        final String targetAudience = data['targetAudience'] ?? l10n.general;
        final bool isMature = data['isMature'] ?? false;
        final List<dynamic> mainCharacters =
            (data['mainCharacters'] is List) ? data['mainCharacters'] : [];
        final List<dynamic> categories = (data['categories'] is List)
            ? data['categories']
            : (data['category'] != null ? [data['category']] : []);
        final stats = data['stats'] as Map<String, dynamic>? ?? {};
        final double? storyRating = (data['rating'] is num)
            ? (data['rating'] as num).toDouble()
            : ((stats['rating'] is num)
                ? (stats['rating'] as num).toDouble()
                : null);
        final int? storyRatingCount = (data['ratingCount'] is int)
            ? (data['ratingCount'] as int)
            : ((stats['ratingCount'] is int)
                ? (stats['ratingCount'] as int)
                : null);
        final int? storyBookmarks = (stats['libraryAdds'] is int)
            ? (stats['libraryAdds'] as int)
            : ((stats['bookmarks'] is int)
                ? (stats['bookmarks'] as int)
                : null);
        final String? authorNote = data['authorNote'] as String?;
        final screenWidth = MediaQuery.of(context).size.width;
        final isDesktopWeb = kIsWeb || screenWidth >= 900;

        final detailViewWidget = Stack(
          fit: StackFit.expand,
          children: [
            Container(
              color: kIsWeb ? codex.bgCanvas : context.folio.bgCanvas,
            ),
            if (kIsWeb) ...[
              // Dynamic Ambient Glow Orbs rendered directly with soft radial gradients (Web only)
              Positioned(
                top: -120,
                left: -80,
                child: Container(
                  width: 420,
                  height: 420,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        dominant.withValues(alpha: isDark ? 0.24 : 0.10),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 130,
                right: -130,
                child: Container(
                  width: 460,
                  height: 460,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        vibrant.withValues(alpha: isDark ? 0.20 : 0.08),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 60,
                left: -170,
                child: Container(
                  width: 400,
                  height: 400,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        dominant.withValues(alpha: isDark ? 0.14 : 0.06),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              // Vignette overlay to darken borders and improve readability
              Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment.center,
                    radius: 1.4,
                    colors: [
                      Colors.transparent,
                      codex.bgCanvas.withValues(alpha: isDark ? 0.6 : 0.45),
                      codex.bgCanvas,
                    ],
                    stops: const [0.0, 0.6, 1.0],
                  ),
                ),
              ),
            ],
            // Main Scaffold on top
            Scaffold(
              backgroundColor: Colors.transparent,
              body: RefreshIndicator(
                onRefresh: () async {
                  _loadChapters();
                  await Future.delayed(const Duration(milliseconds: 500));
                },
                child: CustomScrollView(
                  slivers: [
                    StoryDetailHeader(
                      storyTitle: widget.storyTitle,
                      imageUrl: widget.imageUrl,
                      storyId: widget.storyId,
                      authorName: authorName,
                      realAuthorName: realAuthorName,
                      authorUsername: data['authorUsername']?.toString(),
                      authorId: authorId,
                      authorImageUrl: (data['authorImageUrl'] ??
                              data['authorPhotoUrl'] ??
                              data['authorProfilePic'] ??
                              data['authorAvatar'])
                          ?.toString(),
                      isOriginal: isOriginal,
                      isCompleted: data['isCompleted'] == true,
                      isDuet: CoAuthorHelper.isCoAuthored(data),
                      hasAudio: (data['podcast'] is Map)
                          ? (data['podcast']['isEnabled'] ?? false)
                          : (data['hasAudio'] ?? false),
                      isInteractive: data['storyFormat'] == 'interactive',
                      coAuthorNames: coAuthorNames,
                      coAuthorIds: coAuthorIds,
                      coAuthorColors: coAuthorColors,
                      onAddToList: _showAddToPlaylistBottomSheet,
                      onReport: () => ReportContentDialog.show(
                        context,
                        targetType: 'story',
                        targetId: widget.storyId,
                        storyId: widget.storyId,
                      ),
                      onAuthorTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (c) =>
                                  PublicProfileScreen(userId: authorId))),
                      dominantColor: dominant,
                      vibrantColor: vibrant,
                      rating: storyRating,
                      ratingCount: storyRatingCount,
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            StoryStatsRow(
                                likes: stats['likes'] ?? 0,
                                views: stats['views'] ?? 0,
                                chapters: stats['chapters'] ?? 0,
                                rating: storyRating,
                                bookmarks: storyBookmarks,
                                onChaptersTap: () =>
                                    setState(() => _selectedTab = 1),
                                dominantColor: dominant,
                                vibrantColor: vibrant),

                            // Elegant luxury glass capsule tab bar
                            LayoutBuilder(
                              builder: (context, constraints) {
                                final double width = constraints.maxWidth;
                                final bool hasChapters =
                                    data['storyFormat'] != 'interactive';
                                final int tabCount = hasChapters ? 3 : 2;
                                final double tabWidth = width / tabCount;

                                int activeVisualIndex = _selectedTab;
                                if (!hasChapters && _selectedTab == 2) {
                                  activeVisualIndex = 1;
                                }

                                return Container(
                                  margin: const EdgeInsets.only(bottom: 24),
                                  height: 48,
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? Colors.white.withValues(alpha: 0.03)
                                        : Colors.black.withValues(alpha: 0.02),
                                    borderRadius: BorderRadius.circular(24),
                                    border: Border.all(
                                      color: isDark
                                          ? Colors.white.withValues(alpha: 0.08)
                                          : Colors.black
                                              .withValues(alpha: 0.04),
                                      width: 0.8,
                                    ),
                                  ),
                                  child: Stack(
                                    children: [
                                      // Sliding Glass Capsule Indicator
                                      AnimatedPositioned(
                                        duration:
                                            const Duration(milliseconds: 250),
                                        curve: Curves.easeOutCubic,
                                        left: activeVisualIndex * tabWidth,
                                        top: 0,
                                        bottom: 0,
                                        width: tabWidth - 8,
                                        child: Container(
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(20),
                                            gradient: LinearGradient(
                                              colors: [
                                                dominant.withValues(
                                                    alpha: 0.85),
                                                vibrant.withValues(alpha: 0.85),
                                              ],
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: dominant.withValues(
                                                    alpha: 0.3),
                                                blurRadius: 10,
                                                offset: const Offset(0, 2),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      // Tab Buttons
                                      Row(
                                        children: [
                                          _buildTabBtn(
                                              0, l10n.about, isDark, dominant),
                                          if (hasChapters)
                                            _buildTabBtn(1, l10n.chapters,
                                                isDark, dominant),
                                          _buildTabBtn(2, l10n.comments, isDark,
                                              dominant),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),

                            // Content Switcher
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 300),
                              transitionBuilder: (child, animation) =>
                                  FadeTransition(
                                      opacity: animation,
                                      child: SlideTransition(
                                          position: Tween<Offset>(
                                                  begin:
                                                      const Offset(0.0, 0.05),
                                                  end: Offset.zero)
                                              .animate(animation),
                                          child: child)),
                              child: _buildTabContent(
                                  summary,
                                  mainCharacters,
                                  tags,
                                  targetAudience,
                                  isMature,
                                  copyright,
                                  freeChapters,
                                  isOriginal,
                                  authorId,
                                  currentUserId,
                                  authorName,
                                  storyState,
                                  dominant,
                                  vibrant,
                                  authorNote: authorNote,
                                  categories: categories,
                                  isAuthorOrCoAuthor: isAuthorOrCoAuthor,
                                  isPaid: data['isPaid'] != false),
                            ),

                            // Character Quiz Button (only visible when explicitly created & enabled by author)
                            ...() {
                              final quizMap = data['characterQuiz'] is Map
                                  ? Map<String, dynamic>.from(
                                      data['characterQuiz'] as Map)
                                  : null;
                              final quizQuestions =
                                  (quizMap?['questions'] as List?) ?? const [];
                              final hasAuthorQuiz =
                                  quizMap?['enabled'] == true &&
                                      quizQuestions.isNotEmpty;
                              if (!hasAuthorQuiz) return const <Widget>[];
                              return [
                                Padding(
                                  padding: const EdgeInsets.only(top: 12),
                                  child: _buildFeatureButton(
                                    icon: Icons.quiz_rounded,
                                    label: l10n.quizTitle,
                                    subtitle: l10n.quizDesc,
                                    color: Colors.orangeAccent,
                                    onTap: () => Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => CharacterQuizScreen(
                                          storyId: widget.storyId,
                                          storyTitle: widget.storyTitle,
                                        ),
                                      ),
                                    ),
                                    isDark: isDark,
                                  ),
                                ),
                              ];
                            }(),

                            // Full Story Purchase Button (only for original/premium stories)
                            if (isOriginal && !isAuthorOrCoAuthor)
                              Padding(
                                padding: const EdgeInsets.only(top: 12),
                                child: FutureBuilder<int>(
                                  future: PurchaseService()
                                      .calculateStoryPrice(widget.storyId),
                                  builder: (ctx, priceSnap) {
                                    final price = priceSnap.data ?? 0;
                                    if (price <= 0)
                                      return const SizedBox.shrink();
                                    return _buildFeatureButton(
                                      icon: Icons.shopping_cart_rounded,
                                      label:
                                          "${l10n.tumunuSatinAl} ($price coin)",
                                      subtitle: l10n.tumBolumleriTekSeferdeAc,
                                      color: Colors.amber,
                                      onTap: () =>
                                          _handleFullPurchase(storyState, l10n),
                                      isDark: isDark,
                                    );
                                  },
                                ),
                              ),

                            // PDF Export Button (for story owner & co-authors)
                            if (data['isCompleted'] == true &&
                                isAuthorOrCoAuthor)
                              Padding(
                                padding: const EdgeInsets.only(top: 12),
                                child: _buildFeatureButton(
                                  icon: Icons.picture_as_pdf_rounded,
                                  label: l10n.pdfExportTitle,
                                  subtitle: l10n.pdfExportDesc,
                                  color: Colors.redAccent,
                                  onTap: () =>
                                      _handlePdfExport(authorName, l10n),
                                  isDark: isDark,
                                ),
                              ),

                            const SizedBox(height: 20),

                            // "Readers also enjoyed" — collaborative filtering recs
                            AlsoReadSection(
                              storyId: widget.storyId,
                              storyGenre: (data['categories'] is List &&
                                      (data['categories'] as List).isNotEmpty)
                                  ? (data['categories'] as List)
                                      .first
                                      .toString()
                                  : (data['genre'] as String?),
                            ),

                            const SizedBox(height: 20),
                            if (!kIsWeb)
                              BannerAdWidget(
                                  adUnitId: AdHelper.storyDetailBannerId,
                                  size: AdSize.banner),
                            const SizedBox(height: 80),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              bottomNavigationBar: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const MiniPlayerWidget(),
                  _buildBottomBar(storyState, l10n, authorId, authorName,
                      categories, vibrant),
                ],
              ),
            ),
          ],
        );

        final storyDetails = isDesktopWeb
            ? Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1060),
                  child: Container(
                    decoration: BoxDecoration(
                      color: codex.bgCanvas,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 20,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: detailViewWidget,
                  ),
                ),
              )
            : detailViewWidget;

        if (widget.isAdminModerationPreview ||
            !AgeEligibilityService.isMatureStory(data)) {
          return storyDetails;
        }

        return FutureBuilder<bool>(
          future: _getMatureAccessFuture(currentUserId),
          builder: (context, accessSnapshot) {
            if (accessSnapshot.connectionState != ConnectionState.done) {
              return Scaffold(
                backgroundColor: codex.bgCanvas,
                body: const Center(child: CircularProgressIndicator()),
              );
            }
            if (accessSnapshot.data != true) {
              return _buildMatureContentBlockedView(l10n);
            }
            return storyDetails;
          },
        );
      },
    );
  }

  Widget _buildTabBtn(int index, String label, bool isDark, Color activeColor) {
    final bool isSelected = _selectedTab == index;
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => setState(() => _selectedTab = index),
        child: Center(
          child: Text(
            label.toUpperCase(),
            style: GoogleFonts.plusJakartaSans(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: isSelected
                    ? Colors.white
                    : (isDark ? Colors.white60 : Colors.black54),
                letterSpacing: 0.8),
          ),
        ),
      ),
    );
  }

  Widget _buildPatronWallSection(bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    return StreamBuilder<List<StoryPatron>>(
      stream: PatronageService.instance.streamStoryPatrons(widget.storyId),
      builder: (context, snapshot) {
        final patrons = snapshot.data ?? [];
        if (patrons.isEmpty) return const SizedBox.shrink();

        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark
                ? const Color(0xFF1E1E2E).withValues(alpha: 0.6)
                : Colors.amber.shade50.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.amber.withValues(alpha: 0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.workspace_premium_rounded,
                      color: Colors.amber, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    l10n.hikayeninMelekYatirimcilariPatron,
                    style: GoogleFonts.outfit(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                child: Row(
                  children: patrons.map((p) {
                    Color badgeColor;
                    switch (p.tier) {
                      case PatronTier.diamond:
                        badgeColor = const Color(0xFF00E5FF);
                        break;
                      case PatronTier.gold:
                        badgeColor = const Color(0xFFFFD700);
                        break;
                      case PatronTier.silver:
                        badgeColor = const Color(0xFFC0C0C0);
                        break;
                    }

                    return Padding(
                      padding: const EdgeInsets.only(right: 14),
                      child: Column(
                        children: [
                          Stack(
                            alignment: Alignment.bottomRight,
                            children: [
                              CodexAvatar(
                                imageUrl: p.userAvatar,
                                name: p.userName.isNotEmpty
                                    ? p.userName
                                    : l10n.secretReaderFallback,
                                radius: 20,
                              ),
                              Container(
                                padding: const EdgeInsets.all(2),
                                decoration: BoxDecoration(
                                  color: badgeColor,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.star,
                                    size: 10, color: Colors.black),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            p.userName,
                            style: GoogleFonts.outfit(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: isDark ? Colors.white70 : Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTabContent(
      String summary,
      List mainCharacters,
      List tags,
      String targetAudience,
      bool isMature,
      String copyright,
      int freeChapters,
      bool isOriginal,
      String authorId,
      String currentUserId,
      String authorName,
      StoryDetailsState storyState,
      Color dominantColor,
      Color vibrantColor,
      {String? authorNote,
      List<dynamic> categories = const [],
      bool isAuthorOrCoAuthor = false,
      bool isPaid = true}) {
    if (_selectedTab == 0) {
      final isDark = Theme.of(context).brightness == Brightness.dark;
      return Column(
        children: [
          StoryInformationSection(
            key: const ValueKey("info"),
            summary: summary,
            mainCharacters: mainCharacters,
            tags: tags,
            targetAudience: targetAudience,
            isMature: isMature,
            isOriginal: isOriginal,
            copyright: copyright,
            categories: categories,
            dominantColor: dominantColor,
            vibrantColor: vibrantColor,
            authorNote: authorNote,
            onExploreWorld: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (c) => StoryWorldScreen(
                        storyId: widget.storyId,
                        isAuthor: isAuthorOrCoAuthor,
                        storyTitle: widget.storyTitle))),
          ),
          _buildPatronWallSection(isDark),
        ],
      );
    } else if (_selectedTab == 1) {
      return FutureBuilder<QuerySnapshot>(
        key: const ValueKey("chapters"),
        future: _chaptersFuture,
        builder: (context, chapterSnap) {
          if (!chapterSnap.hasData) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: ChapterListSkeleton(count: 4),
            );
          }
          final chapters = chapterSnap.data!.docs;
          // Use passed storyState instead of ref.watch in helper method
          return StreamBuilder<DocumentSnapshot>(
            stream: FirebaseFirestore.instance
                .collection('users')
                .doc(currentUserId)
                .snapshots(),
            builder: (context, userSnap) {
              final unlocked = Map<String, dynamic>.from((userSnap.data?.data()
                      as Map<String, dynamic>?)?['unlockedChapters'] ??
                  {});
              return StreamBuilder<DocumentSnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('users')
                    .doc(currentUserId)
                    .collection('library')
                    .doc(widget.storyId)
                    .snapshots(),
                builder: (context, libSnap) {
                  final read = (libSnap.data?.data()
                          as Map<String, dynamic>?)?['readChapters'] ??
                      [];
                  return StreamBuilder<DocumentSnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection('users')
                        .doc(currentUserId)
                        .collection('activeSubscriptions')
                        .doc(authorId)
                        .snapshots(),
                    builder: (context, subSnap) {
                      bool isSubscribed = false;
                      if (subSnap.hasData && subSnap.data!.exists) {
                        final expiry = (subSnap.data!.data()
                                as Map<String, dynamic>?)?['expiryDate']
                            as Timestamp?;
                        if (expiry != null &&
                            expiry.toDate().isAfter(DateTime.now())) {
                          isSubscribed = true;
                        }
                      }

                      return ChapterListView(
                        chapters: chapters,
                        readChapters: read,
                        unlockedChapters: unlocked,
                        isOriginal: isOriginal,
                        isPaid: isPaid,
                        freeChapters: freeChapters,
                        authorId: authorId,
                        currentUserId: currentUserId,
                        isAuthorOrCoAuthor: isAuthorOrCoAuthor,
                        storyId: widget.storyId,
                        isDownloading: storyState.isDownloading,
                        isDownloaded: storyState.isDownloaded,
                        isSubscribedToAuthor: isSubscribed,
                        hasActivePremium: ref.watch(premiumProvider).isActive,
                        dominantColor: dominantColor,
                        vibrantColor: vibrantColor,
                        onPremiumLockedTap: () =>
                            _showPremiumRequiredDialog(authorId),
                        onDownloadTap: () => _handleDownloadAction(
                            authorName, freeChapters, isOriginal, authorId),
                        onUnlockingChapter: (id, title) =>
                            _showLockedDialog(authorId, id, title),
                        onChapterTap: (doc, index) async {
                          final conn = await Connectivity().checkConnectivity();
                          final isOffline =
                              conn.isEmpty || conn.contains(ConnectivityResult.none);
                          final data = doc.data() as Map<String, dynamic>;
                          final bool isAudio = data['isAudioChapter'] == true ||
                              data.containsKey('audioUrl');

                          if (isOffline) {
                            _openChapterOffline(doc.id, data['title'], index,
                                authorId, authorName);
                          } else {
                            if (isAudio && data['audioUrl'] != null) {
                              // Construct Narration object on the fly for playback
                              final narration = Narration(
                                  id: "chapter_audio_${doc.id}",
                                  narratorId: authorId,
                                  narratorName: authorName,
                                  narratorPhoto: "",
                                  audioUrl: data['audioUrl'],
                                  duration: data['duration'] ?? 0,
                                  isOfficial: true,
                                  votes: 0,
                                  status: 'approved',
                                  soundEffects: [],
                                  createdAt:
                                      (data['publishedDate'] as Timestamp?)
                                              ?.toDate() ??
                                          DateTime.now());

                              Navigator.push(
                                  context,
                                  PageRouteBuilder(
                                    opaque: false, // Transparan mod
                                    barrierColor: Colors.transparent,
                                    pageBuilder: (c, anim, secAnim) =>
                                        NarrationPlayerScreen(
                                      narration: narration,
                                      storyId: widget.storyId,
                                      chapterId: doc.id,
                                      chapterContent: data['content'] ?? "",
                                      storyTitle: widget.storyTitle,
                                      chapterTitle: data['title'] ??
                                          AppLocalizations.of(context)!.chapter,
                                      coverUrl: widget.imageUrl,
                                      authorId: authorId,
                                      authorName: authorName,
                                    ),
                                    transitionsBuilder:
                                        (c, anim, secAnim, child) {
                                      return SlideTransition(
                                        position: Tween<Offset>(
                                                begin: const Offset(0, 1),
                                                end: Offset.zero)
                                            .animate(anim),
                                        child: child,
                                      );
                                    },
                                  ));
                            } else {
                              _openReadingScreen(
                                  doc, index, authorId, authorName);
                            }
                          }
                        },
                      );
                    },
                  );
                },
              );
            },
          );
        },
      );
    } else {
      return _buildInlineCommentsList();
    }
  }

  Widget _buildInlineCommentsList() {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color accent = _dominantColor ?? const Color(0xFFC5A059);

    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .snapshots(),
      builder: (context, storySnap) {
        final sData = storySnap.data?.data() as Map<String, dynamic>? ?? {};
        final sStats = sData['stats'] as Map<String, dynamic>? ?? {};
        final double avgRating = (sData['rating'] as num?)?.toDouble() ??
            ((sStats['rating'] as num?)?.toDouble() ?? 5.0);
        final int ratingCount = (sData['ratingCount'] as int?) ??
            ((sStats['ratingCount'] as int?) ?? 0);

        return StreamBuilder<QuerySnapshot>(
          key: const ValueKey("comments"),
          stream: FirebaseFirestore.instance
              .collection('stories')
              .doc(widget.storyId)
              .collection('comments')
              .orderBy('createdAt', descending: true)
              .limit(25)
              .snapshots(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: CommentListSkeleton(count: 3),
              );
            }
            final comments = snapshot.data!.docs;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Rating & Review Header Card
                Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.03)
                        : Colors.black.withValues(alpha: 0.02),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                        color: accent.withValues(alpha: isDark ? 0.25 : 0.35),
                        width: 0.8),
                  ),
                  child: Row(
                    children: [
                      // Big Score Display
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                ratingCount > 0
                                    ? avgRating.toStringAsFixed(1)
                                    : "5.0",
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 32,
                                  fontWeight: FontWeight.w900,
                                  color: isDark ? Colors.white : Colors.black87,
                                  height: 1.0,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 4),
                                child: Text(
                                  "/ 5",
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: isDark
                                        ? Colors.white38
                                        : Colors.black38,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: List.generate(5, (sIdx) {
                              final filled = sIdx < avgRating.round();
                              return Icon(
                                filled
                                    ? Icons.star_rounded
                                    : Icons.star_border_rounded,
                                size: 14,
                                color: Colors.amber,
                              );
                            }),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            l10n.reviewsCount(ratingCount),
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 10,
                              color: isDark ? Colors.white54 : Colors.black54,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      // Add Review CTA Button
                      GestureDetector(
                        onTap: () =>
                            _showAddReviewSheet(context, l10n, isDark, accent),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [accent, accent.withValues(alpha: 0.8)],
                            ),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: accent.withValues(alpha: 0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.rate_review_rounded,
                                  size: 14, color: Colors.white),
                              const SizedBox(width: 6),
                              Text(
                                l10n.rateAndReviewUpper,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                if (comments.isEmpty)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(40),
                      child: Column(
                        children: [
                          Icon(Icons.chat_bubble_outline_rounded,
                              size: 48,
                              color: Colors.grey.withValues(alpha: 0.5)),
                          const SizedBox(height: 16),
                          Text(l10n.noCommentsYet,
                              style: GoogleFonts.poppins(
                                  color: Colors.grey, fontSize: 14)),
                          const SizedBox(height: 8),
                          Text(l10n.buHikayeyeIlkYorumu,
                              style: GoogleFonts.poppins(
                                  color: Colors.orange,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14)),
                        ],
                      ),
                    ),
                  )
                else
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: comments.length,
                    separatorBuilder: (c, i) => const SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      final c = comments[index].data() as Map<String, dynamic>;
                      final String chapterTitle = c['chapterTitle'] ?? "";
                      final String quote = c['quote'] ?? "";
                      final int? commentRating =
                          (c['rating'] is int) ? (c['rating'] as int) : null;

                      return Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.white.withValues(alpha: 0.02)
                              : const Color(0xFFFDFCF9),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                              color:
                                  accent.withValues(alpha: isDark ? 0.15 : 0.3),
                              width: 0.8),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black
                                    .withValues(alpha: isDark ? 0.1 : 0.02),
                                blurRadius: 8,
                                offset: const Offset(0, 3))
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(1.2),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: accent.withValues(alpha: 0.4),
                                      width: 0.8,
                                    ),
                                  ),
                                  child: CodexAvatar(
                                    imageUrl: c['userPic']?.toString(),
                                    name: (c['userName'] ?? l10n.anonymous)
                                        .toString(),
                                    radius: 16,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(c['userName'] ?? l10n.anonymous,
                                          style: GoogleFonts.cinzel(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12,
                                              letterSpacing: 0.5,
                                              color: isDark
                                                  ? Colors.white
                                                      .withValues(alpha: 0.9)
                                                  : Colors.black87)),
                                      Text(_formatDate(c['createdAt']),
                                          style: GoogleFonts.poppins(
                                              fontSize: 9, color: Colors.grey)),
                                    ],
                                  ),
                                ),
                                // Star Rating Badge on comment if present
                                if (commentRating != null && commentRating > 0)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 7, vertical: 3),
                                    decoration: BoxDecoration(
                                      color:
                                          Colors.amber.withValues(alpha: 0.12),
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                          color: Colors.amber
                                              .withValues(alpha: 0.35),
                                          width: 0.8),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(Icons.star_rounded,
                                            size: 12, color: Colors.amber),
                                        const SizedBox(width: 3),
                                        Text(
                                          "$commentRating",
                                          style: GoogleFonts.plusJakartaSans(
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.amber,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                else if (chapterTitle.isNotEmpty)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: accent.withValues(alpha: 0.08),
                                      borderRadius: BorderRadius.circular(4),
                                      border: Border.all(
                                          color: accent.withValues(alpha: 0.3),
                                          width: 0.8),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(Icons.article_outlined,
                                            size: 11, color: accent),
                                        const SizedBox(width: 4),
                                        Text(chapterTitle.toUpperCase(),
                                            style: GoogleFonts.cinzel(
                                                fontSize: 9,
                                                color: accent,
                                                fontWeight: FontWeight.bold,
                                                letterSpacing: 0.5)),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            if (quote.isNotEmpty)
                              Container(
                                margin: const EdgeInsets.only(bottom: 8),
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: accent.withValues(alpha: 0.03),
                                  border: Border(
                                      left: BorderSide(
                                          color: accent.withValues(alpha: 0.6),
                                          width: 2.5)),
                                ),
                                child: Text(quote,
                                    style: GoogleFonts.merriweather(
                                        fontSize: 11,
                                        fontStyle: FontStyle.italic,
                                        color: Colors.grey),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis),
                              ),
                            Text(c['text'] ?? "",
                                style: GoogleFonts.merriweather(
                                    fontSize: 13,
                                    height: 1.6,
                                    color: isDark
                                        ? Colors.white70
                                        : Colors.black87)),
                          ],
                        ),
                      );
                    },
                  ),
              ],
            );
          },
        );
      },
    );
  }

  void _showAddReviewSheet(
      BuildContext context, AppLocalizations l10n, bool isDark, Color accent) {
    int selectedStars = 5;
    final TextEditingController reviewController = TextEditingController();
    bool isSubmitting = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        final t = ctx.folio;
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(ctx).viewInsets.bottom,
              ),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: t.surfaceCard,
                  borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(FolioMetrics.outerRadius)),
                  border: Border.all(
                      color: t.borderSubtle, width: FolioMetrics.hairline),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: t.borderSubtle,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      l10n.storyReviewSubmitHeader,
                      style: FolioTypography.mono(
                        color: t.signalCoral,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.rateAndReview,
                      style: FolioTypography.display(
                        fontSize: 21,
                        color: t.inkPrimary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l10n.rateAndReviewDesc,
                      style: FolioTypography.body(
                        fontSize: 12.5,
                        color: t.inkSecondary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: List.generate(5, (starIdx) {
                          final starVal = starIdx + 1;
                          return IconButton(
                            iconSize: 32,
                            icon: Icon(
                              starVal <= selectedStars
                                  ? Icons.star_rounded
                                  : Icons.star_border_rounded,
                              color: t.statusWarning,
                            ),
                            onPressed: () =>
                                setModalState(() => selectedStars = starVal),
                          );
                        }),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: t.bgCanvas,
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                        border: Border.all(
                            color: t.borderSubtle,
                            width: FolioMetrics.hairline),
                      ),
                      child: TextField(
                        controller: reviewController,
                        maxLines: 4,
                        style: FolioTypography.body(color: t.inkPrimary),
                        decoration: InputDecoration(
                          hintText: l10n.writeReviewHint,
                          hintStyle: FolioTypography.body(
                              fontSize: 13, color: t.inkMuted),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    FolioTactileButton(
                      label: l10n.submitReviewUpper,
                      variant: FolioButtonVariant.primaryCoral,
                      expanded: true,
                      trailingArrow: true,
                      phase: isSubmitting
                          ? FolioButtonPhase.loading
                          : FolioButtonPhase.idle,
                      onPressed: isSubmitting
                          ? null
                          : () async {
                              final text = reviewController.text.trim();
                              if (text.isEmpty) return;
                              setModalState(() => isSubmitting = true);
                              try {
                                final currentUser =
                                    FirebaseAuth.instance.currentUser;
                                final String uId =
                                    currentUser?.uid ?? currentUserId;
                                final String uName =
                                    currentUser?.displayName ?? l10n.anonymous;
                                final String? uPic = currentUser?.photoURL;

                                final firestore = FirebaseFirestore.instance;
                                await firestore
                                    .collection('stories')
                                    .doc(widget.storyId)
                                    .collection('comments')
                                    .add({
                                  'userId': uId,
                                  'userName': uName,
                                  'userPic': uPic,
                                  'text': text,
                                  'rating': selectedStars,
                                  'createdAt': FieldValue.serverTimestamp(),
                                });

                                final storyRef = firestore
                                    .collection('stories')
                                    .doc(widget.storyId);
                                await firestore.runTransaction((tx) async {
                                  final snap = await tx.get(storyRef);
                                  if (snap.exists) {
                                    final storyData = snap.data() ?? {};
                                    final sStats = storyData['stats']
                                            as Map<String, dynamic>? ??
                                        {};
                                    final int currentCount =
                                        (sStats['ratingCount'] as int?) ?? 0;
                                    final double currentAvg =
                                        (sStats['rating'] as num?)
                                                ?.toDouble() ??
                                            5.0;
                                    final int newCount = currentCount + 1;
                                    final double newAvg =
                                        ((currentAvg * currentCount) +
                                                selectedStars) /
                                            newCount;

                                    tx.update(storyRef, {
                                      'stats.comments': FieldValue.increment(1),
                                      'stats.rating': newAvg,
                                      'stats.ratingCount': newCount,
                                    });
                                  }
                                });

                                if (ctx.mounted) Navigator.pop(ctx);
                                if (mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(l10n.reviewSharedSuccess),
                                      backgroundColor: t.statusSuccess,
                                    ),
                                  );
                                }
                              } catch (e) {
                                debugPrint("Error adding review: $e");
                                setModalState(() => isSubmitting = false);
                              }
                            },
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            );
          },
        );
      },
    ).whenComplete(() {
      WidgetsBinding.instance
          .addPostFrameCallback((_) => reviewController.dispose());
    });
  }

  String _formatDate(dynamic date) {
    if (date == null) return "";
    if (date is Timestamp) {
      final dt = date.toDate();
      return "${dt.day}/${dt.month}/${dt.year}";
    }
    return date.toString();
  }

  Widget _buildBottomBar(
      StoryDetailsState state,
      AppLocalizations l10n,
      String authorId,
      String authorName,
      List<dynamic> categories,
      Color vibrant) {
    try {
      final bool inLibrary = state.isInLibrary == true;
      final bool isDark = Theme.of(context).brightness == Brightness.dark;

      return FutureBuilder<QuerySnapshot>(
        future: _chaptersFuture,
        builder: (context, chapterSnap) {
          return StreamBuilder<DocumentSnapshot>(
            stream: FirebaseFirestore.instance
                .collection('users')
                .doc(currentUserId)
                .collection('library')
                .doc(widget.storyId)
                .snapshots(),
            builder: (context, libSnap) {
              double percent = 0.0;
              int firstUnreadIndex = 0;
              DocumentSnapshot? nextChapterDoc;
              List<dynamic> readChapters = [];

              if (chapterSnap.hasData &&
                  libSnap.hasData &&
                  libSnap.data!.exists) {
                final chapters = chapterSnap.data!.docs;
                readChapters = (libSnap.data!.data()
                        as Map<String, dynamic>?)?['readChapters'] ??
                    [];
                final totalChapters = chapters.length;
                final readCount =
                    chapters.where((c) => readChapters.contains(c.id)).length;
                percent = totalChapters > 0 ? (readCount / totalChapters) : 0.0;

                for (int i = 0; i < chapters.length; i++) {
                  if (!readChapters.contains(chapters[i].id)) {
                    firstUnreadIndex = i;
                    nextChapterDoc = chapters[i];
                    break;
                  }
                }
              }

              final bool allCompleted = chapterSnap.hasData &&
                  chapterSnap.data!.docs.isNotEmpty &&
                  readChapters.length >= chapterSnap.data!.docs.length;
              final bool isReading = readChapters.isNotEmpty && !allCompleted;

              String readLabel;
              IconData readIcon;
              VoidCallback onReadAction;

              if (allCompleted) {
                readLabel = l10n.reReadUpper;
                readIcon = Icons.replay_rounded;
                onReadAction = () {
                  if (chapterSnap.data!.docs.isNotEmpty) {
                    _openReadingScreen(
                        chapterSnap.data!.docs.first, 0, authorId, authorName);
                  } else {
                    _startReadingAction(authorId, authorName,
                        categories: categories);
                  }
                };
              } else if (isReading && nextChapterDoc != null) {
                final int pctInt = (percent * 100).toInt();
                readLabel =
                    l10n.continueFromChapter(firstUnreadIndex + 1, pctInt);
                readIcon = Icons.play_arrow_rounded;
                onReadAction = () => _openReadingScreen(
                    nextChapterDoc!, firstUnreadIndex, authorId, authorName);
              } else {
                readLabel = folioUpper(context, l10n.startReading);
                readIcon = Icons.play_arrow_rounded;
                onReadAction = () => _startReadingAction(authorId, authorName,
                    categories: categories);
              }

              final codex = CodexTokens.of(context);
              return SafeArea(
                child: Container(
                  margin: EdgeInsets.fromLTRB(14, 0, 14,
                      MediaQuery.of(context).padding.bottom > 0 ? 4 : 10),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: codex.surfaceCard,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: codex.borderSubtle,
                      width: 0.9,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color:
                            Colors.black.withValues(alpha: isDark ? 0.35 : 0.1),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      // Bookmark / Library Action
                      _FloatingActionButtonWrapper(
                        onTap: _toggleLibrary,
                        onTapDown: (details) {
                          _lastTapPosition = details.globalPosition;
                        },
                        child: Container(
                          padding: const EdgeInsets.all(11),
                          decoration: BoxDecoration(
                            color: codex.surfaceElevated,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color:
                                  inLibrary ? Colors.green : codex.borderSubtle,
                              width: 0.9,
                            ),
                          ),
                          child: Icon(
                            inLibrary
                                ? Icons.bookmark
                                : Icons.bookmark_border_rounded,
                            size: 19,
                            color: inLibrary ? Colors.green : codex.textPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      // Smart Continue / Start Reading Button
                      Expanded(
                        child: _FloatingActionButtonWrapper(
                          onTap: onReadAction,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 12.5, horizontal: 10),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [codex.accentPrimary, vibrant],
                              ),
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: [
                                BoxShadow(
                                  color: codex.accentPrimary
                                      .withValues(alpha: 0.28),
                                  blurRadius: 10,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(readIcon, color: Colors.white, size: 16),
                                const SizedBox(width: 6),
                                Flexible(
                                  child: Text(
                                    readLabel,
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w800,
                                      color: Colors.white,
                                      letterSpacing: 0.5,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      // Consolidated Support & Secondary Actions Sheet
                      _FloatingActionButtonWrapper(
                        onTap: () => _showSecondaryActionsSheet(
                          authorId: authorId,
                          authorName: authorName,
                          isDark: isDark,
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(11),
                          decoration: BoxDecoration(
                            color: codex.surfaceElevated,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color:
                                  codex.accentPrimary.withValues(alpha: 0.35),
                              width: 0.9,
                            ),
                          ),
                          child: Icon(
                            Icons.card_giftcard_outlined,
                            size: 19,
                            color: codex.accentText,
                          ),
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
    } catch (e) {
      debugPrint("Bottom bar build error: $e");
      return const SizedBox.shrink();
    }
  }

  void _showSecondaryActionsSheet({
    required String authorId,
    required String authorName,
    required bool isDark,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final codex = CodexTokens.of(context);

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: codex.surfaceCard,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: codex.borderSubtle),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: codex.textMuted.withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 12),
            ListTile(
              leading: Icon(Icons.card_giftcard_outlined,
                  color: codex.accentPrimary),
              title: Text(
                l10n.storySendGiftToAuthor,
                style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w600, color: codex.textPrimary),
              ),
              onTap: () {
                Navigator.pop(ctx);
                _showTipDialog(authorId, authorName);
              },
            ),
            ListTile(
              leading: const Icon(Icons.workspace_premium_rounded,
                  color: Colors.amber),
              title: Text(
                l10n.storyPatronageSupporters,
                style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w600, color: codex.textPrimary),
              ),
              onTap: () {
                Navigator.pop(ctx);
                StoryPatronageDialog.show(
                    context, widget.storyId, widget.storyTitle);
              },
            ),
            ListTile(
              leading:
                  Icon(Icons.playlist_add_rounded, color: codex.textSecondary),
              title: Text(
                l10n.addToReadingList,
                style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w600, color: codex.textPrimary),
              ),
              onTap: () {
                Navigator.pop(ctx);
                _showAddToPlaylistBottomSheet();
              },
            ),
            ListTile(
              leading: Icon(Icons.public_rounded, color: codex.accentSecondary),
              title: Text(
                l10n.exploreStoryWorld,
                style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w600, color: codex.textPrimary),
              ),
              onTap: () {
                Navigator.pop(ctx);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => StoryWorldScreen(
                      storyId: widget.storyId,
                      isAuthor: authorId == currentUserId,
                      storyTitle: widget.storyTitle,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _openChapterOffline(String chapterId, String title, int index,
      String authorId, String authorName) {
    final localData = OfflineService.getChapter(widget.storyId, chapterId);
    if (localData != null) {
      if (localData['isLocked'] == true) {
        showDialog(
            context: context,
            builder: (ctx) => AlertDialog(
                    title: Text(AppLocalizations.of(context)!.lockedChapter),
                    content: Text(
                        AppLocalizations.of(context)!.lockedContentWarning),
                    actions: [
                      TextButton(
                          onPressed: () => Navigator.pop(ctx),
                          child: Text(AppLocalizations.of(context)!.ok))
                    ]));
        return;
      }
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => ReadingScreen(
                    storyTitle: widget.storyTitle,
                    chapterTitle: localData['title'],
                    chapterContent: localData['content'],
                    storyId: widget.storyId,
                    chapterId: chapterId,
                    imageUrl: widget.imageUrl,
                    authorId: authorId,
                    authorName: authorName,
                    chapterIndex: index,
                    authorNoteAudioUrl:
                        localData['authorNoteAudioUrl'] as String?,
                  )));
    }
  }

  Widget _buildOfflineModeView(AppLocalizations l10n) {
    final t = context.folio;
    final chapters =
        OfflineService.getDownloadedChaptersForStory(widget.storyId);
    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        title: Text(widget.storyTitle),
        actions: [
          IconButton(
            tooltip: l10n.deleteOfflineData,
            icon: Icon(Icons.delete_outline_rounded, color: t.statusDanger),
            onPressed: () async {
              await ref
                  .read(storyDetailsProvider(widget.storyId).notifier)
                  .deleteDownload();
              if (mounted) Navigator.pop(context);
            },
          ),
        ],
      ),
      body: chapters.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.wifi_off_rounded, size: 56, color: t.inkMuted),
                    const SizedBox(height: 16),
                    Text(
                      l10n.offlineMode,
                      style: FolioTypography.display(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color: t.inkPrimary,
                      ),
                    ),
                    const SizedBox(height: 18),
                    ElevatedButton(
                      onPressed: () => ref
                          .read(storyDetailsProvider(widget.storyId).notifier)
                          .deleteDownload(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: t.statusDanger,
                        foregroundColor: Colors.white,
                      ),
                      child: Text(l10n.deleteOfflineData),
                    ),
                  ],
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: chapters.length + 1,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (ctx, i) {
                if (i == 0) {
                  return Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: t.contrastBlock,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.offline_pin_rounded, color: t.signalCoral),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            '${l10n.libraryV2OfflineChaptersTitle} (${chapters.length})',
                            style: FolioTypography.display(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                              color: t.contrastInk,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }
                final ch = chapters[i - 1];
                final isLocked = ch['isLocked'] == true ||
                    ch['content'] == 'LOCKED_CONTENT';
                final chTitle =
                    (ch['title'] ?? '${l10n.chapter} $i').toString();
                return ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: BorderSide(color: t.borderSubtle),
                  ),
                  tileColor: t.surfaceCard,
                  leading: CircleAvatar(
                    radius: 16,
                    backgroundColor: t.signalCoral.withValues(alpha: 0.14),
                    child: Text(
                      '$i',
                      style: FolioTypography.mono(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: t.signalCoral,
                      ),
                    ),
                  ),
                  title: Text(
                    chTitle,
                    style: FolioTypography.display(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      color: t.inkPrimary,
                    ),
                  ),
                  trailing: Icon(
                    isLocked
                        ? Icons.lock_rounded
                        : Icons.arrow_forward_ios_rounded,
                    size: 15,
                    color: isLocked ? t.inkMuted : t.signalCoral,
                  ),
                  onTap: isLocked
                      ? null
                      : () => _openChapterOffline(
                            ch['chapterId'].toString(),
                            chTitle,
                            i - 1,
                            '',
                            '',
                          ),
                );
              },
            ),
    );
  }

  /// Reusable feature button for quiz, purchase, export etc.
  Widget _buildFeatureButton({
    required IconData icon,
    required String label,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    const Color luxuryGold = Color(0xFFC5A059);
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(6),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: isDark
                ? luxuryGold.withValues(alpha: 0.04)
                : luxuryGold.withValues(alpha: 0.02),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
                color: luxuryGold.withValues(alpha: isDark ? 0.25 : 0.4),
                width: 0.8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.02),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isDark
                    ? luxuryGold.withValues(alpha: 0.08)
                    : luxuryGold.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(4),
                border: Border.all(
                  color: luxuryGold.withValues(alpha: 0.3),
                  width: 0.8,
                ),
              ),
              child: Icon(icon, color: luxuryGold, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
                child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label.toUpperCase(),
                  style: GoogleFonts.cinzel(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.9)
                        : Colors.black87,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: GoogleFonts.lora(
                    fontSize: 11,
                    color: isDark ? Colors.white38 : Colors.grey.shade600,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            )),
            Icon(Icons.arrow_forward_ios,
                size: 12, color: luxuryGold.withValues(alpha: 0.5)),
          ]),
        ),
      ),
    );
  }

  Future<void> _handleFullPurchase(
      dynamic storyState, AppLocalizations l10n) async {
    final l10n = AppLocalizations.of(context)!;
    final price = await PurchaseService().calculateStoryPrice(widget.storyId);
    if (price <= 0) return;

    final confirm = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(l10n.tumunuSatinAl),
            content: Text(l10n.purchaseBuyAllConfirm(price)),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: Text(l10n.cancel)),
              ElevatedButton(
                onPressed: () => Navigator.pop(ctx, true),
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    foregroundColor: Colors.black),
                child: Text(l10n.satinAlAction),
              ),
            ],
          ),
        ) ??
        false;

    if (!confirm) return;

    final result = await PurchaseService().purchaseStory(
      storyId: widget.storyId,
      storyTitle: widget.storyTitle,
    );

    if (mounted) {
      switch (result) {
        case PurchaseResult.success:
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.tumBolumlerAcildi),
            backgroundColor: Colors.green,
          ));
          break;
        case PurchaseResult.insufficientFunds:
          _showLowBalanceDialog();
          break;
        default:
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.birHataOlustu),
            backgroundColor: Colors.red,
          ));
      }
    }
  }

  Future<void> _handlePdfExport(
      String authorName, AppLocalizations l10n) async {
    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(l10n.pdfGenerating),
    ));

    final file = await ExportService().exportAsPdf(
      storyId: widget.storyId,
      storyTitle: widget.storyTitle,
      authorName: authorName,
      chapterLabel: l10n.chapter,
    );

    if (file != null && mounted) {
      await ExportService().shareExport(file, widget.storyTitle);
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(l10n.pdfGenerateError),
        backgroundColor: Colors.red,
      ));
    }
  }
}

class _FloatingActionButtonWrapper extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  final void Function(TapDownDetails)? onTapDown;

  const _FloatingActionButtonWrapper({
    required this.child,
    required this.onTap,
    this.onTapDown,
  });

  @override
  State<_FloatingActionButtonWrapper> createState() =>
      _FloatingActionButtonWrapperState();
}

class _FloatingActionButtonWrapperState
    extends State<_FloatingActionButtonWrapper> {
  double _scale = 1.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (details) {
        setState(() => _scale = 0.94);
        if (widget.onTapDown != null) {
          widget.onTapDown!(details);
        }
      },
      onTapUp: (_) {
        setState(() => _scale = 1.0);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _scale = 1.0),
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeInOut,
        child: widget.child,
      ),
    );
  }
}
