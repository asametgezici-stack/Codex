import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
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
  String _selectedFormat = 'all'; // all, text, interactive, audio
  String _selectedFilter = 'all'; // all, ongoing, draft, scheduled, completed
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
        final bool wasScheduled =
            !isPublished && storyData['isScheduled'] == true;
        final rawScheduled = storyData['scheduledPublishAt'];
        DateTime? scheduledDt;
        if (rawScheduled is DateTime) {
          scheduledDt = rawScheduled;
        } else if (rawScheduled is Timestamp) {
          scheduledDt = rawScheduled.toDate();
        }
        String scheduledLabel = '';
        if (scheduledDt != null) {
          final d = scheduledDt.day.toString().padLeft(2, '0');
          final m = scheduledDt.month.toString().padLeft(2, '0');
          final h = scheduledDt.hour.toString().padLeft(2, '0');
          final min = scheduledDt.minute.toString().padLeft(2, '0');
          scheduledLabel = '$d.$m.${scheduledDt.year} $h:$min';
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isPublished
                  ? l10n.success
                  : (wasScheduled
                      ? l10n.studioScheduleSavedMsg(scheduledLabel)
                      : l10n.draftSaved),
            ),
            backgroundColor: wasScheduled ? const Color(0xFFD97706) : Colors.green,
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
            onTapStories: () => setState(() {
              _selectedFormat = 'all';
              _selectedFilter = 'all';
            }),
          ),
        ),

        // 3. Pending Co-Author Invites Banner (Accept / Decline)
        SliverToBoxAdapter(
          child: _buildPendingCoAuthorInvitesBanner(context),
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
                              label: folioUpper(context, l10n.author),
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

  bool _isStoryAudio(Map<String, dynamic> d) {
    return d['hasAudio'] == true ||
        d['isAudioStory'] == true ||
        d['storyFormat'] == 'audio' ||
        (d['podcast'] is Map && d['podcast']['isEnabled'] == true);
  }

  bool _isStoryScheduled(Map<String, dynamic> d) {
    if (d['isPublished'] == true) return false;
    return d['isScheduled'] == true || d['scheduledPublishAt'] != null;
  }

  bool _matchesFormat(Map<String, dynamic> d, String fmt) {
    if (fmt == 'all') return true;
    if (fmt == 'interactive') return d['storyFormat'] == 'interactive';
    if (fmt == 'audio') return _isStoryAudio(d);
    return d['storyFormat'] != 'interactive' && !_isStoryAudio(d);
  }

  Widget _buildPendingCoAuthorInvitesBanner(BuildContext context) {
    final uid = currentUserId;
    if (uid == null || uid.isEmpty) return const SizedBox.shrink();
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('coauthor_invites')
          .where('inviteeId', isEqualTo: uid)
          .snapshots(),
      builder: (context, snap) {
        final pending = (snap.data?.docs ?? []).where((d) {
          final m = d.data() as Map<String, dynamic>?;
          return m != null && m['status'] == 'pending';
        }).toList();
        if (pending.isEmpty) return const SizedBox.shrink();

        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
          child: FolioBentoCard(
            padding: const EdgeInsets.all(14),
            borderColor: const Color(0xFF2563EB).withValues(alpha: 0.45),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    FolioMonoBadge(
                      icon: Icons.people_alt_rounded,
                      label: l10n.coAuthorPendingInvitesCount(pending.length),
                      backgroundColor: const Color(0xFF2563EB),
                      textColor: Colors.white,
                      borderColor: const Color(0xFF2563EB),
                      fontSize: 9.5,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ...pending.map((doc) {
                  final data = doc.data() as Map<String, dynamic>;
                  final title = (data['storyTitle'] ?? l10n.untitled).toString();
                  final inviter = (data['inviterName'] ?? l10n.author).toString();
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: t.surfaceElevated,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: t.borderSubtle),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  title,
                                  style: FolioTypography.display(
                                    fontSize: 14,
                                    color: t.inkPrimary,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  l10n.coAuthorInvitedYouShort(inviter),
                                  style: FolioTypography.body(
                                    fontSize: 12,
                                    color: t.inkSecondary,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          FolioTactileButton(
                            label: l10n.coAuthorAcceptBtn,
                            height: 34,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            variant: FolioButtonVariant.primaryCoral,
                            onPressed: () async {
                              try {
                                await FirebaseFunctions.instanceFor(
                                        region: 'us-central1')
                                    .httpsCallable('respondToCoAuthorInvite')
                                    .call({'inviteId': doc.id, 'accept': true});
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        l10n.coAuthorJoinedStory(title),
                                      ),
                                      backgroundColor: const Color(0xFF0F766E),
                                    ),
                                  );
                                }
                              } catch (e) {
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text(e.toString())),
                                  );
                                }
                              }
                            },
                          ),
                          const SizedBox(width: 6),
                          FolioIconButton(
                            icon: Icons.close_rounded,
                            size: 34,
                            onPressed: () async {
                              try {
                                await FirebaseFunctions.instanceFor(
                                        region: 'us-central1')
                                    .httpsCallable('respondToCoAuthorInvite')
                                    .call({'inviteId': doc.id, 'accept': false});
                              } catch (_) {}
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        );
      },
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
          // Server confirmed 0 stories — clear stale cache instead of showing deleted ghost stories
          if (snapshot.hasData && _hasCachedStories) {
            _cachedStories = [];
            _hasCachedStories = false;
            HiveCacheService.delete('${HiveCacheService.keyAuthorStories}$currentUserId');
          }
          return SliverFillRemaining(
            hasScrollBody: false,
            child: _buildCreativeEmptyState(context, l10n),
          );
        } else {
          final docs = snapshot.data!.docs;
          _cacheStories(docs);
          storiesData = docs.map((d) {
            final data = d.data() as Map<String, dynamic>;
            data['id'] = d.id;
            return data;
          }).toList();
        }

        // Calculate dynamic format counts
        final allFormatCount = storiesData.length;
        final textFormatCount =
            storiesData.where((d) => _matchesFormat(d, 'text')).length;
        final interactiveFormatCount =
            storiesData.where((d) => _matchesFormat(d, 'interactive')).length;
        final audioFormatCount =
            storiesData.where((d) => _matchesFormat(d, 'audio')).length;

        final storiesInFormat =
            storiesData.where((d) => _matchesFormat(d, _selectedFormat)).toList();

        // Calculate dynamic status counts inside selected format
        final totalCount = storiesInFormat.length;
        final ongoingCount = storiesInFormat
            .where((d) => d['isCompleted'] != true && d['isPublished'] == true)
            .length;
        final completedCount = storiesInFormat
            .where((d) => d['isCompleted'] == true && d['isPublished'] == true)
            .length;
        final scheduledCount =
            storiesInFormat.where((d) => _isStoryScheduled(d)).length;
        final draftCount = storiesInFormat
            .where((d) => d['isPublished'] != true && !_isStoryScheduled(d))
            .length;

        // Find last draft for quick resume card
        Map<String, dynamic>? lastDraft;
        try {
          lastDraft = storiesData.firstWhere((d) => d['isPublished'] != true);
        } catch (_) {
          lastDraft = null;
        }

        // Filter stories by status inside format
        var filteredStories = storiesInFormat;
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
        } else if (_selectedFilter == 'scheduled') {
          filteredStories =
              filteredStories.where((data) => _isStoryScheduled(data)).toList();
        } else if (_selectedFilter == 'draft') {
          filteredStories = filteredStories
              .where((data) =>
                  data['isPublished'] != true && !_isStoryScheduled(data))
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
                    const SizedBox(height: 10),
                    _buildFormatSwitcherRow(
                      context: context,
                      l10n: l10n,
                      allCount: allFormatCount,
                      textCount: textFormatCount,
                      interactiveCount: interactiveFormatCount,
                      audioCount: audioFormatCount,
                    ),
                    const SizedBox(height: 8),
                    _buildFilterTabsWithSort(
                      context: context,
                      l10n: l10n,
                      totalCount: totalCount,
                      ongoingCount: ongoingCount,
                      completedCount: completedCount,
                      draftCount: draftCount,
                      scheduledCount: scheduledCount,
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
                      AppLocalizations.of(context)!.writeContinueWriting,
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

  // ─── 6. Format Category Switcher + Status Filter Tabs ─────────────
  Widget _buildFormatSwitcherRow({
    required BuildContext context,
    required AppLocalizations l10n,
    required int allCount,
    required int textCount,
    required int interactiveCount,
    required int audioCount,
  }) {
    final t = context.folio;
    final items = [
      ('all', l10n.all, Icons.layers_rounded, allCount),
      ('text', l10n.studioFormatTextStories, Icons.menu_book_rounded, textCount),
      (
        'interactive',
        l10n.studioFormatInteractiveStories,
        Icons.account_tree_rounded,
        interactiveCount
      ),
      (
        'audio',
        l10n.studioFormatAudioStories,
        Icons.headphones_rounded,
        audioCount
      ),
    ];

    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, idx) {
          final item = items[idx];
          final active = _selectedFormat == item.$1;
          return GestureDetector(
            onTap: () => setState(() => _selectedFormat = item.$1),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: active ? t.signalCoral : t.surfaceCard,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: active ? t.signalCoral : t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    item.$3,
                    size: 14.5,
                    color: active ? Colors.white : t.signalCoral,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    item.$2,
                    style: FolioTypography.body(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: active ? Colors.white : t.inkPrimary,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 5.5, vertical: 1.5),
                    decoration: BoxDecoration(
                      color: active
                          ? Colors.white.withValues(alpha: 0.22)
                          : t.surfaceElevated,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      '${item.$4}',
                      style: FolioTypography.mono(
                        fontSize: 10,
                        color: active ? Colors.white : t.inkSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFilterTabsWithSort({
    required BuildContext context,
    required AppLocalizations l10n,
    required int totalCount,
    required int ongoingCount,
    required int completedCount,
    required int draftCount,
    required int scheduledCount,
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
                _buildTabItem(context, l10n.draft, 'draft', draftCount),
                _buildTabItem(
                  context,
                  l10n.studioTabScheduled,
                  'scheduled',
                  scheduledCount,
                ),
                _buildTabItem(
                    context, l10n.completed, 'completed', completedCount),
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
              Text(l10n.writeSortLastUpdated,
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
              Text(l10n.enCokOkunan,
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
              Text(l10n.enCokBegenilen,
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
              Text(l10n.writeSortTitleAZ,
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
                AppLocalizations.of(context)!.writeEmptyStartTitle,
                style: FolioTypography.display(
                  fontSize: 20,
                  color: t.inkPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                AppLocalizations.of(context)!.writeEmptyStartDesc,
                textAlign: TextAlign.center,
                style: FolioTypography.body(
                  fontSize: 13.5,
                  color: t.inkSecondary,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 22),
              FolioTactileButton(
                label: AppLocalizations.of(context)!.writeCreateNewWorkBtn,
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
