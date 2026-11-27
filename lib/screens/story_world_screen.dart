import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../widgets/story_world/characters_tab.dart';
import '../widgets/story_world/glossary_tab.dart';
import '../widgets/story_world/timeline_tab.dart';
import '../widgets/story_world/factions_tab.dart';
import '../widgets/story_world/world_map_tab.dart';
import '../widgets/story_world/character_relation_map.dart';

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

class _StoryWorldScreenState extends State<StoryWorldScreen>
    with TickerProviderStateMixin {
  int _selectedIndex = 0;
  bool _isSearching = false;
  final _searchController = TextEditingController();
  String _searchQuery = "";
  late AnimationController _bgAnimController;
  late Animation<double> _bgAnimation;
  String? _coverUrl;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(
        () => setState(() => _searchQuery = _searchController.text));
    _bgAnimController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat(reverse: true);
    _bgAnimation = Tween<double>(begin: 0.0, end: 30.0).animate(
      CurvedAnimation(parent: _bgAnimController, curve: Curves.easeInOut),
    );
    _loadCover();
  }

  Future<void> _loadCover() async {
    final doc = await FirebaseFirestore.instance
        .collection('stories')
        .doc(widget.storyId)
        .get();
    if (doc.exists && mounted) {
      setState(() => _coverUrl = doc.data()?['coverUrl']);
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _bgAnimController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final tabs = [
      _TabItem(l10n.charactersTab, Icons.people_alt_rounded),
      _TabItem(l10n.glossaryTab, Icons.auto_stories_rounded),
      _TabItem(l10n.timelineTab, Icons.timeline_rounded),
      _TabItem(l10n.factionsTab, Icons.shield_rounded),
      _TabItem(l10n.worldMapTab, Icons.map_rounded),
      _TabItem(l10n.relationMapTab, Icons.hub_rounded),
    ];

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // ─── Animated Cinematic Background ───
          _buildCinematicBackground(isDark),

          // ─── Main Content ───
          SafeArea(
            child: Column(
              children: [
                // ─── App Bar ───
                _buildGlassAppBar(isDark, l10n),

                // ─── Tab Bar (Pill Scroll) ───
                _buildPillTabBar(tabs, isDark),

                const SizedBox(height: 8),

                // ─── Tab Content ───
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 350),
                    transitionBuilder: (child, animation) => FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0.03, 0),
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
  // ─── Cinematic Background ──────────────────────
  // ═══════════════════════════════════════════════
  Widget _buildCinematicBackground(bool isDark) {
    return AnimatedBuilder(
      animation: _bgAnimation,
      builder: (context, child) {
        return Stack(
          fit: StackFit.expand,
          children: [
            // Cover image or gradient fallback
            if (_coverUrl != null)
              Transform.scale(
                scale: 1.1,
                child: Transform.translate(
                  offset: Offset(0, _bgAnimation.value),
                  child: CachedNetworkImage(
                    imageUrl: _coverUrl!,
                    fit: BoxFit.cover,
                    errorWidget: (c, u, e) => _buildGradientFallback(isDark),
                  ),
                ),
              )
            else
              _buildGradientFallback(isDark),

            // Blur overlay
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 25, sigmaY: 25),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: isDark
                        ? [
                            Colors.black.withValues(alpha: 0.7),
                            const Color(0xFF0D0D1A).withValues(alpha: 0.9),
                          ]
                        : [
                            Colors.white.withValues(alpha: 0.5),
                            const Color(0xFFF5F0FF).withValues(alpha: 0.85),
                          ],
                  ),
                ),
              ),
            ),

            // Subtle animated particles/sparkles
            ...List.generate(6, (i) {
              final progress = (_bgAnimation.value + i * 5) % 30 / 30;
              return Positioned(
                left: (i * 67.0) % MediaQuery.of(context).size.width,
                top: progress * MediaQuery.of(context).size.height,
                child: Container(
                  width: 3 + (i % 3) * 2.0,
                  height: 3 + (i % 3) * 2.0,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.amber.withValues(alpha: 0.15 + (i % 3) * 0.05),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.amber.withValues(alpha: 0.1),
                        blurRadius: 6,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        );
      },
    );
  }

  Widget _buildGradientFallback(bool isDark) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [const Color(0xFF1A0A2E), const Color(0xFF16213E)]
              : [const Color(0xFFE8D5F5), const Color(0xFFD4E7FE)],
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════
  // ─── Glass App Bar ─────────────────────────────
  // ═══════════════════════════════════════════════
  Widget _buildGlassAppBar(bool isDark, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 4, 12, 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.06)
            : Colors.white.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : Colors.white.withValues(alpha: 0.6),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.05),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Back button
          _glassIconButton(
            icon: Icons.arrow_back_ios_rounded,
            onTap: () => Navigator.pop(context),
            isDark: isDark,
          ),
          const SizedBox(width: 12),

          // Title or Search
          Expanded(
            child: _isSearching
                ? TextField(
                    controller: _searchController,
                    autofocus: true,
                    style: GoogleFonts.outfit(
                      color: isDark ? Colors.white : Colors.black87,
                      fontSize: 15,
                    ),
                    decoration: InputDecoration(
                      hintText: '${l10n.search}...',
                      hintStyle: GoogleFonts.outfit(
                        color: isDark ? Colors.white38 : Colors.black26,
                      ),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.storyWorldTitle,
                        style: GoogleFonts.outfit(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: Colors.amber.shade400,
                          letterSpacing: 1.5,
                        ),
                      ),
                      Text(
                        widget.storyTitle ?? '',
                        style: GoogleFonts.merriweather(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
          ),

          // Search toggle
          _glassIconButton(
            icon: _isSearching ? Icons.close_rounded : Icons.search_rounded,
            onTap: () => setState(() {
              _isSearching = !_isSearching;
              if (!_isSearching) _searchController.clear();
            }),
            isDark: isDark,
          ),

          // Author controls
          if (widget.isAuthor) ...[
            const SizedBox(width: 6),
            _glassIconButton(
              icon: Icons.settings_rounded,
              onTap: _showAuthorControls,
              isDark: isDark,
              color: Colors.amber,
            ),
          ],
        ],
      ),
    );
  }

  Widget _glassIconButton({
    required IconData icon,
    required VoidCallback onTap,
    required bool isDark,
    Color? color,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isDark
              ? Colors.white.withValues(alpha: 0.06)
              : Colors.black.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          size: 20,
          color: color ?? (isDark ? Colors.white70 : Colors.black54),
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════
  // ─── Pill Tab Bar ──────────────────────────────
  // ═══════════════════════════════════════════════
  Widget _buildPillTabBar(List<_TabItem> tabs, bool isDark) {
    return SizedBox(
      height: 48,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
        itemCount: tabs.length,
        itemBuilder: (context, index) {
          final isSelected = _selectedIndex == index;
          final tab = tabs[index];

          return GestureDetector(
            onTap: () => setState(() => _selectedIndex = index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutBack,
              transform: Matrix4.identity()..scale(isSelected ? 1.05 : 1.0),
              transformAlignment: Alignment.center,
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                gradient: isSelected
                    ? LinearGradient(
                        colors: [
                          Colors.amber.shade500,
                          Colors.orange.shade800,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        )
                    : null,
                color: isSelected
                    ? null
                    : isDark
                        ? Colors.white.withValues(alpha: 0.04)
                        : Colors.white.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: isSelected
                      ? Colors.amber.withValues(alpha: 0.6)
                      : isDark
                          ? Colors.white.withValues(alpha: 0.05)
                          : Colors.black.withValues(alpha: 0.05),
                  width: isSelected ? 1.5 : 1.0,
                ),
                boxShadow: [
                  BoxShadow(
                    color: isSelected
                        ? Colors.orange.shade800.withValues(alpha: 0.35)
                        : Colors.black.withValues(alpha: isDark ? 0.08 : 0.015),
                    blurRadius: 14,
                    spreadRadius: 1,
                    offset: const Offset(0, 4),
                  ),
                  BoxShadow(
                    color: isSelected
                        ? Colors.amber.shade400.withValues(alpha: 0.2)
                        : Colors.transparent,
                    blurRadius: 6,
                    spreadRadius: -1,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedRotation(
                    duration: const Duration(milliseconds: 300),
                    turns: isSelected ? 0.02 : 0,
                    child: Icon(
                      tab.icon,
                      size: 16,
                      color: isSelected
                          ? Colors.white
                          : isDark
                              ? Colors.white54
                              : Colors.black45,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    tab.label,
                    style: GoogleFonts.outfit(
                      fontSize: 13,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.w600,
                      color: isSelected
                          ? Colors.white
                          : isDark
                              ? Colors.white70
                              : Colors.black54,
                      letterSpacing: 0.2,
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
        );
      case 1:
        return GlossaryTab(
          key: const ValueKey('glossary'),
          storyId: widget.storyId,
          isAuthor: widget.isAuthor,
          searchQuery: _searchQuery,
        );
      case 2:
        return TimelineTab(
          key: const ValueKey('timeline'),
          storyId: widget.storyId,
          isAuthor: widget.isAuthor,
          searchQuery: _searchQuery,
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
      default:
        return const SizedBox.shrink();
    }
  }

  void _showAuthorControls() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        height: MediaQuery.of(context).size.height * 0.6,
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1A1A2E) : Colors.white,
          borderRadius:
              const BorderRadius.vertical(top: Radius.circular(28)),
          border: Border.all(
            color: isDark
                ? Colors.white.withValues(alpha: 0.06)
                : Colors.black.withValues(alpha: 0.05),
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              l10n.authorControls,
              style: GoogleFonts.merriweather(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: FutureBuilder<Map<String, int>>(
                future: _getWorldStats(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(
                        child: CircularProgressIndicator());
                  }
                  final stats = snapshot.data!;
                  return ListView(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 20),
                    children: [
                      Text(
                        l10n.worldStats,
                        style: GoogleFonts.outfit(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.amber,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildStatBar(l10n.charactersTab,
                          stats['characters'] ?? 0, 20, Colors.blue),
                      _buildStatBar(l10n.glossaryTab,
                          stats['glossary'] ?? 0, 30, Colors.green),
                      _buildStatBar(l10n.timelineTab,
                          stats['timeline'] ?? 0, 20, Colors.orange),
                      _buildStatBar(l10n.factionsTab,
                          stats['factions'] ?? 0, 10, Colors.orange),
                      _buildStatBar(l10n.relationMapTab,
                          stats['relations'] ?? 0, 20, Colors.red),
                      _buildStatBar(l10n.worldMapTab,
                          stats['mapPins'] ?? 0, 15, Colors.teal),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<Map<String, int>> _getWorldStats() async {
    final db = FirebaseFirestore.instance;
    final storyRef = db.collection('stories').doc(widget.storyId);
    final futures = await Future.wait([
      storyRef.collection('characters').get(),
      storyRef.collection('glossary').get(),
      storyRef.collection('timeline').get(),
      storyRef.collection('factions').get(),
      storyRef.collection('character_relations').get(),
      storyRef.collection('map_pins').get(),
    ]);
    return {
      'characters': futures[0].size,
      'glossary': futures[1].size,
      'timeline': futures[2].size,
      'factions': futures[3].size,
      'relations': futures[4].size,
      'mapPins': futures[5].size,
    };
  }

  Widget _buildStatBar(String label, int value, int max, Color color) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final progress = (value / max).clamp(0.0, 1.0);
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  color: isDark ? Colors.white70 : Colors.black54,
                ),
              ),
              Text(
                '$value / $max',
                style: GoogleFonts.outfit(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor:
                  isDark ? Colors.white.withValues(alpha: 0.06) : Colors.grey[200],
              valueColor: AlwaysStoppedAnimation(color),
            ),
          ),
        ],
      ),
    );
  }
}

class _TabItem {
  final String label;
  final IconData icon;
  const _TabItem(this.label, this.icon);
}
