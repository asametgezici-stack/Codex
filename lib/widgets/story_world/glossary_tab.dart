import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/story_world_service.dart';
import '../../theme/app_theme.dart';

class GlossaryTab extends StatefulWidget {
  final String storyId;
  final bool isAuthor;
  final String searchQuery;
  final int readerChapterProgress;

  const GlossaryTab({
    super.key,
    required this.storyId,
    required this.isAuthor,
    required this.searchQuery,
    this.readerChapterProgress = 0,
  });

  @override
  State<GlossaryTab> createState() => _GlossaryTabState();
}

class _GlossaryTabState extends State<GlossaryTab> {
  static const List<String> _canonicalCategories = [
    'location',
    'item',
    'magic',
    'lore',
    'faction',
    'concept',
    'event',
  ];

  final _service = StoryWorldService();
  String _selectedCategory = 'all';
  final Set<String> _revealedSpoilers = {};

  /// Always resolves any legacy/localized value to a canonical lowercase English key.
  String _normalizeToCanonicalKey(dynamic raw) {
    final s = (raw ?? '').toString().trim().toLowerCase();
    if (s == 'location' ||
        s == 'place' ||
        s == 'konum' ||
        s == 'yer' ||
        s == 'mekan') {
      return 'location';
    }
    if (s == 'item' ||
        s == 'artifact' ||
        s == 'relic' ||
        s == 'eşya' ||
        s == 'esya' ||
        s == 'nesne') {
      return 'item';
    }
    if (s == 'magic' ||
        s == 'power' ||
        s == 'spell' ||
        s == 'büyü' ||
        s == 'buyu' ||
        s == 'güç') {
      return 'magic';
    }
    if (s == 'lore' ||
        s == 'myth' ||
        s == 'legend' ||
        s == 'efsane' ||
        s == 'mitoloji' ||
        s == 'tarihçe') {
      return 'lore';
    }
    if (s == 'faction' ||
        s == 'guild' ||
        s == 'house' ||
        s == 'clan' ||
        s == 'klan' ||
        s == 'hanedan' ||
        s == 'topluluk' ||
        s == 'örgüt') {
      return 'faction';
    }
    if (s == 'event' ||
        s == 'battle' ||
        s == 'war' ||
        s == 'olay' ||
        s == 'savaş' ||
        s == 'savas') {
      return 'event';
    }
    if (s == 'concept' ||
        s == 'term' ||
        s == 'terim' ||
        s == 'kavram') {
      return 'concept';
    }
    return 'concept';
  }

  /// Only localizes canonical keys at display time.
  String _localizedCategoryLabel(
    String canonicalKey,
    AppLocalizations l10n,
    bool isTr,
  ) {
    switch (canonicalKey) {
      case 'location':
        return l10n.typeLocation;
      case 'item':
        return l10n.typeItem;
      case 'magic':
        return l10n.typeMagic;
      case 'lore':
        return isTr ? 'Lore / Mit' : 'Lore';
      case 'faction':
        return l10n.factionsTab;
      case 'event':
        return isTr ? 'Olay' : 'Event';
      case 'concept':
      default:
        return isTr ? 'Kavram' : 'Concept';
    }
  }

