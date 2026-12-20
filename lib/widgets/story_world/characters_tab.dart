import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../../services/story_world_service.dart';
import '../../utils/image_operation_helper.dart';
import 'character_detail_sheet.dart';
import '../mobile/folio_bento.dart';

class CharactersTab extends StatefulWidget {
  final String storyId;
  final bool isAuthor;
  final String searchQuery;
  final int readerChapterProgress;

  const CharactersTab({
    super.key,
    required this.storyId,
    required this.isAuthor,
    this.searchQuery = '',
    this.readerChapterProgress = 0,
  });

  @override
  State<CharactersTab> createState() => _CharactersTabState();
}

class _CharactersTabState extends State<CharactersTab> {
  String _selectedStatus = 'all';
  final Set<String> _revealedSpoilers = {};

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final service = StoryWorldService();

    return Column(
      children: [
        // ─── Status Filter Rail ───
        _buildStatusFilterRail(isDark, l10n),
        const SizedBox(height: 8),

        // ─── Characters Grid ───
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: service.getCharacters(widget.storyId),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }

              var docs = snapshot.data!.docs;
              
              // Local filtering by search query
              if (widget.searchQuery.isNotEmpty) {
                docs = docs.where((d) {
                  final data = d.data() as Map<String, dynamic>;
                  final name = (data['name'] ?? '').toString().toLowerCase();
                  final role = (data['role'] ?? '').toString().toLowerCase();
                  return name.contains(widget.searchQuery.toLowerCase()) ||
                      role.contains(widget.searchQuery.toLowerCase());
                }).toList();
              }

              // Local filtering by status
              if (_selectedStatus != 'all') {
                docs = docs.where((d) {
                  final data = d.data() as Map<String, dynamic>;
                  return data['status'] == _selectedStatus;
                }).toList();
              }

              // Filter hidden items for non-authors
              if (!widget.isAuthor) {
                docs = docs.where((d) {
                  final data = d.data() as Map<String, dynamic>;
                  return !(data['isHidden'] == true);
                }).toList();
              }

              return Stack(
                children: [
                  if (docs.isEmpty)
                    _buildEmptyState(isDark, l10n)
                  else
                    LayoutBuilder(
                    builder: (context, constraints) {
                      final crossAxisCount = constraints.maxWidth > 1100
                          ? 5
                          : (constraints.maxWidth > 800
                              ? 4
                              : (constraints.maxWidth > 500 ? 3 : 2));
                      return GridView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          childAspectRatio: 0.68,
                        ),
                        itemCount: docs.length,
                        itemBuilder: (context, index) {
                          final doc = docs[index];
                          final data = doc.data() as Map<String, dynamic>;
                          final unlocksAt =
                              (data['unlocksAtChapterIndex'] as num?)?.toInt() ??
                                  0;
                          final isSpoilerLocked = !widget.isAuthor &&
                              unlocksAt > 0 &&
                              unlocksAt > widget.readerChapterProgress &&
                              !_revealedSpoilers.contains(doc.id);
                          return _PremiumPosterCharacterCard(
                            data: data,
                            isDark: isDark,
                            isAuthor: widget.isAuthor,
                            isHidden: data['isHidden'] == true,
                            unlocksAtChapterIndex: unlocksAt,
                            isSpoilerLocked: isSpoilerLocked,
                            onRevealSpoiler: () => setState(
                                () => _revealedSpoilers.add(doc.id)),
                            onTap: () => _showCharacterDetail(
                              context,
                              data,
                              doc.id,
                              widget.storyId,
                              widget.isAuthor,
                            ),
                            onEdit: () => _showCharacterForm(context,
                                initialData: data, docId: doc.id),
                            onDelete: () => service.deleteCharacter(widget.storyId, doc.id),
                          );
                        },
                      );
                    },
                  ),
                  if (widget.isAuthor)
                    Positioned(
                      right: 16,
                      bottom: 16,
                      child: _buildAddButton(context, isDark, l10n),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildStatusFilterRail(bool isDark, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    final statuses = [
      {'key': 'all', 'label': l10n.all, 'color': Colors.amber.shade500, 'icon': Icons.all_inclusive_rounded},
      {'key': 'alive', 'label': l10n.statusAlive, 'color': Colors.green.shade400, 'icon': Icons.favorite_rounded},
      {'key': 'dead', 'label': l10n.statusDead, 'color': Colors.red.shade400, 'icon': Icons.dangerous_rounded},
      {'key': 'missing', 'label': l10n.statusMissing, 'color': Colors.orange.shade400, 'icon': Icons.help_outline_rounded},
      {'key': 'unknown', 'label': l10n.statusUnknown, 'color': Colors.grey.shade400, 'icon': Icons.question_mark_rounded},
    ];

    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: statuses.length,
        itemBuilder: (context, index) {
          final item = statuses[index];
          final String key = item['key'] as String;
          final String label = item['label'] as String;
          final Color color = item['color'] as Color;
          final IconData icon = item['icon'] as IconData;
          final isSelected = _selectedStatus == key;

          return GestureDetector(
            onTap: () => setState(() => _selectedStatus = key),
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
          Icon(
            Icons.people_outline_rounded,
            size: 60,
            color: isDark ? Colors.white12 : Colors.black12,
          ),
          const SizedBox(height: 12),
          Text(
            l10n.noCharactersYet,
            style: GoogleFonts.outfit(
              fontSize: 14,
              color: isDark ? Colors.white38 : Colors.black38,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddButton(
      BuildContext context, bool isDark, AppLocalizations l10n) {
    final l10n = AppLocalizations.of(context)!;
    return GestureDetector(
      onTap: () => _showCharacterForm(context),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.amber.shade600, Colors.orange.shade700],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.amber.withValues(alpha: 0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.add_rounded, color: Colors.white, size: 20),
            const SizedBox(width: 6),
            Text(
              l10n.addCharacter,
              style: GoogleFonts.outfit(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showCharacterDetail(BuildContext context, Map<String, dynamic> data,
      String characterId, String storyId, bool isAuthor) {
    final service = StoryWorldService();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => CharacterDetailSheet(
        characterData: data,
        characterId: characterId,
        storyId: storyId,
        isAuthor: isAuthor,
        onEdit: () => _showCharacterForm(context, initialData: data, docId: characterId),
        onDelete: () => service.deleteCharacter(storyId, characterId),
      ),
    );
  }

  void _showCharacterForm(BuildContext context,
      {Map<String, dynamic>? initialData, String? docId}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final data = initialData;
    final nameCtrl = TextEditingController(text: data?['name'] ?? '');
    final roleCtrl = TextEditingController(text: data?['role'] ?? '');
    final descCtrl = TextEditingController(text: data?['description'] ?? '');
    final quoteCtrl = TextEditingController(text: data?['quote'] ?? '');
    final firstAppCtrl =
        TextEditingController(text: data?['firstAppearance'] ?? '');
    final existingUnlock =
        (data?['unlocksAtChapterIndex'] as num?)?.toInt();
    final unlockChCtrl = TextEditingController(
      text: (existingUnlock != null && existingUnlock > 0)
          ? existingUnlock.toString()
          : '',
    );
    final isTr = Localizations.localeOf(context).languageCode == 'tr';
    String selectedStatus = (data?['status'] ?? 'alive').toString();
    String imageUrl = (data?['imageUrl'] ?? '').toString();
    bool isHidden = data?['isHidden'] == true;
    bool uploadingImg = false;
    final existingTraits = data?['traits'] is Map
        ? Map<String, dynamic>.from(data!['traits'] as Map)
        : <String, dynamic>{};
    final Map<String, double> traits = {
      'strength': ((existingTraits['strength'] as num?)?.toDouble() ?? 50).clamp(0, 100),
      'intelligence': ((existingTraits['intelligence'] as num?)?.toDouble() ?? 50).clamp(0, 100),
      'charisma': ((existingTraits['charisma'] as num?)?.toDouble() ?? 50).clamp(0, 100),
      'courage': ((existingTraits['courage'] as num?)?.toDouble() ?? 50).clamp(0, 100),
      'magic': ((existingTraits['magic'] as num?)?.toDouble() ?? 50).clamp(0, 100),
    };
    final traitLabels = {
      'strength': l10n.worldTraitStrength,
      'intelligence': l10n.worldTraitIntelligence,
      'charisma': l10n.worldTraitCharisma,
      'courage': l10n.worldTraitCourage,
      'magic': l10n.worldTraitMagicSkill,
    };
    final service = StoryWorldService();
    final imageHelper = ImageOperationHelper();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Container(
          height: MediaQuery.of(context).size.height * 0.86,
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1A1A2E) : Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          ),
          padding: EdgeInsets.fromLTRB(
            20,
            20,
            20,
            MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  initialData == null ? l10n.addCharacter : l10n.editCharacter,
                  style: GoogleFonts.merriweather(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 16),

                // Portrait picker
                Row(
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundColor: Colors.amber.withValues(alpha: 0.16),
                      backgroundImage: imageUrl.startsWith('http')
                          ? NetworkImage(imageUrl)
                          : null,
                      child: !imageUrl.startsWith('http')
                          ? const Icon(Icons.person_rounded,
                              size: 28, color: Colors.amber)
                          : null,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: uploadingImg
                            ? null
                            : () async {
                                final file = await imageHelper.pickImage();
                                if (file == null) return;
                                setSheetState(() => uploadingImg = true);
                                try {
                                  final uploaded = await imageHelper.uploadImage(
                                    imageFile: file,
                                    folderName:
                                        'story_worlds/${widget.storyId}/characters',
                                  );
                                  if (uploaded != null) {
                                    setSheetState(() => imageUrl = uploaded);
                                  }
                                } finally {
                                  setSheetState(() => uploadingImg = false);
                                }
                              },
                        icon: uploadingImg
                            ? const SizedBox(
                                width: 14,
                                height: 14,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(Icons.add_a_photo_rounded, size: 16),
                        label: Text(
                          imageUrl.isNotEmpty
                              ? l10n.worldChangePortrait
                              : l10n.worldUploadPortrait,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                _buildTextField(nameCtrl, l10n.charNameLabel, isDark),
                const SizedBox(height: 12),
                _buildTextField(roleCtrl, l10n.charRoleLabel, isDark),
                const SizedBox(height: 12),
                _buildTextField(descCtrl, l10n.charDescLabel, isDark,
                    maxLines: 3),
                const SizedBox(height: 12),
                _buildTextField(
                  quoteCtrl,
                  l10n.worldSignatureQuoteOptional,
                  isDark,
                ),
                const SizedBox(height: 12),
                _buildTextField(
                    firstAppCtrl, l10n.firstAppearanceHint, isDark),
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
                const SizedBox(height: 12),

                // Status selector
                Text(
                  l10n.characterStatus,
                  style: GoogleFonts.outfit(
                    fontSize: 13,
                    color: isDark ? Colors.white70 : Colors.black54,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: ['alive', 'dead', 'missing', 'unknown']
                      .map((s) => ChoiceChip(
                            label: Text(_statusLabel(s, l10n)),
                            selected: selectedStatus == s,
                            selectedColor: _statusColor(s),
                            labelStyle: GoogleFonts.outfit(
                              fontSize: 12,
                              color: selectedStatus == s
                                  ? Colors.white
                                  : isDark
                                      ? Colors.white70
                                      : Colors.black54,
                            ),
                            onSelected: (val) {
                              if (val) {
                                setSheetState(
                                    () => selectedStatus = s);
                              }
                            },
                          ))
                      .toList(),
                ),
                const SizedBox(height: 16),

                // Character Traits (powers RadarChartWidget)
                Text(
                  l10n.worldTraitsRadarLabel,
                  style: GoogleFonts.outfit(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white70 : Colors.black54,
                  ),
                ),
                const SizedBox(height: 6),
                ...traits.entries.map((entry) {
                  return Row(
                    children: [
                      SizedBox(
                        width: 108,
                        child: Text(
                          '${traitLabels[entry.key] ?? entry.key} (${entry.value.round()})',
                          style: GoogleFonts.outfit(
                            fontSize: 12,
                            color: isDark ? Colors.white70 : Colors.black87,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Slider(
                          value: entry.value,
                          min: 0,
                          max: 100,
                          divisions: 20,
                          activeColor: Colors.amber.shade700,
                          onChanged: (v) =>
                              setSheetState(() => traits[entry.key] = v),
                        ),
                      ),
                    ],
                  );
                }),

                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  value: isHidden,
                  title: Text(
                    l10n.worldHideFromReadersSpoiler,
                    style: GoogleFonts.outfit(
                      fontSize: 13,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  onChanged: (v) => setSheetState(() => isHidden = v),
                ),

                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (nameCtrl.text.trim().isEmpty) return;
                      final parsedUnlock =
                          int.tryParse(unlockChCtrl.text.trim());
                      final charData = <String, dynamic>{
                        'name': nameCtrl.text.trim(),
                        'role': roleCtrl.text.trim(),
                        'description': descCtrl.text.trim(),
                        'quote': quoteCtrl.text.trim(),
                        'firstAppearance': firstAppCtrl.text.trim(),
                        'status': selectedStatus,
                        'imageUrl': imageUrl,
                        'isHidden': isHidden,
                        'traits': {
                          for (final e in traits.entries) e.key: e.value.round(),
                        },
                      };
                      if (parsedUnlock != null && parsedUnlock > 0) {
                        charData['unlocksAtChapterIndex'] = parsedUnlock;
                      } else if (docId != null) {
                        charData['unlocksAtChapterIndex'] = FieldValue.delete();
                      }
                      service.saveCharacter(
                          widget.storyId, docId, charData);
                      Navigator.pop(ctx);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber.shade700,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(
                      l10n.save,
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        nameCtrl.dispose();
        roleCtrl.dispose();
        descCtrl.dispose();
        quoteCtrl.dispose();
        firstAppCtrl.dispose();
        unlockChCtrl.dispose();
      });
    });
  }

  Widget _buildTextField(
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

  String _statusLabel(String s, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    switch (s) {
      case 'dead':
        return l10n.statusDead;
      case 'missing':
        return l10n.statusMissing;
      case 'unknown':
        return l10n.statusUnknown;
      default:
        return l10n.statusAlive;
    }
  }

  Color _statusColor(String s) {
    switch (s) {
      case 'dead':
        return Colors.red.shade400;
      case 'missing':
        return Colors.orange.shade400;
      case 'unknown':
        return Colors.grey;
      default:
        return Colors.green.shade400;
    }
  }
}

// ═══════════════════════════════════════════════
// ─── Premium Poster Character Card ────────────
// ═══════════════════════════════════════════════
class _PremiumPosterCharacterCard extends StatefulWidget {
  final Map<String, dynamic> data;
  final bool isDark;
  final bool isAuthor;
  final bool isHidden;
  final int unlocksAtChapterIndex;
  final bool isSpoilerLocked;
  final VoidCallback? onRevealSpoiler;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _PremiumPosterCharacterCard({
    required this.data,
    required this.isDark,
    required this.isAuthor,
    required this.isHidden,
    this.unlocksAtChapterIndex = 0,
    this.isSpoilerLocked = false,
    this.onRevealSpoiler,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  State<_PremiumPosterCharacterCard> createState() => _PremiumPosterCharacterCardState();
}

class _PremiumPosterCharacterCardState extends State<_PremiumPosterCharacterCard> {
  bool _isPressed = false;

  Color _statusColor(String status) {
    switch (status) {
      case 'dead':
        return Colors.red.shade400;
      case 'missing':
        return Colors.orange.shade400;
      case 'unknown':
        return Colors.grey.shade400;
      default:
        return Colors.green.shade400;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final name = widget.data['name'] ?? '';
    final role = widget.data['role'] ?? '';
    final status = widget.data['status'] ?? 'alive';
    final imageUrl = widget.data['imageUrl'] as String?;
    final color = _statusColor(status);

    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.isSpoilerLocked ? widget.onRevealSpoiler : widget.onTap,
      child: AnimatedScale(
        scale: _isPressed ? 0.95 : 1.0,
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOutBack,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: color.withValues(alpha: 0.35),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: widget.isDark ? 0.12 : 0.06),
                blurRadius: _isPressed ? 8 : 16,
                spreadRadius: _isPressed ? 0 : 2,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Background Poster Image
                if (imageUrl != null && imageUrl.isNotEmpty)
                  CachedNetworkImage(
                    imageUrl: imageUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => const Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                    errorWidget: (context, url, error) => _buildPlaceholder(),
                  )
                else
                  _buildPlaceholder(),

                // Cinematic Dark Gradient Overlay
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.0),
                          Colors.black.withValues(alpha: 0.4),
                          Colors.black.withValues(alpha: 0.95),
                        ],
                        stops: const [0.0, 0.45, 1.0],
                      ),
                    ),
                  ),
                ),

                // Info Overlay
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // Status Badge
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: color.withValues(alpha: 0.5),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: color,
                                boxShadow: [
                                  BoxShadow(
                                    color: color.withValues(alpha: 0.6),
                                    blurRadius: 4,
                                    spreadRadius: 1,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              _statusTextLabel(status, l10n),
                              style: GoogleFonts.outfit(
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 6),

                      // Name
                      Text(
                        name,
                        style: GoogleFonts.merriweather(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),

                      // Role
                      Text(
                        role,
                        style: GoogleFonts.outfit(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: Colors.white70,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),

                // Author Controls (Popup Menu)
                if (widget.isAuthor)
                  Positioned(
                    top: 6,
                    right: 6,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.5),
                        shape: BoxShape.circle,
                      ),
                      child: PopupMenuButton<String>(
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
                        icon: const Icon(
                          Icons.more_vert_rounded,
                          size: 18,
                          color: Colors.white70,
                        ),
                      ),
                    ),
                  ),

                // Hidden Overlay
                if (widget.isHidden)
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(22),
                        color: Colors.black.withValues(alpha: 0.55),
                      ),
                      child: const Center(
                        child: Icon(Icons.visibility_off_rounded,
                            color: Colors.white70, size: 28),
                      ),
                    ),
                  ),

                // Author Chapter Gate Badge
                if (widget.isAuthor && widget.unlocksAtChapterIndex > 0)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.72),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: Colors.amber.withValues(alpha: 0.65),
                        ),
                      ),
                      child: Text(
                        Localizations.localeOf(context).languageCode == 'tr'
                            ? 'Böl. ${widget.unlocksAtChapterIndex}+'
                            : 'Ch. ${widget.unlocksAtChapterIndex}+',
                        style: GoogleFonts.outfit(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w700,
                          color: Colors.amber.shade300,
                        ),
                      ),
                    ),
                  ),

                // Reader Chapter Spoiler Shield
                if (widget.isSpoilerLocked)
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(22),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                        child: Container(
                          color: Colors.black.withValues(alpha: 0.68),
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.visibility_off_rounded,
                                color: Color(0xFFFBBF24),
                                size: 30,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                Localizations.localeOf(context).languageCode ==
                                        'tr'
                                    ? 'Spoiler (Böl. ${widget.unlocksAtChapterIndex})'
                                    : 'Spoiler (Ch. ${widget.unlocksAtChapterIndex})',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.outfit(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                Localizations.localeOf(context).languageCode ==
                                        'tr'
                                    ? 'Görmek için dokun'
                                    : 'Tap to reveal',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.outfit(
                                  fontSize: 10.5,
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      color: const Color(0xFF1E1E2E),
      child: Center(
        child: Icon(
          Icons.person_rounded,
          size: 44,
          color: Colors.white24,
        ),
      ),
    );
  }

  String _statusTextLabel(String status, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    switch (status) {
      case 'dead':
        return folioUpper(context, l10n.statusDead);
      case 'missing':
        return folioUpper(context, l10n.statusMissing);
      case 'unknown':
        return folioUpper(context, l10n.statusUnknown);
      default:
        return folioUpper(context, l10n.statusAlive);
    }
  }
}
