import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../database/models/cached_story.dart';
import '../theme/app_theme.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/common/codex_cached_image.dart';
import '../widgets/skeleton/skeleton_loaders.dart';
import 'reading_screen.dart';
import 'story_detail_screen.dart';
import 'public_profile_screen.dart';
import '../providers/story_provider.dart';

class SwipeableStoryDetails extends StatefulWidget {
  final int initialIndex;
  final List<dynamic> stories;
  final VoidCallback onLoadMore;

  const SwipeableStoryDetails({
    super.key,
    required this.initialIndex,
    required this.stories,
    required this.onLoadMore,
  });

  @override
  State<SwipeableStoryDetails> createState() => _SwipeableStoryDetailsState();
}

class _SwipeableStoryDetailsState extends State<SwipeableStoryDetails> {
  PageController? _pageController;
  late int _currentIndex;
  double _viewportFraction = 0.55; // Default value
  bool _isControllerReady = false;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex.clamp(0, widget.stories.isEmpty ? 0 : widget.stories.length - 1);
  }
  
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    
    // Only create controller once
    if (!_isControllerReady) {
      double screenWidth = MediaQuery.of(context).size.width;
      if (screenWidth >= 1000) {
        _viewportFraction = 0.20;
      } else if (screenWidth >= 600) {
        _viewportFraction = 0.35;
      } else {
        _viewportFraction = 0.55;
      }

      _pageController = PageController(
        initialPage: _currentIndex,
        viewportFraction: _viewportFraction,
      );
      _isControllerReady = true;
    }
  }

  @override
  void dispose() {
    _pageController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = CodexTokens.of(context);
    // Guard: Check if stories is empty
    if (widget.stories.isEmpty) {
      return Scaffold(
        backgroundColor: t.bgCanvas,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: t.textPrimary),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: Center(
          child: Text(
            AppLocalizations.of(context)!.storyNotFound,
            style: TextStyle(color: t.textPrimary),
          ),
        ),
      );
    }

    // Guard: Wait for controller to be initialized
    if (_pageController == null) {
      return Scaffold(
        backgroundColor: t.bgCanvas,
        body: const SingleChildScrollView(child: StoryDetailSkeleton()),
      );
    }

    // Ensure currentIndex is valid
    final safeIndex = _currentIndex.clamp(0, widget.stories.length - 1);
    if (safeIndex != _currentIndex) {
      _currentIndex = safeIndex;
    }

    final currentDoc = widget.stories[_currentIndex];
    final String currentId = (currentDoc is DocumentSnapshot) ? currentDoc.id : (currentDoc is CachedStory ? currentDoc.id : currentDoc['id']);
    final Map<String, dynamic>? currentData = (currentDoc is DocumentSnapshot)
        ? currentDoc.data() as Map<String, dynamic>?
        : (currentDoc is CachedStory ? currentDoc.toMap() : currentDoc as Map<String, dynamic>?);

    final currentCover = currentData?['coverUrl'] ?? "";

    double screenWidth = MediaQuery.of(context).size.width;
    double cardWidth = screenWidth * _viewportFraction;
    double autoSliderHeight = cardWidth * 1.5;

    if (autoSliderHeight > 450) autoSliderHeight = 450;
    if (autoSliderHeight < 250) autoSliderHeight = 250;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      body: Stack(
        children: [
          if (currentCover.isNotEmpty)
            Positioned.fill(
              child: Opacity(
                opacity: 0.25,
                child: CodexCachedImage(
                  imageUrl: currentCover,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    t.bgCanvas.withValues(alpha: 0.55),
                    t.bgCanvas.withValues(alpha: 0.92),
                    t.bgCanvas,
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 12, top: 6),
                    child: FolioIconButton(
                      icon: Icons.arrow_back_rounded,
                      size: 40,
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
                SizedBox(
                  height: autoSliderHeight,
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: widget.stories.length,
                    onPageChanged: (index) {
                      HapticFeedback.selectionClick();
                      setState(() => _currentIndex = index);
                      if (index >= widget.stories.length - 2) {
                        widget.onLoadMore();
                      }
                    },
                    itemBuilder: (context, index) {
                      final doc = widget.stories[index];
                      final Map<String, dynamic> data = (doc is DocumentSnapshot)
                          ? doc.data() as Map<String, dynamic>
                          : (doc is CachedStory
                              ? doc.toMap()
                              : doc as Map<String, dynamic>);
                      final isActive = index == _currentIndex;
                      final f = context.folio;

                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 280),
                        curve: Curves.easeOutCubic,
                        margin: EdgeInsets.symmetric(
                            horizontal: 10, vertical: isActive ? 6 : 30),
                        decoration: BoxDecoration(
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.outerRadius),
                          border: Border.all(
                            color: isActive ? f.signalCoral : f.borderSubtle,
                            width: isActive ? 1.5 : FolioMetrics.hairline,
                          ),
                          boxShadow: isActive
                              ? [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.25),
                                    blurRadius: 20,
                                    offset: const Offset(0, 10),
                                  ),
                                ]
                              : const [],
                        ),
                        child: ClipRRect(
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.outerRadius),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              if (data['coverUrl'] != null &&
                                  data['coverUrl']
                                      .toString()
                                      .startsWith('http') &&
                                  !data['coverUrl']
                                      .toString()
                                      .contains('picsum.photos'))
                                CodexCachedImage(
                                  imageUrl: data['coverUrl'].toString(),
                                  fit: BoxFit.cover,
                                )
                              else
                                Container(
                                  color: f.surfaceElevated,
                                  child: Icon(Icons.menu_book_rounded,
                                      color: f.inkMuted, size: 48),
                                ),
                              if (!isActive)
                                Container(
                                    color: Colors.black.withValues(alpha: 0.55)),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: _SwipeableContentBody(
                    key: ValueKey(currentId),
                    storyDoc: widget.stories[_currentIndex],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SwipeableContentBody extends ConsumerStatefulWidget {
  final dynamic storyDoc;

  const _SwipeableContentBody({super.key, required this.storyDoc});

  @override
  ConsumerState<_SwipeableContentBody> createState() =>
      _SwipeableContentBodyState();
}

class _SwipeableContentBodyState extends ConsumerState<_SwipeableContentBody> {
  late Future<QuerySnapshot> _chaptersFuture;
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

  @override
  void initState() {
    super.initState();
    _chaptersFuture = FirebaseFirestore.instance
        .collection('stories')
        .doc(widget.storyDoc.id)
        .collection('chapters')
        .orderBy('publishedDate')
        .get();
  }

  List<QueryDocumentSnapshot> _filterPublishedChapters(
      List<QueryDocumentSnapshot> docs) {
    final now = DateTime.now();
    return docs.where((d) {
      final m = d.data() as Map<String, dynamic>? ?? const {};
      if (m['isPublished'] == false || m['moderationHidden'] == true) {
        return false;
      }
      final sched = m['scheduledPublishAt'];
      if (sched is Timestamp && sched.toDate().isAfter(now)) {
        return false;
      }
      return true;
    }).toList();
  }

  bool _requiresFullStoryReader({
    required Map<String, dynamic> storyData,
    required Map<String, dynamic> chapterData,
    required int chapterIndex,
  }) {
    final bool isOriginal = storyData['isOriginal'] == true;
    final bool isPaid = storyData['isPaid'] != false;
    final int freeChapters = (storyData['freeChapters'] as num?)?.toInt() ?? 3;
    final String authorId = (storyData['authorId'] ?? '').toString();
    final List coAuthors = (storyData['coAuthorIds'] as List?) ?? const [];
    final bool isCreator = currentUserId.isNotEmpty &&
        (currentUserId == authorId || coAuthors.contains(currentUserId));
    if (isOriginal && isPaid && !isCreator && chapterIndex >= freeChapters) {
      return true;
    }
    final content = (chapterData['content'] ?? '').toString().trim();
    final isAudio = chapterData['isAudioChapter'] == true ||
        (chapterData['audioUrl'] ?? '').toString().trim().isNotEmpty;
    if (content.isEmpty && !isAudio) {
      return true;
    }
    return false;
  }

  void _openChapterSafely({
    required String storyId,
    required String storyTitle,
    required String authorId,
    required String authorName,
    required String coverUrl,
    required Map<String, dynamic> storyData,
    required QueryDocumentSnapshot chapterDoc,
    required int index,
    required AppLocalizations l10n,
  }) {
    final cData = chapterDoc.data() as Map<String, dynamic>? ?? const {};
    if (_requiresFullStoryReader(
      storyData: storyData,
      chapterData: cData,
      chapterIndex: index,
    )) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => StoryDetailScreen(
            storyId: storyId,
            storyTitle: storyTitle,
            imageUrl: coverUrl,
          ),
        ),
      );
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ReadingScreen(
          storyTitle: storyTitle,
          chapterTitle: cData['title'] ?? l10n.chapter,
          chapterContent: cData['content'] ?? "",
          storyId: storyId,
          chapterId: chapterDoc.id,
          imageUrl: coverUrl,
          authorId: authorId,
          authorName: authorName,
          chapterIndex: index,
          authorNoteAudioUrl: cData['authorNoteAudioUrl'],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final doc = widget.storyDoc;
    final String storyId = (doc is DocumentSnapshot)
        ? doc.id
        : (doc is CachedStory ? doc.id : doc['id']);
    final Map<String, dynamic> data = (doc is DocumentSnapshot)
        ? doc.data() as Map<String, dynamic>
        : (doc is CachedStory ? doc.toMap() : doc as Map<String, dynamic>);

    final String authorName = data['authorName'] ?? l10n.author;
    final String authorId = data['authorId'] ?? "";
    final String summary = data['summary'] ?? l10n.noSummary;
    final String title = data['title'] ?? l10n.untitled;
    final stats = data['stats'] as Map<String, dynamic>? ?? {};

    final t = context.folio;

    final storyState = ref.watch(storyDetailsProvider(storyId));

    return Container(
      decoration: BoxDecoration(
        color: t.bgCanvas,
        borderRadius: const BorderRadius.vertical(
            top: Radius.circular(FolioMetrics.outerRadius)),
        border: Border.all(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
        child: Column(
          children: [
            Container(
              width: 36,
              height: 4,
              margin: const EdgeInsets.only(bottom: 18),
              decoration: BoxDecoration(
                color: t.borderSubtle,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Text(
              title,
              style: FolioTypography.display(
                fontSize: 25,
                color: t.inkPrimary,
                height: 1.15,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () {
                if (authorId.isNotEmpty) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (c) => PublicProfileScreen(userId: authorId)),
                  );
                }
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: t.surfaceCard,
                  borderRadius:
                      BorderRadius.circular(FolioMetrics.capsuleRadius),
                  border: Border.all(
                      color: t.borderSubtle, width: FolioMetrics.hairline),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 12,
                      backgroundColor: t.signalCoral.withValues(alpha: 0.14),
                      child: Icon(Icons.person_rounded,
                          size: 14, color: t.signalCoral),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      authorName,
                      style: FolioTypography.body(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: t.inkPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            FolioBentoCard(
              borderRadius: FolioMetrics.midRadius,
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
              backgroundColor: t.surfaceCard,
              borderColor: t.borderSubtle,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatItem(Icons.favorite_rounded,
                      "${stats['likes'] ?? 0}", l10n.likes, t.signalCoral, t),
                  _buildStatItem(Icons.remove_red_eye_rounded,
                      "${stats['views'] ?? 0}", l10n.views, t.petrolTeal, t),
                  _buildStatItem(Icons.menu_book_rounded,
                      "${stats['chapters'] ?? 0}", l10n.chapter, t.inkPrimary, t),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              summary,
              style: FolioTypography.body(
                height: 1.65,
                color: t.inkSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            if (currentUserId.isNotEmpty)
              StreamBuilder<DocumentSnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('users')
                    .doc(currentUserId)
                    .collection('library')
                    .doc(storyId)
                    .snapshots(),
                builder: (context, libSnap) {
                  if (libSnap.hasData && libSnap.data!.exists) {
                    final libData =
                        libSnap.data!.data() as Map<String, dynamic>;
                    final lastChapterId = libData['lastChapterId'];
                    final lastChapterTitle = libData['lastChapterTitle'];
                    if (lastChapterId != null) {
                      return FutureBuilder<QuerySnapshot>(
                        future: _chaptersFuture,
                        builder: (context, chaptersSnap) {
                          bool isAudio = false;
                          if (chaptersSnap.hasData &&
                              chaptersSnap.data!.docs.isNotEmpty) {
                            try {
                              final chapterDoc = chaptersSnap.data!.docs
                                  .firstWhere((d) => d.id == lastChapterId);
                              final cData =
                                  chapterDoc.data() as Map<String, dynamic>;
                              isAudio = cData['isAudioChapter'] == true ||
                                  cData.containsKey('audioUrl');
                            } catch (_) {}
                          }

                          final textPrefix = isAudio
                              ? l10n.continueListening
                              : l10n.continueReadingPrefix;
                          final icon =
                              isAudio ? Icons.headphones : Icons.history_rounded;

                          return Padding(
                            padding: const EdgeInsets.only(top: 12),
                            child: TextButton.icon(
                              onPressed: () => _continueReading(
                                storyId,
                                title,
                                authorId,
                                authorName,
                                lastChapterId,
                                lastChapterTitle,
                                data['coverUrl'] ?? "",
                                data,
                              ),
                              icon:
                                  Icon(icon, size: 17, color: t.signalCoral),
                              label: Text(
                                "$textPrefix: $lastChapterTitle",
                                style: FolioTypography.body(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: t.signalCoral,
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    }
                  }
                  return const SizedBox.shrink();
                },
              ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: FolioTactileButton(
                    label: folioUpper(context, l10n.startReading),
                    leadingIcon: Icons.play_arrow_rounded,
                    variant: FolioButtonVariant.primaryCoral,
                    expanded: true,
                    trailingArrow: true,
                    onPressed: () => _startReading(
                        storyId, title, authorId, authorName, data['coverUrl'] ?? "", data),
                  ),
                ),
                const SizedBox(width: 12),
                _buildActionButton(
                  icon: storyState.isInLibrary
                      ? Icons.bookmark_added_rounded
                      : Icons.bookmark_add_outlined,
                  onTap: () => _toggleLibrary(
                      storyId, title, data['coverUrl'] ?? ""),
                  isActive: storyState.isInLibrary,
                  t: t,
                ),
              ],
            ),
            const SizedBox(height: 30),
            Align(
              alignment: Alignment.centerLeft,
              child: FolioSectionHeader(
                title: l10n.chapters,
                padding: EdgeInsets.zero,
              ),
            ),
            const SizedBox(height: 14),
            FutureBuilder<QuerySnapshot>(
              future: _chaptersFuture,
              builder: (context, snap) {
                if (snap.connectionState == ConnectionState.waiting) {
                  return const ChapterListSkeleton(count: 4);
                }
                if (!snap.hasData || snap.data!.docs.isEmpty) {
                  return Text(l10n.noChapters,
                      style: FolioTypography.body(
                          fontSize: 13, color: t.inkMuted));
                }

                final chapters = _filterPublishedChapters(snap.data!.docs);
                if (chapters.isEmpty) {
                  return Text(l10n.noChapters,
                      style: FolioTypography.body(
                          fontSize: 13, color: t.inkMuted));
                }
                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: chapters.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final cData =
                        chapters[index].data() as Map<String, dynamic>;
                    final int wordCount = cData['wordCount'] ?? 0;
                    final int minutes = (wordCount / 200).ceil();
                    final bool isLockedPreview = _requiresFullStoryReader(
                      storyData: data,
                      chapterData: cData,
                      chapterIndex: index,
                    );
                    return FolioBentoCard(
                      borderRadius: FolioMetrics.midRadius,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 12),
                      backgroundColor: t.surfaceCard,
                      borderColor: t.borderSubtle,
                      onTap: () => _openChapterSafely(
                        storyId: storyId,
                        storyTitle: title,
                        authorId: authorId,
                        authorName: authorName,
                        coverUrl: (data['coverUrl'] ?? '').toString(),
                        storyData: data,
                        chapterDoc: chapters[index],
                        index: index,
                        l10n: l10n,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              color: t.surfaceElevated,
                              borderRadius: BorderRadius.circular(
                                  FolioMetrics.innerRadius),
                            ),
                            child: Center(
                              child: Text(
                                "${index + 1}".padLeft(2, '0'),
                                style: FolioTypography.mono(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: t.signalCoral,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  cData['title'] ?? l10n.chapter,
                                  style: FolioTypography.body(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                    color: t.inkPrimary,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 3),
                                Row(
                                  children: [
                                    Text(
                                      _formatDate(cData['publishedDate']),
                                      style: FolioTypography.mono(
                                          fontSize: 10, color: t.inkMuted),
                                    ),
                                    const SizedBox(width: 10),
                                    Icon(Icons.timer_outlined,
                                        size: 12, color: t.inkMuted),
                                    const SizedBox(width: 4),
                                    Text(
                                      "$minutes ${l10n.minutesAbbr}",
                                      style: FolioTypography.mono(
                                          fontSize: 10, color: t.inkMuted),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            isLockedPreview
                                ? Icons.lock_outline_rounded
                                : Icons.play_arrow_rounded,
                            color: isLockedPreview ? t.inkMuted : t.signalCoral,
                            size: 20,
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _continueReading(
      String storyId,
      String storyTitle,
      String authorId,
      String authorName,
      String chapterId,
      String chapterTitle,
      String coverUrl,
      Map<String, dynamic> storyData) async {
    final snapshot = await _chaptersFuture;
    final published = _filterPublishedChapters(snapshot.docs);
    final index = published.indexWhere((doc) => doc.id == chapterId);
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;

    if (index != -1) {
      _openChapterSafely(
        storyId: storyId,
        storyTitle: storyTitle,
        authorId: authorId,
        authorName: authorName,
        coverUrl: coverUrl,
        storyData: storyData,
        chapterDoc: published[index],
        index: index,
        l10n: l10n,
      );
    }
  }

  void _startReading(String storyId, String storyTitle, String authorId,
      String authorName, String coverUrl, Map<String, dynamic> storyData) async {
    final snapshot = await _chaptersFuture;
    final published = _filterPublishedChapters(snapshot.docs);
    if (published.isNotEmpty) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      _openChapterSafely(
        storyId: storyId,
        storyTitle: storyTitle,
        authorId: authorId,
        authorName: authorName,
        coverUrl: coverUrl,
        storyData: storyData,
        chapterDoc: published.first,
        index: 0,
        l10n: l10n,
      );
    }
  }

  Future<void> _toggleLibrary(
      String storyId, String title, String coverUrl) async {
    final notifier = ref.read(storyDetailsProvider(storyId).notifier);
    await notifier.toggleLibrary(title, coverUrl);
  }

  Widget _buildStatItem(IconData icon, String count, String label,
      Color color, FolioTokens t) {
    return Column(
      children: [
        Icon(icon, size: 19, color: color),
        const SizedBox(height: 4),
        Text(
          count,
          style: FolioTypography.mono(
            fontSize: 13.5,
            color: t.inkPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          label.toUpperCase(),
          style: FolioTypography.mono(fontSize: 9, color: t.inkMuted),
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required VoidCallback? onTap,
    required bool isActive,
    required FolioTokens t,
  }) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap?.call();
      },
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          border: Border.all(
            color: isActive ? t.signalCoral : t.borderSubtle,
            width: FolioMetrics.hairline,
          ),
          color: isActive
              ? t.signalCoral.withValues(alpha: 0.14)
              : t.surfaceCard,
        ),
        child: Icon(
          icon,
          color: isActive ? t.signalCoral : t.inkPrimary,
        ),
      ),
    );
  }

  String _formatDate(dynamic timestamp) {
    if (timestamp == null) return "";
    DateTime date;
    if (timestamp is Timestamp) {
      date = timestamp.toDate();
    } else if (timestamp is String) {
      date = DateTime.parse(timestamp);
    } else {
      return "";
    }
    String day = date.day.toString().padLeft(2, '0');
    String month = date.month.toString().padLeft(2, '0');
    return "$day/$month/${date.year}";
  }
}
