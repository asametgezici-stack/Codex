import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../services/offline_service.dart';
import '../services/user_session_stream.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/common/codex_cached_image.dart';
import '../widgets/mobile/folio_bento.dart';
import 'playlist_detail_screen.dart';
import 'reading_screen.dart';
import 'saved_teasers_screen.dart';
import 'story_detail_screen.dart';

class LibraryScreen extends StatefulWidget {
  final int initialTabIndex;
  const LibraryScreen({super.key, this.initialTabIndex = 0});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibItem {
  final String storyId;
  final String title;
  final String authorName;
  final String coverUrl;
  final String storyFormat;
  final bool hasAudio;
  final bool isAudioLast;
  final String? lastChapterId;
  final String? lastChapterTitle;
  final int lastChapterIndex;
  final int readChaptersCount;
  final int totalChapters;
  final DateTime? lastReadAt;
  final DateTime? addedAt;
  final bool isSaved;
  final bool hasHistory;

  const _LibItem({
    required this.storyId,
    required this.title,
    required this.authorName,
    required this.coverUrl,
    required this.storyFormat,
    required this.hasAudio,
    required this.isAudioLast,
    required this.lastChapterId,
    required this.lastChapterTitle,
    required this.lastChapterIndex,
    required this.readChaptersCount,
    required this.totalChapters,
    required this.lastReadAt,
    required this.addedAt,
    required this.isSaved,
    required this.hasHistory,
  });

  int get progressPercent {
    if (!hasHistory) return 0;
    final read = readChaptersCount > 0
        ? readChaptersCount
        : (lastChapterIndex >= 0 ? lastChapterIndex + 1 : 0);
    if (read <= 0) return 0;
    return ((read / (totalChapters > 0 ? totalChapters : 1)) * 100)
        .round()
        .clamp(0, 100);
  }

  _LibItem copyWith({
    bool? isSaved,
    bool? hasHistory,
    String? lastChapterId,
    String? lastChapterTitle,
    int? lastChapterIndex,
    int? readChaptersCount,
    DateTime? lastReadAt,
    bool? isAudioLast,
  }) {
    return _LibItem(
      storyId: storyId,
      title: title,
      authorName: authorName,
      coverUrl: coverUrl,
      storyFormat: storyFormat,
      hasAudio: hasAudio,
      isAudioLast: isAudioLast ?? this.isAudioLast,
      lastChapterId: lastChapterId,
      lastChapterTitle: lastChapterTitle,
      lastChapterIndex: lastChapterIndex ?? this.lastChapterIndex,
      readChaptersCount: readChaptersCount ?? this.readChaptersCount,
      totalChapters: totalChapters,
      lastReadAt: lastReadAt,
      addedAt: addedAt,
      isSaved: isSaved ?? this.isSaved,
      hasHistory: hasHistory ?? this.hasHistory,
    );
  }
}

class _LibraryScreenState extends State<LibraryScreen> {
  int _activeTab = 0; // 0: Saved, 1: Offline, 2: History, 3: Reading Lists
  String _searchQuery = '';
  String _filterMode = 'all'; // all, in_progress, completed, audio, interactive
  String _sortMode = 'recent'; // recent, added, title, progress
  final _searchCtrl = TextEditingController();

  bool _loading = true;
  bool _hasError = false;
  DateTime? _lastLoadedAt;
  List<_LibItem> _items = [];
  List<Map<String, dynamic>> _offlineStories = [];
  int _offlineBytes = 0;
  List<Map<String, dynamic>> _readingLists = [];
  bool _listsLoaded = false;
  bool _loadingLists = false;

