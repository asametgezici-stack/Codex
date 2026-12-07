import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../screens/public_profile_screen.dart';
import '../../../screens/story_detail_screen.dart';
import '../../author_avatar.dart';

class AdminStatsTab extends StatefulWidget {
  const AdminStatsTab({super.key});

  @override
  State<AdminStatsTab> createState() => _AdminStatsTabState();
}

class _AdminStatsTabState extends State<AdminStatsTab> with SingleTickerProviderStateMixin {
  AppLocalizations get l10n => AppLocalizations.of(context)!;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  bool _isLoading = true;
  bool _isRefreshing = false;

  late TabController _tabController;

  // Global KPIs (100% Real Firestore Server Data)
  int totalUsers = 0;
  int totalStories = 0;
  int totalReads = 0;
  int totalLikes = 0;
  int totalComments = 0;
  int totalChapters = 0;
  int totalDiscussions = 0;
  int totalCodys = 0;
  double averageReadingTimeMinutes = 0.0;

  // Distributions
  Map<String, int> languageCounts = {};
  Map<String, int> categoryCounts = {};
  Map<String, int> genderCounts = {};
  Map<String, int> ageGroupCounts = {};
  Map<String, int> countryCounts = {};
  Map<String, int> cityCounts = {};
  int completedProfilesCount = 0;
  double averageUserAge = 0.0;

