import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../../services/age_eligibility_service.dart';
import '../../../theme/mobile_folio_theme.dart';
import '../../mobile/folio_bento.dart';
import '../../mobile/folio_buttons.dart';
import '../../../utils/co_author_helper.dart';
import '../../poster_card.dart';
import '../../../screens/story_detail_screen.dart';
import '../../../screens/create_story_screen.dart';

class MyStoriesTab extends StatefulWidget {
  final String userId;

  const MyStoriesTab({super.key, required this.userId});

  @override
  State<MyStoriesTab> createState() => _MyStoriesTabState();
}

class _MyStoriesTabState extends State<MyStoriesTab> {
  late Stream<QuerySnapshot> _storiesStream;
  final TextEditingController _searchCtrl = TextEditingController();
  String _searchQuery = '';
  String _selectedCategory = 'ALL';
  bool _canAccessMature = false;

  bool get _isOfficialLibrary => widget.userId == 'codex_library_official';

  @override
  void initState() {
    super.initState();
    _storiesStream = _buildStream(widget.userId);
    _loadMatureAccess();
  }

  @override
  void didUpdateWidget(covariant MyStoriesTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.userId != widget.userId) {
      _storiesStream = _buildStream(widget.userId);
      _searchCtrl.clear();
      _searchQuery = '';
      _selectedCategory = 'ALL';
    }
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Stream<QuerySnapshot> _buildStream(String uid) {
    return FirebaseFirestore.instance
        .collection('stories')
        .where(Filter.or(
          Filter('authorId', isEqualTo: uid),
          Filter('coAuthorIds', arrayContains: uid),
        ))
        .orderBy('publishedDate', descending: true)
        .limit(_isOfficialLibrary ? 80 : 50)
        .snapshots();
  }