  @override
  void initState() {
    super.initState();
    _activeTab = widget.initialTabIndex.clamp(0, 3);
    _sortMode = _activeTab == 0 ? 'added' : 'recent';
    _loadAll();
    if (_activeTab == 3) _loadReadingLists();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadAll({bool force = true}) async {
    if (!force &&
        _lastLoadedAt != null &&
        DateTime.now().difference(_lastLoadedAt!) < const Duration(seconds: 45)) {
      _refreshOfflineSnapshot();
      return;
    }
    if (mounted) {
      setState(() {
        _loading = true;
        _hasError = false;
      });
    }
    _refreshOfflineSnapshot();

    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || uid.isEmpty) {
      if (mounted) {
        setState(() {
          _items = [];
          _loading = false;
        });
      }
      return;
    }

    try {
      final snap = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('library')
          .limit(80)
          .get();

      int legacyHydrations = 0;
      final parsed = <_LibItem>[];

      for (final docSnap in snap.docs) {
        final d = docSnap.data();
        final storyId = (d['storyId'] ?? docSnap.id).toString();
        final addedTs = d['addedAt'] is Timestamp
            ? (d['addedAt'] as Timestamp).toDate()
            : null;
        final lastReadTs = d['lastReadAt'] is Timestamp
            ? (d['lastReadAt'] as Timestamp).toDate()
            : (d['updatedAt'] is Timestamp
                ? (d['updatedAt'] as Timestamp).toDate()
                : null);
        final readList =
            d['readChapters'] is List ? (d['readChapters'] as List) : const [];
        final isSaved =
            d['isSaved'] == true || (d['isSaved'] != false && addedTs != null);
        final hasHistory = d['lastChapterId'] != null ||
            lastReadTs != null ||
            readList.isNotEmpty;
        if (!isSaved && !hasHistory) continue;

        String title = (d['title'] ?? '').toString().trim();
        String authorName = (d['authorName'] ?? '').toString().trim();
        String coverUrl = (d['coverUrl'] ?? '').toString().trim();
        String storyFormat = (d['storyFormat'] ?? 'standard').toString();
        bool hasAudio = d['hasAudio'] == true ||
            d['isAudioLast'] == true ||
            storyFormat == 'audio';
        int totalChapters = (d['totalChapters'] as num?)?.toInt() ??
            (readList.isNotEmpty ? readList.length : 1);

        // Only hydrate legacy docs missing denormalized title (capped at 12 reads)
        if (title.isEmpty && legacyHydrations < 12) {
          legacyHydrations++;
          try {
            final sSnap = await FirebaseFirestore.instance
                .collection('stories')
                .doc(storyId)
                .get();
            if (!sSnap.exists) continue;
            final sd = sSnap.data() ?? const <String, dynamic>{};
            if (sd['isPublished'] == false || sd['moderationHidden'] == true) {
              continue;
            }
            title = (sd['title'] ?? '').toString().trim();
            authorName = (sd['authorName'] ?? '').toString().trim();
            coverUrl = (sd['coverUrl'] ?? '').toString().trim();
            storyFormat = (sd['storyFormat'] ?? storyFormat).toString();
            hasAudio = hasAudio ||
                sd['hasAudio'] == true ||
                storyFormat == 'audio';
            final stats = sd['stats'] is Map ? sd['stats'] as Map : const {};
            totalChapters = ((stats['chapters'] ?? sd['chapterCount']) as num?)
                    ?.toInt() ??
                totalChapters;
          } catch (_) {}
        }

        parsed.add(
          _LibItem(
            storyId: storyId,
            title: title,
            authorName: authorName,
            coverUrl: coverUrl,
            storyFormat: storyFormat,
            hasAudio: hasAudio,
            isAudioLast: d['isAudioLast'] == true,
            lastChapterId: d['lastChapterId']?.toString(),
            lastChapterTitle: d['lastChapterTitle']?.toString(),
            lastChapterIndex: (d['lastChapterIndex'] as num?)?.toInt() ?? -1,
            readChaptersCount: readList.length,
            totalChapters: totalChapters > 0 ? totalChapters : 1,
            lastReadAt: lastReadTs,
            addedAt: addedTs,
            isSaved: isSaved,
            hasHistory: hasHistory,
          ),
        );
      }

      if (mounted) {
        setState(() {
          _items = parsed;
          _loading = false;
          _lastLoadedAt = DateTime.now();
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _hasError = true;
          _loading = false;
        });
      }
    }
  }

  Future<void> _loadReadingLists({bool force = false}) async {
    if (_listsLoaded && !force) return;
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || uid.isEmpty) return;
    if (mounted) setState(() => _loadingLists = true);
    try {
      final snap = await FirebaseFirestore.instance
          .collection('reading_lists')
          .where('creatorId', isEqualTo: uid)
          .limit(40)
          .get();
      if (mounted) {
        setState(() {
          _readingLists = snap.docs
              .map((d) => <String, dynamic>{...d.data(), 'id': d.id})
              .toList();
          _listsLoaded = true;
          _loadingLists = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _listsLoaded = true;
          _loadingLists = false;
        });
      }
    }
  }

