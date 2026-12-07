import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../services/offline_service.dart';
import '../theme/app_theme.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/common/codex_cached_image.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';
import 'story_detail_screen.dart';

class LibraryScreen extends StatefulWidget {
  final int initialTabIndex;
  const LibraryScreen({super.key, this.initialTabIndex = 0});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 3,
      vsync: this,
      initialIndex: widget.initialTabIndex.clamp(0, 2),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (kIsWeb) {
      return _buildWebLibrary(context, l10n);
    }

    final t = context.folio;
    return Scaffold(
      backgroundColor: t.bgCanvas,
      body: NestedScrollView(
        physics: const BouncingScrollPhysics(),
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            expandedHeight: 132,
            pinned: true,
            backgroundColor: t.bgCanvas,
            surfaceTintColor: Colors.transparent,
            leading: FolioIconButton(
              icon: Icons.arrow_back_rounded,
              size: 38,
              borderRadius: 10,
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.fromLTRB(56, 0, 16, 60),
              title: Row(
                children: [
                  Flexible(
                    child: FolioMonoBadge(
                      label: folioUpper(context, l10n.myLibrary),
                      backgroundColor: t.contrastBlock,
                      textColor: t.contrastInk,
                      borderColor: Colors.transparent,
                      fontSize: 12.5,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(54),
              child: Container(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                decoration: BoxDecoration(
                  color: t.bgCanvas,
                  border: Border(
                    bottom: BorderSide(
                      color: t.borderSubtle,
                      width: FolioMetrics.hairline,
                    ),
                  ),
                ),
                child: Container(
                  height: 42,
                  decoration: BoxDecoration(
                    color: t.surfaceElevated,
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    border: Border.all(
                      color: t.borderSubtle,
                      width: FolioMetrics.hairline,
                    ),
                  ),
                  child: TabBar(
                    controller: _tabController,
                    indicatorColor: Colors.transparent,
                    indicatorSize: TabBarIndicatorSize.tab,
                    dividerColor: Colors.transparent,
                    indicatorPadding: const EdgeInsets.all(3),
                    indicator: BoxDecoration(
                      color: t.contrastBlock,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    labelColor: t.contrastInk,
                    unselectedLabelColor: t.inkSecondary,
                    labelStyle: FolioTypography.mono(
                      color: t.contrastInk,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                    ),
                    unselectedLabelStyle: FolioTypography.mono(
                      color: t.inkSecondary,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                    ),
                    tabs: [
                      Tab(text: l10n.readingList),
                      Tab(text: l10n.downloaded),
                      Tab(text: l10n.readingHistory),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
        body: TabBarView(
          controller: _tabController,
          children: [
            _buildMobileLibraryList(l10n),
            _buildMobileDownloadsList(l10n),
            _buildMobileHistoryList(l10n),
          ],
        ),
      ),
    );
  }

  Widget _buildMobileLibraryList(AppLocalizations l10n) {
    final t = context.folio;
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;
    if (currentUserId == null) {
      return _buildMobileEmptyState(
        l10n.loginRequired,
        Icons.lock_outline_rounded,
      );
    }

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .collection('library')
          .orderBy('addedAt', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _buildMobileEmptyState(
            l10n.errorLoadingContent,
            Icons.error_outline_rounded,
          );
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SingleChildScrollView(
            padding: EdgeInsets.only(top: 12),
            child: SearchResultSkeleton(count: 6),
          );
        }
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return _buildMobileEmptyState(
            l10n.emptyLibrary,
            Icons.library_books_rounded,
          );
        }

        final docs = (snapshot.data?.docs ?? []).where((d) {
          final data = d.data() as Map<String, dynamic>? ?? {};
          return data['isSaved'] == true ||
              (data['isSaved'] != false && data['addedAt'] != null);
        }).toList();
        if (docs.isEmpty) {
          return _buildMobileEmptyState(
            l10n.emptyLibrary,
            Icons.library_books_rounded,
          );
        }
        return GridView.builder(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 0.50,
            crossAxisSpacing: 11,
            mainAxisSpacing: 16,
          ),
          itemCount: docs.length,
          itemBuilder: (context, index) {
            final doc = docs[index];
            final bookData = doc.data() as Map<String, dynamic>;
            return _buildMobileBookCard(
              t: t,
              title: (bookData['title'] ?? l10n.untitled).toString(),
              coverUrl: (bookData['coverUrl'] ?? '').toString(),
              storyId: (bookData['storyId'] ?? doc.id).toString(),
            );
          },
        );
      },
    );
  }

  Widget _buildMobileDownloadsList(AppLocalizations l10n) {
    final t = context.folio;
    final downloadedStories = OfflineService.getAllDownloadedStories();

    if (downloadedStories.isEmpty) {
      return _buildMobileEmptyState(
        l10n.emptyDownloads,
        Icons.offline_pin_outlined,
      );
    }

    final totalBytes = OfflineService.getEstimatedCacheBytes();
    final sizeLabel = totalBytes >= 1024 * 1024
        ? '${(totalBytes / (1024 * 1024)).toStringAsFixed(1)} MB'
        : '${(totalBytes / 1024).ceil()} KB';

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: FolioBentoCard(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: t.statusSuccess.withValues(alpha: 0.14),
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.innerRadius),
                  ),
                  child: Icon(
                    Icons.offline_pin_rounded,
                    size: 16,
                    color: t.statusSuccess,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.libraryDownloadedSummary(
                      downloadedStories.length.toString(),
                      sizeLabel,
                    ),
                    style: FolioTypography.mono(
                      color: t.inkPrimary,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () async {
                    final confirmed = await showDialog<bool>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: Text(l10n.deleteAction),
                        content: Text(
                          l10n.libraryDeleteAllOfflineConfirm,
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(ctx, false),
                            child: Text(l10n.cancel),
                          ),
                          TextButton(
                            onPressed: () => Navigator.pop(ctx, true),
                            child: Text(
                              l10n.deleteAction,
                              style: TextStyle(color: t.statusDanger),
                            ),
                          ),
                        ],
                      ),
                    );
                    if (confirmed == true) {
                      await OfflineService.clearAll();
                      if (mounted) setState(() {});
                    }
                  },
                  child: FolioMonoBadge(
                    label: l10n.clearAll.toUpperCase(),
                    backgroundColor: t.statusDanger.withValues(alpha: 0.12),
                    textColor: t.statusDanger,
                    borderColor: t.statusDanger.withValues(alpha: 0.35),
                    fontSize: 9.5,
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: GridView.builder(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 0.50,
              crossAxisSpacing: 11,
              mainAxisSpacing: 16,
            ),
            itemCount: downloadedStories.length,
            itemBuilder: (context, index) {
              final story = downloadedStories[index];
              return _buildMobileBookCard(
                t: t,
                title: (story['title'] ?? l10n.untitled).toString(),
                coverUrl: (story['coverUrl'] ?? '').toString(),
                storyId: (story['storyId'] ?? '').toString(),
                isDownloaded: true,
                onReturn: () => setState(() {}),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildMobileBookCard({
    required FolioTokens t,
    required String title,
    required String coverUrl,
    required String storyId,
    bool isDownloaded = false,
    VoidCallback? onReturn,
  }) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => StoryDetailScreen(
              storyTitle: title,
              imageUrl: coverUrl,
              storyId: storyId,
            ),
          ),
        ).then((_) => onReturn?.call());
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: t.surfaceCard,
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                border: Border.all(
                  color: t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CodexCachedImage(
                      imageUrl: coverUrl,
                      fit: BoxFit.cover,
                      memCacheWidth: 320,
                      memCacheHeight: 480,
                      placeholder: Container(color: t.surfaceElevated),
                      errorWidget: Container(
                        color: t.surfaceElevated,
                        child: Icon(
                          Icons.auto_stories_rounded,
                          color: t.inkMuted,
                        ),
                      ),
                    ),
                    if (isDownloaded)
                      Positioned(
                        top: 7,
                        right: 7,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: t.statusSuccess,
                            borderRadius: BorderRadius.circular(
                              FolioMetrics.innerRadius,
                            ),
                          ),
                          child: const Icon(
                            Icons.offline_pin_rounded,
                            color: Colors.white,
                            size: 12,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 7),
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: FolioTypography.display(
              color: t.inkPrimary,
              fontSize: 12.5,
              letterSpacing: -0.2,
              height: 1.16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileEmptyState(String message, IconData icon) {
    final t = context.folio;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: FolioBentoCard(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: t.signalCoral.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                ),
                child: Icon(icon, size: 32, color: t.signalCoral),
              ),
              const SizedBox(height: 14),
              Text(
                message,
                textAlign: TextAlign.center,
                style: FolioTypography.display(
                  color: t.inkSecondary,
                  fontSize: 14.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMobileHistoryList(AppLocalizations l10n) {
    final t = context.folio;
    final currentUserId = FirebaseAuth.instance.currentUser?.uid ?? '';

    if (currentUserId.isEmpty) {
      return _buildMobileEmptyState(l10n.loginRequired, Icons.history_rounded);
    }

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .collection('library')
          .orderBy('lastReadAt', descending: true)
          .limit(80)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _buildMobileEmptyState(
            l10n.errorLoadingContent,
            Icons.error_outline_rounded,
          );
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SingleChildScrollView(
            padding: EdgeInsets.only(top: 12),
            child: SearchResultSkeleton(count: 6),
          );
        }
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return _buildMobileEmptyState(
            l10n.henuzOkumaGecmisinizYoknbir,
            Icons.history_rounded,
          );
        }

        final docs = snapshot.data!.docs;
        return ListView.builder(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          itemCount: docs.length,
          itemBuilder: (context, index) {
            final data = docs[index].data() as Map<String, dynamic>;
            return _FolioHistoryTile(
              t: t,
              data: data,
              docId: docs[index].id,
              userId: currentUserId,
            );
          },
        );
      },
    );
  }

  // ── Preserved Web Layout (100% Untouched) ──
  Widget _buildWebLibrary(BuildContext context, AppLocalizations l10n) {
    final t = CodexTokens.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = t.textPrimary;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      body: NestedScrollView(
        physics: const BouncingScrollPhysics(),
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            expandedHeight: 124,
            pinned: true,
            stretch: true,
            backgroundColor: t.bgCanvas,
            surfaceTintColor: Colors.transparent,
            iconTheme: IconThemeData(color: t.textPrimary),
            flexibleSpace: FlexibleSpaceBar(
              titlePadding:
                  const EdgeInsets.only(left: 20, bottom: 60, right: 16),
              title: Text(
                l10n.myLibrary,
                style: GoogleFonts.outfit(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                  color: t.textPrimary,
                ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      t.accentPrimary.withValues(alpha: isDark ? 0.14 : 0.08),
                      t.bgCanvas,
                    ],
                  ),
                ),
              ),
            ),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(52),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: t.bgCanvas,
                  border: Border(bottom: BorderSide(color: t.borderSubtle)),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: t.surfaceElevated,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: t.borderSubtle),
                  ),
                  child: TabBar(
                    controller: _tabController,
                    indicatorColor: Colors.transparent,
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicator: BoxDecoration(
                      color: t.accentPrimary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    labelColor: Colors.white,
                    unselectedLabelColor: t.textSecondary,
                    labelStyle: GoogleFonts.outfit(
                        fontWeight: FontWeight.w700, fontSize: 12),
                    unselectedLabelStyle: GoogleFonts.outfit(
                        fontWeight: FontWeight.w500, fontSize: 12),
                    dividerColor: Colors.transparent,
                    indicatorPadding: const EdgeInsets.all(4),
                    tabs: [
                      Tab(text: l10n.readingList),
                      Tab(text: l10n.downloaded),
                      Tab(text: l10n.readingHistory),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1440),
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildLibraryList(isDark, textColor, l10n),
                _buildDownloadsList(isDark, textColor, l10n),
                _buildHistoryList(isDark, l10n),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLibraryList(
      bool isDark, Color textColor, AppLocalizations l10n) {
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;
    if (currentUserId == null) {
      return Center(
        child: Text(
          l10n.loginRequired,
          style: GoogleFonts.outfit(color: Colors.grey[600]),
        ),
      );
    }
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .collection('library')
          .orderBy('addedAt', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _buildEmptyState(
              l10n.errorLoadingContent, Icons.error_outline_rounded, isDark);
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SingleChildScrollView(
            padding: EdgeInsets.only(top: 12),
            child: SearchResultSkeleton(count: 6),
          );
        }
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return _buildEmptyState(
              l10n.emptyLibrary, Icons.library_books_rounded, isDark);
        }

        final screenWidth = MediaQuery.of(context).size.width;
        final crossCount = screenWidth > 1200 ? 6 : 5;
        final docs = (snapshot.data?.docs ?? []).where((d) {
          final data = d.data() as Map<String, dynamic>? ?? {};
          return data['isSaved'] == true ||
              (data['isSaved'] != false && data['addedAt'] != null);
        }).toList();
        if (docs.isEmpty) {
          return _buildEmptyState(
              l10n.emptyLibrary, Icons.library_books_rounded, isDark);
        }

        return GridView.builder(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(32),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossCount,
            childAspectRatio: 0.68,
            crossAxisSpacing: 20,
            mainAxisSpacing: 24,
          ),
          itemCount: docs.length,
          itemBuilder: (context, index) {
            final doc = docs[index];
            final bookData = doc.data() as Map<String, dynamic>;
            return _buildBookCard(
              title: bookData['title'] ?? l10n.untitled,
              coverUrl: bookData['coverUrl'] ?? '',
              storyId: bookData['storyId'] ?? doc.id,
              isDark: isDark,
              textColor: textColor,
            );
          },
        );
      },
    );
  }

  Widget _buildDownloadsList(
      bool isDark, Color textColor, AppLocalizations l10n) {
    final t = CodexTokens.of(context);
    final downloadedStories = OfflineService.getAllDownloadedStories();
    if (downloadedStories.isEmpty) {
      return _buildEmptyState(
          l10n.emptyDownloads, Icons.offline_pin_outlined, isDark);
    }
    final totalBytes = OfflineService.getEstimatedCacheBytes();
    final sizeLabel = totalBytes >= 1024 * 1024
        ? '${(totalBytes / (1024 * 1024)).toStringAsFixed(1)} MB'
        : '${(totalBytes / 1024).ceil()} KB';
    final screenWidth = MediaQuery.of(context).size.width;
    final crossCount = screenWidth >= 900 ? 5 : 3;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: t.surfaceCard,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: t.borderSubtle),
            ),
            child: Row(
              children: [
                Icon(Icons.offline_pin_rounded,
                    size: 18, color: t.statusSuccess),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.libraryDownloadedSummary(
                      downloadedStories.length.toString(),
                      sizeLabel,
                    ),
                    style: GoogleFonts.outfit(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: t.textPrimary,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () async {
                    final confirmed = await showDialog<bool>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: Text(l10n.deleteAction),
                        content: Text(l10n.libraryDeleteAllOfflineConfirm),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(ctx, false),
                            child: Text(l10n.cancel),
                          ),
                          TextButton(
                            onPressed: () => Navigator.pop(ctx, true),
                            child: Text(
                              l10n.deleteAction,
                              style: TextStyle(color: t.statusDanger),
                            ),
                          ),
                        ],
                      ),
                    );
                    if (confirmed == true) {
                      await OfflineService.clearAll();
                      if (mounted) setState(() {});
                    }
                  },
                  child: Text(
                    l10n.clearAll,
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: t.statusDanger,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: GridView.builder(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossCount,
              childAspectRatio: 0.52,
              crossAxisSpacing: 12,
              mainAxisSpacing: 16,
            ),
            itemCount: downloadedStories.length,
            itemBuilder: (context, index) {
              final story = downloadedStories[index];
              return _buildBookCard(
                title: (story['title'] ?? l10n.untitled).toString(),
                coverUrl: (story['coverUrl'] ?? '').toString(),
                storyId: (story['storyId'] ?? '').toString(),
                isDark: isDark,
                textColor: textColor,
                isDownloaded: true,
                onReturn: () => setState(() {}),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildBookCard({
    required String title,
    required String coverUrl,
    required String storyId,
    required bool isDark,
    required Color textColor,
    bool isDownloaded = false,
    VoidCallback? onReturn,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => StoryDetailScreen(
              storyTitle: title,
              imageUrl: coverUrl,
              storyId: storyId,
            ),
          ),
        ).then((_) => onReturn?.call());
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.1)
                      : Colors.black.withValues(alpha: 0.06),
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CodexCachedImage(
                      imageUrl: coverUrl,
                      fit: BoxFit.cover,
                      memCacheWidth: 320,
                      memCacheHeight: 480,
                    ),
                    if (isDownloaded)
                      Positioned(
                        top: 6,
                        right: 6,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.offline_pin,
                              color: Colors.white, size: 12),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: GoogleFonts.outfit(
              fontWeight: FontWeight.w600,
              fontSize: 12,
              color: textColor,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(String message, IconData icon, bool isDark) {
    final t = CodexTokens.of(context);
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 32),
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: t.borderSubtle),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 36, color: t.accentPrimary),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(fontSize: 15, color: t.textSecondary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryList(bool isDark, AppLocalizations l10n) {
    final currentUserId = FirebaseAuth.instance.currentUser?.uid ?? '';
    if (currentUserId.isEmpty) {
      return _buildEmptyState(l10n.loginRequired, Icons.history_rounded, isDark);
    }
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .collection('library')
          .orderBy('lastReadAt', descending: true)
          .limit(80)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const SearchResultSkeleton(count: 6);
        final docs = snapshot.data!.docs;
        if (docs.isEmpty) {
          return _buildEmptyState(
            l10n.libraryNoHistoryShort,
            Icons.history_rounded,
            isDark,
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          itemCount: docs.length,
          itemBuilder: (context, index) {
            final data = docs[index].data() as Map<String, dynamic>;
            return _FolioHistoryTile(
              t: CodexTokens.of(context).toFolioCompat(),
              data: data,
              docId: docs[index].id,
              userId: currentUserId,
            );
          },
        );
      },
    );
  }
}

