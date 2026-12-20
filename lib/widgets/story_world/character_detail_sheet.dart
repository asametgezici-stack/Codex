import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../../services/story_world_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../mobile/folio_buttons.dart';
import 'radar_chart_widget.dart';

/// A rich, premium bottom sheet showing a detailed character profile.
/// Includes: Parallax cinematic image header, status badge, personality radar chart,
/// first appearance, faction alignments, and full description.
class CharacterDetailSheet extends StatefulWidget {
  final Map<String, dynamic> characterData;
  final String characterId;
  final String storyId;
  final bool isAuthor;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const CharacterDetailSheet({
    super.key,
    required this.characterData,
    required this.characterId,
    required this.storyId,
    required this.isAuthor,
    this.onEdit,
    this.onDelete,
  });

  @override
  State<CharacterDetailSheet> createState() => _CharacterDetailSheetState();
}

class _CharacterDetailSheetState extends State<CharacterDetailSheet> {
  int _currentGalleryIndex = 0;

  Map<String, dynamic> get data => widget.characterData;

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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final name = data['name'] ?? l10n.unnamed;
    final role = data['role'] ?? '';
    final description = data['description'] ?? '';
    final status = data['status'] ?? 'alive';
    final firstAppearance = data['firstAppearance'] ?? '';
    final imageUrl = data['imageUrl'] as String?;
    final gallery = List<String>.from(data['gallery'] ?? []);
    final traitsRaw = data['traits'] as Map<String, dynamic>?;

    // Parse traits
    final traits = <String, double>{};
    if (traitsRaw != null) {
      for (final entry in traitsRaw.entries) {
        traits[entry.key] = (entry.value as num).toDouble();
      }
    }

    // Combine main image with gallery
    final allImages = <String>[];
    if (imageUrl != null && imageUrl.isNotEmpty) allImages.add(imageUrl);
    for (final g in gallery) {
      if (!allImages.contains(g)) allImages.add(g);
    }

    final statusColor = _statusColor(status);