  Future<void> _showCreateListDialog() async {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final titleCtrl = TextEditingController();
    bool isPublic = true;
    final created = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDlgState) => AlertDialog(
          backgroundColor: t.surfaceCard,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
            side: BorderSide(color: t.borderSubtle),
          ),
          title: Text(
            l10n.createReadingList,
            style: FolioTypography.display(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: t.inkPrimary,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleCtrl,
                maxLength: 80,
                style: FolioTypography.body(fontSize: 14, color: t.inkPrimary),
                decoration: InputDecoration(
                  hintText: l10n.listNameHint,
                  filled: true,
                  fillColor: t.surfaceElevated,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: t.borderSubtle),
                  ),
                ),
              ),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                activeTrackColor: t.signalCoral,
                title: Text(
                  isPublic ? l10n.publicList : l10n.privateList,
                  style: FolioTypography.body(fontSize: 13, color: t.inkPrimary),
                ),
                value: isPublic,
                onChanged: (v) => setDlgState(() => isPublic = v),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.cancel),
            ),
            ElevatedButton(
              onPressed: () async {
                final title = titleCtrl.text.trim();
                final uid = FirebaseAuth.instance.currentUser?.uid;
                if (title.isEmpty || uid == null) return;
                final creatorName =
                    (UserSessionStream.instance.latestData?['name'] ?? 'Codex')
                        .toString();
                await FirebaseFirestore.instance.collection('reading_lists').add({
                  'creatorId': uid,
                  'creatorName': creatorName,
                  'title': title,
                  'description': '',
                  'storyIds': <String>[],
                  'isPublic': isPublic,
                  'createdAt': FieldValue.serverTimestamp(),
                });
                if (ctx.mounted) Navigator.pop(ctx, true);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: t.signalCoral,
                foregroundColor: Colors.white,
              ),
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => titleCtrl.dispose());
    if (created == true) {
      await _loadReadingLists(force: true);
    }
  }

  void _refreshOfflineSnapshot() {
    try {
      final stories = OfflineService.getAllDownloadedStories();
      final bytes = OfflineService.getEstimatedCacheBytes();
      if (mounted) {
        setState(() {
          _offlineStories = stories;
          _offlineBytes = bytes;
        });
      }
    } catch (_) {}
  }

  Future<void> _removeFromSaved(_LibItem item) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    HapticFeedback.lightImpact();
    final prev = List<_LibItem>.from(_items);
    setState(() {
      _items = _items
          .map((x) => x.storyId == item.storyId
              ? x.copyWith(
                  isSaved: false,
                  lastChapterId: x.lastChapterId,
                  lastChapterTitle: x.lastChapterTitle,
                  lastReadAt: x.lastReadAt,
                )
              : x)
          .where((x) => x.isSaved || x.hasHistory)
          .toList();
    });

    try {
      final ref = FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('library')
          .doc(item.storyId);
      if (item.hasHistory) {
        await ref.update({
          'isSaved': false,
          'addedAt': FieldValue.delete(),
        });
      } else {
        await ref.delete();
      }
      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        'stats': {'library_count': FieldValue.increment(-1)},
      }, SetOptions(merge: true));
    } catch (_) {
      if (mounted) setState(() => _items = prev);
    }
  }

  Future<void> _removeFromHistory(_LibItem item) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    HapticFeedback.lightImpact();
    final prev = List<_LibItem>.from(_items);
    setState(() {
      _items = _items
          .map((x) => x.storyId == item.storyId
              ? x.copyWith(
                  hasHistory: false,
                  lastChapterId: null,
                  lastChapterTitle: null,
                  lastChapterIndex: -1,
                  readChaptersCount: 0,
                  lastReadAt: null,
                  isAudioLast: false,
                )
              : x)
          .where((x) => x.isSaved || x.hasHistory)
          .toList();
    });

    try {
      final ref = FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('library')
          .doc(item.storyId);
      if (item.isSaved) {
        await ref.update({
          'lastChapterId': FieldValue.delete(),
          'lastChapterTitle': FieldValue.delete(),
          'lastChapterIndex': FieldValue.delete(),
          'lastReadAt': FieldValue.delete(),
          'updatedAt': FieldValue.delete(),
          'readChapters': FieldValue.delete(),
          'isAudioLast': FieldValue.delete(),
          'lastAudioPositionMs': FieldValue.delete(),
        });
      } else {
        await ref.delete();
      }
    } catch (_) {
      if (mounted) setState(() => _items = prev);
    }
  }

  Future<void> _confirmAndClearHistory() async {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle),
        ),
        title: Text(
          l10n.libraryV2ClearHistoryTitle,
          style: FolioTypography.display(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            color: t.inkPrimary,
          ),
        ),
        content: Text(
          l10n.libraryV2ClearHistoryConfirm,
          style: FolioTypography.body(fontSize: 13.5, color: t.inkSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: t.statusDanger,
              foregroundColor: Colors.white,
            ),
            child: Text(folioUpper(context, l10n.clearAll)),
          ),
        ],
      ),
    );
    if (ok != true) return;
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    final histItems = _items.where((i) => i.hasHistory).toList();
    final batch = FirebaseFirestore.instance.batch();
    for (final item in histItems.take(450)) {
      final ref = FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('library')
          .doc(item.storyId);
      if (item.isSaved) {
        batch.update(ref, {
          'lastChapterId': FieldValue.delete(),
          'lastChapterTitle': FieldValue.delete(),
          'lastChapterIndex': FieldValue.delete(),
          'lastReadAt': FieldValue.delete(),
          'updatedAt': FieldValue.delete(),
          'readChapters': FieldValue.delete(),
          'isAudioLast': FieldValue.delete(),
          'lastAudioPositionMs': FieldValue.delete(),
        });
      } else {
        batch.delete(ref);
      }
    }
    await batch.commit();
    await _loadAll();
  }

  List<_LibItem> _applyFilters(List<_LibItem> source) {
    final q = _searchQuery.trim().toLowerCase();
    final filtered = source.where((i) {
      if (q.isNotEmpty) {
        final hit = i.title.toLowerCase().contains(q) ||
            i.authorName.toLowerCase().contains(q);
        if (!hit) return false;
      }
      if (_filterMode == 'in_progress') {
        final p = i.progressPercent;
        return p > 0 && p < 100;
      }
      if (_filterMode == 'completed') return i.progressPercent >= 100;
      if (_filterMode == 'audio') return i.hasAudio || i.storyFormat == 'audio';
      if (_filterMode == 'interactive') return i.storyFormat == 'interactive';
      return true;
    }).toList();

    filtered.sort((a, b) {
      switch (_sortMode) {
        case 'title':
          return a.title.toLowerCase().compareTo(b.title.toLowerCase());
        case 'added':
          return (b.addedAt ?? DateTime(1970))
              .compareTo(a.addedAt ?? DateTime(1970));
        case 'progress':
          return b.progressPercent.compareTo(a.progressPercent);
        case 'recent':
        default:
          return (b.lastReadAt ?? DateTime(1970))
              .compareTo(a.lastReadAt ?? DateTime(1970));
      }
    });
    return filtered;
  }

  void _openStory(_LibItem item, {bool directResume = false}) {
    final l10n = AppLocalizations.of(context)!;
    if (directResume &&
        item.lastChapterId != null &&
        item.lastChapterId!.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ReadingScreen(
            storyId: item.storyId,
            chapterId: item.lastChapterId!,
            storyTitle: item.title.isNotEmpty ? item.title : l10n.unknown,
            chapterTitle: (item.lastChapterTitle ?? '').isNotEmpty
                ? item.lastChapterTitle!
                : l10n.chapter,
            chapterContent: l10n.loading,
            imageUrl: item.coverUrl,
            authorId: '',
            authorName: item.authorName.isNotEmpty ? item.authorName : l10n.author,
            chapterIndex: item.lastChapterIndex >= 0 ? item.lastChapterIndex : 0,
          ),
        ),
      ).then((_) => _loadAll(force: false));
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => StoryDetailScreen(
          storyId: item.storyId,
          storyTitle: item.title,
          imageUrl: item.coverUrl,
        ),
      ),
    ).then((_) => _loadAll(force: false));
  }

  String _formatRelative(DateTime? dt, AppLocalizations l10n) {
    if (dt == null) return '';
    final shortLang = l10n.localeName.split('_').first.toLowerCase();
    const supportedTimeago = {'tr', 'en', 'de', 'fr', 'es', 'ru', 'zh', 'ar'};
    final locale = supportedTimeago.contains(shortLang) ? shortLang : 'en';
    return timeago.format(dt, locale: locale);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    final savedList = _items.where((i) => i.isSaved).toList()
      ..sort((a, b) => (b.addedAt ?? DateTime(1970))
          .compareTo(a.addedAt ?? DateTime(1970)));
    final historyList = _items.where((i) => i.hasHistory).toList()
      ..sort((a, b) => (b.lastReadAt ?? DateTime(1970))
          .compareTo(a.lastReadAt ?? DateTime(1970)));

    final inProgressCount = _items.where((i) {
      final p = i.progressPercent;
      return p > 0 && p < 100;
    }).length;
    final completedCount = _items.where((i) => i.progressPercent >= 100).length;
    final lastRead = historyList.isNotEmpty ? historyList.first : null;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: FolioMonoBadge(
          label: folioUpper(context, l10n.myLibrary),
          backgroundColor: t.surfaceElevated,
          textColor: t.inkPrimary,
          borderColor: t.borderSubtle,
          fontSize: 12,
        ),
        actions: [
          IconButton(
            tooltip: l10n.libraryV2TabCodys,
            icon: Icon(Icons.local_fire_department_rounded,
                color: t.signalCoral),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SavedTeasersScreen()),
            ),
          ),
          if (_activeTab == 2 && historyList.isNotEmpty)
            IconButton(
              tooltip: l10n.libraryV2ClearHistoryTitle,
              icon: Icon(Icons.delete_sweep_rounded, color: t.statusDanger),
              onPressed: _confirmAndClearHistory,
            ),
        ],
      ),
      body: RefreshIndicator(
        color: t.signalCoral,
        onRefresh: _loadAll,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 90),
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          children: [
            // Nocturnal Literary Reader Desk Hero
            _buildReaderDeskHero(
              l10n: l10n,
              savedCount: savedList.length,
              inProgressCount: inProgressCount,
              completedCount: completedCount,
              lastRead: lastRead,
            ),
            const SizedBox(height: 14),

            // Horizontally scrollable overflow-proof Tab Pills
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: Row(
                children: [
                  _buildTabPill(
                    index: 0,
                    icon: Icons.bookmark_rounded,
                    label: l10n.libraryV2TabSaved,
                    count: savedList.length,
                  ),
                  const SizedBox(width: 8),
                  _buildTabPill(
                    index: 2,
                    icon: Icons.history_rounded,
                    label: l10n.libraryV2TabHistory,
                    count: historyList.length,
                  ),
                  const SizedBox(width: 8),
                  _buildTabPill(
                    index: 1,
                    icon: Icons.offline_pin_rounded,
                    label: l10n.libraryV2TabOffline,
                    count: _offlineStories.length,
                  ),
                  const SizedBox(width: 8),
                  _buildTabPill(
                    index: 3,
                    icon: Icons.playlist_play_rounded,
                    label: l10n.libraryV2TabLists,
                    count: _listsLoaded ? _readingLists.length : 0,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Search & Filter Bar (for Saved & History)
            if (_activeTab == 0 || _activeTab == 2) ...[
              TextField(
                controller: _searchCtrl,
                onChanged: (v) => setState(() => _searchQuery = v),
                style: FolioTypography.body(fontSize: 13.5, color: t.inkPrimary),
                decoration: InputDecoration(
                  hintText: l10n.searchHint,
                  hintStyle: FolioTypography.body(
                    fontSize: 13,
                    color: t.inkMuted,
                  ),
                  prefixIcon: Icon(Icons.search_rounded,
                      size: 18, color: t.inkMuted),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: Icon(Icons.close_rounded,
                              size: 17, color: t.inkMuted),
                          onPressed: () {
                            _searchCtrl.clear();
                            setState(() => _searchQuery = '');
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: t.surfaceCard,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: t.borderSubtle),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: t.borderSubtle),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: t.signalCoral),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                child: Row(
                  children: [
                    _buildFilterChip('all', l10n.libraryV2FilterAll),
                    const SizedBox(width: 6),
                    _buildFilterChip('in_progress', l10n.libraryV2StatInProgress),
                    const SizedBox(width: 6),
                    _buildFilterChip('completed', l10n.libraryV2StatCompleted),
                    const SizedBox(width: 6),
                    _buildFilterChip('audio', l10n.libraryV2FilterAudio),
                    const SizedBox(width: 6),
                    _buildFilterChip(
                      'interactive',
                      l10n.libraryV2FilterInteractive,
                    ),
                    const SizedBox(width: 10),
                    PopupMenuButton<String>(
                      onSelected: (v) => setState(() => _sortMode = v),
                      color: t.surfaceCard,
                      itemBuilder: (_) => [
                        PopupMenuItem(
                          value: 'recent',
                          child: Text(l10n.libraryV2SortRecent),
                        ),
                        PopupMenuItem(
                          value: 'added',
                          child: Text(l10n.libraryV2SortAdded),
                        ),
                        PopupMenuItem(
                          value: 'title',
                          child: Text(l10n.libraryV2SortTitle),
                        ),
                        PopupMenuItem(
                          value: 'progress',
                          child: Text('% ${l10n.libraryV2StatInProgress}'),
                        ),
                      ],
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: t.surfaceElevated,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: t.borderSubtle),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.sort_rounded,
                                size: 14, color: t.signalCoral),
                            const SizedBox(width: 4),
                            Text(
                              _sortMode == 'title'
                                  ? l10n.libraryV2SortTitle
                                  : _sortMode == 'added'
                                      ? l10n.libraryV2SortAdded
                                      : _sortMode == 'progress'
                                          ? '%'
                                          : l10n.libraryV2SortRecent,
                              style: FolioTypography.mono(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                color: t.inkPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
            ],

            if (_loading)
              _buildLoadingGrid()
            else if (_hasError)
              _buildErrorCard(l10n)
            else if (_activeTab == 0)
              _buildSavedGrid(_applyFilters(savedList), l10n)
            else if (_activeTab == 1)
              _buildOfflineTab(l10n)
            else if (_activeTab == 3)
              _buildReadingListsTab(l10n)
            else
              _buildHistoryTimeline(_applyFilters(historyList), l10n),
          ],
        ),
      ),
    );
  }

  Widget _buildReaderDeskHero({
    required AppLocalizations l10n,
    required int savedCount,
    required int inProgressCount,
    required int completedCount,
    required _LibItem? lastRead,
  }) {
    final t = context.folio;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: t.contrastBlock,
        borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
        border: Border.all(color: t.signalCoral.withValues(alpha: 0.32)),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            t.contrastBlock,
            Color.lerp(t.contrastBlock, t.signalCoral, 0.08) ?? t.contrastBlock,
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              FolioMonoBadge(
                label: l10n.libraryV2ReaderDeskBadge,
                backgroundColor: t.signalCoral.withValues(alpha: 0.18),
                textColor: t.signalCoral,
                borderColor: t.signalCoral.withValues(alpha: 0.35),
              ),
              if (((UserSessionStream.instance.latestData?['readingStreak']
                          as num?)
                      ?.toInt() ??
                  0) >
                  0) ...[
                const SizedBox(width: 8),
                FolioMonoBadge(
                  label:
                      '🔥 ${(UserSessionStream.instance.latestData?['readingStreak'] as num).toInt()}',
                  backgroundColor: Colors.amber.withValues(alpha: 0.18),
                  textColor: Colors.amberAccent,
                  borderColor: Colors.amber.withValues(alpha: 0.35),
                ),
              ],
              const Spacer(),
              _miniStat(savedCount, l10n.libraryV2StatSaved, t.signalCoral),
              const SizedBox(width: 12),
              _miniStat(
                inProgressCount,
                l10n.libraryV2StatInProgress,
                const Color(0xFF3FA7B8),
              ),
              const SizedBox(width: 12),
              _miniStat(
                completedCount,
                l10n.libraryV2StatCompleted,
                const Color(0xFF34D399),
              ),
            ],
          ),
          if (lastRead != null) ...[
            const SizedBox(height: 14),
            GestureDetector(
              onTap: () => _openStory(lastRead, directResume: true),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(14),
                  border:
                      Border.all(color: Colors.white.withValues(alpha: 0.10)),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: CodexCachedImage(
                        imageUrl: lastRead.coverUrl,
                        width: 46,
                        height: 66,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            lastRead.isAudioLast
                                ? l10n.libraryV2ResumeAudio
                                : l10n.libraryV2ResumeReading,
                            style: FolioTypography.mono(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: lastRead.isAudioLast
                                  ? const Color(0xFF3FA7B8)
                                  : t.signalCoral,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            lastRead.title.isNotEmpty
                                ? lastRead.title
                                : l10n.unknown,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: FolioTypography.display(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: t.contrastInk,
                            ),
                          ),
                          const SizedBox(height: 4),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: lastRead.progressPercent / 100.0,
                              minHeight: 4,
                              backgroundColor:
                                  Colors.white.withValues(alpha: 0.14),
                              valueColor: AlwaysStoppedAnimation(
                                lastRead.isAudioLast
                                    ? const Color(0xFF3FA7B8)
                                    : t.signalCoral,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      Icons.play_circle_fill_rounded,
                      color: t.signalCoral,
                      size: 32,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _miniStat(int val, String label, Color color) {
    final t = context.folio;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          '$val',
          style: FolioTypography.mono(
            fontSize: 14,
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),
        Text(
          label,
          style: FolioTypography.body(
            fontSize: 9.5,
            color: t.contrastInk.withValues(alpha: 0.65),
          ),
        ),
      ],
    );
  }

  Widget _buildTabPill({
    required int index,
    required IconData icon,
    required String label,
    required int count,
  }) {
    final t = context.folio;
    final active = _activeTab == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _activeTab = index;
          if (index == 0) _sortMode = 'added';
          if (index == 2) _sortMode = 'recent';
        });
        if (index == 3) _loadReadingLists();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
        decoration: BoxDecoration(
          color: active ? t.signalCoral : t.surfaceCard,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: active ? t.signalCoral : t.borderSubtle,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 15,
              color: active ? Colors.white : t.inkSecondary,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: FolioTypography.body(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: active ? Colors.white : t.inkPrimary,
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
              decoration: BoxDecoration(
                color: active
                    ? Colors.black.withValues(alpha: 0.22)
                    : t.surfaceElevated,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '$count',
                style: FolioTypography.mono(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: active ? Colors.white : t.inkSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String id, String label) {
    final t = context.folio;
    final active = _filterMode == id;
    return GestureDetector(
      onTap: () => setState(() => _filterMode = id),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
        decoration: BoxDecoration(
          color: active
              ? t.signalCoral.withValues(alpha: 0.15)
              : t.surfaceCard,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: active ? t.signalCoral : t.borderSubtle,
          ),
        ),
        child: Text(
          label,
          style: FolioTypography.body(
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
            color: active ? t.signalCoral : t.inkSecondary,
          ),
        ),
      ),
    );
  }

  Widget _buildSavedGrid(List<_LibItem> items, AppLocalizations l10n) {
    final t = context.folio;
    if (items.isEmpty) {
      return _buildEmptyState(
        icon: Icons.bookmark_border_rounded,
        message: _searchQuery.isNotEmpty || _filterMode != 'all'
            ? l10n.libraryV2NoSearchMatch
            : l10n.libraryEmpty,
        showReset: _searchQuery.isNotEmpty || _filterMode != 'all',
        l10n: l10n,
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final cols = constraints.maxWidth >= 700
            ? 4
            : (constraints.maxWidth < 340 ? 2 : 3);
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: cols,
            crossAxisSpacing: 12,
            mainAxisSpacing: 14,
            childAspectRatio: 0.56,
          ),
          itemCount: items.length,
          itemBuilder: (_, idx) {
            final item = items[idx];
            final pct = item.progressPercent;
            return GestureDetector(
              onTap: () => _openStory(item),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: CodexCachedImage(
                              imageUrl: item.coverUrl,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        if (item.hasAudio || item.storyFormat == 'interactive')
                          Positioned(
                            top: 6,
                            left: 6,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.72),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Icon(
                                item.storyFormat == 'interactive'
                                    ? Icons.account_tree_rounded
                                    : Icons.headphones_rounded,
                                size: 12,
                                color: t.signalCoral,
                              ),
                            ),
                          ),
                        Positioned(
                          top: 4,
                          right: 4,
                          child: GestureDetector(
                            onTap: () => _removeFromSaved(item),
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.65),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.close_rounded,
                                size: 13,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        if (pct > 0)
                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: 0,
                            child: ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                bottom: Radius.circular(12),
                              ),
                              child: LinearProgressIndicator(
                                value: pct / 100.0,
                                minHeight: 3.5,
                                backgroundColor:
                                    Colors.black.withValues(alpha: 0.4),
                                valueColor: AlwaysStoppedAnimation(
                                  pct >= 100
                                      ? const Color(0xFF10B981)
                                      : t.signalCoral,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item.title.isNotEmpty ? item.title : l10n.unknown,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: FolioTypography.display(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: t.inkPrimary,
                    ),
                  ),
                  if (item.authorName.isNotEmpty)
                    Text(
                      item.authorName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FolioTypography.body(
                        fontSize: 10.5,
                        color: t.inkMuted,
                      ),
                    ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildOfflineTab(AppLocalizations l10n) {
    final t = context.folio;
    if (_offlineStories.isEmpty) {
      return _buildEmptyState(
        icon: Icons.cloud_download_outlined,
        message: l10n.libraryEmpty,
        showReset: false,
        l10n: l10n,
      );
    }
    final sizeLabel = _offlineBytes >= 1024 * 1024
        ? '${(_offlineBytes / (1024 * 1024)).toStringAsFixed(1)} MB'
        : '${(_offlineBytes / 1024).toStringAsFixed(0)} KB';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: t.surfaceCard,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: t.borderSubtle),
          ),
          child: Row(
            children: [
              Icon(Icons.storage_rounded, size: 18, color: t.signalCoral),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '${_offlineStories.length} · $sizeLabel',
                  style: FolioTypography.mono(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: t.inkPrimary,
                  ),
                ),
              ),
              TextButton(
                onPressed: () async {
                  final ok = await showDialog<bool>(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      backgroundColor: t.surfaceCard,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.outerRadius),
                        side: BorderSide(color: t.borderSubtle),
                      ),
                      title: Text(l10n.clearAll,
                          style: FolioTypography.display(
                              fontSize: 17, color: t.inkPrimary)),
                      content: Text(l10n.deleteAllWarning,
                          style: FolioTypography.body(
                              fontSize: 13.5, color: t.inkSecondary)),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(ctx, false),
                          child: Text(l10n.cancel),
                        ),
                        ElevatedButton(
                          onPressed: () => Navigator.pop(ctx, true),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: t.statusDanger,
                            foregroundColor: Colors.white,
                          ),
                          child: Text(folioUpper(context, l10n.clearAll)),
                        ),
                      ],
                    ),
                  );
                  if (ok == true) {
                    await OfflineService.clearAll();
                    _refreshOfflineSnapshot();
                  }
                },
                child: Text(
                  folioUpper(context, l10n.clearAll),
                  style: FolioTypography.mono(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: t.statusDanger,
                  ),
                ),
              ),
            ],
          ),
        ),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _offlineStories.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (_, idx) {
            final s = _offlineStories[idx];
            final sid = (s['storyId'] ?? '').toString();
            final title = (s['title'] ?? l10n.unknown).toString();
            final cover = (s['coverUrl'] ?? '').toString();
            final author = (s['authorName'] ?? '').toString();
            final chapters =
                OfflineService.getDownloadedChaptersForStory(sid);
            final chCount = chapters.length;
            final hasOfflineAudio = s['hasAudio'] == true ||
                chapters.any((c) => (c['audioUrl'] ?? '').toString().isNotEmpty);
            return ListTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(color: t.borderSubtle),
              ),
              tileColor: t.surfaceCard,
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CodexCachedImage(
                  imageUrl: cover,
                  width: 42,
                  height: 58,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: FolioTypography.display(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: t.inkPrimary,
                ),
              ),
              subtitle: Text(
                [
                  author,
                  '$chCount CH',
                  if (hasOfflineAudio) '🎧',
                ].where((e) => e.isNotEmpty).join(' · '),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: FolioTypography.body(fontSize: 11.5, color: t.inkMuted),
              ),
              trailing: IconButton(
                icon: Icon(Icons.delete_outline_rounded,
                    size: 19, color: t.statusDanger),
                onPressed: () async {
                  await OfflineService.deleteStory(sid);
                  _refreshOfflineSnapshot();
                },
              ),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => StoryDetailScreen(
                    storyId: sid,
                    storyTitle: title,
                    imageUrl: cover,
                  ),
                ),
              ).then((_) => _refreshOfflineSnapshot()),
            );
          },
        ),
      ],
    );
  }

  Widget _buildHistoryTimeline(List<_LibItem> items, AppLocalizations l10n) {
    final t = context.folio;
    if (items.isEmpty) {
      return _buildEmptyState(
        icon: Icons.history_rounded,
        message: _searchQuery.isNotEmpty || _filterMode != 'all'
            ? l10n.libraryV2NoSearchMatch
            : l10n.henuzOkumaGecmisinizYoknbir,
        showReset: _searchQuery.isNotEmpty || _filterMode != 'all',
        l10n: l10n,
      );
    }

    final now = DateTime.now();
    final today = <_LibItem>[];
    final week = <_LibItem>[];
    final earlier = <_LibItem>[];
    for (final item in items) {
      final dt = item.lastReadAt;
      if (dt != null && now.difference(dt).inHours < 24) {
        today.add(item);
      } else if (dt != null && now.difference(dt).inDays < 7) {
        week.add(item);
      } else {
        earlier.add(item);
      }
    }

    final sections = <(String, List<_LibItem>)>[
      if (today.isNotEmpty) (l10n.libraryV2GroupToday, today),
      if (week.isNotEmpty) (l10n.libraryV2GroupThisWeek, week),
      if (earlier.isNotEmpty) (l10n.libraryV2GroupEarlier, earlier),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (header, list) in sections) ...[
          Padding(
            padding: const EdgeInsets.only(top: 6, bottom: 8),
            child: Row(
              children: [
                Text(
                  header,
                  style: FolioTypography.mono(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    color: t.signalCoral,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(child: Divider(color: t.borderSubtle, height: 1)),
              ],
            ),
          ),
          for (final item in list)
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                color: t.surfaceCard,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: t.borderSubtle),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => _openStory(item, directResume: true),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: CodexCachedImage(
                          imageUrl: item.coverUrl,
                          width: 52,
                          height: 74,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    item.title.isNotEmpty
                                        ? item.title
                                        : l10n.unknown,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: FolioTypography.display(
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.w800,
                                      color: t.inkPrimary,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  constraints: const BoxConstraints(),
                                  padding: const EdgeInsets.all(4),
                                  tooltip: l10n.libraryV2RemoveFromHistory,
                                  icon: Icon(
                                    Icons.delete_outline_rounded,
                                    size: 17,
                                    color: t.inkMuted,
                                  ),
                                  onPressed: () => _removeFromHistory(item),
                                ),
                              ],
                            ),
                            if ((item.lastChapterTitle ?? '').isNotEmpty)
                              Text(
                                item.lastChapterTitle!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: FolioTypography.body(
                                  fontSize: 12,
                                  color: t.inkSecondary,
                                ),
                              ),
                            const SizedBox(height: 6),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                value: item.progressPercent / 100.0,
                                minHeight: 4,
                                backgroundColor: t.surfaceElevated,
                                valueColor: AlwaysStoppedAnimation(
                                  item.progressPercent >= 100
                                      ? const Color(0xFF10B981)
                                      : t.signalCoral,
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    '${item.readChaptersCount}/${item.totalChapters} CH · ${item.progressPercent}%',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: FolioTypography.mono(
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w700,
                                      color: t.inkMuted,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Flexible(
                                  child: Text(
                                    _formatRelative(item.lastReadAt, l10n),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.end,
                                    style: FolioTypography.body(
                                      fontSize: 10.5,
                                      color: t.inkMuted,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ],
    );
  }

  Widget _buildLoadingGrid() {
    final t = context.folio;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.62,
      ),
      itemCount: 6,
      itemBuilder: (_, __) => Container(
        decoration: BoxDecoration(
          color: t.surfaceElevated,
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget _buildErrorCard(AppLocalizations l10n) {
    final t = context.folio;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: t.statusDanger.withValues(alpha: 0.4)),
      ),
      child: Column(
        children: [
          Icon(Icons.error_outline_rounded, size: 36, color: t.statusDanger),
          const SizedBox(height: 10),
          ElevatedButton.icon(
            onPressed: _loadAll,
            icon: const Icon(Icons.refresh_rounded, size: 16),
            label: Text(l10n.webTryAgainBtn),
            style: ElevatedButton.styleFrom(
              backgroundColor: t.signalCoral,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReadingListsTab(AppLocalizations l10n) {
    final t = context.folio;
    if (_loadingLists) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 28),
        child: Center(child: CircularProgressIndicator(color: t.signalCoral)),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: ElevatedButton.icon(
            onPressed: _showCreateListDialog,
            icon: const Icon(Icons.add_rounded, size: 16),
            label: Text(l10n.createReadingList),
            style: ElevatedButton.styleFrom(
              backgroundColor: t.signalCoral,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        if (_readingLists.isEmpty)
          _buildEmptyState(
            icon: Icons.playlist_play_rounded,
            message: l10n.libraryV2TabLists,
            showReset: false,
            l10n: l10n,
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _readingLists.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (_, idx) {
              final lst = _readingLists[idx];
              final id = (lst['id'] ?? '').toString();
              final title = (lst['title'] ?? l10n.unknown).toString();
              final creator = (lst['creatorName'] ?? '').toString();
              final count = lst['storyIds'] is List
                  ? (lst['storyIds'] as List).length
                  : 0;
              final isPublic = lst['isPublic'] != false;
              return ListTile(
                tileColor: t.surfaceCard,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: BorderSide(color: t.borderSubtle),
                ),
                leading: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: t.signalCoral.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(Icons.playlist_play_rounded, color: t.signalCoral),
                ),
                title: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FolioTypography.display(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: t.inkPrimary,
                  ),
                ),
                subtitle: Text(
                  '$count · ${isPublic ? l10n.publicList : l10n.privateList}',
                  style: FolioTypography.mono(fontSize: 11, color: t.inkMuted),
                ),
                trailing: Icon(
                  Icons.chevron_right_rounded,
                  color: t.signalCoral,
                ),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PlaylistDetailScreen(
                      listId: id,
                      listName: title,
                      creatorName: creator,
                    ),
                  ),
                ).then((_) => _loadReadingLists(force: true)),
              );
            },
          ),
      ],
    );
  }

  Widget _buildEmptyState({
    required IconData icon,
    required String message,
    required bool showReset,
    required AppLocalizations l10n,
  }) {
    final t = context.folio;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: t.borderSubtle),
      ),
      child: Column(
        children: [
          Icon(icon, size: 42, color: t.inkMuted),
          const SizedBox(height: 12),
          Text(
            message,
            textAlign: TextAlign.center,
            style: FolioTypography.body(fontSize: 13.5, color: t.inkSecondary),
          ),
          if (showReset) ...[
            const SizedBox(height: 12),
            TextButton(
              onPressed: () {
                _searchCtrl.clear();
                setState(() {
                  _searchQuery = '';
                  _filterMode = 'all';
                });
              },
              child: Text(
                l10n.libraryV2ResetFilters,
                style: FolioTypography.body(
                  fontWeight: FontWeight.w700,
                  color: t.signalCoral,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
