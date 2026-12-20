import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../theme/mobile_folio_theme.dart';
import '../widgets/common/codex_cached_image.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';

import '../widgets/story_world/characters_tab.dart';
import '../widgets/story_world/glossary_tab.dart';
import '../widgets/story_world/timeline_tab.dart';
import '../widgets/story_world/factions_tab.dart';
import '../widgets/story_world/world_map_tab.dart';
import '../widgets/story_world/character_relation_map.dart';
import '../widgets/story_world/bonus_lore_tab.dart';

class StoryWorldScreen extends StatefulWidget {
  final String storyId;
  final bool isAuthor;
  final String? storyTitle;

  const StoryWorldScreen({
    super.key,
    required this.storyId,
    required this.isAuthor,
    this.storyTitle,
  });

  @override
  State<StoryWorldScreen> createState() => _StoryWorldScreenState();
}

class _StoryWorldScreenState extends State<StoryWorldScreen> {
  int _selectedIndex = 0;
  bool _isSearching = false;
  final _searchController = TextEditingController();
  String _searchQuery = "";
  String? _coverUrl;
  String? _authorId;
  int _readerChapterProgress = 0;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
    _loadStoryContext();
  }

  void _onSearchChanged() {
    if (mounted) setState(() => _searchQuery = _searchController.text);
  }

  Future<void> _loadStoryContext() async {
    try {
      final db = FirebaseFirestore.instance;
      final uid = FirebaseAuth.instance.currentUser?.uid;
      final futures = <Future<DocumentSnapshot>>[
        db.collection('stories').doc(widget.storyId).get(),
        if (uid != null && !widget.isAuthor)
          db
              .collection('users')
              .doc(uid)
              .collection('library')
              .doc(widget.storyId)
              .get(),
      ];
      final snaps = await Future.wait(futures);
      final storyDoc = snaps[0];
      String? cover;
      String? authorId;
      if (storyDoc.exists) {
        final sData = storyDoc.data() as Map<String, dynamic>? ?? {};
        cover = sData['coverUrl']?.toString();
        authorId = sData['authorId']?.toString();
      }
      int progress = 0;
      if (snaps.length > 1 && snaps[1].exists) {
        final lData = snaps[1].data() as Map<String, dynamic>? ?? {};
        final readList = lData['readChapters'] is List
            ? (lData['readChapters'] as List).length
            : 0;
        final readCount =
            (lData['readChaptersCount'] as num?)?.toInt() ?? readList;
        final lastIdx = (lData['lastChapterIndex'] as num?)?.toInt() ?? -1;
        progress = math.max(readCount, lastIdx >= 0 ? lastIdx + 1 : 0);
      }
      if (mounted) {
        setState(() {
          _coverUrl = cover;
          _authorId = authorId;
          _readerChapterProgress = progress;
        });
      }
    } catch (_) {}
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    final isTr = Localizations.localeOf(context).languageCode == 'tr';
    final tabs = [
      _TabItem(l10n.charactersTab, Icons.people_alt_rounded),
      _TabItem(l10n.glossaryTab, Icons.auto_stories_rounded),
      _TabItem(l10n.timelineTab, Icons.timeline_rounded),
      _TabItem(l10n.factionsTab, Icons.shield_rounded),
      _TabItem(l10n.worldMapTab, Icons.map_rounded),
      _TabItem(l10n.relationMapTab, Icons.hub_rounded),
      _TabItem(
        isTr ? 'Özel Lore' : 'Bonus Lore',
        Icons.workspace_premium_rounded,
      ),
    ];

    return Scaffold(
      backgroundColor: t.bgCanvas,
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          _buildEditorialBackground(),
          SafeArea(
            child: Column(
              children: [
                _buildEditorialAppBar(l10n),
                _buildPillTabBar(tabs),
                const SizedBox(height: 8),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 280),
                    transitionBuilder: (child, animation) => FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0.02, 0),
                          end: Offset.zero,
                        ).animate(CurvedAnimation(
                            parent: animation, curve: Curves.easeOut)),
                        child: child,
                      ),
                    ),
                    child: _buildCurrentTab(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════
  // ─── Editorial Backdrop ────────────────────────
  // ═══════════════════════════════════════════════
  Widget _buildEditorialBackground() {
    final t = context.folio;
    return Stack(
      fit: StackFit.expand,
      children: [
        if (_coverUrl != null && _coverUrl!.isNotEmpty)
          Opacity(
            opacity: 0.14,
            child: CodexCachedImage(
              imageUrl: _coverUrl!,
              fit: BoxFit.cover,
            ),
          )
        else
          Container(color: t.bgCanvas),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                t.bgCanvas.withValues(alpha: 0.72),
                t.bgCanvas.withValues(alpha: 0.96),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ═══════════════════════════════════════════════
  // ─── Editorial Header Bar ──────────────────────
  // ═══════════════════════════════════════════════
  Widget _buildEditorialAppBar(AppLocalizations l10n) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 6, 12, 10),
      child: FolioBentoCard(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        borderRadius: FolioMetrics.outerRadius,
        child: Row(
          children: [
            FolioIconButton(
              icon: Icons.arrow_back_rounded,
              size: 40,
              onPressed: () => Navigator.pop(context),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _isSearching
                  ? TextField(
                      controller: _searchController,
                      autofocus: true,
                      style: FolioTypography.body(
                        color: t.inkPrimary,
                        fontSize: 15,
                      ),
                      decoration: InputDecoration(
                        hintText: '${l10n.search}...',
                        hintStyle: FolioTypography.body(color: t.inkMuted),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          folioUpper(context, l10n.storyWorldTitle),
                          style: FolioTypography.mono(
                            fontSize: 9.5,
                            color: t.signalCoral,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          widget.storyTitle ?? '',
                          style: FolioTypography.display(
                            fontSize: 16,
                            color: t.inkPrimary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
            ),
            FolioIconButton(
              icon: _isSearching ? Icons.close_rounded : Icons.search_rounded,
              size: 40,
              onPressed: () => setState(() {
                _isSearching = !_isSearching;
                if (!_isSearching) _searchController.clear();
              }),
            ),
            if (widget.isAuthor) ...[
              const SizedBox(width: 6),
              FolioIconButton(
                icon: Icons.settings_rounded,
                size: 40,
                iconColor: t.signalCoral,
                backgroundColor: t.signalCoral.withValues(alpha: 0.12),
                borderColor: t.signalCoral.withValues(alpha: 0.3),
                onPressed: _showAuthorControls,
              ),
            ],
          ],
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════
  // ─── Kinetic Tab Strip ─────────────────────────
  // ═══════════════════════════════════════════════
  Widget _buildPillTabBar(List<_TabItem> tabs) {
    final t = context.folio;
    return SizedBox(
      height: 44,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: tabs.length,
        itemBuilder: (context, index) {
          final isSelected = _selectedIndex == index;
          final tab = tabs[index];

          return GestureDetector(
            onTap: () => setState(() => _selectedIndex = index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? t.contrastBlock : t.surfaceCard,
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                border: Border.all(
                  color: isSelected ? t.contrastBlock : t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    tab.icon,
                    size: 15,
                    color: isSelected ? t.signalCoral : t.inkMuted,
                  ),
                  const SizedBox(width: 7),
                  Text(
                    tab.label,
                    style: FolioTypography.body(
                      fontSize: 12.5,
                      fontWeight:
                          isSelected ? FontWeight.w700 : FontWeight.w600,
                      color: isSelected ? t.contrastInk : t.inkSecondary,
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

  // ═══════════════════════════════════════════════
  // ─── Tab Content Switch ────────────────────────
  // ═══════════════════════════════════════════════
  Widget _buildCurrentTab() {
    switch (_selectedIndex) {
      case 0:
        return CharactersTab(
          key: const ValueKey('characters'),
          storyId: widget.storyId,
          isAuthor: widget.isAuthor,
          searchQuery: _searchQuery,
          readerChapterProgress: _readerChapterProgress,
        );
      case 1:
        return GlossaryTab(
          key: const ValueKey('glossary'),
          storyId: widget.storyId,
          isAuthor: widget.isAuthor,
          searchQuery: _searchQuery,
          readerChapterProgress: _readerChapterProgress,
        );
      case 2:
        return TimelineTab(
          key: const ValueKey('timeline'),
          storyId: widget.storyId,
          isAuthor: widget.isAuthor,
          searchQuery: _searchQuery,
          readerChapterProgress: _readerChapterProgress,
        );
      case 3:
        return FactionsTab(
          key: const ValueKey('factions'),
          storyId: widget.storyId,
          isAuthor: widget.isAuthor,
          searchQuery: _searchQuery,
        );
      case 4:
        return WorldMapTab(
          key: const ValueKey('worldmap'),
          storyId: widget.storyId,
          isAuthor: widget.isAuthor,
        );
      case 5:
        return CharacterRelationMap(
          key: const ValueKey('relations'),
          storyId: widget.storyId,
          isAuthor: widget.isAuthor,
        );
      case 6:
        return BonusLoreTab(
          key: const ValueKey('bonus_lore'),
          storyId: widget.storyId,
          isAuthor: widget.isAuthor,
          authorId: _authorId,
          searchQuery: _searchQuery,
          readerChapterProgress: _readerChapterProgress,
        );
      default:
        return const SizedBox.shrink();
    }
  }

  void _showAuthorControls() {
    final l10n = AppLocalizations.of(context)!;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        final t = ctx.folio;
        return Container(
          height: MediaQuery.of(context).size.height * 0.6,
          decoration: BoxDecoration(
            color: t.surfaceCard,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(FolioMetrics.outerRadius),
            ),
            border: Border.all(
              color: t.borderSubtle,
              width: FolioMetrics.hairline,
            ),
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: t.inkMuted.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              FolioMonoBadge(
                label: folioUpper(context, l10n.authorControls),
                backgroundColor: t.signalCoral.withValues(alpha: 0.12),
                textColor: t.signalCoral,
                borderColor: t.signalCoral.withValues(alpha: 0.3),
                fontSize: 12.5,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
              ),
              const SizedBox(height: 18),
              Expanded(
                child: FutureBuilder<Map<String, int>>(
                  future: _getWorldStats(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: CommentListSkeleton(count: 3),
                      );
                    }
                    final stats = snapshot.data!;
                    return ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      children: [
                        FolioSectionHeader(
                          title: l10n.worldStats,
                        ),
                        const SizedBox(height: 14),
                        _buildStatBar(l10n.charactersTab,
                            stats['characters'] ?? 0, 20, t.petrolTeal),
                        _buildStatBar(l10n.glossaryTab, stats['glossary'] ?? 0,
                            30, t.statusSuccess),
                        _buildStatBar(l10n.timelineTab, stats['timeline'] ?? 0,
                            20, t.signalCoral),
                        _buildStatBar(l10n.factionsTab, stats['factions'] ?? 0,
                            10, t.contrastBlock),
                        _buildStatBar(l10n.relationMapTab,
                            stats['relations'] ?? 0, 20, t.statusDanger),
                        _buildStatBar(l10n.worldMapTab, stats['mapPins'] ?? 0,
                            15, t.petrolTeal),
                        _buildStatBar(
                          Localizations.localeOf(context).languageCode == 'tr'
                              ? 'Özel Lore'
                              : 'Bonus Lore',
                          stats['bonusLore'] ?? 0,
                          15,
                          const Color(0xFFD97706),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<Map<String, int>> _getWorldStats() async {
    final db = FirebaseFirestore.instance;
    final storyRef = db.collection('stories').doc(widget.storyId);
    final futures = await Future.wait([
      storyRef.collection('characters').count().get(),
      storyRef.collection('glossary').count().get(),
      storyRef.collection('timeline').count().get(),
      storyRef.collection('factions').count().get(),
      storyRef.collection('character_relations').count().get(),
      storyRef.collection('map_pins').count().get(),
      storyRef.collection('bonus_lore').count().get(),
    ]);
    return {
      'characters': futures[0].count ?? 0,
      'glossary': futures[1].count ?? 0,
      'timeline': futures[2].count ?? 0,
      'factions': futures[3].count ?? 0,
      'relations': futures[4].count ?? 0,
      'mapPins': futures[5].count ?? 0,
      'bonusLore': futures[6].count ?? 0,
    };
  }

  Widget _buildStatBar(String label, int value, int max, Color color) {
    final t = context.folio;
    final progress = (value / max).clamp(0.0, 1.0);
    final barColor = color == t.contrastBlock ? t.inkPrimary : color;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: FolioBentoCard(
        backgroundColor: t.surfaceElevated,
        borderRadius: FolioMetrics.midRadius,
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  label,
                  style: FolioTypography.body(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: t.inkPrimary,
                  ),
                ),
                Text(
                  '$value / $max',
                  style: FolioTypography.mono(
                    fontSize: 11.5,
                    color: barColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 6,
                backgroundColor: t.borderSubtle,
                valueColor: AlwaysStoppedAnimation(barColor),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabItem {
  final String label;
  final IconData icon;
  const _TabItem(this.label, this.icon);
}