    if (!kIsWeb) {
      final t = context.folio;
      return Container(
        height: MediaQuery.of(context).size.height * 0.85,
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
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(FolioMetrics.outerRadius),
          ),
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                if (allImages.isNotEmpty)
                  SliverAppBar(
                    expandedHeight: 320,
                    automaticallyImplyLeading: false,
                    backgroundColor: Colors.transparent,
                    pinned: true,
                    elevation: 0,
                    flexibleSpace: FlexibleSpaceBar(
                      background: Stack(
                        fit: StackFit.expand,
                        children: [
                          _buildGallery(allImages, isDark),
                          Positioned.fill(
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.black.withValues(alpha: 0.45),
                                    Colors.transparent,
                                    t.surfaceCard,
                                  ],
                                  stops: const [0.0, 0.55, 1.0],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    actions: [
                      if (widget.isAuthor) ...[
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: FolioIconButton(
                            icon: Icons.edit_rounded,
                            size: 38,
                            iconColor: t.petrolTeal,
                            onPressed: () {
                              Navigator.pop(context);
                              widget.onEdit?.call();
                            },
                          ),
                        ),
                        const SizedBox(width: 8),
                        Padding(
                          padding: const EdgeInsets.only(top: 6, right: 12),
                          child: FolioIconButton(
                            icon: Icons.delete_rounded,
                            size: 38,
                            iconColor: t.statusDanger,
                            onPressed: () => _showDeleteConfirm(context, l10n),
                          ),
                        ),
                      ],
                    ],
                  )
                else
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 10, 12, 4),
                      child: Row(
                        children: [
                          const Spacer(),
                          Container(
                            width: 40,
                            height: 4,
                            decoration: BoxDecoration(
                              color: t.inkMuted.withValues(alpha: 0.35),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          const Spacer(),
                          if (widget.isAuthor) ...[
                            FolioIconButton(
                              icon: Icons.edit_rounded,
                              size: 36,
                              iconColor: t.petrolTeal,
                              onPressed: () {
                                Navigator.pop(context);
                                widget.onEdit?.call();
                              },
                            ),
                            const SizedBox(width: 8),
                            FolioIconButton(
                              icon: Icons.delete_rounded,
                              size: 36,
                              iconColor: t.statusDanger,
                              onPressed: () => _showDeleteConfirm(context, l10n),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(18, 14, 18, 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (allImages.isNotEmpty)
                          Center(
                            child: Container(
                              width: 40,
                              height: 4,
                              margin: const EdgeInsets.only(bottom: 18),
                              decoration: BoxDecoration(
                                color: t.inkMuted.withValues(alpha: 0.35),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                name,
                                style: FolioTypography.display(
                                  fontSize: 24,
                                  color: t.inkPrimary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            _buildStatusBadge(status, isDark, l10n),
                          ],
                        ),
                        if (role.isNotEmpty) ...[
                          const SizedBox(height: 6),
                          Text(
                            role.toUpperCase(),
                            style: FolioTypography.mono(
                              fontSize: 11.5,
                              color: t.signalCoral,
                            ),
                          ),
                        ],
                        if (firstAppearance.isNotEmpty) ...[
                          const SizedBox(height: 14),
                          FolioBentoCard(
                            backgroundColor: t.surfaceElevated,
                            borderRadius: FolioMetrics.midRadius,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 9),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.bookmark_rounded,
                                    size: 15, color: t.petrolTeal),
                                const SizedBox(width: 6),
                                Text(
                                  '${l10n.firstAppearance}: $firstAppearance',
                                  style: FolioTypography.mono(
                                    fontSize: 11,
                                    color: t.inkSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        if (description.isNotEmpty) ...[
                          const SizedBox(height: 20),
                          Text(
                            description,
                            style: FolioTypography.body(
                              fontSize: 14.5,
                              height: 1.55,
                              color: t.inkPrimary,
                            ),
                          ),
                        ],
                        StreamBuilder<QuerySnapshot>(
                          stream: StoryWorldService().getFactions(widget.storyId),
                          builder: (context, snapshot) {
                            if (!snapshot.hasData) return const SizedBox.shrink();
                            final factionDocs = snapshot.data!.docs;
                            final characterFactions = factionDocs.where((doc) {
                              final fData = doc.data() as Map<String, dynamic>;
                              final members =
                                  List<String>.from(fData['members'] ?? []);
                              return members.contains(widget.characterId);
                            }).toList();

                            if (characterFactions.isEmpty) {
                              return const SizedBox.shrink();
                            }

                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 22),
                                FolioSectionHeader(
                                  title: l10n.factionsTab,
                                ),
                                const SizedBox(height: 10),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: characterFactions.map((fDoc) {
                                    final fData =
                                        fDoc.data() as Map<String, dynamic>;
                                    final fColor = Color(fData['color'] ??
                                        t.petrolTeal.toARGB32());
                                    return FolioMonoBadge(
                                      icon: Icons.shield_rounded,
                                      label: (fData['name'] ?? '').toString(),
                                      backgroundColor:
                                          fColor.withValues(alpha: 0.14),
                                      textColor: t.inkPrimary,
                                      borderColor:
                                          fColor.withValues(alpha: 0.35),
                                      fontSize: 11,
                                    );
                                  }).toList(),
                                ),
                              ],
                            );
                          },
                        ),
                        if (traits.isNotEmpty) ...[
                          const SizedBox(height: 24),
                          FolioSectionHeader(
                            title: l10n.personalityTraits,
                          ),
                          const SizedBox(height: 14),
                          Center(
                            child: FolioBentoCard(
                              backgroundColor: t.surfaceElevated,
                              borderRadius: FolioMetrics.outerRadius,
                              padding: const EdgeInsets.all(14),
                              child: RadarChartWidget(
                                traits: traits,
                                size: 200,
                                color: t.signalCoral,
                              ),
                            ),
                          ),
                        ],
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

    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF10101E) : const Color(0xFFF9F6FF),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.06)
              : Colors.black.withValues(alpha: 0.04),
        ),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // ─── Parallax Image Header ───
              if (allImages.isNotEmpty)
                SliverAppBar(
                  expandedHeight: 320,
                  automaticallyImplyLeading: false,
                  backgroundColor: Colors.transparent,
                  pinned: true,
                  elevation: 0,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Stack(
                      fit: StackFit.expand,
                      children: [
                        _buildGallery(allImages, isDark),
                        // Top Rounded/Fade Overlay
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.black.withValues(alpha: 0.5),
                                  Colors.transparent,
                                  isDark ? const Color(0xFF10101E) : const Color(0xFFF9F6FF),
                                ],
                                stops: const [0.0, 0.5, 1.0],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  actions: [
                    if (widget.isAuthor) ...[
                      _buildFloatingAction(
                        icon: Icons.edit_rounded,
                        color: Colors.blue,
                        onTap: () {
                          Navigator.pop(context);
                          widget.onEdit?.call();
                        },
                      ),
                      const SizedBox(width: 8),
                      _buildFloatingAction(
                        icon: Icons.delete_rounded,
                        color: Colors.red,
                        onTap: () {
                          _showDeleteConfirm(context, l10n);
                        },
                      ),
                      const SizedBox(width: 12),
                    ],
                  ],
                )
              else
                // In case there are no images, show a simple drag handle indicator spacer
                SliverToBoxAdapter(
                  child: Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      margin: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.grey.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ),

              // ─── Character Details Content ───
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Drag Handle if image is present
                      if (allImages.isNotEmpty)
                        Center(
                          child: Container(
                            width: 40,
                            height: 4,
                            margin: const EdgeInsets.only(bottom: 20),
                            decoration: BoxDecoration(
                              color: Colors.grey.withValues(alpha: 0.3),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),

                      // Name + Status Row
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              name,
                              style: GoogleFonts.merriweather(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: isDark ? Colors.white : Colors.black87,
                              ),
                            ),
                          ),
                          _buildStatusBadge(status, isDark, l10n),
                        ],
                      ),

                      // Role
                      if (role.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          role,
                          style: GoogleFonts.outfit(
                            fontSize: 14,
                            color: Colors.amber.shade500,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],

                      // ─── First Appearance ───
                      if (firstAppearance.isNotEmpty) ...[
                        const SizedBox(height: 14),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: isDark
                                ? Colors.white.withValues(alpha: 0.04)
                                : Colors.purple.withValues(alpha: 0.06),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.purple.withValues(alpha: 0.2),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.bookmark_rounded,
                                  size: 16, color: Colors.purple.shade300),
                              const SizedBox(width: 6),
                              Text(
                                '${l10n.firstAppearance}: $firstAppearance',
                                style: GoogleFonts.outfit(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: isDark ? Colors.white70 : Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],

                      // ─── Description ───
                      if (description.isNotEmpty) ...[
                        const SizedBox(height: 24),
                        Text(
                          description,
                          style: GoogleFonts.outfit(
                            fontSize: 14,
                            height: 1.6,
                            color: isDark ? Colors.white70 : Colors.black54,
                          ),
                        ),
                      ],

                      // ─── Faction Alignments (Emblems) ───
                      StreamBuilder<QuerySnapshot>(
                        stream: StoryWorldService().getFactions(widget.storyId),
                        builder: (context, snapshot) {
                          if (!snapshot.hasData) return const SizedBox.shrink();
                          final factionDocs = snapshot.data!.docs;
                          final characterFactions = factionDocs.where((doc) {
                            final fData = doc.data() as Map<String, dynamic>;
                            final members = List<String>.from(fData['members'] ?? []);
                            return members.contains(widget.characterId);
                          }).toList();

                          if (characterFactions.isEmpty) return const SizedBox.shrink();

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 24),
                              Text(
                                l10n.factionsTab,
                                style: GoogleFonts.outfit(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: isDark ? Colors.white : Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: characterFactions.map((fDoc) {
                                  final fData = fDoc.data() as Map<String, dynamic>;
                                  final fColor = Color(fData['color'] ?? Colors.purple.toARGB32());
                                  return Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: fColor.withValues(alpha: 0.15),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(color: fColor.withValues(alpha: 0.4)),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(Icons.shield_rounded, size: 16, color: fColor),
                                        const SizedBox(width: 6),
                                        Text(
                                          fData['name'] ?? '',
                                          style: GoogleFonts.outfit(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            color: isDark ? Colors.white70 : Colors.black87,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }).toList(),
                              ),
                            ],
                          );
                        },
                      ),

                      // ─── Personality Traits Radar ───
                      if (traits.isNotEmpty) ...[
                        const SizedBox(height: 28),
                        Text(
                          l10n.personalityTraits,
                          style: GoogleFonts.outfit(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Center(
                          child: RadarChartWidget(
                            traits: traits,
                            size: 200,
                            color: statusColor, // Matched with status neon color
                          ),
                        ),
                      ],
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

  Widget _buildGallery(List<String> images, bool isDark) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // PageView for gallery images
        PageView.builder(
          itemCount: images.length,
          onPageChanged: (index) => setState(() => _currentGalleryIndex = index),
          itemBuilder: (context, index) {
            return CachedNetworkImage(
              imageUrl: images[index],
              fit: BoxFit.cover,
              placeholder: (context, url) => const Center(
                child: CircularProgressIndicator(),
              ),
              errorWidget: (context, url, error) => Container(
                color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey[200],
                child: const Icon(Icons.person, size: 80, color: Colors.grey),
              ),
            );
          },
        ),

        // Indicator dots
        if (images.length > 1)
          Positioned(
            bottom: 24,
            left: 20,
            child: Row(
              children: List.generate(images.length, (index) {
                final isSelected = _currentGalleryIndex == index;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  width: isSelected ? 24 : 8,
                  height: 8,
                  margin: const EdgeInsets.only(right: 6),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.amber : Colors.white.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(4),
                  ),
                );
              }),
            ),
          ),
      ],
    );
  }

  Widget _buildFloatingAction(
      {required IconData icon,
      required Color color,
      required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(top: 8),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.5),
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.1),
            width: 1,
          ),
        ),
        child: Icon(icon, color: color, size: 20),
      ),
    );
  }

  void _showDeleteConfirm(BuildContext context, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteConfirmationTitle),
        content: Text(l10n.deleteConfirmationBody),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx); // Close dialog
              Navigator.pop(context); // Close sheet
              widget.onDelete?.call();
            },
            child: Text(l10n.delete, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(
      String status, bool isDark, AppLocalizations l10n) {
    Color statusColor = _statusColor(status);
    String statusText;
    IconData statusIcon;

    switch (status) {
      case 'dead':
        statusText = l10n.statusDead;
        statusIcon = Icons.dangerous_rounded;
        break;
      case 'missing':
        statusText = l10n.statusMissing;
        statusIcon = Icons.help_outline_rounded;
        break;
      case 'unknown':
        statusText = l10n.statusUnknown;
        statusIcon = Icons.question_mark_rounded;
        break;
      default:
        statusText = l10n.statusAlive;
        statusIcon = Icons.favorite_rounded;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: statusColor.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: statusColor.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(statusIcon, size: 14, color: statusColor),
          const SizedBox(width: 4),
          Text(
            statusText,
            style: GoogleFonts.outfit(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: statusColor,
            ),
          ),
        ],
      ),
    );
  }
}
