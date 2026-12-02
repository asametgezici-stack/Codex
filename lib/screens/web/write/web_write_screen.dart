import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../../../services/story_service.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/common/codex_cached_image.dart';
import '../../../widgets/skeleton/skeleton_loaders.dart';
import '../dashboard/web_story_dashboard_screen.dart';
import '../../interactive_story_dashboard_screen.dart';
import '../create/web_create_story_modal.dart';
import '../codys/web_create_codys_screen.dart';
import '../story_detail/web_story_detail_screen.dart';
import '../widgets/web_footer.dart';
import '../../../utils/web_url_helper.dart';

class WebWriteScreen extends StatefulWidget {
  const WebWriteScreen({super.key});

  @override
  State<WebWriteScreen> createState() => _WebWriteScreenState();
}

class _WebWriteScreenState extends State<WebWriteScreen> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  String _currentTab = 'all'; // all, ongoing, completed, drafts, interactive, analytics
  String _searchQuery = "";
  String _sortBy = 'updatedAt'; // updatedAt, views, likes, title
  final TextEditingController _searchController = TextEditingController();

  String get currentUserId => FirebaseAuth.instance.currentUser?.uid ?? "";
  String get currentUserName => FirebaseAuth.instance.currentUser?.displayName ?? "Yazar";
  String? get currentUserPic => FirebaseAuth.instance.currentUser?.photoURL;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openStoryDashboard(String storyId, Map<String, dynamic> storyData, bool isPublished) {
      final l10n = AppLocalizations.of(context)!;
    final title = storyData['title'] ?? 'Hikaye';
    WebUrlHelper.setUrl('/manage-story?id=$storyId&title=${Uri.encodeComponent(title)}');
    WebUrlHelper.setTitle('$title - Yönet - Codex');

    if (storyData['storyFormat'] == 'interactive') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => InteractiveStoryDashboardScreen(
            storyData: storyData,
            isPublished: isPublished,
            storyId: storyId,
          ),
        ),
      ).then((_) {
        WebUrlHelper.setUrl('/write');
        WebUrlHelper.setTitle("${l10n.yazarlikStudyosuCodex}");
      });
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => WebStoryDashboardScreen(
            storyData: storyData,
            isPublished: isPublished,
            storyId: storyId,
          ),
        ),
      ).then((_) {
        WebUrlHelper.setUrl('/write');
        WebUrlHelper.setTitle("${l10n.yazarlikStudyosuCodex}");
      });
    }
  }

  void _openStoryDetail(String storyId, String storyTitle, String coverUrl) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => WebStoryDetailScreen(
          storyId: storyId,
          storyTitle: storyTitle,
          imageUrl: coverUrl,
        ),
      ),
    );
  }

  void _openCreateStoryModal() async {
    final newStoryData = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (context) => const WebCreateStoryModal(),
    );
    if (newStoryData != null) {
      _createStoryInFirestore(newStoryData, false);
    }
  }

  void _openCreateCodysScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const WebCreateCodysScreen(
          storyId: "pending",
          storyData: {},
        ),
      ),
    );
  }

  Future<void> _createStoryInFirestore(Map<String, dynamic> storyData, bool isPublished) async {
    final storyService = StoryService.instance;
    try {
      final userDoc = await FirebaseFirestore.instance.collection('users').doc(currentUserId).get();
      final userData = userDoc.data() ?? {};
      final authorName = userData['name'] ?? currentUserName;

      final dynamic pickedImage = storyData['selectedImageBytes'] ?? storyData['selectedImageXFile'] ?? storyData['selectedImageFile'];
      if (pickedImage != null) {
        final uploadedCoverUrl = await storyService.uploadCoverImage(pickedImage);
        storyData["coverUrl"] = uploadedCoverUrl;
        storyData["img"] = uploadedCoverUrl;
      } else if (storyData["img"] != null && storyData["img"].toString().startsWith('http')) {
        storyData["coverUrl"] = storyData["img"];
      } else {
        storyData["coverUrl"] = "";
        storyData["img"] = "";
      }

      await storyService.createStory(storyData: storyData, authorName: authorName, isPublished: isPublished);
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        final tokens = CodexTokens.of(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(Icons.check_circle, color: tokens.statusSuccess),
                const SizedBox(width: 8),
                Text(
                  l10n.draftSaved,
                  style: GoogleFonts.outfit(color: tokens.textPrimary),
                ),
              ],
            ),
            backgroundColor: tokens.surfaceElevated,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.error(e.toString())),
            backgroundColor: CodexTokens.of(context).statusDanger,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  Future<void> _confirmDeleteStory(String storyId, String storyTitle) async {
    final l10n = AppLocalizations.of(context)!;
    final bool isTr = l10n.localeName == 'tr';
    final bool? shouldDelete = await showDialog<bool>(
      context: context,
      builder: (dlgCtx) {
        final tokens = CodexTokens.of(dlgCtx);
        return AlertDialog(
          backgroundColor: tokens.surfaceCard,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: tokens.borderSubtle),
          ),
          title: Text(
            l10n.hikayeyiSil,
            style: GoogleFonts.outfit(
              color: tokens.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            isTr
                ? "\"$storyTitle\" adlı hikayeyi ve tüm bölümlerini kalıcı olarak silmek istediğinize emin misiniz? Bu işlem geri alınamaz."
                : "Are you sure you want to permanently delete \"$storyTitle\" and all of its chapters? This action cannot be undone.",
            style: GoogleFonts.outfit(color: tokens.textSecondary, fontSize: 14),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dlgCtx, false),
              child: Text(
                l10n.vazgec,
                style: GoogleFonts.outfit(color: tokens.textSecondary),
              ),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(dlgCtx, true),
              style: ElevatedButton.styleFrom(
                backgroundColor: tokens.statusDanger,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: Text(l10n.yesDelete, style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );

    if (shouldDelete == true) {
      try {
        await StoryService.instance.deleteStory(storyId);
        if (mounted) {
          final tokens = CodexTokens.of(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                l10n.hikayeBasariylaSilindi,
                style: GoogleFonts.outfit(color: tokens.textPrimary),
              ),
              backgroundColor: tokens.surfaceElevated,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.error(e.toString())),
              backgroundColor: CodexTokens.of(context).statusDanger,
            ),
          );
        }
      }
    }
  }

  String _formatNumber(int number) {
    if (number >= 1000000) return '${(number / 1000000).toStringAsFixed(1)}M';
    if (number >= 1000) return '${(number / 1000).toStringAsFixed(1)}K';
    return number.toString();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final tokens = CodexTokens.of(context);
    final bool isTr = l10n.localeName == 'tr';

    if (currentUserId.isEmpty) {
      return Scaffold(
        backgroundColor: tokens.bgCanvas,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.lock_outline_rounded, size: 64, color: tokens.accentPrimary),
                const SizedBox(height: 16),
                Text(
                  isTr
                      ? "Yazarlık Stüdyosu'na erişmek için lütfen giriş yapın."
                      : "Please sign in to access the Writer Studio.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: tokens.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: tokens.bgCanvas,
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1440),
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('stories')
                  .where('authorId', isEqualTo: currentUserId)
                  .snapshots(),
              builder: (context, storySnapshot) {
                int totalReads = 0;
                int totalLikes = 0;
                int storyCount = 0;
                int totalChapters = 0;

                final List<DocumentSnapshot> allDocs = storySnapshot.data?.docs ?? [];
                storyCount = allDocs.length;

                for (var doc in allDocs) {
                  final data = doc.data() as Map<String, dynamic>;
                  final stats = data['stats'] as Map<String, dynamic>? ?? {};
                  totalReads += (stats['views'] as num? ?? 0).toInt();
                  totalLikes += (stats['likes'] as num? ?? 0).toInt();
                  totalChapters += (data['chapterCount'] as num? ?? 0).toInt();
                }

                return StreamBuilder<DocumentSnapshot>(
                  stream: FirebaseFirestore.instance.collection('users').doc(currentUserId).snapshots(),
                  builder: (context, userSnapshot) {
                    int followersCount = 0;
                    String authorDisplayName = currentUserName;
                    String? authorPhoto = currentUserPic;

                    if (userSnapshot.hasData && userSnapshot.data!.exists) {
                      final userData = userSnapshot.data!.data() as Map<String, dynamic>;
                      followersCount = userData['followerCount'] ?? userData['stats']?['followers'] ?? 0;
                      authorDisplayName = userData['name'] ?? currentUserName;
                      authorPhoto = userData['profilePic'] ?? currentUserPic;
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 1. DESKTOP HERO & QUICK METRIC STATS
                        _buildDesktopHero(
                          context,
                          l10n,
                          isDark,
                          authorDisplayName,
                          authorPhoto,
                          totalReads,
                          followersCount,
                          storyCount,
                          totalChapters,
                        ),

                        LayoutBuilder(
                          builder: (context, constraints) {
                            final bool isWide = constraints.maxWidth >= 980;
                            final double hPad = isWide ? 48.0 : 20.0;
                            final mainContent = _buildActiveTabContent(
                              context,
                              l10n,
                              isDark,
                              allDocs,
                              totalReads,
                              totalLikes,
                              storyCount,
                              followersCount,
                              totalChapters,
                              storySnapshot.connectionState == ConnectionState.waiting,
                            );
                            final sidebar = _buildDesktopSidebar(
                              isDark,
                              followersCount,
                              totalLikes,
                              storyCount,
                              totalReads,
                            );

                            return Padding(
                              padding: EdgeInsets.symmetric(horizontal: hPad, vertical: isWide ? 36 : 24),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // 2. DASHBOARD TOOLS (Tabs, Search, Sort)
                                  _buildDashboardToolbar(l10n, isDark, allDocs),
                                  const SizedBox(height: 32),

                                  if (isWide)
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        // 3. MAIN CONTENT: STORY GRID OR ANALYTICS
                                        Expanded(flex: 68, child: mainContent),
                                        const SizedBox(width: 32),
                                        // 4. DESKTOP SIDEBAR: WRITER TOOLS & ACTIVITY
                                        Expanded(flex: 32, child: sidebar),
                                      ],
                                    )
                                  else
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.stretch,
                                      children: [
                                        mainContent,
                                        const SizedBox(height: 32),
                                        sidebar,
                                      ],
                                    ),
                                ],
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 80),
                        const WebFooter(),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopHero(
    BuildContext context,
    AppLocalizations l10n,
    bool isDark,
    String userName,
    String? profilePic,
    int totalReads,
    int followers,
    int storyCount,
    int totalChapters,
  ) {
    final tokens = CodexTokens.of(context);
    final bool isTr = l10n.localeName == 'tr';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(40, 40, 40, 32),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [tokens.surfaceCard, tokens.bgCanvas]
              : [tokens.surfaceCard, tokens.surfaceElevated],
        ),
        border: Border(
          bottom: BorderSide(color: tokens.borderSubtle),
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bool isStacked = constraints.maxWidth < 980;

          final authorInfo = Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CodexAvatar(
                imageUrl: profilePic,
                name: userName,
                radius: 40,
                showBorder: true,
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        Text(
                          l10n.hosGeldinUsername(FirebaseAuth.instance.currentUser?.displayName ?? userName),
                          style: GoogleFonts.outfit(
                            fontSize: 24,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -0.5,
                            color: tokens.textPrimary,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: tokens.accentPrimary.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: tokens.accentPrimary.withValues(alpha: 0.4)),
                          ),
                          child: Text(
                            l10n.yazarStudyosu1,
                            style: GoogleFonts.outfit(
                              color: tokens.accentText,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.yeniKurgulariniYazBolumlerini,
                      style: GoogleFonts.outfit(fontSize: 13, color: tokens.textSecondary),
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      children: [
                        ElevatedButton.icon(
                          onPressed: _openCreateStoryModal,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: tokens.accentPrimary,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            elevation: 2,
                          ),
                          icon: const Icon(Icons.add_rounded, size: 18),
                          label: Text(
                            isTr ? "Yeni Hikaye Yaz" : "Write New Story",
                            style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 13),
                          ),
                        ),
                        OutlinedButton.icon(
                          onPressed: _openCreateCodysScreen,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: tokens.textPrimary,
                            side: BorderSide(color: tokens.borderSubtle),
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          icon: Icon(Icons.auto_awesome_rounded, color: tokens.accentText, size: 15),
                          label: Text(
                            isTr ? "Cody's Teaser Paylaş" : "Share Cody's Teaser",
                            style: GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );

          final highlights = _buildHeroHighlights(tokens, isTr, totalReads, followers, storyCount, totalChapters);

          if (isStacked) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                authorInfo,
                const SizedBox(height: 24),
                highlights,
              ],
            );
          }

          return Row(
            children: [
              Expanded(child: authorInfo),
              const SizedBox(width: 24),
              highlights,
            ],
          );
        },
      ),
    );
  }

  Widget _buildHeroHighlights(CodexTokens tokens, bool isTr, int totalReads, int followers, int storyCount, int totalChapters) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: tokens.surfaceCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: tokens.borderSubtle),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _highlightItem(tokens, isTr ? "Hikayeler" : "Stories", "$storyCount", Icons.library_books_rounded, tokens.accentText),
          Container(width: 1, height: 34, margin: const EdgeInsets.symmetric(horizontal: 16), color: tokens.borderSubtle),
          _highlightItem(tokens, isTr ? "Bölümler" : "Chapters", "$totalChapters", Icons.format_list_numbered_rounded, tokens.accentSecondary),
          Container(width: 1, height: 34, margin: const EdgeInsets.symmetric(horizontal: 16), color: tokens.borderSubtle),
          _highlightItem(tokens, isTr ? "Okunma" : "Reads", _formatNumber(totalReads), Icons.remove_red_eye_rounded, tokens.statusSuccess),
          Container(width: 1, height: 34, margin: const EdgeInsets.symmetric(horizontal: 16), color: tokens.borderSubtle),
          _highlightItem(tokens, isTr ? "Takipçi" : "Followers", _formatNumber(followers), Icons.people_alt_rounded, tokens.accentPrimary),
        ],
      ),
    );
  }

  Widget _highlightItem(CodexTokens tokens, String label, String value, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(height: 4),
        Text(value, style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w900, color: tokens.textPrimary)),
        Text(label, style: GoogleFonts.outfit(fontSize: 10, color: tokens.textSecondary, fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildDashboardToolbar(AppLocalizations l10n, bool isDark, List<DocumentSnapshot> stories) {
      final l10n = AppLocalizations.of(context)!;
    int countForTab(String tab) {
      if (tab == 'all') return stories.length;
      if (tab == 'ongoing') {
        return stories.where((d) => (d.data() as Map<String, dynamic>)['isCompleted'] == false && (d.data() as Map<String, dynamic>)['isPublished'] == true).length;
      }
      if (tab == 'completed') {
        return stories.where((d) => (d.data() as Map<String, dynamic>)['isCompleted'] == true && (d.data() as Map<String, dynamic>)['isPublished'] == true).length;
      }
      if (tab == 'drafts') {
        return stories.where((d) => (d.data() as Map<String, dynamic>)['isPublished'] == false).length;
      }
      if (tab == 'interactive') {
        return stories.where((d) => (d.data() as Map<String, dynamic>)['storyFormat'] == 'interactive').length;
      }
      return 0;
    }

    final tokens = CodexTokens.of(context);
    final bool isTr = l10n.localeName == 'tr';

    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isTight = constraints.maxWidth < 1100;

        final tabsRow = SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: [
              _buildDesktopTab(isTr ? "Tüm Hikayeler" : "All Stories", 'all', Icons.auto_awesome_mosaic_rounded, countForTab('all')),
              const SizedBox(width: 8),
              _buildDesktopTab(isTr ? "Devam Edenler" : "Ongoing", 'ongoing', Icons.edit_note_rounded, countForTab('ongoing')),
              const SizedBox(width: 8),
              _buildDesktopTab(isTr ? "Tamamlananlar" : "Completed", 'completed', Icons.check_circle_rounded, countForTab('completed')),
              const SizedBox(width: 8),
              _buildDesktopTab(l10n.draft, 'drafts', Icons.description_rounded, countForTab('drafts')),
              const SizedBox(width: 8),
              _buildDesktopTab(l10n.badgeInteractive, 'interactive', Icons.alt_route_rounded, countForTab('interactive')),
              const SizedBox(width: 8),
              _buildDesktopTab(isTr ? "Analiz" : "Analytics", 'analytics', Icons.bar_chart_rounded, null),
            ],
          ),
        );

        final sortWidget = Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: tokens.surfaceCard,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: tokens.borderSubtle),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _sortBy,
              dropdownColor: tokens.surfaceElevated,
              style: GoogleFonts.outfit(color: tokens.textPrimary, fontSize: 13),
              icon: Icon(Icons.sort_rounded, color: tokens.textSecondary, size: 18),
              items: [
                DropdownMenuItem(value: 'updatedAt', child: Text(l10n.sonGuncellenen)),
                DropdownMenuItem(value: 'views', child: Text(l10n.enCokOkunan)),
                DropdownMenuItem(value: 'likes', child: Text(l10n.enCokBegenilen)),
                DropdownMenuItem(value: 'title', child: Text(isTr ? "Alfabetik" : "Alphabetical")),
              ],
              onChanged: (val) {
                if (val != null) setState(() => _sortBy = val);
              },
            ),
          ),
        );

        final searchWidget = Container(
          width: isTight ? null : 240,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: tokens.surfaceCard,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: tokens.borderSubtle),
          ),
          child: Row(
            children: [
              Icon(Icons.search_rounded, color: tokens.textSecondary, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _searchController,
                  onChanged: (val) => setState(() => _searchQuery = val.trim().toLowerCase()),
                  style: GoogleFonts.outfit(fontSize: 13, color: tokens.textPrimary),
                  decoration: InputDecoration(
                    hintText: l10n.searchInStories,
                    hintStyle: GoogleFonts.outfit(fontSize: 13, color: tokens.textMuted),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
              if (_searchQuery.isNotEmpty)
                GestureDetector(
                  onTap: () {
                    _searchController.clear();
                    setState(() => _searchQuery = "");
                  },
                  child: Icon(Icons.close_rounded, color: tokens.textSecondary, size: 16),
                ),
            ],
          ),
        );

        if (isTight) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              tabsRow,
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(child: searchWidget),
                  const SizedBox(width: 12),
                  sortWidget,
                ],
              ),
            ],
          );
        }

        return Row(
          children: [
            Expanded(child: tabsRow),
            const SizedBox(width: 16),
            sortWidget,
            const SizedBox(width: 10),
            searchWidget,
          ],
        );
      },
    );
  }

  Widget _buildDesktopTab(String label, String tab, IconData icon, int? count) {
    final isSelected = _currentTab == tab;
    final tokens = CodexTokens.of(context);

    return InkWell(
      onTap: () => setState(() => _currentTab = tab),
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? tokens.accentPrimary.withValues(alpha: 0.15) : tokens.surfaceCard,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? tokens.accentPrimary : tokens.borderSubtle,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? tokens.accentText : tokens.textSecondary, size: 16),
            const SizedBox(width: 8),
            Text(
              label,
              style: GoogleFonts.outfit(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                fontSize: 13,
                color: isSelected ? tokens.accentText : tokens.textPrimary,
              ),
            ),
            if (count != null) ...[
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                decoration: BoxDecoration(
                  color: isSelected ? tokens.accentPrimary : tokens.surfaceElevated,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  "$count",
                  style: GoogleFonts.outfit(
                    color: isSelected ? Colors.white : tokens.textSecondary,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildActiveTabContent(
    BuildContext context,
    AppLocalizations l10n,
    bool isDark,
    List<DocumentSnapshot> allDocs,
    int totalReads,
    int totalLikes,
    int storyCount,
    int followers,
    int totalChapters,
    bool isLoading,
  ) {
    if (_currentTab == 'analytics') {
      return _buildAnalyticsView(totalReads, totalLikes, storyCount, followers, totalChapters);
    }

    if (isLoading && allDocs.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 24),
        child: SearchResultSkeleton(count: 4),
      );
    }

    // Filter stories
    List<DocumentSnapshot> filtered = allDocs.where((doc) {
      final data = doc.data() as Map<String, dynamic>;
      final bool isPublished = data['isPublished'] == true;
      final bool isCompleted = data['isCompleted'] == true;
      final String storyFormat = data['storyFormat'] ?? 'standard';

      if (_currentTab == 'ongoing') {
        return !isCompleted && isPublished;
      } else if (_currentTab == 'completed') {
        return isCompleted && isPublished;
      } else if (_currentTab == 'drafts') {
        return !isPublished;
      } else if (_currentTab == 'interactive') {
        return storyFormat == 'interactive';
      }
      return true;
    }).toList();

    // Search query filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((doc) {
        final data = doc.data() as Map<String, dynamic>;
        final title = (data['title'] ?? '').toString().toLowerCase();
        final summary = (data['summary'] ?? '').toString().toLowerCase();
        return title.contains(_searchQuery) || summary.contains(_searchQuery);
      }).toList();
    }

    // Sort
    filtered.sort((a, b) {
      final dataA = a.data() as Map<String, dynamic>;
      final dataB = b.data() as Map<String, dynamic>;

      if (_sortBy == 'views') {
        final viewsA = (dataA['stats']?['views'] as num? ?? 0).toInt();
        final viewsB = (dataB['stats']?['views'] as num? ?? 0).toInt();
        return viewsB.compareTo(viewsA);
      } else if (_sortBy == 'likes') {
        final likesA = (dataA['stats']?['likes'] as num? ?? 0).toInt();
        final likesB = (dataB['stats']?['likes'] as num? ?? 0).toInt();
        return likesB.compareTo(likesA);
      } else if (_sortBy == 'title') {
        final titleA = (dataA['title'] ?? '').toString().toLowerCase();
        final titleB = (dataB['title'] ?? '').toString().toLowerCase();
        return titleA.compareTo(titleB);
      } else {
        // updatedAt
        final timeA = (dataA['updatedAt'] as Timestamp?)?.toDate() ?? DateTime(2000);
        final timeB = (dataB['updatedAt'] as Timestamp?)?.toDate() ?? DateTime(2000);
        return timeB.compareTo(timeA);
      }
    });

    if (filtered.isEmpty) {
      return _buildEmptyState(l10n);
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 460,
        mainAxisExtent: 215,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
      ),
      itemCount: filtered.length,
      itemBuilder: (context, index) {
        final doc = filtered[index];
        final data = doc.data() as Map<String, dynamic>;
        return _buildDesktopStoryCard(doc.id, data);
      },
    );
  }

  Widget _buildDesktopStoryCard(String id, Map<String, dynamic> data) {
    final tokens = CodexTokens.of(context);
    final bool isTr = l10n.localeName == 'tr';
    final isPublished = data['isPublished'] == true;
    final isCompleted = data['isCompleted'] == true;
    final isInteractive = data['storyFormat'] == 'interactive';
    final int chapterCount = (data['chapterCount'] as num? ?? 0).toInt();
    final int views = (data['stats']?['views'] as num? ?? 0).toInt();
    final int likes = (data['stats']?['likes'] as num? ?? 0).toInt();
    final String title = data['title'] ?? l10n.untitled;
    final String coverUrl = data['coverUrl'] ?? data['img'] ?? "";
    final List categories = data['categories'] as List? ?? [];
    final String mainCategory = categories.isNotEmpty ? categories.first.toString() : (isTr ? "Kurgu" : "Fiction");

    return Container(
      decoration: BoxDecoration(
        color: tokens.surfaceCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: tokens.borderSubtle),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: Theme.of(context).brightness == Brightness.dark ? 0.3 : 0.05),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Row(
          children: [
            // Left Cover Art
            GestureDetector(
              onTap: () => _openStoryDashboard(id, data, isPublished),
              child: SizedBox(
                width: 140,
                height: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (CodexCachedImage.isValidUrl(coverUrl))
                      CodexCachedImage(
                        imageUrl: coverUrl,
                        fit: BoxFit.cover,
                        memCacheWidth: 320,
                        errorWidget: Container(
                          color: tokens.surfaceElevated,
                          child: Icon(Icons.book, color: tokens.textMuted, size: 36),
                        ),
                      )
                    else
                      Container(
                        color: tokens.surfaceElevated,
                        child: Icon(Icons.book, color: tokens.textMuted, size: 36),
                      ),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.transparent, Colors.black.withValues(alpha: 0.6)],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                    if (isInteractive)
                      Positioned(
                        top: 8,
                        left: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                          decoration: BoxDecoration(
                            color: tokens.accentPrimary.withValues(alpha: 0.9),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.alt_route_rounded, size: 10, color: Colors.white),
                              const SizedBox(width: 3),
                              Text(
                                l10n.badgeInteractive,
                                style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 8,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            // Right Info Section
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 14, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Status Badge & Category Row
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: !isPublished
                                ? tokens.statusWarning.withValues(alpha: 0.15)
                                : isCompleted
                                    ? tokens.statusSuccess.withValues(alpha: 0.15)
                                    : tokens.accentSecondary.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: !isPublished
                                  ? tokens.statusWarning
                                  : isCompleted
                                      ? tokens.statusSuccess
                                      : tokens.accentSecondary,
                              width: 0.8,
                            ),
                          ),
                          child: Text(
                            !isPublished ? l10n.draft : isCompleted ? l10n.completed : l10n.published,
                            style: GoogleFonts.outfit(
                              color: !isPublished
                                  ? tokens.statusWarning
                                  : isCompleted
                                      ? tokens.statusSuccess
                                      : tokens.accentSecondary,
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            mainCategory,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.outfit(color: tokens.textSecondary, fontSize: 11),
                          ),
                        ),

                        // More Actions Popup Menu
                        PopupMenuButton<String>(
                          icon: Icon(Icons.more_vert_rounded, color: tokens.textSecondary, size: 18),
                          color: tokens.surfaceElevated,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          onSelected: (val) {
                            if (val == 'manage') {
                              _openStoryDashboard(id, data, isPublished);
                            } else if (val == 'preview') {
                              _openStoryDetail(id, title, coverUrl);
                            } else if (val == 'delete') {
                              _confirmDeleteStory(id, title);
                            }
                          },
                          itemBuilder: (context) => [
                            PopupMenuItem(
                              value: 'manage',
                              child: Row(
                                children: [
                                  Icon(Icons.edit_note_rounded, color: tokens.accentText, size: 16),
                                  const SizedBox(width: 8),
                                  Text(l10n.bolumleriYonet, style: GoogleFonts.outfit(color: tokens.textPrimary, fontSize: 12)),
                                ],
                              ),
                            ),
                            PopupMenuItem(
                              value: 'preview',
                              child: Row(
                                children: [
                                  Icon(Icons.visibility_rounded, color: tokens.accentSecondary, size: 16),
                                  const SizedBox(width: 8),
                                  Text(l10n.hikayeyiGoruntule, style: GoogleFonts.outfit(color: tokens.textPrimary, fontSize: 12)),
                                ],
                              ),
                            ),
                            const PopupMenuDivider(height: 1),
                            PopupMenuItem(
                              value: 'delete',
                              child: Row(
                                children: [
                                  Icon(Icons.delete_outline_rounded, color: tokens.statusDanger, size: 16),
                                  const SizedBox(width: 8),
                                  Text(l10n.hikayeyiSil, style: GoogleFonts.outfit(color: tokens.statusDanger, fontSize: 12)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),

                    // Story Title
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: tokens.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),

                    // Chapter count & format
                    Text(
                      l10n.chaptercountBolum(chapterCount),
                      style: GoogleFonts.outfit(fontSize: 12, color: tokens.textSecondary),
                    ),
                    const Spacer(),

                    // Stats Row
                    Row(
                      children: [
                        _cardSmallStat(tokens, Icons.remove_red_eye_rounded, _formatNumber(views)),
                        const SizedBox(width: 14),
                        _cardSmallStat(tokens, Icons.favorite_rounded, _formatNumber(likes)),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Primary Action Button
                    SizedBox(
                      width: double.infinity,
                      height: 32,
                      child: ElevatedButton.icon(
                        onPressed: () => _openStoryDashboard(id, data, isPublished),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: tokens.surfaceElevated,
                          foregroundColor: tokens.textPrimary,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        icon: Icon(Icons.edit_rounded, size: 13, color: tokens.accentText),
                        label: Text(
                          l10n.yonetDuzenle,
                          style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _cardSmallStat(CodexTokens tokens, IconData icon, String value) {
    return Row(
      children: [
        Icon(icon, size: 13, color: tokens.textMuted),
        const SizedBox(width: 4),
        Text(value, style: GoogleFonts.outfit(fontSize: 11, color: tokens.textSecondary, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildDesktopSidebar(bool isDark, int followers, int totalLikes, int storyCount, int totalReads) {
    final l10n = AppLocalizations.of(context)!;
    final tokens = CodexTokens.of(context);
    final bool isTr = l10n.localeName == 'tr';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Writer Quick Tools Card
        _buildSidebarCard(
          tokens,
          isTr ? "YAZARLIK ARAÇLARI" : "WRITER TOOLS",
          Column(
            children: [
              _buildSidebarActionTile(
                tokens: tokens,
                icon: Icons.add_circle_outline_rounded,
                iconColor: tokens.accentPrimary,
                title: l10n.yeniHikayeBaslat,
                subtitle: l10n.romanVeyaOykuKurgusuOlusturun,
                onTap: _openCreateStoryModal,
              ),
              const SizedBox(height: 10),
              _buildSidebarActionTile(
                tokens: tokens,
                icon: Icons.auto_awesome_rounded,
                iconColor: tokens.accentSecondary,
                title: isTr ? "Cody's Teaser Oluştur" : "Create Cody's Teaser",
                subtitle: l10n.kesifAkisindaAlintiPaylasin,
                onTap: _openCreateCodysScreen,
              ),
            ],
          ),
          isDark,
        ),
        const SizedBox(height: 24),

        // 2. Notifications & Recent Activity
        _buildSidebarCard(
          tokens,
          isTr ? "SON AKTİVİTELER" : "RECENT ACTIVITY",
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('users')
                .doc(currentUserId)
                .collection('notifications')
                .orderBy('timestamp', descending: true)
                .limit(4)
                .snapshots(),
            builder: (context, snapshot) {
              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Center(
                    child: Text(
                      l10n.henuzYeniBirAktivite,
                      style: GoogleFonts.outfit(color: tokens.textMuted, fontSize: 13),
                    ),
                  ),
                );
              }
              final docs = snapshot.data!.docs;
              return Column(
                children: docs.map((doc) {
                  final data = doc.data() as Map<String, dynamic>;
                  final timestamp = data['timestamp'] as Timestamp?;
                  String timeStr = "";
                  if (timestamp != null) {
                    final diff = DateTime.now().difference(timestamp.toDate());
                    if (diff.inMinutes < 60) {
                      timeStr = isTr ? "${diff.inMinutes}dk önce" : "${diff.inMinutes}m ago";
                    } else if (diff.inHours < 24) {
                      timeStr = isTr ? "${diff.inHours}s önce" : "${diff.inHours}h ago";
                    } else {
                      timeStr = isTr ? "${diff.inDays}g önce" : "${diff.inDays}d ago";
                    }
                  }

                  return _activityItem(
                    tokens,
                    data['title'] ?? (isTr ? "Bildirim" : "Notification"),
                    data['body'] ?? data['message'] ?? "",
                    timeStr,
                  );
                }).toList(),
              );
            },
          ),
          isDark,
        ),
        const SizedBox(height: 24),

        // 3. Performance Summary Card
        _buildSidebarCard(
          tokens,
          isTr ? "PERFORMANS METRİKLERİ" : "PERFORMANCE METRICS",
          Column(
            children: [
              _sidebarMetricRow(tokens, isTr ? "Toplam Okunma" : "Total Reads", _formatNumber(totalReads), true),
              _sidebarMetricRow(tokens, isTr ? "Toplam Beğeni" : "Total Likes", _formatNumber(totalLikes), true),
              _sidebarMetricRow(tokens, isTr ? "Takipçiler" : "Followers", _formatNumber(followers), true),
              _sidebarMetricRow(tokens, isTr ? "Yayınlanan Hikayeler" : "Published Stories", "$storyCount", true),
            ],
          ),
          isDark,
        ),
      ],
    );
  }

  Widget _buildSidebarActionTile({
    required CodexTokens tokens,
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: tokens.surfaceElevated,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: tokens.borderSubtle),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: iconColor, size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.outfit(color: tokens.textPrimary, fontSize: 13, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    subtitle,
                    style: GoogleFonts.outfit(color: tokens.textSecondary, fontSize: 11),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded, color: tokens.textMuted, size: 12),
          ],
        ),
      ),
    );
  }

  Widget _buildSidebarCard(CodexTokens tokens, String title, Widget content, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: tokens.surfaceCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: tokens.borderSubtle),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.04),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.outfit(
              fontSize: 11,
              fontWeight: FontWeight.w900,
              color: tokens.textSecondary,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 16),
          content,
        ],
      ),
    );
  }

  Widget _sidebarMetricRow(CodexTokens tokens, String label, String value, bool isPositive) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: GoogleFonts.outfit(color: tokens.textSecondary, fontSize: 13)),
          Text(
            value,
            style: GoogleFonts.outfit(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: tokens.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _activityItem(CodexTokens tokens, String title, String msg, String time) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 4),
            width: 7,
            height: 7,
            decoration: BoxDecoration(color: tokens.accentPrimary, shape: BoxShape.circle),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.bold, color: tokens.textPrimary),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  msg,
                  style: GoogleFonts.outfit(fontSize: 11, color: tokens.textSecondary),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(time, style: GoogleFonts.outfit(fontSize: 10, color: tokens.textMuted)),
        ],
      ),
    );
  }

  Widget _buildAnalyticsView(int totalReads, int totalLikes, int storyCount, int followers, int totalChapters) {
    final double avgReads = storyCount > 0 ? totalReads / storyCount : 0;
    final double avgLikes = storyCount > 0 ? totalLikes / storyCount : 0;
    final tokens = CodexTokens.of(context);
    final bool isTr = l10n.localeName == 'tr';

    final cards = [
      _buildGlassStatCard(tokens, isTr ? "TOPLAM OKUNMA" : "TOTAL READS", _formatNumber(totalReads), Icons.visibility_rounded, tokens.accentSecondary),
      _buildGlassStatCard(tokens, isTr ? "TOPLAM BEĞENİ" : "TOTAL LIKES", _formatNumber(totalLikes), Icons.favorite_rounded, Colors.pinkAccent),
      _buildGlassStatCard(tokens, isTr ? "YAYINLANAN HİKAYE" : "PUBLISHED STORIES", "$storyCount", Icons.library_books_rounded, tokens.accentPrimary),
      _buildGlassStatCard(tokens, isTr ? "TOPLAM BÖLÜM" : "TOTAL CHAPTERS", "$totalChapters", Icons.format_list_numbered_rounded, tokens.statusSuccess),
      _buildGlassStatCard(tokens, isTr ? "ORTALAMA OKUNMA / HİKAYE" : "AVG READS / STORY", _formatNumber(avgReads.toInt()), Icons.trending_up_rounded, tokens.statusWarning),
      _buildGlassStatCard(tokens, isTr ? "ORTALAMA BEĞENİ / HİKAYE" : "AVG LIKES / STORY", _formatNumber(avgLikes.toInt()), Icons.favorite_border_rounded, Colors.pinkAccent),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 640) {
          return Column(
            children: [
              for (int i = 0; i < cards.length; i++) ...[
                if (i > 0) const SizedBox(height: 16),
                cards[i],
              ],
            ],
          );
        }
        return Column(
          children: [
            Row(
              children: [
                Expanded(child: cards[0]),
                const SizedBox(width: 16),
                Expanded(child: cards[1]),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: cards[2]),
                const SizedBox(width: 16),
                Expanded(child: cards[3]),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: cards[4]),
                const SizedBox(width: 16),
                Expanded(child: cards[5]),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _buildGlassStatCard(CodexTokens tokens, String label, String value, IconData icon, Color color) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: tokens.surfaceCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: tokens.borderSubtle),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.04),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: color, size: 26),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.outfit(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: tokens.textSecondary,
                    letterSpacing: 1.0,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: GoogleFonts.outfit(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: tokens.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(AppLocalizations l10n) {
    final l10n = AppLocalizations.of(context)!;
    final tokens = CodexTokens.of(context);
    final bool isTr = l10n.localeName == 'tr';

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 60),
        child: Column(
          children: [
            Icon(Icons.auto_stories_outlined, size: 80, color: tokens.textMuted.withValues(alpha: 0.4)),
            const SizedBox(height: 20),
            Text(
              l10n.henuzHikayeBulunamadi,
              style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: tokens.textPrimary),
            ),
            const SizedBox(height: 8),
            Text(
              isTr
                  ? "İlk hikayenizi oluşturmak için 'Yeni Hikaye Yaz' butonunu kullanın."
                  : "Use the 'Write New Story' button to create your first story.",
              style: GoogleFonts.outfit(fontSize: 14, color: tokens.textSecondary),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _openCreateStoryModal,
              style: ElevatedButton.styleFrom(
                backgroundColor: tokens.accentPrimary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              icon: const Icon(Icons.add_rounded, size: 18),
              label: Text(l10n.tutorialWriteCreateTitle, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 13)),
            ),
          ],
        ),
      ),
    );
  }
}
