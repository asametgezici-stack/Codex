import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/services/story_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/common/codex_cached_image.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';

import 'story_dashboard_screen.dart';
import 'interactive_story_dashboard_screen.dart';
import 'create_story_screen.dart';
import 'writing_streak_screen.dart';
import 'writing_marathon_screen.dart';
import 'quote_studio_screen.dart';
import 'web/write/web_write_screen.dart';
import '../widgets/writer/author_story_card.dart';
import '../widgets/writer/writer_stats_card.dart';
import '../services/hive_cache_service.dart';
import '../services/user_session_stream.dart';

class WriteScreen extends ConsumerStatefulWidget {
  const WriteScreen({super.key});

  @override
  ConsumerState<WriteScreen> createState() => _WriteScreenState();
}

class _WriteScreenState extends ConsumerState<WriteScreen> {
  String? get currentUserId => FirebaseAuth.instance.currentUser?.uid;
  final _storyService = StoryService.instance;
  String _selectedFilter = 'all'; // all, ongoing, completed, draft
  String _sortBy = 'updatedAt'; // updatedAt, views, likes, title
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";
  
  // Cache-first: instant UI data
  List<Map<String, dynamic>> _cachedStories = [];
  bool _hasCachedStories = false;
  Map<String, dynamic>? _cachedProfile;

  @override
  void initState() {
    super.initState();
    _loadCachedData();
  }

  void _loadCachedData() {
    if (currentUserId == null) return;
    
    // Load stories cache
    final cachedList = HiveCacheService.getList(
      '${HiveCacheService.keyAuthorStories}$currentUserId',
      maxAgeMinutes: 60,
    );
    if (cachedList != null) {
      // Fix Timestamp objects
      _cachedStories = cachedList.map((data) {
        if (data['publishedDate'] is int) {
          data['publishedDate'] = Timestamp.fromMillisecondsSinceEpoch(data['publishedDate']);
        }
        if (data['createdAt'] is int) {
          data['createdAt'] = Timestamp.fromMillisecondsSinceEpoch(data['createdAt']);
        }
        return data;
      }).toList();
      _hasCachedStories = true;
    }

    // Load profile cache
    final profile = HiveCacheService.get('${HiveCacheService.keyUserProfile}$currentUserId');
    if (profile != null) {
      _cachedProfile = profile;
    }
  }