extension on CodexTokens {
  FolioTokens toFolioCompat() => FolioTokens(
        bgCanvas: bgCanvas,
        surfaceCard: surfaceCard,
        surfaceElevated: surfaceElevated,
        borderSubtle: borderSubtle,
        inkPrimary: textPrimary,
        inkSecondary: textSecondary,
        inkMuted: textMuted,
        signalCoral: accentPrimary,
        petrolTeal: accentSecondary,
        contrastBlock: textPrimary,
        contrastInk: bgCanvas,
        statusSuccess: statusSuccess,
        statusWarning: statusWarning,
        statusDanger: statusDanger,
      );
}

class _FolioHistoryTile extends StatelessWidget {
  final FolioTokens t;
  final Map<String, dynamic> data;
  final String docId;
  final String userId;

  const _FolioHistoryTile({
    required this.t,
    required this.data,
    required this.docId,
    required this.userId,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final title = (data['title'] ?? l10n.untitled).toString();
    final coverUrl = (data['coverUrl'] ?? '').toString();
    final storyId = (data['storyId'] ?? docId).toString();
    final lastChapterTitle = (data['lastChapterTitle'] ?? '').toString();
    final int lastChapterIndex = (data['lastChapterIndex'] as num?)?.toInt() ?? 0;
    final readChapters = data['readChapters'] as List<dynamic>? ?? [];
    final bool isAudioLast = data['isAudioLast'] ?? false;
    final Timestamp? lastReadTs = data['lastReadAt'] as Timestamp?;

    String timeText = '';
    if (lastReadTs != null) {
      timeText = timeago.format(lastReadTs.toDate(), locale: l10n.localeName);
    }

    return Dismissible(
      key: ValueKey(docId),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: t.statusDanger,
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 22),
        child: const Icon(
          Icons.delete_outline_rounded,
          color: Colors.white,
          size: 24,
        ),
      ),
      confirmDismiss: (_) async {
        return await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(l10n.gecmistenSil),
            content: Text('"$title"'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(l10n.cancel),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(
                  l10n.deleteAction,
                  style: TextStyle(color: t.statusDanger),
                ),
              ),
            ],
          ),
        );
      },
      onDismissed: (_) {
        FirebaseFirestore.instance
            .collection('users')
            .doc(userId)
            .collection('library')
            .doc(docId)
            .delete();
      },
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: FolioBentoCard(
          backgroundColor: t.surfaceCard,
          borderColor: t.borderSubtle,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => StoryDetailScreen(
                storyTitle: title,
                imageUrl: coverUrl,
                storyId: storyId,
              ),
            ),
          ),
          padding: const EdgeInsets.all(11),
          child: Row(
            children: [
              ClipRRect(
                borderRadius:
                    BorderRadius.circular(FolioMetrics.innerRadius + 2),
                child: CodexCachedImage(
                  imageUrl: coverUrl,
                  width: 54,
                  height: 78,
                  memCacheWidth: 160,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FolioTypography.display(
                        color: t.inkPrimary,
                        fontSize: 15,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 4),
                    if (lastChapterTitle.isNotEmpty)
                      Row(
                        children: [
                          Icon(
                            isAudioLast
                                ? Icons.headphones_rounded
                                : Icons.menu_book_rounded,
                            size: 13,
                            color: t.petrolTeal,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              '${l10n.libraryChapterShortPrefix} ${lastChapterIndex + 1}: $lastChapterTitle',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: FolioTypography.body(
                                color: t.inkSecondary,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        FolioMonoBadge(
                          label: '${readChapters.length} ${l10n.bolumOkundu}',
                          backgroundColor:
                              t.petrolTeal.withValues(alpha: 0.14),
                          textColor: t.petrolTeal,
                          borderColor: Colors.transparent,
                          fontSize: 9.5,
                        ),
                        const Spacer(),
                        if (timeText.isNotEmpty)
                          Text(
                            timeText,
                            style: FolioTypography.mono(
                              color: t.inkMuted,
                              fontSize: 9.5,
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.arrow_forward_rounded, size: 16, color: t.inkMuted),
            ],
          ),
        ),
      ),
    );
  }
}
