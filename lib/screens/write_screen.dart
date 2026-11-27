import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/services/story_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
    
    if (mounted) setState(() {});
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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (currentUserId == null) return Center(child: Text(l10n.mustLogin));

    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = kIsWeb || screenWidth >= 900;

    final scrollBody = CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        // 1. Premium Hero Header (Clean padding without double margin)
        _buildHeroHeader(isDark, l10n),

        // 2. Interactive Statistics Card (Stories, Reads, Streak, Followers)
        SliverToBoxAdapter(
          child: WriterStatsCard(
            userId: currentUserId!,
            onTapStories: () => setState(() => _selectedFilter = 'all'),
          ),
        ),

        // 3. Writer Studio Hub: Quick Creative Tools Rail
        SliverToBoxAdapter(
          child: _buildWriterStudioRail(isDark, l10n),
        ),

        // 4. Stories Stream & Content (Includes Quick Draft Resume + Search + Filter + Story List)
        _buildSliverStorySection(isDark, l10n),

        // 5. Bottom padding for Floating Bottom Nav Bar
        const SliverPadding(padding: EdgeInsets.only(bottom: 120)),
      ],
    );

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F0F16) : const Color(0xFFF7F8FC),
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
  Widget _buildHeroHeader(bool isDark, AppLocalizations l10n) {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      sliver: SliverToBoxAdapter(
        child: StreamBuilder<DocumentSnapshot>(
          stream: FirebaseFirestore.instance.collection('users').doc(currentUserId).snapshots(),
          builder: (context, snapshot) {
            String userName = l10n.author;
            String? profilePic;
            
            if (snapshot.connectionState == ConnectionState.waiting && _cachedProfile != null) {
              userName = _cachedProfile!['name'] ?? l10n.author;
              profilePic = _cachedProfile!['profilePic'];
            } else if (snapshot.hasData && snapshot.data!.exists) {
              final data = snapshot.data!.data() as Map<String, dynamic>;
              userName = data['name'] ?? l10n.author;
              profilePic = data['profilePic'];
            }

            return Row(
              children: [
                // Avatar with Gradient Ring
                Container(
                  padding: const EdgeInsets.all(2.5),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFF9800), Color(0xFFFF5722)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFF9800).withValues(alpha: 0.25),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: CircleAvatar(
                    radius: 26,
                    backgroundColor: isDark ? const Color(0xFF1E1C28) : Colors.white,
                    child: ClipOval(
                      child: (profilePic != null && profilePic.isNotEmpty)
                          ? CachedNetworkImage(
                              imageUrl: profilePic,
                              width: 52,
                              height: 52,
                              fit: BoxFit.cover,
                              placeholder: (c, u) => Container(color: Colors.grey[300]),
                              errorWidget: (c, u, e) => Text(
                                userName.isNotEmpty ? userName.substring(0, 1).toUpperCase() : 'A',
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFFFF9800),
                                  fontSize: 20,
                                ),
                              ),
                            )
                          : Text(
                              userName.isNotEmpty ? userName.substring(0, 1).toUpperCase() : 'A',
                              style: GoogleFonts.outfit(
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFFFF9800),
                                fontSize: 20,
                              ),
                            ),
                    ),
                  ),
                ),
                const SizedBox(width: 14),

                // Welcome Texts & Badge
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              userName,
                              style: GoogleFonts.outfit(
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                                color: isDark ? Colors.white : Colors.black87,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFF9800).withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              'YAZAR',
                              style: GoogleFonts.outfit(
                                fontSize: 9.5,
                                fontWeight: FontWeight.w800,
                                color: const Color(0xFFFF9800),
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.writeJourneyReady,
                        style: GoogleFonts.outfit(
                          fontSize: 12.5,
                          color: isDark ? Colors.white60 : Colors.black54,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),

                // Primary "+ Yeni Eser" Button
                _buildNewStoryButton(l10n),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildNewStoryButton(AppLocalizations l10n) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: const LinearGradient(
          colors: [Color(0xFFFF9800), Color(0xFFF57C00)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF9800).withValues(alpha: 0.35),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _openCreateStoryScreen,
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.add_rounded, size: 20, color: Colors.white),
                const SizedBox(width: 4),
                Text(
                  l10n.write,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ─── 2. Writer Studio Quick Rail ──────────────────────────────────
  Widget _buildWriterStudioRail(bool isDark, AppLocalizations l10n) {
    final tools = [
      _WriterStudioTool(
        title: l10n.streakTitle,
        subtitle: 'Günlük Seri',
        icon: Icons.local_fire_department_rounded,
        color: const Color(0xFFFF5722),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const WritingStreakScreen()),
        ),
      ),
      _WriterStudioTool(
        title: l10n.marathonTitle,
        subtitle: 'Sprint & Yarış',
        icon: Icons.timer_outlined,
        color: const Color(0xFF6366F1),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const WritingMarathonScreen()),
        ),
      ),
      _WriterStudioTool(
        title: l10n.quoteStudioTitle,
        subtitle: 'Alıntı Kartı',
        icon: Icons.format_quote_rounded,
        color: const Color(0xFFEC4899),
        onTap: () {
          final firstStory = _cachedStories.isNotEmpty ? _cachedStories.first : null;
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
        subtitle: 'Dallanan Kurgu',
        icon: Icons.account_tree_rounded,
        color: const Color(0xFF06B6D4),
        onTap: _openCreateStoryScreen,
      ),
    ];

    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 6),
      child: SizedBox(
        height: 72,
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          itemCount: tools.length,
          separatorBuilder: (_, __) => const SizedBox(width: 10),
          itemBuilder: (context, index) {
            final tool = tools[index];
            return InkWell(
              onTap: tool.onTap,
              borderRadius: BorderRadius.circular(16),
              child: Container(
                width: 138,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF161722) : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.08)
                        : Colors.black.withValues(alpha: 0.05),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.03),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        color: tool.color.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(tool.icon, size: 18, color: tool.color),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            tool.title,
                            style: GoogleFonts.outfit(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : Colors.black87,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            tool.subtitle,
                            style: GoogleFonts.outfit(
                              fontSize: 10,
                              color: isDark ? Colors.white54 : Colors.black45,
                              fontWeight: FontWeight.w500,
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
  Widget _buildSliverStorySection(bool isDark, AppLocalizations l10n) {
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
            return const SliverFillRemaining(
              child: Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFFF9800)),
                ),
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
              child: _buildCreativeEmptyState(isDark, l10n),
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
        final ongoingCount = storiesData.where((d) => d['isCompleted'] != true && d['isPublished'] == true).length;
        final completedCount = storiesData.where((d) => d['isCompleted'] == true && d['isPublished'] == true).length;
        final draftCount = storiesData.where((d) => d['isPublished'] != true).length;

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
          filteredStories = filteredStories.where((data) => data['isCompleted'] != true && data['isPublished'] == true).toList();
        } else if (_selectedFilter == 'completed') {
          filteredStories = filteredStories.where((data) => data['isCompleted'] == true && data['isPublished'] == true).toList();
        } else if (_selectedFilter == 'draft') {
          filteredStories = filteredStories.where((data) => data['isPublished'] != true).toList();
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
            // Default: updatedAt or publishedDate
            final aTime = (a['updatedAt'] ?? a['publishedDate'] ?? 0);
            final bTime = (b['updatedAt'] ?? b['publishedDate'] ?? 0);
            if (aTime is Timestamp && bTime is Timestamp) return bTime.compareTo(aTime);
            return 0;
          }
        });

        return SliverMainAxisGroup(
          slivers: [
            // Quick Resume Last Draft (if exists and on "all" or "draft" tab)
            if (lastDraft != null && (_selectedFilter == 'all' || _selectedFilter == 'draft') && _searchQuery.isEmpty)
              SliverToBoxAdapter(
                child: _buildQuickResumeDraftCard(lastDraft, isDark, l10n),
              ),

            // Search Bar & Filter Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                child: Column(
                  children: [
                    _buildSearchBar(isDark, l10n),
                    const SizedBox(height: 12),
                    _buildFilterTabsWithSort(
                      isDark: isDark,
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
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.search_off_rounded, size: 64, color: Colors.grey.withValues(alpha: 0.3)),
                      const SizedBox(height: 12),
                      Text(
                        l10n.noResultsFound,
                        style: GoogleFonts.outfit(
                          color: Colors.grey,
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final data = filteredStories[index];
                      final docId = data['id'];
                      return Opacity(
                        opacity: usingCache ? 0.7 : 1.0,
                        child: AuthorStoryCard(
                          data: data,
                          textColor: isDark ? Colors.white : Colors.black87,
                          isPublished: data['isPublished'] ?? false,
                          onTap: () => _openStoryDashboard(docId, data, data['isPublished'] ?? false),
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
    Map<String, dynamic> draftData,
    bool isDark,
    AppLocalizations l10n,
  ) {
    final title = draftData['title'] ?? l10n.untitled;
    final docId = draftData['id'] ?? '';
    final coverUrl = draftData['coverUrl'] ?? '';

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [
                  const Color(0xFF2A1C12),
                  const Color(0xFF19131C),
                ]
              : [
                  const Color(0xFFFFF7ED),
                  Colors.white,
                ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFFF9800).withValues(alpha: 0.25),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF9800).withValues(alpha: isDark ? 0.12 : 0.06),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Mini Cover
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: coverUrl.isNotEmpty
                ? CachedNetworkImage(
                    imageUrl: coverUrl,
                    width: 44,
                    height: 58,
                    fit: BoxFit.cover,
                    errorWidget: (_, __, ___) => Container(
                      width: 44,
                      height: 58,
                      color: const Color(0xFFFF9800).withValues(alpha: 0.2),
                      child: const Icon(Icons.edit_note_rounded, color: Color(0xFFFF9800)),
                    ),
                  )
                : Container(
                    width: 44,
                    height: 58,
                    color: const Color(0xFFFF9800).withValues(alpha: 0.2),
                    child: const Icon(Icons.edit_note_rounded, color: Color(0xFFFF9800)),
                  ),
          ),
          const SizedBox(width: 12),

          // Texts
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.flash_on_rounded, size: 14, color: Color(0xFFFF9800)),
                    const SizedBox(width: 3),
                    Text(
                      'YAZMAYA DEVAM ET',
                      style: GoogleFonts.outfit(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFFFF9800),
                        letterSpacing: 0.6,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  title,
                  style: GoogleFonts.outfit(
                    fontSize: 14.5,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),

          // Direct Edit Action
          ElevatedButton.icon(
            onPressed: () => _openStoryDashboard(docId, draftData, false),
            icon: const Icon(Icons.edit_rounded, size: 14),
            label: Text(
              l10n.write,
              style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 12),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF9800),
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
          ),
        ],
      ),
    );
  }

  // ─── 5. Search Bar ────────────────────────────────────────────────
  Widget _buildSearchBar(bool isDark, AppLocalizations l10n) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF161722) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.06),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (val) => setState(() => _searchQuery = val.toLowerCase().trim()),
        style: GoogleFonts.outfit(color: isDark ? Colors.white : Colors.black87, fontSize: 14),
        decoration: InputDecoration(
          hintText: l10n.searchInStories,
          hintStyle: GoogleFonts.outfit(color: Colors.grey, fontSize: 13.5),
          prefixIcon: const Icon(Icons.search_rounded, color: Color(0xFFFF9800), size: 20),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.close_rounded, size: 18, color: Colors.grey),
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
    required bool isDark,
    required AppLocalizations l10n,
    required int totalCount,
    required int ongoingCount,
    required int completedCount,
    required int draftCount,
  }) {
    return Row(
      children: [
        // Horizontal Tabs
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: [
                _buildTabItem(l10n.all, 'all', totalCount, isDark),
                _buildTabItem(l10n.ongoing, 'ongoing', ongoingCount, isDark),
                _buildTabItem(l10n.completed, 'completed', completedCount, isDark),
                _buildTabItem(l10n.draft, 'draft', draftCount, isDark),
              ],
            ),
          ),
        ),

        // Sort Button
        _buildSortButton(isDark, l10n),
      ],
    );
  }

  Widget _buildTabItem(String label, String value, int count, bool isDark) {
    final isSelected = _selectedFilter == value;
    return GestureDetector(
      onTap: () => setState(() => _selectedFilter = value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFFFF9800).withValues(alpha: 0.15)
              : (isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.04)),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? const Color(0xFFFF9800) : Colors.transparent,
            width: 1.1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: GoogleFonts.outfit(
                fontSize: 12.5,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                color: isSelected ? const Color(0xFFFF9800) : (isDark ? Colors.white70 : Colors.black54),
              ),
            ),
            const SizedBox(width: 5),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFFFF9800)
                    : (isDark ? Colors.white12 : Colors.black12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '$count',
                style: GoogleFonts.outfit(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.white : (isDark ? Colors.white70 : Colors.black54),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSortButton(bool isDark, AppLocalizations l10n) {
    return PopupMenuButton<String>(
      onSelected: (val) => setState(() => _sortBy = val),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      color: isDark ? const Color(0xFF1E1C28) : Colors.white,
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 'updatedAt',
          child: Row(
            children: [
              Icon(Icons.history_rounded, size: 16, color: _sortBy == 'updatedAt' ? const Color(0xFFFF9800) : Colors.grey),
              const SizedBox(width: 8),
              Text('Son Güncelleme', style: GoogleFonts.outfit(fontSize: 13, fontWeight: _sortBy == 'updatedAt' ? FontWeight.bold : FontWeight.normal)),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'views',
          child: Row(
            children: [
              Icon(Icons.visibility_rounded, size: 16, color: _sortBy == 'views' ? const Color(0xFFFF9800) : Colors.grey),
              const SizedBox(width: 8),
              Text('En Çok Okunan', style: GoogleFonts.outfit(fontSize: 13, fontWeight: _sortBy == 'views' ? FontWeight.bold : FontWeight.normal)),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'likes',
          child: Row(
            children: [
              Icon(Icons.favorite_rounded, size: 16, color: _sortBy == 'likes' ? const Color(0xFFFF9800) : Colors.grey),
              const SizedBox(width: 8),
              Text('En Çok Beğenilen', style: GoogleFonts.outfit(fontSize: 13, fontWeight: _sortBy == 'likes' ? FontWeight.bold : FontWeight.normal)),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'title',
          child: Row(
            children: [
              Icon(Icons.sort_by_alpha_rounded, size: 16, color: _sortBy == 'title' ? const Color(0xFFFF9800) : Colors.grey),
              const SizedBox(width: 8),
              Text('Başlık (A-Z)', style: GoogleFonts.outfit(fontSize: 13, fontWeight: _sortBy == 'title' ? FontWeight.bold : FontWeight.normal)),
            ],
          ),
        ),
      ],
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.05),
          ),
        ),
        child: const Icon(Icons.sort_rounded, size: 18, color: Color(0xFFFF9800)),
      ),
    );
  }

  // ─── 7. Creative Empty State ──────────────────────────────────────
  Widget _buildCreativeEmptyState(bool isDark, AppLocalizations l10n) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFFFF9800).withValues(alpha: 0.15),
                    const Color(0xFFFF5722).withValues(alpha: 0.08),
                  ],
                ),
              ),
              child: const Icon(
                Icons.auto_stories_rounded,
                size: 56,
                color: Color(0xFFFF9800),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'İlk Hikayeni Başlat',
              style: GoogleFonts.outfit(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Dünyanı yarat, karakterlerine hayat ver ve binlerce okura ulaş.',
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                fontSize: 13.5,
                color: isDark ? Colors.white60 : Colors.black54,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 22),
            ElevatedButton.icon(
              onPressed: _openCreateStoryScreen,
              icon: const Icon(Icons.create_rounded, size: 18),
              label: Text(
                'Yeni Bir Eser Yarat',
                style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF9800),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
            ),
          ],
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
