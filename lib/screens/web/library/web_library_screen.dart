import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../story_detail/web_story_detail_screen.dart';
import '../story_detail/web_reading_screen.dart';
import '../profile/web_public_profile_screen.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/auth/login_dialog.dart';
import '../../../widgets/common/codex_cached_image.dart';
import '../../../widgets/skeleton/skeleton_loaders.dart';
import '../../../services/offline_service.dart';
import '../../../services/reading_list_service.dart';
import '../../../utils/web_url_helper.dart';

class _LibraryStoryCache {
  static final Map<String, Map<String, dynamic>> _stories = {};
  static final Map<String, Future<void>> _inFlight = {};

  static bool containsAll(Iterable<String> ids) =>
      ids.every((id) => id.trim().isEmpty || _stories.containsKey(id.trim()));

  static Map<String, Map<String, dynamic>> snapshotFor(Iterable<String> ids) {
    return {
      for (final rawId in ids)
        if (_stories.containsKey(rawId.trim())) rawId.trim(): _stories[rawId.trim()]!,
    };
  }

  static Future<Map<String, Map<String, dynamic>>> fetchBatch(
    Iterable<String> storyIds,
  ) async {
    final missingIds = storyIds
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty && !_stories.containsKey(e))
        .toSet()
        .toList();

    if (missingIds.isNotEmpty) {
      final pending = <Future<void>>[];
      for (var i = 0; i < missingIds.length; i += 10) {
        final chunk = missingIds.sublist(i, (i + 10).clamp(0, missingIds.length));
        final key = chunk.join(',');
        pending.add(
          _inFlight.putIfAbsent(key, () async {
            try {
              final snap = await FirebaseFirestore.instance
                  .collection('stories')
                  .where(FieldPath.documentId, whereIn: chunk)
                  .get();
              for (final doc in snap.docs) {
                _stories[doc.id] = doc.data();
              }
            } catch (e) {
              debugPrint('Library batch story fetch error: $e');
            } finally {
              _inFlight.remove(key);
            }
          }),
        );
      }
      await Future.wait(pending);
    }

    return snapshotFor(storyIds);
  }
}

class WebLibraryScreen extends StatefulWidget {
  final Function(int index, {String? category, String? query})? onNavigateTab;

  const WebLibraryScreen({
    super.key,
    this.onNavigateTab,
  });

  @override
  State<WebLibraryScreen> createState() => _WebLibraryScreenState();
}