  Future<void> _loadMatureAccess() async {
    final currentUid = FirebaseAuth.instance.currentUser?.uid;
    if (currentUid == null) return;
    final allowed =
        await AgeEligibilityService.canAccessMatureContent(currentUid);
    if (mounted && allowed != _canAccessMature) {
      setState(() => _canAccessMature = allowed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;
    final bool isOwner = currentUserId == widget.userId;

    return StreamBuilder<QuerySnapshot>(
      stream: _storiesStream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting &&
            !snapshot.hasData) {
          return Center(
            child: CircularProgressIndicator(color: t.signalCoral),
          );
        }

        final allDocs = (snapshot.data?.docs ?? []).where((doc) {
          final data = doc.data() as Map<String, dynamic>?;
          if (data == null || data['isPublished'] != true) return false;
          if (!isOwner && data['moderationHidden'] == true) return false;
          if (!isOwner &&
              !_canAccessMature &&
              AgeEligibilityService.isMatureStory(data)) {
            return false;
          }
          return true;
        }).toList();

        if (allDocs.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: FolioBentoCard(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: t.signalCoral.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        Icons.auto_stories_outlined,
                        size: 30,
                        color: t.signalCoral,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      l10n.noStoriesYet,
                      textAlign: TextAlign.center,
                      style: FolioTypography.display(
                        color: t.inkPrimary,
                        fontSize: 16,
                      ),
                    ),
                    if (isOwner) ...[
                      const SizedBox(height: 18),
                      FolioTactileButton(
                        label: l10n.createNewStory,
                        leadingIcon: Icons.add_rounded,
                        height: 44,
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const CreateStoryScreen(),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        }

        // Extract categories for official Codex Classics library filter
        final categories = <String>{};
        if (_isOfficialLibrary) {
          for (final doc in allDocs) {
            final d = doc.data() as Map<String, dynamic>;
            final cat = (d['category'] ?? '').toString().trim();
            if (cat.isNotEmpty) categories.add(cat);
            if (d['categories'] is List) {
              for (final c in d['categories'] as List) {
                final cs = c.toString().trim();
                if (cs.isNotEmpty) categories.add(cs);
              }
            }
          }
        }
        final sortedCategories = categories.toList()..sort();

        final q = _searchQuery.trim().toLowerCase();
        final docs = _isOfficialLibrary
            ? allDocs.where((doc) {
                final d = doc.data() as Map<String, dynamic>;
                if (_selectedCategory != 'ALL') {
                  final cat = (d['category'] ?? '').toString();
                  final cats = (d['categories'] is List)
                      ? (d['categories'] as List)
                          .map((e) => e.toString())
                          .toList()
                      : const <String>[];
                  if (cat != _selectedCategory &&
                      !cats.contains(_selectedCategory)) {
                    return false;
                  }
                }
                if (q.isNotEmpty) {
                  final title = (d['title'] ?? '').toString().toLowerCase();
                  final author = (d['realAuthorName'] ?? d['authorName'] ?? '')
                      .toString()
                      .toLowerCase();
                  return title.contains(q) || author.contains(q);
                }
                return true;
              }).toList()
            : allDocs;

        final grid = LayoutBuilder(
          builder: (context, constraints) {
            int crossAxisCount = constraints.maxWidth > 900
                ? 5
                : (constraints.maxWidth > 600 ? 3 : 2);

            if (_isOfficialLibrary && constraints.maxWidth <= 600) {
              crossAxisCount = 3;
            }

            final spacing = _isOfficialLibrary ? 12.0 : 18.0;

            if (docs.isEmpty) {
              return Padding(
                padding: const EdgeInsets.all(24),
                child: Center(
                  child: Text(
                    l10n.noResultsFound,
                    style: FolioTypography.body(
                      color: t.inkMuted,
                      fontSize: 13.5,
                    ),
                  ),
                ),
              );
            }

            return GridView.builder(
              padding: EdgeInsets.fromLTRB(
                16,
                _isOfficialLibrary ? 8 : 18,
                16,
                24,
              ),
              shrinkWrap: kIsWeb || _isOfficialLibrary,
              physics: (kIsWeb || _isOfficialLibrary)
                  ? const NeverScrollableScrollPhysics()
                  : const BouncingScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                childAspectRatio: 0.65,
                crossAxisSpacing: spacing,
                mainAxisSpacing: spacing,
              ),
              itemCount: docs.length,
              itemBuilder: (context, index) {
                final doc = docs[index];
                final data = doc.data() as Map<String, dynamic>;
                final sStats = data['stats'] as Map<String, dynamic>? ?? {};

                return GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => StoryDetailScreen(
                        storyTitle: data['title'] ?? '',
                        imageUrl: data['coverUrl'] ?? data['imageUrl'] ?? "",
                        storyId: doc.id,
                      ),
                    ),
                  ),
                  child: Hero(
                    tag: 'story_${doc.id}',
                    child: PosterCard(
                      title: data['title'] ?? l10n.untitled,
                      authorName: data['realAuthorName'] ??
                          data['authorName'] ??
                          l10n.anonymous,
                      imageUrl: data['coverUrl'] ?? data['imageUrl'] ?? "",
                      viewCount: sStats['views'] ?? 0,
                      commentCount: sStats['comments'] ?? 0,
                      voteCount: sStats['likes'] ?? 0,
                      isCompleted: data['isCompleted'] ?? false,
                      isOriginal: data['isOriginal'] ?? false,
                      isCodexLibrary: data['isCodexLibrary'] ??
                          (data['authorId'] == 'codex_library_official'),
                      isDuet: CoAuthorHelper.isCoAuthored(data),
                      coAuthorNames: CoAuthorHelper.parseCoAuthorNamesList(
                          data['coAuthorNames']),
                      hasAudio: (data['podcast'] is Map)
                          ? (data['podcast']['isEnabled'] ?? false)
                          : false,
                      isInteractive: data['storyFormat'] == 'interactive',
                    ),
                  ),
                );
              },
            );
          },
        );

        if (!_isOfficialLibrary) return grid;

        // Official Codex Library gets search + category filter bar
        return ListView(
          padding: EdgeInsets.zero,
          shrinkWrap: kIsWeb,
          physics: kIsWeb
              ? const NeverScrollableScrollPhysics()
              : const BouncingScrollPhysics(),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
              child: TextField(
                controller: _searchCtrl,
                onChanged: (v) => setState(() => _searchQuery = v),
                style: FolioTypography.body(color: t.inkPrimary, fontSize: 13.5),
                decoration: InputDecoration(
                  hintText: l10n.hikayeAraHint,
                  hintStyle:
                      FolioTypography.body(color: t.inkMuted, fontSize: 13),
                  prefixIcon: Icon(Icons.search_rounded,
                      size: 18, color: t.signalCoral),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: Icon(Icons.close_rounded,
                              size: 16, color: t.inkMuted),
                          onPressed: () {
                            _searchCtrl.clear();
                            setState(() => _searchQuery = '');
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: t.surfaceCard,
                  isDense: true,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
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
                    borderSide: BorderSide(color: t.signalCoral, width: 1.4),
                  ),
                ),
              ),
            ),
            if (sortedCategories.isNotEmpty)
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: sortedCategories.length + 1,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, idx) {
                    final isAll = idx == 0;
                    final catVal = isAll ? 'ALL' : sortedCategories[idx - 1];
                    final label = isAll ? l10n.all : catVal;
                    final selected = _selectedCategory == catVal;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedCategory = catVal),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 160),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: selected ? t.signalCoral : t.surfaceCard,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: selected ? t.signalCoral : t.borderSubtle,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            label,
                            style: FolioTypography.mono(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: selected ? Colors.white : t.inkSecondary,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            const SizedBox(height: 6),
            grid,
          ],
        );
      },
    );
  }
}