  // Top Lists
  List<Map<String, dynamic>> topActiveUsers = [];
  List<DocumentSnapshot> topReadStories = [];
  List<DocumentSnapshot> topLikedStories = [];
  List<DocumentSnapshot> topCommentedStories = [];
  List<DocumentSnapshot> topFollowedUsers = [];
  List<Map<String, dynamic>> topLikedUsers = [];
  List<Map<String, dynamic>> topCommentedUsers = [];
  List<Map<String, dynamic>> recentUsers = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
    _fetchStats();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _fetchStats() async {
    if (!mounted) return;
    setState(() => _isRefreshing = true);

    try {
      // 1. Fetch Aggregated Counts
      final usersSnap = await _firestore.collection('users').get(const GetOptions(source: Source.server));
      final storiesSnap = await _firestore.collection('stories').get(const GetOptions(source: Source.server));

      // Optional fast counts for discussions and codys
      int discCount = 0;
      int codyCount = 0;
      try {
        final discSnap = await _firestore.collection('discussions').count().get();
        discCount = discSnap.count ?? 0;
      } catch (_) {}
      try {
        final codySnap = await _firestore.collection('story_teasers').count().get();
        codyCount = codySnap.count ?? 0;
      } catch (_) {}

      totalUsers = usersSnap.docs.length;
      totalStories = storiesSnap.docs.length;
      totalDiscussions = discCount;
      totalCodys = codyCount;

      // 2. Compute Story Stats & Category Distribution
      int reads = 0;
      int likes = 0;
      int comments = 0;
      int chapters = 0;
      Map<String, int> catMap = {};
      Map<String, Map<String, dynamic>> authorAgg = {};

      for (var doc in storiesSnap.docs) {
        final data = doc.data();
        final stats = data['stats'] as Map<String, dynamic>? ?? {};
        int v = (stats['views'] as num? ?? 0).toInt();
        int l = (stats['likes'] as num? ?? 0).toInt();
        int c = (stats['comments'] as num? ?? 0).toInt();
        int ch = (stats['chapters'] as num? ?? 0).toInt();

        reads += v;
        likes += l;
        comments += c;
        chapters += ch;

        // Category breakdown
        String cat = (data['category'] ?? data['genre'] ?? 'Diğer').toString().trim();
        if (cat.isEmpty || cat == 'null') cat = 'Genel';
        catMap[cat] = (catMap[cat] ?? 0) + 1;

        // Author Aggregation
        final String? authorId = data['authorId'];
        if (authorId != null && authorId.isNotEmpty) {
          if (!authorAgg.containsKey(authorId)) {
            authorAgg[authorId] = {
              'uid': authorId,
              'name': data['authorName'] ?? (mounted ? AppLocalizations.of(context)?.unknownAuthorFallback : null) ?? '',
              'storiesCount': 0,
              'likes': 0,
              'comments': 0,
              'views': 0,
            };
          }
          authorAgg[authorId]!['storiesCount'] = (authorAgg[authorId]!['storiesCount'] as int) + 1;
          authorAgg[authorId]!['likes'] = (authorAgg[authorId]!['likes'] as int) + l;
          authorAgg[authorId]!['comments'] = (authorAgg[authorId]!['comments'] as int) + c;
          authorAgg[authorId]!['views'] = (authorAgg[authorId]!['views'] as int) + v;
        }
      }

      totalReads = reads;
      totalLikes = likes;
      totalComments = comments;
      totalChapters = chapters;
      categoryCounts = catMap;

      // 3. User Demographics, Languages, Activity
      Map<String, int> langMap = {};
      Map<String, int> gMap = {};
      Map<String, int> aMap = {};
      Map<String, int> cMap = {};
      Map<String, int> cityMap = {};
      double totalReadMinutes = 0;
      int readMinutesUsersCount = 0;
      int compProfiles = 0;
      double totalAgeSum = 0;
      int validAgeUsersCount = 0;
      List<Map<String, dynamic>> activeUsersList = [];
      List<Map<String, dynamic>> allUsersParsed = [];

      for (var doc in usersSnap.docs) {
        final data = doc.data();

        // Profil tamamlama kontrolü
        final rawUName = data['username']?.toString().trim() ?? '';
        final rawN = data['name']?.toString().trim() ?? '';
        final rawG = data['gender']?.toString().trim() ?? '';
        final rawB = data['birthDate']?.toString().trim() ?? '';
        final rawL = (data['location'] ?? data['city'])?.toString().trim() ?? '';

        final bool hasValidUName = rawUName.isNotEmpty && !rawUName.contains('user_') && rawUName != '@okur' && rawUName != '@new_user';
        final bool hasValidN = rawN.isNotEmpty && rawN.toLowerCase() != 'user' && !rawN.startsWith('user_') && rawN != 'Okur' && rawN != 'Codex Üyesi';
        final bool hasValidG = rawG.isNotEmpty && rawG != 'null' && rawG != 'Belirtilmemiş';
        final bool hasValidB = rawB.isNotEmpty && rawB != 'null';
        final bool hasValidL = rawL.isNotEmpty && rawL != 'null' && rawL != 'Dünya' && rawL != 'World';

        if (data['isProfileSetupDone'] == true || (hasValidUName && hasValidN && hasValidG && hasValidB && hasValidL)) {
          compProfiles++;
        }

        // Language
        String lang = (data['deviceLanguage'] ?? data['language'] ?? 'tr').toString().trim().toLowerCase();
        if (lang.isEmpty || lang == 'null' || lang == 'other') lang = 'tr';
        langMap[lang] = (langMap[lang] ?? 0) + 1;

        // Gender (KVKK anonymized)
        String gender = (data['gender'] ?? 'Belirtilmemiş').toString().trim();
        if (gender.isEmpty || gender == 'null') gender = 'Belirtilmemiş';
        gMap[gender] = (gMap[gender] ?? 0) + 1;

        // Age & Age Group (KVKK grouped)
        int? userAge;
        if (data['age'] != null && data['age'] is num && (data['age'] as num) >= 10 && (data['age'] as num) <= 120) {
          userAge = (data['age'] as num).toInt();
        } else if (rawB.isNotEmpty) {
          try {
            final birthDate = DateTime.parse(rawB);
            final now = DateTime.now();
            int age = now.year - birthDate.year;
            if (now.month < birthDate.month || (now.month == birthDate.month && now.day < birthDate.day)) {
              age--;
            }
            if (age >= 10 && age <= 120) {
              userAge = age;
            }
          } catch (_) {}
        }

        if (userAge != null) {
          totalAgeSum += userAge;
          validAgeUsersCount++;
          String group;
          if (userAge < 18) {
            group = '13 - 17 Yaş';
          } else if (userAge <= 24) {
            group = '18 - 24 Yaş';
          } else if (userAge <= 34) {
            group = '25 - 34 Yaş';
          } else if (userAge <= 44) {
            group = '35 - 44 Yaş';
          } else {
            group = '45+ Yaş';
          }
          aMap[group] = (aMap[group] ?? 0) + 1;
        } else {
          aMap['Belirtilmemiş'] = (aMap['Belirtilmemiş'] ?? 0) + 1;
        }

        // Location & Country
        String rawLoc = (data['location'] ?? '').toString().trim();
        String country = (data['country'] ?? data['countryCode'] ?? '').toString().trim();
        if (country.isEmpty || country == 'null' || country == 'Dünya' || country == 'World') {
          if (rawLoc.isNotEmpty && rawLoc != 'Dünya' && rawLoc != 'World') {
            if (rawLoc.contains(',')) {
              country = rawLoc.split(',').last.trim();
            } else {
              country = rawLoc;
            }
          }
        }
        if (country.isEmpty || country == 'null' || country == 'Dünya' || country == 'World') {
          country = 'Belirtilmemiş';
        }
        cMap[country] = (cMap[country] ?? 0) + 1;

        // City
        String rawCity = (data['city'] ?? '').toString().trim();
        if (rawCity.isEmpty || rawCity == 'null' || rawCity == 'Dünya' || rawCity == 'World') {
          if (rawLoc.isNotEmpty && rawLoc != 'null' && rawLoc != 'Dünya' && rawLoc != 'World') {
            if (rawLoc.contains(',')) {
              rawCity = rawLoc.split(',').first.trim();
            } else {
              rawCity = rawLoc;
            }
          }
        }
        if (rawCity.isEmpty || rawCity == 'null' || rawCity == 'Dünya' || rawCity == 'World') {
          rawCity = 'Belirtilmemiş';
        }
        cityMap[rawCity] = (cityMap[rawCity] ?? 0) + 1;

        // Reading Time & XP
        final stats = data['stats'] as Map<String, dynamic>? ?? {};
        int readingTime = (stats['total_read_minutes'] ?? data['total_read_minutes'] ?? 0).toInt();
        int xp = (data['xp'] ?? data['userXp'] ?? stats['xp'] ?? 0).toInt();
        int streak = (data['streak'] ?? data['currentStreak'] ?? 0).toInt();
        int followers = (stats['followers'] ?? data['followers'] ?? 0).toInt();

        if (readingTime > 0) {
          totalReadMinutes += readingTime;
          readMinutesUsersCount++;
        }

        final parsedUser = {
          'uid': doc.id,
          'name': data['name'] ?? data['displayName'] ?? data['fullName'] ?? 'Codex Üyesi',
          'username': data['username'] ?? '',
          'profilePic': data['profilePic'] ?? data['photoURL'],
          'readingTime': readingTime,
          'xp': xp,
          'streak': streak,
          'followers': followers,
          'createdAt': data['createdAt'],
          'bio': data['bio'] ?? '',
        };

        allUsersParsed.add(parsedUser);
        activeUsersList.add(parsedUser);
      }

      languageCounts = langMap;
      genderCounts = gMap;
      ageGroupCounts = aMap;
      countryCounts = cMap;
      cityCounts = cityMap;
      completedProfilesCount = compProfiles;
      averageUserAge = validAgeUsersCount > 0 ? (totalAgeSum / validAgeUsersCount) : 0.0;
      averageReadingTimeMinutes = readMinutesUsersCount > 0 ? (totalReadMinutes / readMinutesUsersCount) : 0.0;

      // Sort Top Active Users
      activeUsersList.sort((a, b) {
        int comp = (b['readingTime'] as int).compareTo(a['readingTime'] as int);
        if (comp != 0) return comp;
        return (b['xp'] as int).compareTo(a['xp'] as int);
      });
      topActiveUsers = activeUsersList.take(20).toList();

      // Recent Registrations
      allUsersParsed.sort((a, b) {
        final aTime = a['createdAt'];
        final bTime = b['createdAt'];
        if (aTime == null && bTime == null) return 0;
        if (aTime == null) return 1;
        if (bTime == null) return -1;
        if (aTime is Timestamp && bTime is Timestamp) {
          return bTime.compareTo(aTime);
        }
        return 0;
      });
      recentUsers = allUsersParsed.take(15).toList();

      // 4. Fetch Top Stories via Queries
      final readSnap = await _firestore.collection('stories').orderBy('stats.views', descending: true).limit(15).get();
      topReadStories = readSnap.docs;

      final likeSnap = await _firestore.collection('stories').orderBy('stats.likes', descending: true).limit(15).get();
      topLikedStories = likeSnap.docs;

      final commentSnap = await _firestore.collection('stories').orderBy('stats.comments', descending: true).limit(15).get();
      topCommentedStories = commentSnap.docs;

      final userSnap = await _firestore.collection('users').orderBy('stats.followers', descending: true).limit(15).get();
      topFollowedUsers = userSnap.docs;

      // Sort Top Authors by Likes & Comments
      var authorList = authorAgg.values.toList();
      var sortedByLikes = [...authorList]..sort((a, b) => (b['likes'] as int).compareTo(a['likes'] as int));
      var sortedByComments = [...authorList]..sort((a, b) => (b['comments'] as int).compareTo(a['comments'] as int));

      List<String> topIds = {
        ...sortedByLikes.take(15).map((e) => e['uid'] as String),
        ...sortedByComments.take(15).map((e) => e['uid'] as String),
      }.toList();

      Map<String, Map<String, dynamic>> userDetails = {};
      if (topIds.isNotEmpty) {
        for (var i = 0; i < topIds.length; i += 10) {
          var chunk = topIds.sublist(i, i + 10 > topIds.length ? topIds.length : i + 10);
          final uSnap = await _firestore.collection('users').where(FieldPath.documentId, whereIn: chunk).get();
          for (var d in uSnap.docs) {
            userDetails[d.id] = d.data();
          }
        }
      }

      topLikedUsers = sortedByLikes.take(15).map((a) {
        final details = userDetails[a['uid']] ?? {};
        return {
          ...a,
          'profilePic': details['profilePic'] ?? details['photoURL'],
          'username': details['username'],
          'name': details['name'] ?? details['displayName'] ?? a['name'],
        };
      }).toList();

      topCommentedUsers = sortedByComments.take(15).map((a) {
        final details = userDetails[a['uid']] ?? {};
        return {
          ...a,
          'profilePic': details['profilePic'] ?? details['photoURL'],
          'username': details['username'],
          'name': details['name'] ?? details['displayName'] ?? a['name'],
        };
      }).toList();

    } catch (e) {
      debugPrint("Admin Stats Error: $e");
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _isRefreshing = false;
        });
      }
    }
  }

  void _navigateToUserProfile(String userId) {
    if (userId.isEmpty) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PublicProfileScreen(userId: userId),
      ),
    );
  }

  void _navigateToStory(String storyId, String title, String cover) {
    if (storyId.isEmpty) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => StoryDetailScreen(
          storyId: storyId,
          storyTitle: title,
          imageUrl: cover,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgDark = const Color(0xFF0C0F17);

    if (_isLoading) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(color: Colors.orange),
            const SizedBox(height: 16),
            Text(
              l10n.adminStatsLoadingRealtime,
              style: TextStyle(color: isDark ? Colors.white70 : Colors.black54),
            ),
          ],
        ),
      );
    }

    return Container(
      color: isDark ? bgDark : const Color(0xFFF8F9FC),
      child: Column(
        children: [
          // Top Header with Refresh & KVKK Status
          _buildTopBanner(isDark),

          // Sub-Tab Navigation Bar
          Container(
            color: isDark ? const Color(0xFF131826) : Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              indicatorColor: Colors.orange,
              indicatorWeight: 3,
              labelColor: Colors.orange,
              unselectedLabelColor: isDark ? Colors.white60 : Colors.black54,
              labelStyle: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 13),
              tabs: [
                Tab(icon: const Icon(Icons.dashboard_rounded, size: 18), text: l10n.webAdminStatsOverview),
                Tab(icon: const Icon(Icons.people_alt_rounded, size: 18), text: l10n.adminStatsTabLeaders),
                Tab(icon: const Icon(Icons.auto_stories_rounded, size: 18), text: l10n.adminStatsTabPopularStories),
                Tab(icon: const Icon(Icons.category_rounded, size: 18), text: l10n.adminStatsTabGenresLangs),
                Tab(icon: const Icon(Icons.public_rounded, size: 18), text: l10n.adminStatsTabDemographics),
                Tab(icon: const Icon(Icons.security_rounded, size: 18), text: l10n.adminStatsTabPrivacy),
              ],
            ),
          ),

          // Tab Content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildOverviewTab(isDark),
                _buildLeadersTab(isDark),
                _buildStoriesTab(isDark),
                _buildCategoriesAndLanguagesTab(isDark),
                _buildDemographicsTab(isDark),
                _buildKvkkTab(isDark),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBanner(bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF101420) : Colors.white,
        border: Border(
          bottom: BorderSide(color: isDark ? Colors.white10 : Colors.black12),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.orange.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.query_stats_rounded, color: Colors.orange, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.adminStatsBannerTitle,
                  style: GoogleFonts.outfit(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                Text(
                  l10n.adminStatsBannerSubtitle,
                  style: TextStyle(
                    fontSize: 11,
                    color: isDark ? Colors.white38 : Colors.black45,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: _isRefreshing
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.orange),
                  )
                : Icon(Icons.refresh_rounded, color: isDark ? Colors.white70 : Colors.black87),
            tooltip: l10n.adminRefreshDataTooltip,
            onPressed: _isRefreshing ? null : _fetchStats,
          ),
        ],
      ),
    );
  }

  // TAB 1: GENEL BAKIŞ (OVERVIEW)
  Widget _buildOverviewTab(bool isDark) {
    final nf = NumberFormat.compact();

    return RefreshIndicator(
      onRefresh: _fetchStats,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // KPI Metric Grid
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 700;
              final crossAxisCount = isWide ? 4 : 2;
              final childAspectRatio = isWide ? 1.6 : 1.35;

              return GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: childAspectRatio,
                children: [
                  _buildKpiCard(
                    title: l10n.adminStatsTotalUsersUpper,
                    value: totalUsers.toString(),
                    subtitle: l10n.adminStatsRegisteredProfiles,
                    icon: Icons.people_alt_rounded,
                    gradient: const [Color(0xFF3A88E9), Color(0xFF0052CC)],
                    isDark: isDark,
                  ),
                  _buildKpiCard(
                    title: l10n.adminStatsTotalStoriesUpper,
                    value: totalStories.toString(),
                    subtitle: l10n.adminStatsPublishedWorks,
                    icon: Icons.menu_book_rounded,
                    gradient: const [Color(0xFFFF9E00), Color(0xFFFF5400)],
                    isDark: isDark,
                  ),
                  _buildKpiCard(
                    title: l10n.toplamOkunma1,
                    value: nf.format(totalReads),
                    subtitle: l10n.adminStatsChapterViews,
                    icon: Icons.visibility_rounded,
                    gradient: const [Color(0xFF00C853), Color(0xFF1B5E20)],
                    isDark: isDark,
                  ),
                  _buildKpiCard(
                    title: l10n.totalLikes,
                    value: nf.format(totalLikes),
                    subtitle: l10n.adminStatsReaderReactions,
                    icon: Icons.favorite_rounded,
                    gradient: const [Color(0xFFFF1744), Color(0xFFB71C1C)],
                    isDark: isDark,
                  ),
                  _buildKpiCard(
                    title: l10n.adminStatsWrittenChaptersUpper,
                    value: totalChapters.toString(),
                    subtitle: l10n.adminStatsStoryChapters,
                    icon: Icons.article_rounded,
                    gradient: const [Color(0xFF8E24AA), Color(0xFF4A148C)],
                    isDark: isDark,
                  ),
                  _buildKpiCard(
                    title: l10n.adminStatsCommentsUpper,
                    value: totalComments.toString(),
                    subtitle: l10n.adminStatsReaderComments,
                    icon: Icons.chat_bubble_rounded,
                    gradient: const [Color(0xFF00ACC1), Color(0xFF006064)],
                    isDark: isDark,
                  ),
                  _buildKpiCard(
                    title: l10n.adminStatsThreadsUpper,
                    value: totalDiscussions.toString(),
                    subtitle: l10n.adminStatsCommunityPosts,
                    icon: Icons.forum_rounded,
                    gradient: const [Color(0xFFFF6D00), Color(0xFFDD2C00)],
                    isDark: isDark,
                  ),
                  _buildKpiCard(
                    title: l10n.adminStatsCodysUpper,
                    value: totalCodys.toString(),
                    subtitle: l10n.adminStatsVerticalPromos,
                    icon: Icons.video_library_rounded,
                    gradient: const [Color(0xFFD500F9), Color(0xFF651FFF)],
                    isDark: isDark,
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),

          // Average Reading Time Highlight
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF141A28) : Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.orange.withValues(alpha: 0.25)),
              boxShadow: [
                BoxShadow(
                  color: Colors.orange.withValues(alpha: 0.05),
                  blurRadius: 15,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.orange.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.timer_rounded, color: Colors.orange, size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.adminStatsAvgReadPerUserUpper,
                        style: GoogleFonts.outfit(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1,
                          color: isDark ? Colors.white60 : Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.adminStatsMinsPerUser(averageReadingTimeMinutes.toStringAsFixed(1)),
                        style: GoogleFonts.outfit(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Colors.orange,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Recent Joiners Card
          _buildRecentUsersSection(isDark),
        ],
      ),
    );
  }

  Widget _buildKpiCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required List<Color> gradient,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF141926) : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.06)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: GoogleFonts.outfit(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                  color: isDark ? Colors.white54 : Colors.black54,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: gradient),
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: gradient.first.withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(icon, color: Colors.white, size: 16),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: GoogleFonts.outfit(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 11,
                  color: isDark ? Colors.white38 : Colors.black45,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // TAB 2: LİDER ÜYELER & YAZARLAR (LEADERS & AUTHORS)
  Widget _buildLeadersTab(bool isDark) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildSectionHeader(l10n.adminStatsTopReadersHeader, isDark),
        const SizedBox(height: 12),
        _buildInteractiveUserGrid(
          users: topActiveUsers,
          statLabel: l10n.okumaStat,
          getStatString: (u) => l10n.adminStatsActiveUserStat('${u['readingTime'] ?? 0}', '${u['xp'] ?? 0}'),
          icon: Icons.timer_rounded,
          iconColor: Colors.amber,
          isDark: isDark,
        ),
        const SizedBox(height: 32),

        _buildSectionHeader(l10n.adminStatsTopFollowedHeader, isDark),
        const SizedBox(height: 12),
        _buildInteractiveUserGrid(
          users: topFollowedUsers.map((e) {
            final d = e.data() as Map<String, dynamic>;
            return {
              'uid': e.id,
              'name': d['name'] ?? d['displayName'] ?? l10n.codexAuthor,
              'username': d['username'] ?? '',
              'profilePic': d['profilePic'] ?? d['photoURL'],
              'followers': d['stats']?['followers'] ?? d['followers'] ?? 0,
            };
          }).toList(),
          statLabel: l10n.writerFollowers,
          getStatString: (u) => l10n.adminStatsFollowersCountFmt(NumberFormat.compact().format(u['followers'] ?? 0)),
          icon: Icons.people_outline_rounded,
          iconColor: Colors.blue,
          isDark: isDark,
        ),
        const SizedBox(height: 32),

        _buildSectionHeader(l10n.adminStatsTopLikedWritersHeader, isDark),
        const SizedBox(height: 12),
        _buildInteractiveUserGrid(
          users: topLikedUsers,
          statLabel: l10n.begeniStat,
          getStatString: (u) => l10n.adminStatsLikesBooksFmt(NumberFormat.compact().format(u['likes'] ?? 0), '${u['storiesCount'] ?? 0}'),
          icon: Icons.favorite_rounded,
          iconColor: Colors.red,
          isDark: isDark,
        ),
        const SizedBox(height: 32),

        _buildSectionHeader(l10n.adminStatsTopCommentedWritersHeader, isDark),
        const SizedBox(height: 12),
        _buildInteractiveUserGrid(
          users: topCommentedUsers,
          statLabel: l10n.yorumStat,
          getStatString: (u) => l10n.adminStatsCommentsCountFmt(NumberFormat.compact().format(u['comments'] ?? 0)),
          icon: Icons.chat_bubble_outline_rounded,
          iconColor: Colors.teal,
          isDark: isDark,
        ),
      ],
    );
  }

  // TAB 3: POPÜLER HİKAYELER (TOP STORIES)
  Widget _buildStoriesTab(bool isDark) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildSectionHeader(l10n.adminStatsTopReadStoriesHeader, isDark),
        const SizedBox(height: 12),
        _buildInteractiveStoryList(topReadStories, 'views', l10n.writerReads, Icons.visibility_rounded, Colors.green, isDark),
        const SizedBox(height: 32),

        _buildSectionHeader(l10n.adminStatsTopLikedStoriesHeader, isDark),
        const SizedBox(height: 12),
        _buildInteractiveStoryList(topLikedStories, 'likes', l10n.begeniStat, Icons.favorite_rounded, Colors.red, isDark),
        const SizedBox(height: 32),

        _buildSectionHeader(l10n.adminStatsTopCommentedStoriesHeader, isDark),
        const SizedBox(height: 12),
        _buildInteractiveStoryList(topCommentedStories, 'comments', l10n.yorumStat, Icons.chat_rounded, Colors.teal, isDark),
      ],
    );
  }

  // TAB 4: TÜRLER & DİLLER (CATEGORIES & LANGUAGES)
  Widget _buildCategoriesAndLanguagesTab(bool isDark) {
    final sortedCategories = categoryCounts.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    final sortedLanguages = languageCounts.entries.toList()..sort((a, b) => b.value.compareTo(a.value));

    int maxCat = sortedCategories.isEmpty ? 1 : sortedCategories.first.value;
    int maxLang = sortedLanguages.isEmpty ? 1 : sortedLanguages.first.value;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildSectionHeader(l10n.adminStatsCategoryDistHeader, isDark),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF141926) : Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
          ),
          child: Column(
            children: sortedCategories.map((entry) {
              final pct = totalStories > 0 ? (entry.value / totalStories * 100).toStringAsFixed(1) : '0';
              final progress = entry.value / (maxCat > 0 ? maxCat : 1);

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          entry.key,
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                        Text(
                          l10n.adminStatsStoriesPctFmt('${entry.value}', pct),
                          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.orange, fontSize: 13),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 8,
                        backgroundColor: isDark ? Colors.white10 : Colors.black12,
                        valueColor: const AlwaysStoppedAnimation<Color>(Colors.orange),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 32),

        _buildSectionHeader(l10n.adminStatsUserLangHeader, isDark),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF141926) : Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
          ),
          child: Column(
            children: sortedLanguages.map((entry) {
              final pct = totalUsers > 0 ? (entry.value / totalUsers * 100).toStringAsFixed(1) : '0';
              final progress = entry.value / (maxLang > 0 ? maxLang : 1);
              final langName = _formatLanguageName(entry.key);

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          langName,
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                        Text(
                          l10n.adminStatsUsersPctFmt('${entry.value}', pct),
                          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueAccent, fontSize: 13),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 8,
                        backgroundColor: isDark ? Colors.white10 : Colors.black12,
                        valueColor: const AlwaysStoppedAnimation<Color>(Colors.blueAccent),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  // TAB 5: DEMOGRAFİ & KONUM (DEMOGRAPHICS & LOCATION)
  Widget _buildDemographicsTab(bool isDark) {
    // En popüler şehri bul
    String topCity = 'Belirtilmemiş';
    final sortedCities = cityCounts.entries.where((e) => e.key != 'Belirtilmemiş').toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    if (sortedCities.isNotEmpty) {
      topCity = sortedCities.first.key;
    }

    final int kCount = genderCounts['Kadın'] ?? 0;
    final int eCount = genderCounts['Erkek'] ?? 0;
    final completionPct = totalUsers > 0 ? ((completedProfilesCount / totalUsers) * 100).toStringAsFixed(0) : '0';

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        // 1. Demografi Özet KPI Kartları
        LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth > 700;
            final crossAxisCount = isWide ? 4 : 2;
            final childAspectRatio = isWide ? 1.6 : 1.35;

            return GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: childAspectRatio,
              children: [
                _buildKpiCard(
                  title: l10n.adminStatsAvgAgeUpper,
                  value: averageUserAge > 0 ? l10n.adminStatsAgeYearsValue(averageUserAge.toStringAsFixed(1)) : l10n.adminStatsCalculating,
                  subtitle: l10n.adminStatsDemoAvgSub,
                  icon: Icons.cake_rounded,
                  gradient: const [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
                  isDark: isDark,
                ),
                _buildKpiCard(
                  title: l10n.cinsiyetDagilimi,
                  value: l10n.adminStatsGenderRatioShort('$kCount', '$eCount'),
                  subtitle: l10n.adminStatsFemaleMaleSub,
                  icon: Icons.people_alt_rounded,
                  gradient: const [Color(0xFFFF416C), Color(0xFFFF4B2B)],
                  isDark: isDark,
                ),
                _buildKpiCard(
                  title: l10n.adminStatsTopLocationUpper,
                  value: topCity == 'Belirtilmemiş' ? l10n.notSpecified : topCity,
                  subtitle: l10n.adminStatsLeadingCitySub,
                  icon: Icons.location_city_rounded,
                  gradient: const [Color(0xFF11998E), Color(0xFF38EF7D)],
                  isDark: isDark,
                ),
                _buildKpiCard(
                  title: l10n.adminStatsFullProfileUpper,
                  value: '$completionPct%',
                  subtitle: l10n.adminStatsCompletedOfTotalFmt('$completedProfilesCount', '$totalUsers'),
                  icon: Icons.verified_user_rounded,
                  gradient: const [Color(0xFFF7971E), Color(0xFFFFD200)],
                  isDark: isDark,
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 28),

        _buildSectionHeader(l10n.adminStatsAgeDistHeader, isDark),
        const SizedBox(height: 12),
        _buildSimpleBarChart(ageGroupCounts, totalUsers, Colors.purpleAccent, isDark),
        const SizedBox(height: 32),

        _buildSectionHeader(l10n.adminStatsGenderDistHeader, isDark),
        const SizedBox(height: 12),
        _buildSimpleBarChart(genderCounts, totalUsers, Colors.pinkAccent, isDark),
        const SizedBox(height: 32),

        _buildSectionHeader(l10n.adminStatsCityDistHeader, isDark),
        const SizedBox(height: 12),
        _buildSimpleBarChart(cityCounts, totalUsers, Colors.tealAccent, isDark),
        const SizedBox(height: 32),

        _buildSectionHeader(l10n.ulkeDagilimi, isDark),
        const SizedBox(height: 12),
        _buildSimpleBarChart(countryCounts, totalUsers, Colors.blueAccent, isDark),
      ],
    );
  }

  // TAB 6: KVKK & GİZLİLİK (KVKK & COMPLIANCE)
  Widget _buildKvkkTab(bool isDark) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF141A28) : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.green.withValues(alpha: 0.3)),
            boxShadow: [
              BoxShadow(
                color: Colors.green.withValues(alpha: 0.05),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.green.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.verified_user_rounded, color: Colors.green, size: 30),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.adminStatsPrivacyHeading,
                          style: GoogleFonts.outfit(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.adminStatsPrivacySubheading,
                          style: const TextStyle(fontSize: 12, color: Colors.green, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Divider(),
              const SizedBox(height: 16),
              _buildKvkkPoint(
                icon: Icons.lock_outline_rounded,
                title: l10n.adminStatsPrivacy1Title,
                description: l10n.adminStatsPrivacy1Desc,
                isDark: isDark,
              ),
              _buildKvkkPoint(
                icon: Icons.pie_chart_outline_rounded,
                title: l10n.adminStatsPrivacy2Title,
                description: l10n.adminStatsPrivacy2Desc,
                isDark: isDark,
              ),
              _buildKvkkPoint(
                icon: Icons.account_circle_outlined,
                title: l10n.adminStatsPrivacy3Title,
                description: l10n.adminStatsPrivacy3Desc,
                isDark: isDark,
              ),
              _buildKvkkPoint(
                icon: Icons.shield_outlined,
                title: l10n.adminStatsPrivacy4Title,
                description: l10n.adminStatsPrivacy4Desc,
                isDark: isDark,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildKvkkPoint({
    required IconData icon,
    required String title,
    required String description,
    required bool isDark,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.green.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.green, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? Colors.white60 : Colors.black54,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // HELPER WIDGETS
  Widget _buildSectionHeader(String title, bool isDark) {
    return Text(
      title,
      style: GoogleFonts.outfit(
        fontSize: 15,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.1,
        color: isDark ? Colors.white : Colors.black87,
      ),
    );
  }

  Widget _buildInteractiveUserGrid({
    required List<Map<String, dynamic>> users,
    required String statLabel,
    required String Function(Map<String, dynamic>) getStatString,
    required IconData icon,
    required Color iconColor,
    required bool isDark,
  }) {
    if (users.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF141926) : Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: Text(l10n.adminStatsNoDataYet, style: TextStyle(color: isDark ? Colors.white54 : Colors.black54)),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 750;
        final crossAxisCount = isWide ? 2 : 1;

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: users.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: isWide ? 3.8 : 3.4,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            final user = users[index];
            final uid = user['uid'] as String? ?? '';
            final name = user['name'] as String? ?? l10n.adminStatsCodexUserFallback;
            final username = user['username'] as String? ?? '';
            final pic = user['profilePic'] as String?;
            final statStr = getStatString(user);

            return InkWell(
              onTap: () => _navigateToUserProfile(uid),
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF141926) : Colors.white,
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
                child: Row(
                  children: [
                    // Rank Badge
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: index < 3
                            ? Colors.orange.withValues(alpha: 0.2)
                            : (isDark ? Colors.white10 : Colors.black12),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '#${index + 1}',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: index < 3 ? Colors.orange : (isDark ? Colors.white60 : Colors.black54),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),

                    // Avatar
                    AuthorAvatar(
                      name: name,
                      imageUrl: pic ?? '',
                      radius: 20,
                    ),
                    const SizedBox(width: 12),

                    // Name & Username
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            name,
                            style: GoogleFonts.outfit(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: isDark ? Colors.white : Colors.black87,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          if (username.isNotEmpty)
                            Text(
                              '@$username',
                              style: TextStyle(
                                fontSize: 11,
                                color: isDark ? Colors.white38 : Colors.black45,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          const SizedBox(height: 2),
                          Row(
                            children: [
                              Icon(icon, size: 12, color: iconColor),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  statStr,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: iconColor,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // View Profile Action Chip
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            l10n.profiliGor,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white70 : Colors.black87,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(Icons.arrow_forward_ios_rounded, size: 10, color: isDark ? Colors.white54 : Colors.black54),
                        ],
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
  }

  Widget _buildInteractiveStoryList(
    List<DocumentSnapshot> stories,
    String statKey,
    String label,
    IconData icon,
    Color iconColor,
    bool isDark,
  ) {
    if (stories.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF141926) : Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: Text(l10n.adminStatsNoStoriesYet, style: TextStyle(color: isDark ? Colors.white54 : Colors.black54)),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF141926) : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
      ),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: stories.length,
        separatorBuilder: (context, index) => Divider(
          height: 1,
          color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.06),
        ),
        itemBuilder: (context, index) {
          final data = stories[index].data() as Map<String, dynamic>;
          final storyId = stories[index].id;
          final title = data['title'] ?? l10n.isimsizHikaye;
          final authorName = data['authorName'] ?? l10n.bilinmeyenYazar;
          final authorId = data['authorId'] ?? '';
          final coverUrl = data['coverUrl'] ?? data['imageUrl'] ?? '';
          final statValue = (data['stats']?[statKey] as num? ?? 0).toInt();

          return ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            leading: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '#${index + 1}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: index < 3 ? Colors.orange : (isDark ? Colors.white38 : Colors.black38),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(width: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: coverUrl.isNotEmpty
                      ? Image.network(
                          coverUrl,
                          width: 38,
                          height: 52,
                          fit: BoxFit.cover,
                          errorBuilder: (c, e, s) => Container(
                            width: 38,
                            height: 52,
                            color: Colors.orange.withValues(alpha: 0.2),
                            child: const Icon(Icons.book, size: 20, color: Colors.orange),
                          ),
                        )
                      : Container(
                          width: 38,
                          height: 52,
                          color: Colors.orange.withValues(alpha: 0.2),
                          child: const Icon(Icons.book, size: 20, color: Colors.orange),
                        ),
                ),
              ],
            ),
            title: Text(
              title,
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.w700,
                fontSize: 14,
                color: isDark ? Colors.white : Colors.black87,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: InkWell(
              onTap: authorId.isNotEmpty ? () => _navigateToUserProfile(authorId) : null,
              child: Text(
                l10n.adminStatsAuthorColon(authorName),
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.orange.shade400,
                  decoration: authorId.isNotEmpty ? TextDecoration.underline : TextDecoration.none,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: iconColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(icon, size: 14, color: iconColor),
                      const SizedBox(width: 6),
                      Text(
                        '${NumberFormat.compact().format(statValue)} $label',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: iconColor,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.open_in_new_rounded, size: 18),
                  tooltip: l10n.adminStatsOpenStoryTooltip,
                  color: isDark ? Colors.white60 : Colors.black54,
                  onPressed: () => _navigateToStory(storyId, title, coverUrl),
                ),
              ],
            ),
            onTap: () => _navigateToStory(storyId, title, coverUrl),
          );
        },
      ),
    );
  }

  Widget _buildRecentUsersSection(bool isDark) {
    if (recentUsers.isEmpty) return const SizedBox();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(l10n.adminStatsRecentMembersHeader, isDark),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF141926) : Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
          ),
          child: Column(
            children: recentUsers.map((user) {
              final uid = user['uid'] as String? ?? '';
              final name = user['name'] as String? ?? l10n.adminStatsNewMemberFallback;
              final username = user['username'] as String? ?? '';
              final pic = user['profilePic'] as String?;
              final createdAt = user['createdAt'];
              String joinedStr = l10n.newNotif;

              if (createdAt is Timestamp) {
                final date = createdAt.toDate();
                joinedStr = DateFormat('dd.MM.yyyy HH:mm').format(date);
              }

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: InkWell(
                  onTap: () => _navigateToUserProfile(uid),
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: const EdgeInsets.all(6),
                    child: Row(
                      children: [
                        AuthorAvatar(name: name, imageUrl: pic ?? '', radius: 18),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name,
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                  color: isDark ? Colors.white : Colors.black87,
                                ),
                              ),
                              if (username.isNotEmpty)
                                Text(
                                  '@$username',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: isDark ? Colors.white38 : Colors.black45,
                                  ),
                                ),
                            ],
                          ),
                        ),
                        Text(
                          joinedStr,
                          style: TextStyle(
                            fontSize: 11,
                            color: isDark ? Colors.white54 : Colors.black54,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(Icons.arrow_forward_ios_rounded, size: 12, color: isDark ? Colors.white38 : Colors.black38),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildSimpleBarChart(Map<String, int> dataMap, int total, Color color, bool isDark) {
    if (dataMap.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF141926) : Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: Text(l10n.noDataFound, style: TextStyle(color: isDark ? Colors.white54 : Colors.black54)),
        ),
      );
    }

    final sorted = dataMap.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    final maxVal = sorted.first.value;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF141926) : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
      ),
      child: Column(
        children: sorted.take(10).map((entry) {
          final pct = total > 0 ? (entry.value / total * 100).toStringAsFixed(1) : '0';
          final progress = entry.value / (maxVal > 0 ? maxVal : 1);

          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      entry.key,
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    Text(
                      l10n.adminStatsPctCount('${entry.value}', pct),
                      style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: isDark ? Colors.white10 : Colors.black12,
                    valueColor: AlwaysStoppedAnimation<Color>(color),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  String _formatLanguageName(String code) {
    switch (code.toLowerCase()) {
      case 'tr': return l10n.langNameTurkishCode;
      case 'en': return l10n.langNameEnglishCode;
      case 'de': return l10n.langNameGermanCode;
      case 'fr': return l10n.langNameFrenchCode;
      case 'es': return l10n.langNameSpanishCode;
      case 'it': return l10n.langNameItalianCode;
      case 'pt': return l10n.langNamePortugueseCode;
      case 'ru': return l10n.langNameRussianCode;
      case 'ar': return l10n.langNameArabicCode;
      case 'zh': return l10n.langNameChineseCode;
      case 'ja': return l10n.langNameJapaneseCode;
      case 'ko': return l10n.langNameKoreanCode;
      case 'hi': return l10n.langNameHindiCode;
      case 'az': return l10n.langNameAzerbaijaniCode;
      case 'uz': return l10n.langNameUzbekCode;
      case 'kk': return l10n.langNameKazakhCode;
      default: return '🌐 ${code.toUpperCase()}';
    }
  }
}