class _WebLibraryScreenState extends State<WebLibraryScreen> {
  int _activeTab = 0; // 0: Okuma Listem, 1: Okumaya Devam Et, 2: Koleksiyonlarım, 3: İndirilenler
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _sortBy = 'addedAt_desc'; // 'addedAt_desc', 'lastReadAt_desc', 'title_asc'

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      final q = _searchController.text.trim().toLowerCase();
      if (_searchQuery != q) {
        setState(() => _searchQuery = q);
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String get currentUserId => FirebaseAuth.instance.currentUser?.uid ?? '';

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final tokens = CodexTokens.of(context);
    final l10n = AppLocalizations.of(context)!;

    if (currentUserId.isEmpty) {
      return _buildGuestState(context, isDark, l10n);
    }

    final hPad = MediaQuery.sizeOf(context).width < 720 ? 16.0 : 40.0;

    return Container(
      color: tokens.bgCanvas,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1440),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Hero Header & Quick Stats
                  _buildHeroHeader(context, isDark, l10n),
                  const SizedBox(height: 32),

                  // 2. Navigation Tabs Bar with Badges
                  _buildTabsBar(context, isDark, l10n),
                  const SizedBox(height: 24),

                  // 3. Search & Filter Bar (active mainly in Reading List & History)
                  if (_activeTab == 0 || _activeTab == 1) ...[
                    _buildFilterToolbar(context, isDark, l10n),
                    const SizedBox(height: 28),
                  ],

                  // 4. Tab Content Area
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: _buildActiveTabContent(context, isDark, l10n),
                  ),

                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ==========================================
  // 1. HERO HEADER & QUICK STATS
  // ==========================================
  Widget _buildHeroHeader(BuildContext context, bool isDark, AppLocalizations l10n) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .collection('library')
          .snapshots(),
      builder: (context, librarySnap) {
        final libDocs = librarySnap.data?.docs ?? [];
        final totalBooks = libDocs.length;
        final inProgressCount = libDocs.where((d) {
          final data = d.data() as Map<String, dynamic>;
          return data['lastReadAt'] != null || (data['progress'] != null && data['progress'] > 0);
        }).length;

        final downloadedStories = OfflineService.getAllDownloadedStories();
        final downloadedCount = downloadedStories.length;

        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? [
                      const Color(0xFF1E150B),
                      const Color(0xFF12121A),
                      const Color(0xFF0F0F14),
                    ]
                  : [
                      const Color(0xFFFFF7ED),
                      const Color(0xFFFFFBEB),
                      Colors.white,
                    ],
            ),
            border: Border.all(
              color: isDark ? Colors.orange.withValues(alpha: 0.15) : Colors.orange.withValues(alpha: 0.2),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: isDark ? Colors.black.withValues(alpha: 0.4) : Colors.orange.withValues(alpha: 0.05),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFF9800), Color(0xFFF4511E)],
                      ),
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.orange.withValues(alpha: 0.4),
                          blurRadius: 14,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: const Icon(Icons.auto_stories_rounded, color: Colors.white, size: 36),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.myLibrary,
                          style: GoogleFonts.outfit(
                            fontSize: 34,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                            color: isDark ? Colors.white : const Color(0xFF1A1A1A),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          l10n.localeName == 'tr'
                              ? 'Kayıtlı hikayelerinizi yönetin, kaldığınız yerden okumaya devam edin ve koleksiyonlarınızı keşfedin.'
                              : 'Manage your saved stories, pick up right where you left off, and explore your personal collections.',
                          style: GoogleFonts.outfit(
                            fontSize: 15,
                            color: isDark ? Colors.grey.shade400 : Colors.grey.shade700,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),

              // Quick Stat Pills
              Wrap(
                spacing: 16,
                runSpacing: 12,
                children: [
                  _buildStatPill(
                    icon: Icons.bookmark_added_rounded,
                    label: l10n.kayitliKitaplar,
                    count: '$totalBooks',
                    color: Colors.orange,
                    isDark: isDark,
                  ),
                  _buildStatPill(
                    icon: Icons.bolt_rounded,
                    label: l10n.continueReading,
                    count: '$inProgressCount',
                    color: const Color(0xFF38BDF8),
                    isDark: isDark,
                  ),
                  StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection('reading_lists')
                        .where('creatorId', isEqualTo: currentUserId)
                        .snapshots(),
                    builder: (context, listSnap) {
                      final count = listSnap.data?.docs.length ?? 0;
                      return _buildStatPill(
                        icon: Icons.collections_bookmark_rounded,
                        label: l10n.readingLists,
                        count: '$count',
                        color: const Color(0xFFA855F7),
                        isDark: isDark,
                      );
                    },
                  ),
                  _buildStatPill(
                    icon: Icons.offline_pin_rounded,
                    label: l10n.downloaded,
                    count: '$downloadedCount',
                    color: const Color(0xFF10B981),
                    isDark: isDark,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatPill({
    required IconData icon,
    required String label,
    required String count,
    required Color color,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.grey.withValues(alpha: 0.15),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 16, color: color),
          ),
          const SizedBox(width: 10),
          Text(
            count,
            style: GoogleFonts.outfit(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: GoogleFonts.outfit(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // 2. TABS BAR
  // ==========================================
  Widget _buildTabsBar(BuildContext context, bool isDark, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF15151F) : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.05),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _buildTabButton(0, l10n.readingList, Icons.auto_stories_rounded, isDark),
            const SizedBox(width: 6),
            _buildTabButton(1, l10n.continueReading, Icons.play_circle_outline_rounded, isDark),
            const SizedBox(width: 6),
            _buildTabButton(2, l10n.readingLists, Icons.collections_bookmark_rounded, isDark),
            const SizedBox(width: 6),
            _buildTabButton(3, l10n.downloaded, Icons.download_done_rounded, isDark),
          ],
        ),
      ),
    );
  }

  Widget _buildTabButton(int index, String title, IconData icon, bool isDark) {
    final isSelected = _activeTab == index;
    return InkWell(
      onTap: () {
        setState(() {
          _activeTab = index;
        });
      },
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? (isDark ? const Color(0xFFE65100) : const Color(0xFFFF8C00))
              : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.orange.withValues(alpha: 0.35),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected
                  ? Colors.white
                  : (isDark ? Colors.grey.shade400 : Colors.grey.shade700),
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: GoogleFonts.outfit(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                color: isSelected
                    ? Colors.white
                    : (isDark ? Colors.grey.shade400 : Colors.grey.shade700),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // 3. SEARCH & FILTER TOOLBAR
  // ==========================================
  Widget _buildFilterToolbar(BuildContext context, bool isDark, AppLocalizations l10n) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact = constraints.maxWidth < 700;

        return isCompact
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildSearchInput(isDark, l10n),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(child: _buildSortDropdown(isDark, l10n)),
                    ],
                  ),
                ],
              )
            : Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: _buildSearchInput(isDark, l10n),
                  ),
                  const SizedBox(width: 16),
                  _buildSortDropdown(isDark, l10n),
                ],
              );
      },
    );
  }

  Widget _buildSearchInput(bool isDark, AppLocalizations l10n) {
    final tokens = CodexTokens.of(context);
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: tokens.surfaceCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: tokens.borderSubtle),
      ),
      child: TextField(
        controller: _searchController,
        style: GoogleFonts.outfit(
          fontSize: 14,
          color: tokens.textPrimary,
        ),
        decoration: InputDecoration(
          hintText: l10n.kutuphanemdeAraHint,
          hintStyle: GoogleFonts.outfit(
            fontSize: 14,
            color: tokens.textMuted,
          ),
          prefixIcon: Icon(
            Icons.search_rounded,
            color: tokens.textSecondary,
            size: 20,
          ),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.close_rounded, size: 18),
                  onPressed: () => _searchController.clear(),
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }

  Widget _buildSortDropdown(bool isDark, AppLocalizations l10n) {
    final tokens = CodexTokens.of(context);
    final sortOptions = [
      {'key': 'addedAt_desc', 'label': l10n.sonEklenenler},
      {'key': 'lastReadAt_desc', 'label': l10n.sonOkunanlar},
      {'key': 'title_asc', 'label': l10n.localeName == 'tr' ? 'Başlık (A-Z)' : 'Title (A-Z)'},
    ];

    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: tokens.surfaceCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: tokens.borderSubtle),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _sortBy,
          dropdownColor: tokens.surfaceElevated,
          borderRadius: BorderRadius.circular(16),
          icon: Icon(Icons.swap_vert_rounded, color: tokens.textSecondary),
          items: sortOptions.map((opt) {
            return DropdownMenuItem<String>(
              value: opt['key'],
              child: Text(
                opt['label']!,
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: tokens.textPrimary,
                ),
              ),
            );
          }).toList(),
          onChanged: (newVal) {
            if (newVal != null) {
              setState(() => _sortBy = newVal);
            }
          },
        ),
      ),
    );
  }

  // ==========================================
  // 4. ACTIVE TAB CONTENT ROUTER
  // ==========================================
  Widget _buildActiveTabContent(BuildContext context, bool isDark, AppLocalizations l10n) {
    switch (_activeTab) {
      case 0:
        return _buildReadingListTab(context, isDark, l10n);
      case 1:
        return _buildContinueReadingTab(context, isDark, l10n);
      case 2:
        return _buildReadingListsTab(context, isDark, l10n);
      case 3:
        return _buildDownloadsTab(context, isDark, l10n);
      default:
        return const SizedBox.shrink();
    }
  }

  // =======================================================
  // TAB 0: OKUMA LİSTEM (READING LIST / SAVED STORIES)
  // =======================================================
  Widget _buildReadingListTab(BuildContext context, bool isDark, AppLocalizations l10n) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .collection('library')
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Text(l10n.error(snapshot.error.toString())),
          );
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: SearchResultSkeleton(count: 6),
          );
        }

        final rawDocs = snapshot.data?.docs ?? [];
        if (rawDocs.isEmpty) {
          return _buildEmptyState(
            context,
            icon: Icons.auto_stories_rounded,
            title: l10n.emptyLibrary,
            subtitle: l10n.localeName == 'tr'
                ? 'Kütüphanenize henüz hikaye eklemediniz. Binlerce popüler ve ödüllü eseri keşfedin!'
                : 'You have not added any stories to your library yet. Discover thousands of trending novels!',
            actionLabel: l10n.explore,
            onAction: () => widget.onNavigateTab?.call(1),
            isDark: isDark,
          );
        }

        // Parse list items
        var items = rawDocs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          final storyId = data['storyId'] ?? doc.id;
          return {
            'docId': doc.id,
            'storyId': storyId,
            'data': data,
          };
        }).toList();

        // Apply Search Query Filter
        if (_searchQuery.isNotEmpty) {
          items = items.where((item) {
            final data = item['data'] as Map<String, dynamic>;
            final title = (data['title'] ?? '').toString().toLowerCase();
            final author = (data['authorName'] ?? '').toString().toLowerCase();
            final category = (data['category'] ?? '').toString().toLowerCase();
            return title.contains(_searchQuery) ||
                author.contains(_searchQuery) ||
                category.contains(_searchQuery);
          }).toList();
        }

        // Apply Sorting
        items.sort((a, b) {
          final dataA = a['data'] as Map<String, dynamic>;
          final dataB = b['data'] as Map<String, dynamic>;

          if (_sortBy == 'lastReadAt_desc') {
            final tA = dataA['lastReadAt'] as Timestamp?;
            final tB = dataB['lastReadAt'] as Timestamp?;
            if (tA == null && tB == null) return 0;
            if (tA == null) return 1;
            if (tB == null) return -1;
            return tB.compareTo(tA);
          } else if (_sortBy == 'title_asc') {
            final tA = (dataA['title'] ?? '').toString().toLowerCase();
            final tB = (dataB['title'] ?? '').toString().toLowerCase();
            return tA.compareTo(tB);
          } else {
            // addedAt_desc
            final tA = dataA['addedAt'] as Timestamp?;
            final tB = dataB['addedAt'] as Timestamp?;
            if (tA == null && tB == null) return 0;
            if (tA == null) return 1;
            if (tB == null) return -1;
            return tB.compareTo(tA);
          }
        });

        if (items.isEmpty && _searchQuery.isNotEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(60.0),
              child: Column(
                children: [
                  Icon(Icons.search_off_rounded, size: 64, color: Colors.grey.withValues(alpha: 0.4)),
                  const SizedBox(height: 16),
                  Text(
                    l10n.localeName == 'tr' ? '"$_searchQuery" için sonuç bulunamadı' : 'No results found for "$_searchQuery"',
                    style: GoogleFonts.outfit(fontSize: 18, color: Colors.grey),
                  ),
                ],
              ),
            ),
          );
        }

        final storyIds = items.map((e) => e['storyId'] as String).toList();
        return FutureBuilder<Map<String, Map<String, dynamic>>>(
          initialData: _LibraryStoryCache.containsAll(storyIds)
              ? _LibraryStoryCache.snapshotFor(storyIds)
              : null,
          future: _LibraryStoryCache.fetchBatch(storyIds),
          builder: (context, batchSnap) {
            final storyMap = batchSnap.data ?? const {};
            return LayoutBuilder(
              builder: (context, constraints) {
                final crossAxisCount = (constraints.maxWidth / 220).floor().clamp(1, 6);

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    childAspectRatio: 0.60,
                    crossAxisSpacing: 24,
                    mainAxisSpacing: 28,
                  ),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    final storyId = item['storyId'] as String;
                    final libraryData = item['data'] as Map<String, dynamic>;

                    return _WebLibraryStoryCard(
                      key: ValueKey(storyId),
                      storyId: storyId,
                      libraryData: libraryData,
                      storyData: storyMap[storyId] ?? const {},
                      isDark: isDark,
                      onRemove: () => _removeFromLibrary(context, storyId, libraryData['title'] ?? '', l10n),
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }

  // =======================================================
  // TAB 1: OKUMAYA DEVAM ET (CONTINUE READING)
  // =======================================================
  Widget _buildContinueReadingTab(BuildContext context, bool isDark, AppLocalizations l10n) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .collection('library')
          .orderBy('lastReadAt', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text(l10n.error(snapshot.error.toString())));
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: SearchResultSkeleton(count: 6),
          );
        }

        final rawDocs = snapshot.data?.docs ?? [];
        final readingDocs = rawDocs.where((d) {
          final data = d.data() as Map<String, dynamic>;
          return data['lastReadAt'] != null || (data['lastChapterId'] != null && data['lastChapterId'].toString().isNotEmpty);
        }).toList();

        if (readingDocs.isEmpty) {
          return _buildEmptyState(
            context,
            icon: Icons.history_edu_rounded,
            title: l10n.localeName == 'tr' ? 'Devam Eden Okumanız Yok' : 'No Reading in Progress',
            subtitle: l10n.localeName == 'tr'
                ? 'Okumaya başladığınız hikayeler ve kaldığınız bölümler burada listelenir.'
                : 'Stories you have started reading and your last read chapters will appear here.',
            actionLabel: l10n.explore,
            onAction: () => setState(() => _activeTab = 0),
            isDark: isDark,
          );
        }

        final readingIds = readingDocs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          return (data['storyId'] ?? doc.id).toString();
        }).toList();

        return FutureBuilder<Map<String, Map<String, dynamic>>>(
          initialData: _LibraryStoryCache.containsAll(readingIds)
              ? _LibraryStoryCache.snapshotFor(readingIds)
              : null,
          future: _LibraryStoryCache.fetchBatch(readingIds),
          builder: (context, batchSnap) {
            final storyMap = batchSnap.data ?? const {};
            return LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 800;

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: isWide ? 2 : 1,
                    childAspectRatio: isWide ? 2.3 : 2.0,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                  ),
                  itemCount: readingDocs.length,
                  itemBuilder: (context, index) {
                    final doc = readingDocs[index];
                    final progressData = doc.data() as Map<String, dynamic>;
                    final storyId = (progressData['storyId'] ?? doc.id).toString();

                    return _WebContinueReadingCard(
                      key: ValueKey(storyId),
                      storyId: storyId,
                      progressData: progressData,
                      storyData: storyMap[storyId] ?? const {},
                      isDark: isDark,
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }

  // =======================================================
  // TAB 2: ÖZEL LİSTELERİM & KOLEKSİYONLAR
  // =======================================================
  Widget _buildReadingListsTab(BuildContext context, bool isDark, AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Top Action Row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.localeName == 'tr' ? 'Oluşturduğum Koleksiyonlar' : 'My Reading Collections',
              style: GoogleFonts.outfit(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
            ElevatedButton.icon(
              onPressed: () => _showCreateListDialog(context, isDark, l10n),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF9800),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              icon: const Icon(Icons.add_rounded, size: 20),
              label: Text(
                l10n.yeniListeOlustur,
                style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),

        StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('reading_lists')
              .where('creatorId', isEqualTo: currentUserId)
              .orderBy('createdAt', descending: true)
              .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: NotificationListSkeleton(count: 4),
              );
            }

            final docs = snapshot.data?.docs ?? [];
            if (docs.isEmpty) {
              return _buildEmptyState(
                context,
                icon: Icons.collections_bookmark_rounded,
                title: l10n.noReadingListsCreated,
                subtitle: l10n.localeName == 'tr'
                    ? 'Hikayelerinizi temalara veya türlere göre gruplamak için ilk özel okuma listenizi hemen oluşturun!'
                    : 'Create your first custom reading list to organize stories by theme or genre!',
                actionLabel: l10n.localeName == 'tr' ? '+ Koleksiyon Oluştur' : '+ Create Collection',
                onAction: () => _showCreateListDialog(context, isDark, l10n),
                isDark: isDark,
              );
            }

            return LayoutBuilder(
              builder: (context, constraints) {
                final crossAxisCount = constraints.maxWidth > 900
                    ? 3
                    : (constraints.maxWidth > 600 ? 2 : 1);

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    childAspectRatio: 1.45,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                  ),
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final doc = docs[index];
                    final data = doc.data() as Map<String, dynamic>;
                    final listId = doc.id;
                    final name = data['name'] ?? l10n.untitledCollection;
                    final description = data['description'] ?? '';
                    final storyIds = (data['storyIds'] as List?) ?? [];
                    final isPublic = data['isPublic'] ?? true;

                    return _WebCollectionCard(
                      listId: listId,
                      name: name,
                      description: description,
                      storyIds: storyIds,
                      isPublic: isPublic,
                      isDark: isDark,
                      onDelete: () => _deleteReadingList(context, listId, name, l10n),
                      onOpen: () => _showCollectionDetailsDialog(context, listId, name, storyIds, isDark, l10n),
                    );
                  },
                );
              },
            );
          },
        ),
      ],
    );
  }

  // =======================================================
  // TAB 3: İNDİRİLENLER & ÇEVRİMDIŞI OKUMA
  // =======================================================
  Widget _buildDownloadsTab(BuildContext context, bool isDark, AppLocalizations l10n) {
    final downloadedStories = OfflineService.getAllDownloadedStories();

    if (downloadedStories.isEmpty) {
      return _buildEmptyState(
        context,
        icon: Icons.cloud_download_rounded,
        title: l10n.emptyDownloads,
        subtitle: l10n.localeName == 'tr'
            ? 'İnternet bağlantınız olmadan da hikaye okumak için beğendiğiniz eserleri cihazınıza indirebilirsiniz.'
            : 'Download stories to your device to read anytime, anywhere without an internet connection.',
        actionLabel: l10n.explore,
        onAction: () => widget.onNavigateTab?.call(1),
        isDark: isDark,
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = (constraints.maxWidth / 220).floor().clamp(1, 6);

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(vertical: 8),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: 0.62,
            crossAxisSpacing: 24,
            mainAxisSpacing: 28,
          ),
          itemCount: downloadedStories.length,
          itemBuilder: (context, index) {
            final story = downloadedStories[index];
            final storyId = story['storyId'] ?? '';
            final title = story['title'] ?? l10n.untitled;
            final coverUrl = story['coverUrl'] ?? '';
            final authorName = story['authorName'] ?? '';

            return _WebDownloadedStoryCard(
              storyId: storyId,
              title: title,
              coverUrl: coverUrl,
              authorName: authorName,
              isDark: isDark,
              onDeleted: () {
                setState(() {});
              },
            );
          },
        );
      },
    );
  }

  // =======================================================
  // GUEST STATE (NOT LOGGED IN)
  // =======================================================
  Widget _buildGuestState(BuildContext context, bool isDark, AppLocalizations l10n) {
    final tokens = CodexTokens.of(context);
    return Container(
      color: tokens.bgCanvas,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 580),
          child: Padding(
            padding: const EdgeInsets.all(40.0),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 48),
              decoration: BoxDecoration(
                color: tokens.surfaceCard,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(
                  color: isDark ? Colors.orange.withValues(alpha: 0.2) : Colors.orange.withValues(alpha: 0.3),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.orange.withValues(alpha: 0.08),
                    blurRadius: 30,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFF9800), Color(0xFFF4511E)],
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.orange.withValues(alpha: 0.35),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: const Icon(Icons.lock_rounded, size: 48, color: Colors.white),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    l10n.localeName == 'tr' ? 'Kütüphanenizi Görüntülemek İçin Giriş Yapın' : 'Log In to Access Your Library',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.outfit(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.localeName == 'tr'
                        ? 'Kişisel okuma listenize erişmek, okuma geçmişinizi kaydetmek ve özel koleksiyonlar oluşturmak için hesabınıza giriş yapın.'
                        : 'Sign in to your account to view your reading list, sync your reading progress across devices, and organize your favorite collections.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.outfit(
                      fontSize: 15,
                      color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: () => LoginDialog.show(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF9800),
                        foregroundColor: Colors.white,
                        elevation: 3,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      icon: const Icon(Icons.login_rounded),
                      label: Text(
                        l10n.login,
                        style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // =======================================================
  // EMPTY STATE HELPER
  // =======================================================
  Widget _buildEmptyState(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required String actionLabel,
    required VoidCallback onAction,
    required bool isDark,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 20),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 520),
          padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 42),
          decoration: BoxDecoration(
            color: CodexTokens.of(context).surfaceCard,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: CodexTokens.of(context).borderSubtle,
            ),
            boxShadow: [
              BoxShadow(
                color: isDark ? Colors.black.withValues(alpha: 0.3) : Colors.grey.withValues(alpha: 0.06),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 48, color: Colors.orange),
              ),
              const SizedBox(height: 20),
              Text(
                title,
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 26),
              ElevatedButton.icon(
                onPressed: onAction,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF9800),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                icon: const Icon(Icons.explore_rounded, size: 18),
                label: Text(
                  actionLabel,
                  style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // =======================================================
  // ACTIONS: REMOVE FROM LIBRARY & DIALOGS
  // =======================================================
  Future<void> _removeFromLibrary(
      BuildContext context, String storyId, String title, AppLocalizations l10n) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        final isDark = Theme.of(ctx).brightness == Brightness.dark;
        return AlertDialog(
          backgroundColor: isDark ? const Color(0xFF1A1A24) : Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(
            l10n.localeName == 'tr' ? 'Kütüphaneden Çıkarılsın mı?' : 'Remove from Library?',
            style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
          ),
          content: Text(
            l10n.localeName == 'tr'
                ? '"$title" adlı eseri kütüphanenizden kaldırmak istediğinize emin misiniz?'
                : 'Are you sure you want to remove "$title" from your library?',
            style: GoogleFonts.outfit(fontSize: 14),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(
                l10n.cancel,
                style: GoogleFonts.outfit(color: Colors.grey),
              ),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx, true),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade600,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(
                l10n.remove,
                style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );

    if (confirm == true) {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .collection('library')
          .doc(storyId)
          .delete();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n.localeName == 'tr' ? 'Hikaye kütüphaneden kaldırıldı.' : 'Story removed from library.',
            ),
            backgroundColor: Colors.black87,
          ),
        );
      }
    }
  }

  void _showCreateListDialog(BuildContext context, bool isDark, AppLocalizations l10n) {
    final titleController = TextEditingController();
    final descController = TextEditingController();
    bool isPublic = true;
    final tokens = CodexTokens.of(context);

    showDialog<void>(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            return AlertDialog(
              backgroundColor: tokens.surfaceElevated,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              title: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.orange.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.collections_bookmark_rounded, color: Colors.orange, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    l10n.yeniListeOlustur,
                    style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ],
              ),
              content: SizedBox(
                width: 440,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: titleController,
                      autofocus: true,
                      decoration: InputDecoration(
                        labelText: l10n.localeName == 'tr' ? 'Liste Başlığı' : 'List Name',
                        hintText: l10n.localeName == 'tr' ? 'Örn: Fantastik Başyapıtlar' : 'e.g. Fantasy Masterpieces',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: descController,
                      maxLines: 3,
                      decoration: InputDecoration(
                        labelText: l10n.localeName == 'tr' ? 'Açıklama (İsteğe bağlı)' : 'Description (Optional)',
                        hintText: l10n.localeName == 'tr' ? 'Bu koleksiyon ne hakkında?' : 'What is this collection about?',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      value: isPublic,
                      activeTrackColor: Colors.orange,
                      activeThumbColor: Colors.orange,
                      title: Text(
                        l10n.localeName == 'tr' ? 'Herkese Açık Liste' : 'Public List',
                        style: GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 14),
                      ),
                      subtitle: Text(
                        l10n.localeName == 'tr'
                            ? 'Diğer kullanıcılar listenizi profilinizde görebilir'
                            : 'Other readers can view this list on your profile',
                        style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey),
                      ),
                      onChanged: (val) => setModalState(() => isPublic = val),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: Text(l10n.cancel, style: GoogleFonts.outfit(color: Colors.grey)),
                ),
                ElevatedButton(
                  onPressed: () async {
                    final name = titleController.text.trim();
                    final description = descController.text.trim();
                    if (name.isEmpty) return;
                    Navigator.pop(ctx);
                    await ReadingListService().createList(name, description, isPublic: isPublic);
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            l10n.koleksiyonOlusturuldu,
                          ),
                          backgroundColor: Colors.green.shade700,
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF9800),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(l10n.create, style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
                ),
              ],
            );
          },
        );
      },
    ).whenComplete(() {
      titleController.dispose();
      descController.dispose();
    });
  }

  Future<void> _deleteReadingList(BuildContext context, String listId, String name, AppLocalizations l10n) async {
    final tokens = CodexTokens.of(context);
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: tokens.surfaceElevated,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(
            l10n.listeyiSil,
            style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
          ),
          content: Text(
            l10n.localeName == 'tr'
                ? '"$name" listesini silmek istediğinize emin misiniz?'
                : 'Are you sure you want to delete "$name"?',
            style: GoogleFonts.outfit(fontSize: 14),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.cancel, style: GoogleFonts.outfit(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx, true),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade600,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(l10n.delete, style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );

    if (confirm == true) {
      await FirebaseFirestore.instance.collection('reading_lists').doc(listId).delete();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.listeSilindi),
          ),
        );
      }
    }
  }

  void _showCollectionDetailsDialog(
    BuildContext context,
    String listId,
    String name,
    List<dynamic> storyIds,
    bool isDark,
    AppLocalizations l10n,
  ) {
    final tokens = CodexTokens.of(context);
    final idStrings = storyIds.map((e) => e.toString()).where((e) => e.trim().isNotEmpty).toList();
    showDialog<void>(
      context: context,
      builder: (ctx) {
        return Dialog(
          backgroundColor: tokens.surfaceCard,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 700, maxHeight: 650),
            padding: const EdgeInsets.all(28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.orange.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(Icons.collections_bookmark_rounded, color: Colors.orangeAccent, size: 24),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        name,
                        style: GoogleFonts.outfit(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: tokens.textPrimary,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () => Navigator.pop(ctx),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Divider(),
                const SizedBox(height: 12),

                if (idStrings.isEmpty)
                  Expanded(
                    child: Center(
                      child: Text(
                        l10n.noStoriesYet,
                        style: GoogleFonts.outfit(color: Colors.grey, fontSize: 16),
                      ),
                    ),
                  )
                else
                  Expanded(
                    child: FutureBuilder<Map<String, Map<String, dynamic>>>(
                      initialData: _LibraryStoryCache.containsAll(idStrings)
                          ? _LibraryStoryCache.snapshotFor(idStrings)
                          : null,
                      future: _LibraryStoryCache.fetchBatch(idStrings),
                      builder: (context, batchSnap) {
                        if (batchSnap.connectionState == ConnectionState.waiting &&
                            !batchSnap.hasData) {
                          return const NotificationListSkeleton(count: 4);
                        }
                        final storyMap = batchSnap.data ?? {};
                        final visibleIds = idStrings.where((id) => storyMap.containsKey(id)).toList();
                        if (visibleIds.isEmpty) {
                          return Center(
                            child: Text(
                              l10n.noStoriesYet,
                              style: GoogleFonts.outfit(color: Colors.grey, fontSize: 16),
                            ),
                          );
                        }

                        return ListView.separated(
                          itemCount: visibleIds.length,
                          separatorBuilder: (_, __) => const Divider(height: 16),
                          itemBuilder: (context, index) {
                            final sId = visibleIds[index];
                            final sData = storyMap[sId]!;
                            final sTitle = (sData['title'] ?? l10n.untitled).toString();
                            final sCover = (sData['coverUrl'] ?? sData['coverImage'] ?? '').toString();
                            final sAuthor = (sData['authorName'] ?? '').toString();

                            return ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: sCover.isNotEmpty
                                    ? CodexCachedImage(
                                        imageUrl: sCover,
                                        width: 44,
                                        height: 60,
                                        fit: BoxFit.cover,
                                        memCacheWidth: 120,
                                        errorWidget: Container(
                                          width: 44,
                                          height: 60,
                                          color: tokens.surfaceElevated,
                                          child: const Icon(Icons.book, size: 20),
                                        ),
                                      )
                                    : Container(
                                        width: 44,
                                        height: 60,
                                        color: tokens.surfaceElevated,
                                        child: const Icon(Icons.book, size: 20),
                                      ),
                              ),
                              title: Text(
                                sTitle,
                                style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 15),
                              ),
                              subtitle: Text(
                                sAuthor,
                                style: GoogleFonts.outfit(fontSize: 13, color: Colors.grey),
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.auto_stories_rounded, color: Colors.orange),
                                    tooltip: l10n.readAction,
                                    onPressed: () {
                                      Navigator.pop(ctx);
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (c) => WebReadingScreen(
                                            storyId: sId,
                                            chapterId: "",
                                            storyTitle: sTitle,
                                            imageUrl: sCover,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.info_outline_rounded),
                                    tooltip: l10n.details,
                                    onPressed: () {
                                      Navigator.pop(ctx);
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (c) => WebStoryDetailScreen(
                                            storyId: sId,
                                            storyTitle: sTitle,
                                            imageUrl: sCover,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.remove_circle_outline, color: Colors.redAccent),
                                    tooltip: l10n.remove,
                                    onPressed: () async {
                                      await ReadingListService().toggleStoryInList(listId, sId, false);
                                      Navigator.pop(ctx);
                                    },
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ============================================================================
// 5. INTERACTIVE WEB LIBRARY STORY CARD (MAIN READING LIST)
// ============================================================================
class _WebLibraryStoryCard extends StatefulWidget {
  final String storyId;
  final Map<String, dynamic> libraryData;
  final Map<String, dynamic> storyData;
  final bool isDark;
  final VoidCallback onRemove;

  const _WebLibraryStoryCard({
    super.key,
    required this.storyId,
    required this.libraryData,
    required this.storyData,
    required this.isDark,
    required this.onRemove,
  });

  @override
  State<_WebLibraryStoryCard> createState() => _WebLibraryStoryCardState();
}

class _WebLibraryStoryCardState extends State<_WebLibraryStoryCard> {
  bool _isHovered = false;

  void _navigateToDetail(Map<String, dynamic> storyData) {
    final title = storyData['title'] ?? widget.libraryData['title'] ?? '';
    final cover = storyData['coverUrl'] ?? storyData['coverImage'] ?? widget.libraryData['coverUrl'] ?? '';

    WebUrlHelper.setUrl('/story?id=${widget.storyId}&title=${Uri.encodeComponent(title)}');
    WebUrlHelper.setTitle(title.isNotEmpty ? '$title - Codex' : 'Codex');

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (c) => WebStoryDetailScreen(
          storyId: widget.storyId,
          storyTitle: title,
          imageUrl: cover,
        ),
      ),
    ).then((_) {
      WebUrlHelper.setUrl('/library');
      WebUrlHelper.setTitle('Codex');
    });
  }

  void _startReading(Map<String, dynamic> storyData) {
    final title = storyData['title'] ?? widget.libraryData['title'] ?? '';
    final cover = storyData['coverUrl'] ?? storyData['coverImage'] ?? widget.libraryData['coverUrl'] ?? '';
    final lastChapterId = widget.libraryData['lastChapterId'] ?? '';

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (c) => WebReadingScreen(
          storyId: widget.storyId,
          chapterId: lastChapterId,
          storyTitle: title,
          imageUrl: cover,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tokens = CodexTokens.of(context);
    final storyData = widget.storyData;

    final title = (storyData['title'] ?? widget.libraryData['title'] ?? l10n.untitledStory).toString();
    final rawCover = storyData['coverUrl'] ?? storyData['coverImage'] ?? storyData['img'] ?? widget.libraryData['coverUrl'] ?? '';
    final coverUrl = (rawCover is String &&
            rawCover.trim().isNotEmpty &&
            rawCover.startsWith('http') &&
            !rawCover.contains('picsum.photos'))
        ? rawCover.trim()
        : '';
    final author = (storyData['authorName'] ?? widget.libraryData['authorName'] ?? '').toString();
    final authorId = (storyData['authorId'] ?? widget.libraryData['authorId'] ?? '').toString();
    final category = storyData['category'] ?? widget.libraryData['category'] ?? '';

    final dynamic progressVal = widget.libraryData['progress'];
    final double? progress = progressVal is num ? progressVal.toDouble() : null;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Cover Stack
          Expanded(
            child: GestureDetector(
              onTap: () => _navigateToDetail(storyData),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                transform: _isHovered ? Matrix4.translationValues(0.0, -6.0, 0.0) : Matrix4.identity(),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: _isHovered
                          ? Colors.orange.withValues(alpha: 0.3)
                          : Colors.black.withValues(alpha: widget.isDark ? 0.4 : 0.12),
                      blurRadius: _isHovered ? 20 : 12,
                      offset: Offset(0, _isHovered ? 8 : 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (coverUrl.isNotEmpty)
                        CodexCachedImage(
                          imageUrl: coverUrl,
                          fit: BoxFit.cover,
                          memCacheWidth: 400,
                          errorWidget: Container(
                            color: tokens.surfaceElevated,
                            child: Icon(Icons.book_rounded, size: 48, color: tokens.textMuted),
                          ),
                        )
                      else
                        Container(
                          color: tokens.surfaceElevated,
                          child: Icon(Icons.book_rounded, size: 48, color: tokens.textMuted),
                        ),

                          // Top Badges
                          Positioned(
                            top: 10,
                            left: 10,
                            right: 10,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                if (category.toString().isNotEmpty)
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: Colors.black.withValues(alpha: 0.65),
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                                    ),
                                    child: Text(
                                      category.toString().toUpperCase(),
                                      style: GoogleFonts.outfit(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  )
                                else
                                  const SizedBox.shrink(),

                                // Remove Button
                                InkWell(
                                  onTap: widget.onRemove,
                                  borderRadius: BorderRadius.circular(20),
                                  child: Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: Colors.black.withValues(alpha: 0.65),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(Icons.close_rounded, color: Colors.white, size: 14),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Bottom Reading Progress Bar (if reading started)
                          if (progress != null && progress > 0)
                            Positioned(
                              bottom: 0,
                              left: 0,
                              right: 0,
                              child: Container(
                                height: 5,
                                color: Colors.black54,
                                child: FractionallySizedBox(
                                  alignment: Alignment.centerLeft,
                                  widthFactor: progress.clamp(0.0, 1.0),
                                  child: Container(
                                    decoration: const BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [Color(0xFFFF9800), Color(0xFFF4511E)],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),

                          // Hover Overlay Actions
                          if (_isHovered)
                            AnimatedOpacity(
                              opacity: _isHovered ? 1.0 : 0.0,
                              duration: const Duration(milliseconds: 180),
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.black.withValues(alpha: 0.3),
                                      Colors.black.withValues(alpha: 0.85),
                                    ],
                                  ),
                                ),
                                child: Center(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      ElevatedButton.icon(
                                        onPressed: () => _startReading(storyData),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: const Color(0xFFFF9800),
                                          foregroundColor: Colors.white,
                                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                                        ),
                                        icon: const Icon(Icons.play_arrow_rounded, size: 18),
                                        label: Text(
                                          progress != null && progress > 0 ? l10n.continueReading : l10n.readAction,
                                          style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 13),
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      OutlinedButton.icon(
                                        onPressed: () => _navigateToDetail(storyData),
                                        style: OutlinedButton.styleFrom(
                                          foregroundColor: Colors.white,
                                          side: const BorderSide(color: Colors.white54),
                                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                                        ),
                                        icon: const Icon(Icons.info_outline_rounded, size: 16),
                                        label: Text(
                                          l10n.details,
                                          style: GoogleFonts.outfit(fontSize: 12),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Title
              GestureDetector(
                onTap: () => _navigateToDetail(storyData),
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.outfit(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: widget.isDark ? Colors.white : const Color(0xFF1E1E2C),
                  ),
                ),
              ),
              const SizedBox(height: 4),

              // Author Name
              if (author.isNotEmpty)
                GestureDetector(
                  onTap: () {
                    if (authorId.isNotEmpty) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (c) => WebPublicProfileScreen(userId: authorId),
                        ),
                      );
                    }
                  },
                  child: Text(
                    author,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.outfit(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: tokens.textSecondary,
                    ),
                  ),
                ),
            ],
          ),
    );
  }
}

// ============================================================================
// 6. CONTINUE READING CARD (IN-PROGRESS VIEW)
// ============================================================================
class _WebContinueReadingCard extends StatelessWidget {
  final String storyId;
  final Map<String, dynamic> progressData;
  final Map<String, dynamic> storyData;
  final bool isDark;

  const _WebContinueReadingCard({
    super.key,
    required this.storyId,
    required this.progressData,
    required this.storyData,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tokens = CodexTokens.of(context);
    final title = (storyData['title'] ?? progressData['title'] ?? l10n.untitledStory).toString();
    final rawCover = storyData['coverUrl'] ?? storyData['coverImage'] ?? progressData['coverUrl'] ?? '';
    final coverUrl = (rawCover is String &&
            rawCover.trim().isNotEmpty &&
            rawCover.startsWith('http') &&
            !rawCover.contains('picsum.photos'))
        ? rawCover.trim()
        : '';
    final author = (storyData['authorName'] ?? progressData['authorName'] ?? '').toString();
    final lastChapterTitle = progressData['lastChapterTitle'] ?? '';
    final dynamic progressVal = progressData['progress'];
    final double progress = (progressVal is num ? progressVal.toDouble() : 0.0).clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: tokens.surfaceCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: tokens.borderSubtle),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.05),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Cover
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 90,
              height: 125,
              child: coverUrl.isNotEmpty
                  ? CodexCachedImage(
                      imageUrl: coverUrl,
                      width: 90,
                      height: 125,
                      fit: BoxFit.cover,
                      memCacheWidth: 220,
                      errorWidget: Container(
                        color: tokens.surfaceElevated,
                        child: Icon(Icons.book_rounded, size: 30, color: tokens.textMuted),
                      ),
                    )
                  : Container(
                      color: tokens.surfaceElevated,
                      child: Icon(Icons.book_rounded, size: 30, color: tokens.textMuted),
                    ),
            ),
          ),
              const SizedBox(width: 16),

              // Info & Progress
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.outfit(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      author,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.outfit(
                        fontSize: 13,
                        color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 10),

                    if (lastChapterTitle.toString().isNotEmpty)
                      Row(
                        children: [
                          Icon(Icons.bookmark_border_rounded, size: 14, color: Colors.orange.shade700),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              lastChapterTitle.toString(),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.outfit(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.orange.shade700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    const SizedBox(height: 8),

                    // Progress bar
                    Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: LinearProgressIndicator(
                              value: progress > 0 ? progress : 0.05,
                              backgroundColor: isDark ? Colors.white10 : Colors.grey.shade200,
                              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFFF9800)),
                              minHeight: 6,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          '%${(progress * 100).toInt()}',
                          style: GoogleFonts.outfit(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Action Button
                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (c) => WebReadingScreen(
                                storyId: storyId,
                                chapterId: progressData['lastChapterId'] ?? "",
                                storyTitle: title,
                                imageUrl: coverUrl,
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF9800),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          elevation: 1,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        icon: const Icon(Icons.play_arrow_rounded, size: 16),
                        label: Text(
                          l10n.continueReading,
                          style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.bold),
                        ),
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

// ============================================================================
// 7. WEB COLLECTION CARD (CUSTOM READING LISTS)
// ============================================================================
class _WebCollectionCard extends StatelessWidget {
  final String listId;
  final String name;
  final String description;
  final List<dynamic> storyIds;
  final bool isPublic;
  final bool isDark;
  final VoidCallback onDelete;
  final VoidCallback onOpen;

  const _WebCollectionCard({
    required this.listId,
    required this.name,
    required this.description,
    required this.storyIds,
    required this.isPublic,
    required this.isDark,
    required this.onDelete,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tokens = CodexTokens.of(context);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: tokens.surfaceCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? Colors.orange.withValues(alpha: 0.15) : Colors.orange.withValues(alpha: 0.15),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withValues(alpha: 0.05),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFA855F7), Color(0xFF7C3AED)],
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.collections_bookmark_rounded, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.outfit(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
              ),
              PopupMenuButton<String>(
                icon: Icon(Icons.more_vert_rounded, color: isDark ? Colors.grey : Colors.black54),
                onSelected: (val) {
                  if (val == 'share') {
                    SharePlus.instance.share(
                      ShareParams(
                        text: l10n.readingListShareMessage(name, storyIds.length),
                      ),
                    );
                  } else if (val == 'delete') {
                    onDelete();
                  }
                },
                itemBuilder: (ctx) => [
                  PopupMenuItem(
                    value: 'share',
                    child: Row(
                      children: [
                        const Icon(Icons.share_rounded, size: 18),
                        const SizedBox(width: 8),
                        Text(l10n.share, style: GoogleFonts.outfit()),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        const Icon(Icons.delete_outline, size: 18, color: Colors.red),
                        const SizedBox(width: 8),
                        Text(l10n.delete, style: GoogleFonts.outfit(color: Colors.red)),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),

          Expanded(
            child: Text(
              description.isNotEmpty ? description : (l10n.localeName == 'tr' ? 'Açıklama belirtilmemiş' : 'No description provided'),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.outfit(
                fontSize: 13,
                color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                height: 1.4,
              ),
            ),
          ),
          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: isDark ? Colors.white10 : Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '${storyIds.length} ${l10n.localeName == 'tr' ? 'Hikaye' : 'Stories'}',
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.grey.shade300 : Colors.grey.shade700,
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: onOpen,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFA855F7),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  elevation: 1,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(
                  l10n.inceleAction,
                  style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// 8. DOWNLOADED STORY CARD (OFFLINE VIEW)
// ============================================================================
class _WebDownloadedStoryCard extends StatelessWidget {
  final String storyId;
  final String title;
  final String coverUrl;
  final String authorName;
  final bool isDark;
  final VoidCallback onDeleted;

  const _WebDownloadedStoryCard({
    required this.storyId,
    required this.title,
    required this.coverUrl,
    required this.authorName,
    required this.isDark,
    required this.onDeleted,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final safeCover = (coverUrl.isNotEmpty &&
            coverUrl.startsWith('http') &&
            !coverUrl.contains('picsum.photos'))
        ? coverUrl
        : '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: isDark ? 0.4 : 0.12),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (safeCover.isNotEmpty)
                    CodexCachedImage(
                      imageUrl: safeCover,
                      fit: BoxFit.cover,
                      memCacheWidth: 400,
                      errorWidget: Container(
                        color: CodexTokens.of(context).surfaceElevated,
                        child: Icon(Icons.book_rounded, size: 48, color: CodexTokens.of(context).textMuted),
                      ),
                    )
                  else
                    Container(
                      color: CodexTokens.of(context).surfaceElevated,
                      child: Icon(Icons.book_rounded, size: 48, color: CodexTokens.of(context).textMuted),
                    ),

                  // Offline Badge
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: const [
                          BoxShadow(color: Colors.black38, blurRadius: 4),
                        ],
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.offline_pin_rounded, color: Colors.white, size: 14),
                          SizedBox(width: 4),
                          Text(
                            'OFFLINE',
                            style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Bottom Action Bar
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withValues(alpha: 0.8),
                          ],
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ElevatedButton.icon(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (c) => WebReadingScreen(
                                    storyId: storyId,
                                    chapterId: "",
                                    storyTitle: title,
                                    imageUrl: safeCover,
                                  ),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFFF9800),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                            icon: const Icon(Icons.play_arrow_rounded, size: 16),
                            label: Text(l10n.readAction, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent, size: 20),
                            tooltip: l10n.delete,
                            onPressed: () async {
                              await OfflineService.deleteStory(storyId);
                              onDeleted();
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.outfit(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: isDark ? Colors.white : const Color(0xFF1E1E2C),
          ),
        ),
        if (authorName.isNotEmpty) ...[
          const SizedBox(height: 2),
          Text(
            authorName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.outfit(
              fontSize: 13,
              color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
            ),
          ),
        ],
      ],
    );
  }
}