  void _cacheStories(List<DocumentSnapshot> docs) {
    if (docs.isEmpty) return;
    final List<Map<String, dynamic>> serializableList = [];

    for (var doc in docs) {
      final data = doc.data() as Map<String, dynamic>;
      final serializableData = Map<String, dynamic>.from(data);
      serializableData['id'] = doc.id; // Store ID inside data for cache retrieval

      // Convert Timestamp
      if (serializableData['publishedDate'] is Timestamp) {
        serializableData['publishedDate'] = (serializableData['publishedDate'] as Timestamp).millisecondsSinceEpoch;
      }
      if (serializableData['createdAt'] is Timestamp) {
        serializableData['createdAt'] = (serializableData['createdAt'] as Timestamp).millisecondsSinceEpoch;
      }
      
      serializableList.add(serializableData);
    }

    HiveCacheService.putList(
      '${HiveCacheService.keyAuthorStories}$currentUserId',
      serializableList,
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openStoryDashboard(String storyId, Map<String, dynamic> storyData, bool isPublished) {
    if (storyData['storyFormat'] == 'interactive') {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => InteractiveStoryDashboardScreen(
                  storyData: storyData,
                  isPublished: isPublished,
                  storyId: storyId)));
    } else {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => StoryDashboardScreen(
                  storyData: storyData,
                  isPublished: isPublished,
                  storyId: storyId)));
    }
  }

  void _openCreateStoryScreen() async {
    final newStoryData = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CreateStoryScreen()),
    );
    if (newStoryData != null) {
      await _createStoryInFirestore(newStoryData, false);
    }
  }

  Future<void> _createStoryInFirestore(Map<String, dynamic> storyData, bool isPublished) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.processing)));

      final userDoc = await FirebaseFirestore.instance.collection('users').doc(currentUserId).get();
      final userData = userDoc.data() ?? {};
      final authorName = userData['name'] ?? l10n.author;

      if (storyData["isLocalImage"] == true && storyData["img"] != null) {
        storyData["coverUrl"] = await _storyService.uploadCoverImage(File(storyData["img"]));
      } else {
        storyData["coverUrl"] = storyData["img"];
      }

      await _storyService.createStory(
          storyData: storyData,
          authorName: authorName,
          isPublished: isPublished);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(isPublished ? l10n.success : l10n.draftSaved),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.error(e.toString())), backgroundColor: Colors.red),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return const WebWriteScreen();
    }

    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    if (currentUserId == null) {
      return Center(
        child: Text(
          l10n.mustLogin,
          style: FolioTypography.body(color: t.inkSecondary),
        ),
      );
    }

    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 900;

    final scrollBody = CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        // 1. Editorial Studio Header
        _buildHeroHeader(context, l10n),

        // 2. Interactive Statistics Card (Stories, Reads, Streak, Followers)
        SliverToBoxAdapter(
          child: WriterStatsCard(
            userId: currentUserId!,
            onTapStories: () => setState(() => _selectedFilter = 'all'),
          ),
        ),

        // 3. Writer Studio Hub: Quick Creative Tools Rail
        SliverToBoxAdapter(
          child: _buildWriterStudioRail(context, l10n),
        ),

        // 4. Stories Stream & Content (Quick Draft Resume + Search + Filter + Story List)
        _buildSliverStorySection(context, l10n),

        // 5. Bottom padding for Floating Bottom Nav Bar
        const SliverPadding(padding: EdgeInsets.only(bottom: 120)),
      ],
    );

    return Scaffold(
      backgroundColor: t.bgCanvas,
      body: isDesktop
          ? Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: scrollBody,
              ),
            )
          : scrollBody,
    );
  }

  // ─── 1. Hero Header ───────────────────────────────────────────────
  Widget _buildHeroHeader(BuildContext context, AppLocalizations l10n) {
    final t = context.folio;
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
      sliver: SliverToBoxAdapter(
        child: StreamBuilder<DocumentSnapshot>(
          stream: (currentUserId == null || currentUserId!.isEmpty)
              ? const Stream.empty()
              : UserSessionStream.instance.streamFor(currentUserId!),
          builder: (context, snapshot) {
            String userName = l10n.author;
            String? profilePic;

            if (snapshot.connectionState == ConnectionState.waiting &&
                _cachedProfile != null) {
              userName = _cachedProfile!['name'] ?? l10n.author;
              profilePic = _cachedProfile!['profilePic'];
            } else if (snapshot.hasData && snapshot.data!.exists) {
              final data = snapshot.data!.data() as Map<String, dynamic>;
              userName = data['name'] ?? l10n.author;
              profilePic = data['profilePic'];
            }

            return FolioBentoCard(
              padding: const EdgeInsets.all(14),
              borderRadius: FolioMetrics.outerRadius,
              child: Row(
                children: [
                  // Avatar with Kinetic Coral Hairline Frame
                  Container(
                    padding: const EdgeInsets.all(2.5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: t.signalCoral,
                        width: 1.5,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: CodexAvatar(
                        imageUrl: profilePic,
                        name: userName,
                        radius: 24,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Editorial Greeting & Author Tag
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                userName,
                                style: FolioTypography.display(
                                  fontSize: 19,
                                  color: t.inkPrimary,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 6),
                            FolioMonoBadge(
                              label: l10n.author.toUpperCase(),
                              backgroundColor:
                                  t.signalCoral.withValues(alpha: 0.12),
                              textColor: t.signalCoral,
                              borderColor:
                                  t.signalCoral.withValues(alpha: 0.28),
                              fontSize: 9.5,
                            ),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(
                          l10n.writeJourneyReady,
                          style: FolioTypography.body(
                            fontSize: 12.5,
                            color: t.inkSecondary,
                            height: 1.25,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),

                  // Primary "+ Yeni Eser" Tactile Action
                  FolioTactileButton(
                    label: l10n.write,
                    leadingIcon: Icons.add_rounded,
                    variant: FolioButtonVariant.primaryCoral,
                    height: 42,
                    borderRadius: FolioMetrics.midRadius,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    onPressed: _openCreateStoryScreen,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // ─── 2. Writer Studio Quick Rail ──────────────────────────────────
  Widget _buildWriterStudioRail(BuildContext context, AppLocalizations l10n) {
    final t = context.folio;
    final tools = [
      _WriterStudioTool(
        title: l10n.streakTitle,
        subtitle: 'GÜNLÜK SERİ',
        icon: Icons.local_fire_department_rounded,
        color: t.signalCoral,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const WritingStreakScreen()),
        ),
      ),
      _WriterStudioTool(
        title: l10n.marathonTitle,
        subtitle: 'SPRİNT & YARIŞ',
        icon: Icons.timer_outlined,
        color: t.petrolTeal,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const WritingMarathonScreen()),
        ),
      ),
      _WriterStudioTool(
        title: l10n.quoteStudioTitle,
        subtitle: 'ALINTI KARTI',
        icon: Icons.format_quote_rounded,
        color: t.contrastBlock,
        onTap: () {
          final firstStory =
              _cachedStories.isNotEmpty ? _cachedStories.first : null;
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => QuoteStudioScreen(
                quote: "Kelimeler bir kez yazıldığında asla unutulmazlar.",
                storyTitle: firstStory?['title'] ?? 'Codex Hikayesi',
                authorName: _cachedProfile?['name'] ?? l10n.author,
                coverUrl: firstStory?['coverUrl'],
              ),
            ),
          );
        },
      ),
      _WriterStudioTool(
        title: 'İnteraktif',
        subtitle: 'DALLANAN KURGU',
        icon: Icons.account_tree_rounded,
        color: t.petrolTeal,
        onTap: _openCreateStoryScreen,
      ),
    ];

    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 8),
      child: SizedBox(
        height: 74,
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          itemCount: tools.length,
          separatorBuilder: (_, __) => const SizedBox(width: 10),
          itemBuilder: (context, index) {
            final tool = tools[index];
            final bool isContrast = tool.color == t.contrastBlock;
            return SizedBox(
              width: 152,
              child: FolioBentoCard(
                onTap: tool.onTap,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                borderRadius: FolioMetrics.midRadius,
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: isContrast
                            ? t.contrastBlock
                            : tool.color.withValues(alpha: 0.12),
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.innerRadius + 2),
                        border: isContrast
                            ? null
                            : Border.all(
                                color: tool.color.withValues(alpha: 0.25),
                                width: FolioMetrics.hairline,
                              ),
                      ),
                      child: Icon(
                        tool.icon,
                        size: 18,
                        color: isContrast ? t.contrastInk : tool.color,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            tool.title,
                            style: FolioTypography.display(
                              fontSize: 12.5,
                              color: t.inkPrimary,
                              height: 1.15,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            tool.subtitle,
                            style: FolioTypography.mono(
                              fontSize: 9.5,
                              color: t.inkMuted,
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
        ),
      ),
    );
  }

  // ─── 3. Story Stream, Filter, Search & List ───────────────────────
  Widget _buildSliverStorySection(BuildContext context, AppLocalizations l10n) {
    final t = context.folio;
    return StreamBuilder<QuerySnapshot>(
      stream: _storyService.getAuthorStories(currentUserId!),
      builder: (context, snapshot) {
        List<Map<String, dynamic>> storiesData = [];
        bool usingCache = false;

        if (snapshot.connectionState == ConnectionState.waiting) {
          if (_hasCachedStories) {
            storiesData = _cachedStories;
            usingCache = true;
          } else {
            return const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: SearchResultSkeleton(count: 4),
              ),
            );
          }
        } else if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          if (_hasCachedStories) {
            storiesData = _cachedStories;
            usingCache = true;
          } else {
            return SliverFillRemaining(
              hasScrollBody: false,
              child: _buildCreativeEmptyState(context, l10n),
            );
          }
        } else {
          final docs = snapshot.data!.docs;
          _cacheStories(docs);
          storiesData = docs.map((d) {
            final data = d.data() as Map<String, dynamic>;
            data['id'] = d.id;
            return data;
          }).toList();
        }

        // Calculate dynamic counts for tab badges
        final totalCount = storiesData.length;
        final ongoingCount = storiesData
            .where((d) => d['isCompleted'] != true && d['isPublished'] == true)
            .length;
        final completedCount = storiesData
            .where((d) => d['isCompleted'] == true && d['isPublished'] == true)
            .length;
        final draftCount =
            storiesData.where((d) => d['isPublished'] != true).length;

        // Find last draft for quick resume card
        Map<String, dynamic>? lastDraft;
        try {
          lastDraft = storiesData.firstWhere((d) => d['isPublished'] != true);
        } catch (_) {
          lastDraft = null;
        }

        // Filter stories
        var filteredStories = storiesData;
        if (_selectedFilter == 'ongoing') {
          filteredStories = filteredStories
              .where((data) =>
                  data['isCompleted'] != true && data['isPublished'] == true)
              .toList();
        } else if (_selectedFilter == 'completed') {
          filteredStories = filteredStories
              .where((data) =>
                  data['isCompleted'] == true && data['isPublished'] == true)
              .toList();
        } else if (_selectedFilter == 'draft') {
          filteredStories = filteredStories
              .where((data) => data['isPublished'] != true)
              .toList();
        }

        // Search stories
        if (_searchQuery.isNotEmpty) {
          filteredStories = filteredStories.where((data) {
            final title = data['title']?.toString().toLowerCase() ?? "";
            return title.contains(_searchQuery);
          }).toList();
        }

        // Sort stories
        filteredStories.sort((a, b) {
          if (_sortBy == 'views') {
            final aViews = (a['stats']?['views'] as num? ?? 0);
            final bViews = (b['stats']?['views'] as num? ?? 0);
            return bViews.compareTo(aViews);
          } else if (_sortBy == 'likes') {
            final aLikes = (a['stats']?['likes'] as num? ?? 0);
            final bLikes = (b['stats']?['likes'] as num? ?? 0);
            return bLikes.compareTo(aLikes);
          } else if (_sortBy == 'title') {
            final aTitle = (a['title'] ?? "").toString().toLowerCase();
            final bTitle = (b['title'] ?? "").toString().toLowerCase();
            return aTitle.compareTo(bTitle);
          } else {
            final aTime = (a['updatedAt'] ?? a['publishedDate'] ?? 0);
            final bTime = (b['updatedAt'] ?? b['publishedDate'] ?? 0);
            if (aTime is Timestamp && bTime is Timestamp) {
              return bTime.compareTo(aTime);
            }
            return 0;
          }
        });

        return SliverMainAxisGroup(
          slivers: [
            // Quick Resume Last Draft
            if (lastDraft != null &&
                (_selectedFilter == 'all' || _selectedFilter == 'draft') &&
                _searchQuery.isEmpty)
              SliverToBoxAdapter(
                child: _buildQuickResumeDraftCard(context, lastDraft, l10n),
              ),

            // Search Bar & Filter Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
                child: Column(
                  children: [
                    _buildSearchBar(context, l10n),
                    const SizedBox(height: 12),
                    _buildFilterTabsWithSort(
                      context: context,
                      l10n: l10n,
                      totalCount: totalCount,
                      ongoingCount: ongoingCount,
                      completedCount: completedCount,
                      draftCount: draftCount,
                    ),
                  ],
                ),
              ),
            ),

            // Story List or Empty Search State
            if (filteredStories.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: FolioBentoCard(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 28),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.search_off_rounded,
                            size: 44,
                            color: t.inkMuted,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            l10n.noResultsFound,
                            style: FolioTypography.body(
                              color: t.inkSecondary,
                              fontWeight: FontWeight.w600,
                              fontSize: 14.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              )
            else
              SliverPadding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final data = filteredStories[index];
                      final docId = data['id'];
                      return Opacity(
                        opacity: usingCache ? 0.72 : 1.0,
                        child: AuthorStoryCard(
                          data: data,
                          textColor: t.inkPrimary,
                          isPublished: data['isPublished'] ?? false,
                          onTap: () => _openStoryDashboard(
                              docId, data, data['isPublished'] ?? false),
                        ),
                      );
                    },
                    childCount: filteredStories.length,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  // ─── 4. Quick Resume Draft Card ───────────────────────────────────
  Widget _buildQuickResumeDraftCard(
    BuildContext context,
    Map<String, dynamic> draftData,
    AppLocalizations l10n,
  ) {
    final t = context.folio;
    final title = draftData['title'] ?? l10n.untitled;
    final docId = draftData['id'] ?? '';
    final coverUrl = draftData['coverUrl'] ?? '';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: FolioBentoCard(
        backgroundColor: t.contrastBlock,
        borderColor: t.contrastBlock,
        borderRadius: FolioMetrics.outerRadius,
        padding: const EdgeInsets.all(14),
        onTap: () => _openStoryDashboard(docId, draftData, false),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius - 2),
              child: coverUrl.isNotEmpty
                  ? CodexCachedImage(
                      imageUrl: coverUrl,
                      width: 46,
                      height: 62,
                      fit: BoxFit.cover,
                    )
                  : Container(
                      width: 46,
                      height: 62,
                      color: t.signalCoral.withValues(alpha: 0.2),
                      child: Icon(
                        Icons.edit_note_rounded,
                        color: t.signalCoral,
                      ),
                    ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FolioMonoBadge(
                    icon: Icons.flash_on_rounded,
                    label: folioUpper(
                      context,
                      AppLocalizations.of(context)!.localeName == 'tr'
                          ? 'Yazmaya Devam Et'
                          : AppLocalizations.of(context)!.continueReading,
                    ),
                    backgroundColor: t.signalCoral.withValues(alpha: 0.2),
                    textColor: t.signalCoral,
                    borderColor: t.signalCoral.withValues(alpha: 0.4),
                    fontSize: 9.5,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    title,
                    style: FolioTypography.display(
                      fontSize: 15,
                      color: t.contrastInk,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            FolioTactileButton(
              label: l10n.write,
              leadingIcon: Icons.edit_rounded,
              variant: FolioButtonVariant.primaryCoral,
              height: 38,
              borderRadius: FolioMetrics.midRadius,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              onPressed: () => _openStoryDashboard(docId, draftData, false),
            ),
          ],
        ),
      ),
    );
  }

  // ─── 5. Search Bar ────────────────────────────────────────────────
  Widget _buildSearchBar(BuildContext context, AppLocalizations l10n) {
    final t = context.folio;
    return FolioBentoCard(
      padding: EdgeInsets.zero,
      borderRadius: FolioMetrics.midRadius,
      child: TextField(
        controller: _searchController,
        onChanged: (val) =>
            setState(() => _searchQuery = val.toLowerCase().trim()),
        style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
        decoration: InputDecoration(
          hintText: l10n.searchInStories,
          hintStyle: FolioTypography.body(color: t.inkMuted, fontSize: 13.5),
          prefixIcon: Icon(Icons.search_rounded, color: t.signalCoral, size: 20),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: Icon(Icons.close_rounded, size: 18, color: t.inkMuted),
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _searchQuery = "");
                  },
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }

  // ─── 6. Filter Tabs with Sort Dropdown ────────────────────────────
  Widget _buildFilterTabsWithSort({
    required BuildContext context,
    required AppLocalizations l10n,
    required int totalCount,
    required int ongoingCount,
    required int completedCount,
    required int draftCount,
  }) {
    return Row(
      children: [
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: [
                _buildTabItem(context, l10n.all, 'all', totalCount),
                _buildTabItem(context, l10n.ongoing, 'ongoing', ongoingCount),
                _buildTabItem(
                    context, l10n.completed, 'completed', completedCount),
                _buildTabItem(context, l10n.draft, 'draft', draftCount),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        _buildSortButton(context, l10n),
      ],
    );
  }

  Widget _buildTabItem(
      BuildContext context, String label, String value, int count) {
    final t = context.folio;
    final isSelected = _selectedFilter == value;
    return GestureDetector(
      onTap: () => setState(() => _selectedFilter = value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected ? t.contrastBlock : t.surfaceCard,
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius - 2),
          border: Border.all(
            color: isSelected ? t.contrastBlock : t.borderSubtle,
            width: FolioMetrics.hairline,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: FolioTypography.body(
                fontSize: 12.5,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                color: isSelected ? t.contrastInk : t.inkSecondary,
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: isSelected ? t.signalCoral : t.surfaceElevated,
                borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
              ),
              child: Text(
                '$count',
                style: FolioTypography.mono(
                  fontSize: 10,
                  color: isSelected ? Colors.white : t.inkSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSortButton(BuildContext context, AppLocalizations l10n) {
    final t = context.folio;
    return PopupMenuButton<String>(
      onSelected: (val) => setState(() => _sortBy = val),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      color: t.surfaceCard,
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 'updatedAt',
          child: Row(
            children: [
              Icon(Icons.history_rounded,
                  size: 16,
                  color: _sortBy == 'updatedAt' ? t.signalCoral : t.inkMuted),
              const SizedBox(width: 8),
              Text('Son Güncelleme',
                  style: FolioTypography.body(
                      color: t.inkPrimary,
                      fontSize: 13,
                      fontWeight: _sortBy == 'updatedAt'
                          ? FontWeight.w700
                          : FontWeight.w500)),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'views',
          child: Row(
            children: [
              Icon(Icons.visibility_rounded,
                  size: 16,
                  color: _sortBy == 'views' ? t.signalCoral : t.inkMuted),
              const SizedBox(width: 8),
              Text('En Çok Okunan',
                  style: FolioTypography.body(
                      color: t.inkPrimary,
                      fontSize: 13,
                      fontWeight: _sortBy == 'views'
                          ? FontWeight.w700
                          : FontWeight.w500)),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'likes',
          child: Row(
            children: [
              Icon(Icons.favorite_rounded,
                  size: 16,
                  color: _sortBy == 'likes' ? t.signalCoral : t.inkMuted),
              const SizedBox(width: 8),
              Text('En Çok Beğenilen',
                  style: FolioTypography.body(
                      color: t.inkPrimary,
                      fontSize: 13,
                      fontWeight: _sortBy == 'likes'
                          ? FontWeight.w700
                          : FontWeight.w500)),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'title',
          child: Row(
            children: [
              Icon(Icons.sort_by_alpha_rounded,
                  size: 16,
                  color: _sortBy == 'title' ? t.signalCoral : t.inkMuted),
              const SizedBox(width: 8),
              Text('Başlık (A-Z)',
                  style: FolioTypography.body(
                      color: t.inkPrimary,
                      fontSize: 13,
                      fontWeight: _sortBy == 'title'
                          ? FontWeight.w700
                          : FontWeight.w500)),
            ],
          ),
        ),
      ],
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius - 2),
          border: Border.all(
            color: t.borderSubtle,
            width: FolioMetrics.hairline,
          ),
        ),
        child: Icon(Icons.sort_rounded, size: 18, color: t.signalCoral),
      ),
    );
  }

  // ─── 7. Creative Empty State ──────────────────────────────────────
  Widget _buildCreativeEmptyState(BuildContext context, AppLocalizations l10n) {
    final t = context.folio;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: FolioBentoCard(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  color: t.signalCoral.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  border: Border.all(
                    color: t.signalCoral.withValues(alpha: 0.3),
                    width: FolioMetrics.hairline,
                  ),
                ),
                child: Icon(
                  Icons.auto_stories_rounded,
                  size: 34,
                  color: t.signalCoral,
                ),
              ),
              const SizedBox(height: 18),
              FolioMonoBadge(
                label: folioUpper(
                  context,
                  AppLocalizations.of(context)!.yazarStudyosu,
                ),
                backgroundColor: t.surfaceElevated,
                textColor: t.inkMuted,
                borderColor: t.borderSubtle,
              ),
              const SizedBox(height: 10),
              Text(
                'İlk Hikayeni Başlat',
                style: FolioTypography.display(
                  fontSize: 20,
                  color: t.inkPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Dünyanı yarat, karakterlerine hayat ver ve binlerce okura ulaş.',
                textAlign: TextAlign.center,
                style: FolioTypography.body(
                  fontSize: 13.5,
                  color: t.inkSecondary,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 22),
              FolioTactileButton(
                label: 'Yeni Bir Eser Yarat',
                leadingIcon: Icons.create_rounded,
                variant: FolioButtonVariant.primaryCoral,
                onPressed: _openCreateStoryScreen,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WriterStudioTool {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  _WriterStudioTool({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });
}