  void _addOrEditTerm(BuildContext context, [DocumentSnapshot? doc]) {
    final l10n = AppLocalizations.of(context)!;
    final isTr = Localizations.localeOf(context).languageCode == 'tr';
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final docData = doc?.data() as Map<String, dynamic>?;
    final termController = TextEditingController(text: docData?['term']?.toString() ?? '');
    final defController = TextEditingController(text: docData?['definition']?.toString() ?? '');
    final existingUnlock =
        (docData?['unlocksAtChapterIndex'] as num?)?.toInt();
    final unlockChCtrl = TextEditingController(
      text: (existingUnlock != null && existingUnlock > 0)
          ? existingUnlock.toString()
          : '',
    );
    String canonicalKey = docData != null
        ? _normalizeToCanonicalKey(docData['category'] ?? docData['type'])
        : 'location';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (modalContext, setModalState) => Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1A1A2E) : Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          ),
          padding: EdgeInsets.only(
              bottom: MediaQuery.of(ctx).viewInsets.bottom +
                  MediaQuery.of(ctx).padding.bottom +
                  20,
              left: 20,
              right: 20,
              top: 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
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
                  doc == null ? l10n.newEntry : l10n.editEntry,
                  style: GoogleFonts.merriweather(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 20),
                _buildField(termController, l10n.termNameLabel, isDark),
                const SizedBox(height: 12),
                _buildField(defController, l10n.descriptionLabel, isDark,
                    maxLines: 4),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: canonicalKey,
                  dropdownColor:
                      isDark ? const Color(0xFF1A1A2E) : Colors.white,
                  decoration: InputDecoration(
                    labelText: l10n.type,
                    labelStyle: GoogleFonts.outfit(
                      color: isDark ? Colors.white38 : Colors.black38,
                    ),
                    filled: true,
                    fillColor: isDark
                        ? Colors.white.withValues(alpha: 0.05)
                        : Colors.black.withValues(alpha: 0.03),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  items: _canonicalCategories
                      .map((key) => DropdownMenuItem<String>(
                            value: key,
                            child: Text(
                              _localizedCategoryLabel(key, l10n, isTr),
                              style: GoogleFonts.outfit(
                                color: isDark ? Colors.white : Colors.black87,
                              ),
                            ),
                          ))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setModalState(() => canonicalKey = v);
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: unlockChCtrl,
                  keyboardType: TextInputType.number,
                  style: GoogleFonts.outfit(
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                  decoration: InputDecoration(
                    labelText: isTr
                        ? 'Spoiler Kalkanı: Açılacağı Bölüm # (Opsiyonel)'
                        : 'Spoiler Shield: Unlocks at Chapter # (Optional)',
                    labelStyle: GoogleFonts.outfit(
                      color: isDark ? Colors.white38 : Colors.black38,
                    ),
                    filled: true,
                    fillColor: isDark
                        ? Colors.white.withValues(alpha: 0.05)
                        : Colors.black.withValues(alpha: 0.03),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      if (termController.text.trim().isEmpty) return;
                      final parsedUnlock =
                          int.tryParse(unlockChCtrl.text.trim());
                      final payload = <String, dynamic>{
                        'term': termController.text.trim(),
                        'definition': defController.text.trim(),
                        // Always write canonical English keys — localize on display only!
                        'type': canonicalKey,
                        'category': canonicalKey,
                      };
                      if (parsedUnlock != null && parsedUnlock > 0) {
                        payload['unlocksAtChapterIndex'] = parsedUnlock;
                      } else if (doc != null) {
                        payload['unlocksAtChapterIndex'] = FieldValue.delete();
                      }
                      await _service.saveGlossaryTerm(
                        widget.storyId,
                        doc?.id,
                        payload,
                      );
                      if (ctx.mounted) Navigator.pop(ctx);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber.shade700,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(l10n.save,
                        style: GoogleFonts.outfit(
                            fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        termController.dispose();
        defController.dispose();
        unlockChCtrl.dispose();
      });
    });
  }

  Widget _buildField(
      TextEditingController ctrl, String label, bool isDark,
      {int maxLines = 1}) {
    return TextField(
      controller: ctrl,
      maxLines: maxLines,
      style: GoogleFonts.outfit(
        color: isDark ? Colors.white : Colors.black87,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.outfit(
          color: isDark ? Colors.white38 : Colors.black38,
        ),
        filled: true,
        fillColor: isDark
            ? Colors.white.withValues(alpha: 0.05)
            : Colors.black.withValues(alpha: 0.03),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        // ─── Glossary Category Filter ───
        _buildCategoryFilter(isDark, l10n),
        const SizedBox(height: 8),

        // ─── Glossary Grid / List ───
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: _service.getGlossary(widget.storyId),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              var docs = snapshot.data?.docs ?? [];
              
              // Filter by horizontal canonical key filter
              if (_selectedCategory != 'all') {
                docs = docs.where((doc) {
                  final d = doc.data() as Map<String, dynamic>? ?? {};
                  return _normalizeToCanonicalKey(d['category'] ?? d['type']) ==
                      _selectedCategory;
                }).toList();
              }

              // Filter by search query
              if (widget.searchQuery.isNotEmpty) {
                docs = docs.where((doc) {
                  final d = doc.data() as Map<String, dynamic>? ?? {};
                  final term = (d['term'] as String? ?? '').toLowerCase();
                  final definition = (d['definition'] as String? ?? '').toLowerCase();
                  return term.contains(widget.searchQuery.toLowerCase()) ||
                      definition.contains(widget.searchQuery.toLowerCase());
                }).toList();
              }

              if (docs.isEmpty && !widget.isAuthor) {
                return _buildEmptyState(isDark, l10n);
              }

              return Stack(
                children: [
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final isGrid = constraints.maxWidth > 750;
                      if (isGrid) {
                        final crossAxisCount = constraints.maxWidth > 1150 ? 3 : 2;
                        return GridView.builder(
                          itemCount: docs.length,
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: crossAxisCount,
                            mainAxisSpacing: 14,
                            crossAxisSpacing: 14,
                            childAspectRatio: 2.2,
                          ),
                          itemBuilder: (context, index) {
                            final doc = docs[index];
                            final data = doc.data() as Map<String, dynamic>;
                            final canonical = _normalizeToCanonicalKey(
                                data['category'] ?? data['type']);
                            final (icon, color, gradient) =
                                _getIconData(canonical);
                            final unlocksAt =
                                (data['unlocksAtChapterIndex'] as num?)
                                        ?.toInt() ??
                                    0;
                            final isSpoilerLocked = !widget.isAuthor &&
                                unlocksAt > 0 &&
                                unlocksAt > widget.readerChapterProgress &&
                                !_revealedSpoilers.contains(doc.id);

                            return _PremiumGlossaryCard(
                              data: data,
                              icon: icon,
                              color: color,
                              gradient: gradient,
                              isDark: isDark,
                              isAuthor: widget.isAuthor,
                              searchQuery: widget.searchQuery,
                              unlocksAtChapterIndex: unlocksAt,
                              isSpoilerLocked: isSpoilerLocked,
                              onRevealSpoiler: () => setState(
                                  () => _revealedSpoilers.add(doc.id)),
                              onTap: () => _showTermDetailSheet(
                                context,
                                data,
                                canonical,
                                icon,
                                color,
                                gradient,
                                l10n,
                                isDark,
                              ),
                              onEdit: () => _addOrEditTerm(context, doc),
                              onDelete: () => _service.deleteGlossaryTerm(widget.storyId, doc.id),
                            );
                          },
                        );
                      }
                      return ListView.builder(
                        itemCount: docs.length,
                        padding: const EdgeInsets.fromLTRB(12, 4, 12, 80),
                        itemBuilder: (context, index) {
                          final doc = docs[index];
                          final data = doc.data() as Map<String, dynamic>;
                          final canonical = _normalizeToCanonicalKey(
                              data['category'] ?? data['type']);
                          final (icon, color, gradient) =
                              _getIconData(canonical);
                          final unlocksAt =
                              (data['unlocksAtChapterIndex'] as num?)?.toInt() ??
                                  0;
                          final isSpoilerLocked = !widget.isAuthor &&
                              unlocksAt > 0 &&
                              unlocksAt > widget.readerChapterProgress &&
                              !_revealedSpoilers.contains(doc.id);

                          return _PremiumGlossaryCard(
                            data: data,
                            icon: icon,
                            color: color,
                            gradient: gradient,
                            isDark: isDark,
                            isAuthor: widget.isAuthor,
                            searchQuery: widget.searchQuery,
                            unlocksAtChapterIndex: unlocksAt,
                            isSpoilerLocked: isSpoilerLocked,
                            onRevealSpoiler: () => setState(
                                () => _revealedSpoilers.add(doc.id)),
                            onTap: () => _showTermDetailSheet(
                              context,
                              data,
                              canonical,
                              icon,
                              color,
                              gradient,
                              l10n,
                              isDark,
                            ),
                            onEdit: () => _addOrEditTerm(context, doc),
                            onDelete: () => _service.deleteGlossaryTerm(widget.storyId, doc.id),
                          );
                        },
                      );
                    },
                  ),
                  if (widget.isAuthor)
                    Positioned(
                      right: 16,
                      bottom: 16,
                      child: GestureDetector(
                        onTap: () => _addOrEditTerm(context),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.green.shade600,
                                Colors.teal.shade700,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.green.withValues(alpha: 0.3),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.add_rounded,
                                  color: Colors.white, size: 20),
                              const SizedBox(width: 6),
                              Text(
                                l10n.newEntry,
                                style: GoogleFonts.outfit(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryFilter(bool isDark, AppLocalizations l10n) {
    final isTr = Localizations.localeOf(context).languageCode == 'tr';
    final categories = [
      {'key': 'all', 'label': l10n.all, 'color': Colors.amber.shade500, 'icon': Icons.all_inclusive_rounded},
      {'key': 'location', 'label': _localizedCategoryLabel('location', l10n, isTr), 'color': Colors.green.shade400, 'icon': Icons.map_rounded},
      {'key': 'item', 'label': _localizedCategoryLabel('item', l10n, isTr), 'color': Colors.orange.shade400, 'icon': Icons.backpack_rounded},
      {'key': 'magic', 'label': _localizedCategoryLabel('magic', l10n, isTr), 'color': Colors.purple.shade400, 'icon': Icons.auto_fix_high_rounded},
      {'key': 'lore', 'label': _localizedCategoryLabel('lore', l10n, isTr), 'color': Colors.amber.shade400, 'icon': Icons.auto_awesome_rounded},
      {'key': 'faction', 'label': _localizedCategoryLabel('faction', l10n, isTr), 'color': Colors.red.shade400, 'icon': Icons.shield_rounded},
      {'key': 'concept', 'label': _localizedCategoryLabel('concept', l10n, isTr), 'color': Colors.blue.shade400, 'icon': Icons.book_rounded},
      {'key': 'event', 'label': _localizedCategoryLabel('event', l10n, isTr), 'color': Colors.teal.shade400, 'icon': Icons.bolt_rounded},
    ];

    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final item = categories[index];
          final String key = item['key'] as String;
          final String label = item['label'] as String;
          final Color color = item['color'] as Color;
          final IconData icon = item['icon'] as IconData;
          final isSelected = _selectedCategory == key;

          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = key),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOutCubic,
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: isSelected
                    ? color.withValues(alpha: 0.15)
                    : isDark
                        ? Colors.white.withValues(alpha: 0.03)
                        : Colors.black.withValues(alpha: 0.02),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected
                      ? color.withValues(alpha: 0.6)
                      : isDark
                          ? Colors.white.withValues(alpha: 0.05)
                          : Colors.black.withValues(alpha: 0.05),
                  width: isSelected ? 1.5 : 1.0,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: color.withValues(alpha: 0.2),
                          blurRadius: 8,
                          spreadRadius: 0,
                          offset: const Offset(0, 2),
                        ),
                      ]
                    : [],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    icon,
                    size: 14,
                    color: isSelected ? color : (isDark ? Colors.white38 : Colors.black38),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    label,
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                      color: isSelected ? color : (isDark ? Colors.white70 : Colors.black54),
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

  Widget _buildEmptyState(bool isDark, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.auto_stories_outlined,
              size: 60, color: isDark ? Colors.white12 : Colors.black12),
          const SizedBox(height: 12),
          Text(
            l10n.noEntriesYet,
            style: GoogleFonts.outfit(
              fontSize: 14,
              color: isDark ? Colors.white38 : Colors.black38,
            ),
          ),
        ],
      ),
    );
  }

  (IconData, Color, LinearGradient) _getIconData(String canonicalKey) {
    switch (canonicalKey) {
      case 'location':
        return (
          Icons.map_rounded,
          Colors.green.shade400,
          LinearGradient(colors: [Colors.green.shade900.withValues(alpha: 0.6), Colors.teal.shade900.withValues(alpha: 0.6)])
        );
      case 'item':
        return (
          Icons.backpack_rounded,
          Colors.orange.shade400,
          LinearGradient(colors: [Colors.orange.shade900.withValues(alpha: 0.6), Colors.brown.shade900.withValues(alpha: 0.6)])
        );
      case 'magic':
        return (
          Icons.auto_fix_high_rounded,
          Colors.purple.shade400,
          LinearGradient(colors: [Colors.purple.shade900.withValues(alpha: 0.6), Colors.indigo.shade900.withValues(alpha: 0.6)])
        );
      case 'lore':
        return (
          Icons.auto_awesome_rounded,
          Colors.amber.shade400,
          LinearGradient(colors: [Colors.amber.shade900.withValues(alpha: 0.6), Colors.deepOrange.shade900.withValues(alpha: 0.6)])
        );
      case 'faction':
        return (
          Icons.shield_rounded,
          Colors.red.shade400,
          LinearGradient(colors: [Colors.red.shade900.withValues(alpha: 0.6), Colors.pink.shade900.withValues(alpha: 0.6)])
        );
      case 'event':
        return (
          Icons.bolt_rounded,
          Colors.teal.shade400,
          LinearGradient(colors: [Colors.teal.shade900.withValues(alpha: 0.6), Colors.cyan.shade900.withValues(alpha: 0.6)])
        );
      case 'concept':
      default:
        return (
          Icons.book_rounded,
          Colors.blue.shade400,
          LinearGradient(colors: [Colors.blue.shade900.withValues(alpha: 0.6), Colors.cyan.shade900.withValues(alpha: 0.6)])
        );
    }
  }

  // ─── Codex Book Detail View (Ultra-Estetik Frosted Glass Sheet) ───
  void _showTermDetailSheet(
    BuildContext context,
    Map<String, dynamic> data,
    String canonicalKey,
    IconData icon,
    Color color,
    LinearGradient gradient,
    AppLocalizations l10n,
    bool isDark,
  ) {
    final isTr = Localizations.localeOf(context).languageCode == 'tr';
    final displayType = _localizedCategoryLabel(canonicalKey, l10n, isTr);
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) {
        final codex = CodexTokens.of(ctx);
        return Container(
          height: MediaQuery.of(context).size.height * 0.65,
          decoration: BoxDecoration(
            color: codex.surfaceCard,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
            border: Border.all(
              color: color.withValues(alpha: 0.35),
              width: 1.2,
            ),
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              // Drag Handle
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Large Glowing Spellbook Icon
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [color.withValues(alpha: 0.2), color.withValues(alpha: 0.05)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          border: Border.all(
                            color: color.withValues(alpha: 0.4),
                            width: 2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: color.withValues(alpha: 0.25),
                              blurRadius: 20,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Icon(
                          icon,
                          color: color,
                          size: 48,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Category Label Badge
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: color.withValues(alpha: 0.3)),
                        ),
                        child: Text(
                          displayType.toUpperCase(),
                          style: GoogleFonts.outfit(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: color,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Title (Term)
                      Text(
                        data['term'] ?? '',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.merriweather(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Divider Line
                      Container(
                        width: 60,
                        height: 2,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.transparent, color, Colors.transparent],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Definition/Content
                      Text(
                        data['definition'] ?? l10n.noDescription,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.outfit(
                          fontSize: 14,
                          height: 1.7,
                          color: isDark ? Colors.white70 : Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ═══════════════════════════════════════════════
// ─── Premium Glossary Card Widget ──────────────
// ═══════════════════════════════════════════════
class _PremiumGlossaryCard extends StatefulWidget {
  final Map<String, dynamic> data;
  final IconData icon;
  final Color color;
  final LinearGradient gradient;
  final bool isDark;
  final bool isAuthor;
  final String searchQuery;
  final int unlocksAtChapterIndex;
  final bool isSpoilerLocked;
  final VoidCallback? onRevealSpoiler;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _PremiumGlossaryCard({
    required this.data,
    required this.icon,
    required this.color,
    required this.gradient,
    required this.isDark,
    required this.isAuthor,
    required this.searchQuery,
    this.unlocksAtChapterIndex = 0,
    this.isSpoilerLocked = false,
    this.onRevealSpoiler,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  State<_PremiumGlossaryCard> createState() => _PremiumGlossaryCardState();
}

class _PremiumGlossaryCardState extends State<_PremiumGlossaryCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final term = widget.data['term'] ?? '';
    final definition = widget.data['definition'] ?? '';
    final isTr = Localizations.localeOf(context).languageCode == 'tr';

    final cardContent = AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: widget.isDark ? widget.gradient : null,
        color: widget.isDark
            ? null
            : Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: widget.color.withValues(alpha: 0.35),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: widget.color.withValues(alpha: widget.isDark ? 0.08 : 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Glowing Icon Container
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: widget.color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: widget.color.withValues(alpha: 0.4),
                width: 1,
              ),
            ),
            child: Icon(
              widget.icon,
              color: widget.color,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),

          // Title & Snippet
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: _buildHighlightedTerm(term)),
                    if (widget.isAuthor && widget.unlocksAtChapterIndex > 0) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.amber.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                              color: Colors.amber.withValues(alpha: 0.45)),
                        ),
                        child: Text(
                          isTr
                              ? 'Böl. ${widget.unlocksAtChapterIndex}+'
                              : 'Ch. ${widget.unlocksAtChapterIndex}+',
                          style: GoogleFonts.outfit(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w700,
                            color: Colors.amber.shade700,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  definition,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    color: widget.isDark ? Colors.white60 : Colors.black54,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),

          // Actions Button or Arrow
          if (widget.isAuthor)
            PopupMenuButton<String>(
              padding: EdgeInsets.zero,
              onSelected: (val) {
                if (val == 'edit') widget.onEdit();
                if (val == 'delete') widget.onDelete();
              },
              itemBuilder: (ctx) => [
                PopupMenuItem(
                  value: 'edit',
                  child: Row(
                    children: [
                      const Icon(Icons.edit_rounded, size: 18),
                      const SizedBox(width: 8),
                      Text(AppLocalizations.of(context)!.edit),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'delete',
                  child: Row(
                    children: [
                      const Icon(Icons.delete_rounded, size: 18, color: Colors.red),
                      const SizedBox(width: 8),
                      Text(AppLocalizations.of(context)!.delete, style: const TextStyle(color: Colors.red)),
                    ],
                  ),
                ),
              ],
              icon: Icon(
                Icons.more_vert_rounded,
                size: 20,
                color: widget.isDark ? Colors.white54 : Colors.black38,
              ),
            )
          else
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 14,
              color: widget.isDark ? Colors.white38 : Colors.black38,
            ),
        ],
      ),
    );

    if (widget.isSpoilerLocked) {
      return GestureDetector(
        onTap: widget.onRevealSpoiler,
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Stack(
              children: [
                ImageFiltered(
                  imageFilter: ImageFilter.blur(sigmaX: 9, sigmaY: 9),
                  child: IgnorePointer(child: cardContent),
                ),
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.62),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Colors.amber.withValues(alpha: 0.45),
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.visibility_off_rounded,
                            color: Color(0xFFFBBF24), size: 20),
                        const SizedBox(width: 10),
                        Flexible(
                          child: Text(
                            isTr
                                ? 'Spoiler (Bölüm ${widget.unlocksAtChapterIndex}) · Görmek için dokun'
                                : 'Spoiler (Ch. ${widget.unlocksAtChapterIndex}) · Tap to reveal',
                            style: GoogleFonts.outfit(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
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
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _isPressed ? 0.97 : 1.0,
          duration: const Duration(milliseconds: 150),
          child: cardContent,
        ),
      ),
    );
  }

  Widget _buildHighlightedTerm(String text) {
    final baseStyle = GoogleFonts.merriweather(
      fontWeight: FontWeight.bold,
      fontSize: 14,
      color: widget.isDark ? Colors.white : Colors.black87,
    );

    if (widget.searchQuery.isEmpty) {
      return Text(text, style: baseStyle);
    }

    final highlightStyle = GoogleFonts.merriweather(
      fontWeight: FontWeight.bold,
      fontSize: 14,
      color: Colors.amber.shade400,
    );

    final lowercaseText = text.toLowerCase();
    final lowercaseQuery = widget.searchQuery.toLowerCase();
    final spans = <TextSpan>[];
    int start = 0;
    int index;

    while ((index = lowercaseText.indexOf(lowercaseQuery, start)) != -1) {
      if (index > start) {
        spans.add(TextSpan(text: text.substring(start, index), style: baseStyle));
      }
      spans.add(TextSpan(text: text.substring(index, index + widget.searchQuery.length), style: highlightStyle));
      start = index + widget.searchQuery.length;
    }

    if (start < text.length) {
      spans.add(TextSpan(text: text.substring(start), style: baseStyle));
    }

    return RichText(
      text: TextSpan(children: spans),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}
