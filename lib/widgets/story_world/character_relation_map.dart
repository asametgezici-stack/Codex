import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../../services/story_world_service.dart';
import '../../theme/app_theme.dart';

// ═══════════════════════════════════════════════
// ─── Data Model ────────────────────────────────
// ═══════════════════════════════════════════════
class _FamilyMember {
  final String id;
  final String name;
  final String? parentId;     // null = root ancestor
  final String relationLabel; // e.g. "Oğlu", "Kızı", "Eşi"
  final int order;

  _FamilyMember({
    required this.id,
    required this.name,
    this.parentId,
    required this.relationLabel,
    required this.order,
  });

  factory _FamilyMember.fromDoc(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>;
    return _FamilyMember(
      id: doc.id,
      name: d['name'] ?? '',
      parentId: d['parentId'] as String?,
      relationLabel: d['relationLabel'] ?? '',
      order: (d['order'] as int?) ?? 0,
    );
  }
}

// ═══════════════════════════════════════════════
// ─── Orthogonal Layout Engine ──────────────────
// ═══════════════════════════════════════════════
class _OrthogonalLayout {
  static const double nodeWidth = 130.0;
  static const double nodeHeight = 52.0;
  static const double horizontalGap = 28.0;
  static const double verticalGap = 70.0;

  final Map<String, Offset> positions = {};
  final Map<String, int> levels = {};
  double totalWidth = 0;
  double totalHeight = 0;

  void calculate(List<_FamilyMember> members) {
    if (members.isEmpty) return;

    final Map<String, _FamilyMember> byId = {for (var m in members) m.id: m};
    final Map<String, List<String>> childrenOf = {};

    for (var m in members) {
      if (m.parentId != null &&
          m.parentId!.isNotEmpty &&
          m.parentId != m.id &&
          byId.containsKey(m.parentId)) {
        childrenOf.putIfAbsent(m.parentId!, () => []).add(m.id);
      }
    }

    // Sort children by order before building spanning forest
    for (final key in childrenOf.keys) {
      childrenOf[key]!
          .sort((a, b) => (byId[a]?.order ?? 0).compareTo(byId[b]?.order ?? 0));
    }

    // Find roots (members with no valid external parent)
    final roots = members
        .where((m) =>
            m.parentId == null ||
            m.parentId!.isEmpty ||
            m.parentId == m.id ||
            !byId.containsKey(m.parentId))
        .map((r) => r.id)
        .toList();

    // Build an acyclic spanning forest so cyclic graphs never overflow the stack.
    final Set<String> claimed = {};
    final Map<String, List<String>> treeChildren = {};
    final List<String> effectiveRoots = [];

    void collectComponent(String rootId) {
      if (!claimed.add(rootId)) return;
      effectiveRoots.add(rootId);
      final queue = <String>[rootId];
      while (queue.isNotEmpty) {
        final current = queue.removeAt(0);
        final rawChildren = childrenOf[current] ?? const <String>[];
        for (final child in rawChildren) {
          if (claimed.add(child)) {
            treeChildren.putIfAbsent(current, () => []).add(child);
            queue.add(child);
          }
        }
      }
    }

    for (final r in roots) {
      collectComponent(r);
    }
    // Include disconnected pure-cycle components if any remain
    for (final m in members) {
      if (!claimed.contains(m.id)) {
        collectComponent(m.id);
      }
    }

    if (effectiveRoots.isEmpty) return;

    // Calculate levels
    for (final r in effectiveRoots) {
      _assignLevel(r, 0, treeChildren, <String>{});
    }

    // Calculate subtree widths
    final Map<String, double> subtreeWidths = {};
    _calcSubtreeWidth(effectiveRoots, treeChildren, subtreeWidths, <String>{});

    // Position nodes
    double startX = 40.0;
    for (final r in effectiveRoots) {
      _positionNode(r, startX, 40.0, treeChildren, subtreeWidths, <String>{});
      startX += (subtreeWidths[r] ?? nodeWidth) + horizontalGap;
    }

    // Calculate canvas bounds
    double maxX = 0, maxY = 0;
    for (var pos in positions.values) {
      if (pos.dx + nodeWidth > maxX) maxX = pos.dx + nodeWidth;
      if (pos.dy + nodeHeight > maxY) maxY = pos.dy + nodeHeight;
    }
    totalWidth = maxX + 60;
    totalHeight = maxY + 80;
  }

  void _assignLevel(String id, int level, Map<String, List<String>> childrenOf,
      Set<String> visited) {
    if (!visited.add(id)) return;
    levels[id] = level;
    final children = childrenOf[id] ?? const <String>[];
    for (var c in children) {
      _assignLevel(c, level + 1, childrenOf, visited);
    }
  }

  double _calcSubtreeWidth(
      List<String> nodeIds,
      Map<String, List<String>> childrenOf,
      Map<String, double> widths,
      Set<String> visited) {
    double total = 0;
    int count = 0;
    for (var id in nodeIds) {
      if (!visited.add(id)) continue;
      count++;
      final children = childrenOf[id] ?? const <String>[];
      if (children.isEmpty) {
        widths[id] = nodeWidth;
      } else {
        final childrenWidth =
            _calcSubtreeWidth(children, childrenOf, widths, visited);
        widths[id] = max(nodeWidth, childrenWidth);
      }
      total += widths[id]!;
    }
    if (count > 1) {
      total += (count - 1) * horizontalGap;
    }
    return total;
  }

  void _positionNode(
      String id,
      double x,
      double y,
      Map<String, List<String>> childrenOf,
      Map<String, double> subtreeWidths,
      Set<String> visited) {
    if (!visited.add(id)) return;
    final selfWidth = subtreeWidths[id] ?? nodeWidth;
    // Center the node within its subtree space
    final nodeX = x + (selfWidth - nodeWidth) / 2;
    positions[id] = Offset(nodeX, y);

    final children = childrenOf[id] ?? const <String>[];
    if (children.isEmpty) return;

    final childY = y + nodeHeight + verticalGap;
    double childX = x;
    for (var c in children) {
      final cWidth = subtreeWidths[c] ?? nodeWidth;
      _positionNode(c, childX, childY, childrenOf, subtreeWidths, visited);
      childX += cWidth + horizontalGap;
    }
  }
}

// ═══════════════════════════════════════════════
// ─── Emerald Glowing Orthogonal Painter ────────
// ═══════════════════════════════════════════════
class _OrthogonalPainter extends CustomPainter {
  final List<_FamilyMember> members;
  final Map<String, Offset> positions;
  final bool isDark;
  final double pulseValue; // 0.0 - 1.0 repeating animation

  // Emerald green palette
  static const _emerald = Color(0xFF2EC4B6);
  static const _emeraldGlow = Color(0xFF1A9E92);

  _OrthogonalPainter({
    required this.members,
    required this.positions,
    required this.isDark,
    required this.pulseValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final byId = {for (var m in members) m.id: m};

    for (var m in members) {
      if (m.parentId == null || m.parentId!.isEmpty) continue;
      if (!byId.containsKey(m.parentId)) continue;

      final parentPos = positions[m.parentId];
      final childPos = positions[m.id];
      if (parentPos == null || childPos == null) continue;

      // Orthogonal path points: parent bottom → mid → child top
      final px = parentPos.dx + _OrthogonalLayout.nodeWidth / 2;
      final py = parentPos.dy + _OrthogonalLayout.nodeHeight;
      final cx = childPos.dx + _OrthogonalLayout.nodeWidth / 2;
      final cy = childPos.dy;
      final midY = py + (cy - py) / 2;

      // Build path segments for orthogonal connector
      final segments = <Offset>[
        Offset(px, py),
        Offset(px, midY),
        Offset(cx, midY),
        Offset(cx, cy),
      ];

      final path = Path()
        ..moveTo(segments[0].dx, segments[0].dy);
      for (int i = 1; i < segments.length; i++) {
        path.lineTo(segments[i].dx, segments[i].dy);
      }

      // A: Outer glow track
      canvas.drawPath(
        path,
        Paint()
          ..color = _emeraldGlow.withValues(alpha: 0.15)
          ..strokeWidth = 6.0
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round,
      );

      // B: Main emerald line
      canvas.drawPath(
        path,
        Paint()
          ..color = _emerald.withValues(alpha: 0.65)
          ..strokeWidth = 2.2
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round,
      );

      // C: Traveling white light waves (ancestor → descendant)
      final totalLength = _pathLength(segments);
      if (totalLength < 1.0) continue;

      // 3 wave particles spaced evenly
      for (int w = 0; w < 3; w++) {
        final t = (pulseValue + w * 0.33) % 1.0;
        final pos = _pointAlongPath(segments, t, totalLength);

        // Bright white core
        canvas.drawCircle(
          pos,
          3.5,
          Paint()
            ..color = Colors.white.withValues(alpha: 0.9)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.0),
        );
        // Inner dot
        canvas.drawCircle(
          pos,
          1.8,
          Paint()..color = Colors.white,
        );
      }
    }
  }

  double _pathLength(List<Offset> segments) {
    double len = 0;
    for (int i = 1; i < segments.length; i++) {
      len += (segments[i] - segments[i - 1]).distance;
    }
    return len;
  }

  Offset _pointAlongPath(List<Offset> segments, double t, double totalLength) {
    final targetDist = t * totalLength;
    double accumulated = 0;

    for (int i = 1; i < segments.length; i++) {
      final segLen = (segments[i] - segments[i - 1]).distance;
      if (accumulated + segLen >= targetDist) {
        final ratio = (targetDist - accumulated) / segLen;
        return Offset(
          segments[i - 1].dx + (segments[i].dx - segments[i - 1].dx) * ratio,
          segments[i - 1].dy + (segments[i].dy - segments[i - 1].dy) * ratio,
        );
      }
      accumulated += segLen;
    }
    return segments.last;
  }

  @override
  bool shouldRepaint(covariant _OrthogonalPainter old) =>
      old.pulseValue != pulseValue ||
      old.isDark != isDark ||
      old.members != members ||
      old.positions != positions;
}

// ═══════════════════════════════════════════════
// ─── Main Widget ───────────────────────────────
// ═══════════════════════════════════════════════
class CharacterRelationMap extends StatefulWidget {
  final String storyId;
  final bool isAuthor;

  const CharacterRelationMap({
    super.key,
    required this.storyId,
    required this.isAuthor,
  });

  @override
  State<CharacterRelationMap> createState() => _CharacterRelationMapState();
}

class _CharacterRelationMapState extends State<CharacterRelationMap>
    with SingleTickerProviderStateMixin {
  final service = StoryWorldService();
  late AnimationController _pulseCtrl;
  int _tabIndex = 0; // 0 = tree view, 1 = more trees list
  String? _selectedTreeId;

  // Warm peach/salmon palette matching reference image
  static const _peachLight = Color(0xFFF5C6AA);
  static const _peachDark = Color(0xFFE8A882);
  static const _peachAccent = Color(0xFFD4956E);

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    )..repeat();
  }

  @override
  void dispose() {
    _pulseCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return Container(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.topCenter,
          radius: 1.6,
          colors: isDark
              ? [const Color(0xFF12121E), const Color(0xFF08080F)]
              : [const Color(0xFFFAF8F5), const Color(0xFFF0ECE6)],
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 8),
          // Inner tab bar
          _buildInnerTabBar(isDark, l10n),
          const SizedBox(height: 4),
          // Content
          Expanded(
            child: _tabIndex == 0
                ? _buildTreeViewTab(isDark, l10n)
                : _buildMoreTreesTab(isDark, l10n),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════
  // ─── Inner Tab Bar ─────────────────────────────
  // ═══════════════════════════════════════════════
  Widget _buildInnerTabBar(bool isDark, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _tabButton(
            icon: Icons.account_tree_rounded,
            label: l10n.familyTreeTab,
            active: _tabIndex == 0,
            onTap: () => setState(() => _tabIndex = 0),
            isDark: isDark,
          ),
          const SizedBox(width: 10),
          _tabButton(
            icon: Icons.folder_copy_rounded,
            label: l10n.moreFamilyTrees,
            active: _tabIndex == 1,
            onTap: () => setState(() => _tabIndex = 1),
            isDark: isDark,
          ),
        ],
      ),
    );
  }

  Widget _tabButton({
    required IconData icon,
    required String label,
    required bool active,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: active
              ? _peachAccent
              : isDark
                  ? Colors.white.withValues(alpha: 0.05)
                  : Colors.black.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(20),
          boxShadow: active
              ? [
                  BoxShadow(
                    color: _peachAccent.withValues(alpha: 0.35),
                    blurRadius: 12,
                    offset: const Offset(0, 3),
                  )
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon,
                size: 16,
                color: active
                    ? Colors.white
                    : isDark
                        ? Colors.white38
                        : Colors.black38),
            const SizedBox(width: 8),
            Text(
              label,
              style: GoogleFonts.outfit(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: active
                    ? Colors.white
                    : isDark
                        ? Colors.white54
                        : Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════
  // ─── Tab 0: Tree View ──────────────────────────
  // ═══════════════════════════════════════════════
  Widget _buildTreeViewTab(bool isDark, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    return StreamBuilder<QuerySnapshot>(
      stream: service.getFamilyTrees(widget.storyId),
      builder: (context, treeSnap) {
        if (treeSnap.connectionState == ConnectionState.waiting) {
          return Center(
              child: CircularProgressIndicator(color: _peachAccent));
        }

        final trees = treeSnap.data?.docs ?? [];
        if (trees.isEmpty) {
          return _buildEmptyTreeState(isDark, l10n);
        }

        // Auto-select first tree if none selected
        if (_selectedTreeId == null ||
            !trees.any((t) => t.id == _selectedTreeId)) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              setState(() => _selectedTreeId = trees.first.id);
            }
          });
          return Center(
              child: CircularProgressIndicator(color: _peachAccent));
        }

        // Tree selector + tree view
        final selectedTree = trees.firstWhere((t) => t.id == _selectedTreeId);
        final treeName =
            (selectedTree.data() as Map<String, dynamic>)['name'] ?? '';

        return Column(
          children: [
            // Tree selector dropdown
            if (trees.length > 1)
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: _buildTreeSelector(trees, isDark, l10n),
              ),

            // Tree header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Row(
                children: [
                  Icon(Icons.account_tree_rounded,
                      size: 18, color: _peachAccent),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      treeName,
                      style: GoogleFonts.merriweather(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                  ),
                  if (widget.isAuthor)
                    _miniAction(
                      Icons.person_add_alt_1_rounded,
                      l10n.addFamilyMember,
                      () => _showMemberForm(context, isDark, l10n, []),
                      isDark,
                    ),
                ],
              ),
            ),

            // Tree content
            Expanded(
              child: _buildFamilyTree(_selectedTreeId!, isDark, l10n),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTreeSelector(
      List<DocumentSnapshot> trees, bool isDark, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.04)
            : Colors.black.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
            color: isDark
                ? Colors.white.withValues(alpha: 0.06)
                : Colors.black.withValues(alpha: 0.06)),
      ),
      child: DropdownButton<String>(
        value: _selectedTreeId,
        isExpanded: true,
        underline: const SizedBox.shrink(),
        icon: Icon(Icons.keyboard_arrow_down_rounded,
            color: isDark ? Colors.white38 : Colors.black38),
        dropdownColor: isDark ? const Color(0xFF1A1A2E) : Colors.white,
        items: trees.map((t) {
          final name =
              (t.data() as Map<String, dynamic>)['name'] ?? '';
          return DropdownMenuItem(
            value: t.id,
            child: Text(
              name,
              style: GoogleFonts.outfit(
                  color: isDark ? Colors.white : Colors.black87),
            ),
          );
        }).toList(),
        onChanged: (v) => setState(() => _selectedTreeId = v),
      ),
    );
  }

  // ═══════════════════════════════════════════════
  // ─── Family Tree Canvas ────────────────────────
  // ═══════════════════════════════════════════════
  Widget _buildFamilyTree(String treeId, bool isDark, AppLocalizations l10n) {
    return StreamBuilder<QuerySnapshot>(
      stream: service.getFamilyMembers(widget.storyId, treeId),
      builder: (context, memberSnap) {
        if (memberSnap.connectionState == ConnectionState.waiting) {
          return Center(
              child: CircularProgressIndicator(color: _peachAccent));
        }

        final docs = memberSnap.data?.docs ?? [];
        if (docs.isEmpty) {
          return _buildEmptyMembersState(isDark, l10n);
        }

        final members = docs.map((d) => _FamilyMember.fromDoc(d)).toList();

        // Calculate layout
        final layout = _OrthogonalLayout();
        layout.calculate(members);

        final canvasW = max(layout.totalWidth, MediaQuery.of(context).size.width);
        final canvasH = max(layout.totalHeight, 400.0);

        return InteractiveViewer(
          boundaryMargin: const EdgeInsets.all(200),
          minScale: 0.3,
          maxScale: 2.5,
          constrained: false,
          child: SizedBox(
            width: canvasW,
            height: canvasH,
            child: Stack(
              children: [
                // Connector lines with animated light waves
                Positioned.fill(
                  child: AnimatedBuilder(
                    animation: _pulseCtrl,
                    builder: (context, _) {
                      return CustomPaint(
                        painter: _OrthogonalPainter(
                          members: members,
                          positions: layout.positions,
                          isDark: isDark,
                          pulseValue: _pulseCtrl.value,
                        ),
                      );
                    },
                  ),
                ),

                // Node cards
                ...members.map((m) {
                  final pos = layout.positions[m.id];
                  if (pos == null) return const SizedBox.shrink();

                  return Positioned(
                    left: pos.dx,
                    top: pos.dy,
                    child: _buildNodeCard(m, members, isDark, l10n),
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  // ═══════════════════════════════════════════════
  // ─── Node Card (Reference Image Style) ────────
  // ═══════════════════════════════════════════════
  Widget _buildNodeCard(
      _FamilyMember member, List<_FamilyMember> allMembers, bool isDark, AppLocalizations l10n) {
    final isRoot =
        member.parentId == null || member.parentId!.isEmpty;

    return GestureDetector(
      onTap: widget.isAuthor
          ? () => _showMemberOptions(context, member, allMembers, isDark, l10n)
          : null,
      child: Container(
        width: _OrthogonalLayout.nodeWidth,
        height: _OrthogonalLayout.nodeHeight,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [const Color(0xFF3A2A1E), const Color(0xFF2A1E16)]
                : [_peachLight, _peachDark],
          ),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isDark
                ? _peachAccent.withValues(alpha: 0.4)
                : Colors.white.withValues(alpha: 0.7),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? Colors.black.withValues(alpha: 0.3)
                  : _peachAccent.withValues(alpha: 0.18),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Name
            Text(
              member.name,
              style: GoogleFonts.outfit(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: isDark ? Colors.white : const Color(0xFF1E1B18),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
            // Relation label
            if (member.relationLabel.isNotEmpty) ...[
              const SizedBox(height: 2),
              Text(
                member.relationLabel,
                style: GoogleFonts.outfit(
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                  color: isDark
                      ? Colors.white70
                      : const Color(0xFF3E3731),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ] else if (isRoot) ...[
              const SizedBox(height: 2),
              Text(
                l10n.founderLabel,
                style: GoogleFonts.outfit(
                  fontSize: 9,
                  fontWeight: FontWeight.w500,
                  fontStyle: FontStyle.italic,
                  color: isDark
                      ? Colors.white54
                      : Colors.white.withValues(alpha: 0.7),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════
  // ─── Tab 1: More Trees List ────────────────────
  // ═══════════════════════════════════════════════
  Widget _buildMoreTreesTab(bool isDark, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    return StreamBuilder<QuerySnapshot>(
      stream: service.getFamilyTrees(widget.storyId),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return Center(
              child: CircularProgressIndicator(color: _peachAccent));
        }

        final trees = snap.data?.docs ?? [];

        return Column(
          children: [
            // Create new tree button
            if (widget.isAuthor)
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: GestureDetector(
                  onTap: () => _showCreateTreeDialog(context, isDark, l10n),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [_peachAccent, _peachDark],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: _peachAccent.withValues(alpha: 0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.add_rounded,
                            color: Colors.white, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          l10n.createFamilyTree,
                          style: GoogleFonts.outfit(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            // Tree list
            Expanded(
              child: trees.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.park_rounded,
                              size: 56,
                              color: isDark
                                  ? Colors.white12
                                  : Colors.black12),
                          const SizedBox(height: 12),
                          Text(
                            l10n.noFamilyTreesYet,
                            style: GoogleFonts.outfit(
                              fontSize: 14,
                              color: isDark
                                  ? Colors.white38
                                  : Colors.black38,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 80),
                      itemCount: trees.length,
                      itemBuilder: (ctx, i) {
                        final tree = trees[i];
                        final data =
                            tree.data() as Map<String, dynamic>;
                        final name = data['name'] ?? '';
                        final isSelected =
                            _selectedTreeId == tree.id;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedTreeId = tree.id;
                              _tabIndex = 0;
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? _peachAccent.withValues(alpha: 0.12)
                                  : isDark
                                      ? Colors.white.withValues(alpha: 0.03)
                                      : Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: isSelected
                                    ? _peachAccent.withValues(alpha: 0.5)
                                    : isDark
                                        ? Colors.white.withValues(alpha: 0.06)
                                        : Colors.black.withValues(alpha: 0.06),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(
                                      alpha: isDark ? 0.12 : 0.03),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: _peachAccent.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(Icons.account_tree_rounded,
                                      color: _peachAccent, size: 22),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Text(
                                    name,
                                    style: GoogleFonts.outfit(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: isDark
                                          ? Colors.white
                                          : Colors.black87,
                                    ),
                                  ),
                                ),
                                if (widget.isAuthor)
                                  GestureDetector(
                                    onTap: () => _confirmDeleteTree(
                                        context, tree.id, name, isDark, l10n),
                                    child: Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: Colors.red.withValues(alpha: 0.08),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(Icons.delete_outline_rounded,
                                          size: 18,
                                          color: Colors.red.shade400),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }

  // ═══════════════════════════════════════════════
  // ─── Empty States ──────────────────────────────
  // ═══════════════════════════════════════════════
  Widget _buildEmptyTreeState(bool isDark, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.park_rounded,
              size: 64, color: isDark ? Colors.white12 : Colors.black12),
          const SizedBox(height: 14),
          Text(
            l10n.noFamilyTreesYet,
            style: GoogleFonts.outfit(
              fontSize: 15,
              color: isDark ? Colors.white38 : Colors.black38,
            ),
            textAlign: TextAlign.center,
          ),
          if (widget.isAuthor) ...[
            const SizedBox(height: 20),
            GestureDetector(
              onTap: () => _showCreateTreeDialog(context, isDark, l10n),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                      colors: [_peachAccent, _peachDark]),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: _peachAccent.withValues(alpha: 0.3),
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
                    const SizedBox(width: 8),
                    Text(
                      l10n.createFamilyTree,
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildEmptyMembersState(bool isDark, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.person_add_alt_1_rounded,
              size: 56, color: isDark ? Colors.white12 : Colors.black12),
          const SizedBox(height: 12),
          Text(
            l10n.noMembersYet,
            style: GoogleFonts.outfit(
              fontSize: 14,
              color: isDark ? Colors.white38 : Colors.black38,
            ),
            textAlign: TextAlign.center,
          ),
          if (widget.isAuthor) ...[
            const SizedBox(height: 20),
            GestureDetector(
              onTap: () => _showMemberForm(context, isDark, l10n, []),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                decoration: BoxDecoration(
                  gradient:
                      LinearGradient(colors: [_peachAccent, _peachDark]),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: _peachAccent.withValues(alpha: 0.3),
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
                    const SizedBox(width: 8),
                    Text(
                      l10n.addFamilyMember,
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════
  // ─── Helper Widgets ────────────────────────────
  // ═══════════════════════════════════════════════
  Widget _miniAction(
      IconData icon, String tooltip, VoidCallback onTap, bool isDark) {
    return Tooltip(
      message: tooltip,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: _peachAccent.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 18, color: _peachAccent),
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════
  // ─── Create Tree Dialog ────────────────────────
  // ═══════════════════════════════════════════════
  void _showCreateTreeDialog(
      BuildContext context, bool isDark, AppLocalizations l10n) {
    final nameCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
        child: ClipRRect(
          borderRadius:
              const BorderRadius.vertical(top: Radius.circular(28)),
          child: Container(
            color: CodexTokens.of(ctx).surfaceCard,
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 44,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    l10n.createFamilyTree,
                    style: GoogleFonts.merriweather(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Family name
                  Text(
                    l10n.familyTreeName,
                    style: GoogleFonts.outfit(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white70 : Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: nameCtrl,
                    autofocus: true,
                    style: GoogleFonts.outfit(
                        color: isDark ? Colors.white : Colors.black87),
                    decoration: InputDecoration(
                      hintText: l10n.familyTreeNameHint,
                      hintStyle: GoogleFonts.outfit(
                          color: isDark ? Colors.white24 : Colors.black26),
                      filled: true,
                      fillColor: isDark
                          ? Colors.white.withValues(alpha: 0.04)
                          : Colors.black.withValues(alpha: 0.03),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        final name = nameCtrl.text.trim();
                        if (name.isEmpty) return;
                        final ref = await service.saveFamilyTree(
                          widget.storyId,
                          null,
                          {'name': name},
                        );
                        if (ctx.mounted) {
                          setState(() {
                            _selectedTreeId = ref.id;
                            _tabIndex = 0;
                          });
                          Navigator.pop(ctx);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _peachAccent,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16)),
                        elevation: 6,
                        shadowColor: _peachAccent.withValues(alpha: 0.4),
                      ),
                      child: Text(
                        l10n.createFamilyTree,
                        style: GoogleFonts.outfit(
                            fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
          ),
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════
  // ─── Member Add/Edit Form ──────────────────────
  // ═══════════════════════════════════════════════
  void _showMemberForm(
    BuildContext context,
    bool isDark,
    AppLocalizations l10n,
    List<_FamilyMember> existingMembers, {
    _FamilyMember? editMember,
  }) async {
    if (_selectedTreeId == null) return;
    final treeId = _selectedTreeId!;

    // Fetch current members fresh if not provided
    if (existingMembers.isEmpty && editMember == null) {
      final snap = await service
          .getFamilyMembers(widget.storyId, treeId)
          .first;
      if (!mounted) return;
      final members =
          snap.docs.map((d) => _FamilyMember.fromDoc(d)).toList();
      _showMemberFormDialog(
          context, isDark, l10n, treeId, members, editMember);
    } else {
      _showMemberFormDialog(
          context, isDark, l10n, treeId, existingMembers, editMember);
    }
  }

  void _showMemberFormDialog(
    BuildContext context,
    bool isDark,
    AppLocalizations l10n,
    String treeId,
    List<_FamilyMember> existingMembers,
    _FamilyMember? editMember,
  ) {
    final nameCtrl =
        TextEditingController(text: editMember?.name ?? '');
    final relationCtrl =
        TextEditingController(text: editMember?.relationLabel ?? '');
    final validParentIds = existingMembers
        .where((m) => editMember == null || m.id != editMember.id)
        .map((m) => m.id)
        .toSet();
    final rawParent = (editMember?.parentId ?? '').trim();
    String? parentId =
        (rawParent.isNotEmpty && validParentIds.contains(rawParent))
            ? rawParent
            : null;

    final isEditing = editMember != null;
    final isFirstMember = existingMembers.isEmpty;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Padding(
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
          child: ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(28)),
            child: Container(
              color: CodexTokens.of(ctx).surfaceCard,
              padding: const EdgeInsets.all(24),
              child: SingleChildScrollView(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Center(
                        child: Container(
                          width: 44,
                          height: 4,
                          decoration: BoxDecoration(
                            color: Colors.grey.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Title
                      Text(
                        isFirstMember
                            ? l10n.familyFounder
                            : isEditing
                                ? l10n.editFamilyMember
                                : l10n.addFamilyMember,
                        style: GoogleFonts.merriweather(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Name field
                      Text(
                        l10n.memberName,
                        style: GoogleFonts.outfit(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: _peachAccent,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _formTextField(nameCtrl, l10n.memberNameHint, isDark),
                      const SizedBox(height: 18),

                      // Parent selection (only if there are existing members)
                      if (!isFirstMember) ...[
                        Text(
                          l10n.relatedTo,
                          style: GoogleFonts.outfit(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: _peachAccent,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 2),
                          decoration: BoxDecoration(
                            color: isDark
                                ? Colors.white.withValues(alpha: 0.04)
                                : Colors.black.withValues(alpha: 0.03),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: DropdownButton<String?>(
                            value: parentId,
                            isExpanded: true,
                            underline: const SizedBox.shrink(),
                            hint: Text(
                              l10n.selectHint,
                              style: GoogleFonts.outfit(
                                  color: isDark
                                      ? Colors.white38
                                      : Colors.black38),
                            ),
                            icon: Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: isDark
                                    ? Colors.white38
                                    : Colors.black38),
                            dropdownColor: isDark
                                ? const Color(0xFF151528)
                                : Colors.white,
                            items: [
                              DropdownMenuItem<String?>(
                                value: null,
                                child: Text(
                                  l10n.selectNone,
                                  style: GoogleFonts.outfit(
                                    color: isDark
                                        ? Colors.white54
                                        : Colors.black45,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ),
                              ...existingMembers
                                  .where((m) =>
                                      editMember == null ||
                                      m.id != editMember.id)
                                  .map(
                                    (m) => DropdownMenuItem(
                                      value: m.id,
                                      child: Text(
                                        m.name,
                                        style: GoogleFonts.outfit(
                                          color: isDark
                                              ? Colors.white
                                              : Colors.black87,
                                        ),
                                      ),
                                    ),
                                  ),
                            ],
                            onChanged: (v) =>
                                setSheetState(() => parentId = v),
                          ),
                        ),
                        const SizedBox(height: 18),

                        // Relation label (what is this person to the parent)
                        if (parentId != null) ...[
                          Text(
                            l10n.relationLabelTitle,
                            style: GoogleFonts.outfit(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: _peachAccent,
                            ),
                          ),
                          const SizedBox(height: 8),
                          _formTextField(
                              relationCtrl, l10n.relationLabelHint, isDark),
                          const SizedBox(height: 18),
                        ],
                      ],

                      // Save button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            final name = nameCtrl.text.trim();
                            if (name.isEmpty) return;

                            final data = <String, dynamic>{
                              'name': name,
                              'parentId': parentId ?? '',
                              'relationLabel': relationCtrl.text.trim(),
                            };

                            service.saveFamilyMember(
                              widget.storyId,
                              treeId,
                              editMember?.id,
                              data,
                            );
                            Navigator.pop(ctx);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _peachAccent,
                            foregroundColor: Colors.white,
                            padding:
                                const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16)),
                            elevation: 6,
                            shadowColor:
                                _peachAccent.withValues(alpha: 0.4),
                          ),
                          child: Text(
                            l10n.save,
                            style: GoogleFonts.outfit(
                                fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _formTextField(
      TextEditingController ctrl, String hint, bool isDark) {
    return TextField(
      controller: ctrl,
      style: GoogleFonts.outfit(
          color: isDark ? Colors.white : Colors.black87),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.outfit(
            color: isDark ? Colors.white24 : Colors.black26),
        filled: true,
        fillColor: isDark
            ? Colors.white.withValues(alpha: 0.04)
            : Colors.black.withValues(alpha: 0.03),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════
  // ─── Member Actions ────────────────────────────
  // ═══════════════════════════════════════════════
  void _showMemberOptions(BuildContext context, _FamilyMember member,
      List<_FamilyMember> allMembers, bool isDark, AppLocalizations l10n) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => ClipRRect(
        borderRadius:
            const BorderRadius.vertical(top: Radius.circular(24)),
        child: Container(
          color: CodexTokens.of(ctx).surfaceCard,
          padding: const EdgeInsets.all(20),
          child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 44,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 16),

                // Name header
                Text(
                  member.name,
                  style: GoogleFonts.merriweather(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                if (member.relationLabel.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    member.relationLabel,
                    style: GoogleFonts.outfit(
                        fontSize: 13, color: _peachAccent),
                  ),
                ],
                const SizedBox(height: 20),

                // Add child
                _actionTile(
                  Icons.person_add_alt_1_rounded,
                  l10n.addFamilyMember,
                  isDark,
                  () {
                    Navigator.pop(ctx);
                    _showMemberFormDialog(
                      context,
                      isDark,
                      l10n,
                      _selectedTreeId!,
                      allMembers,
                      null,
                    );
                  },
                ),

                // Edit
                _actionTile(
                  Icons.edit_rounded,
                  l10n.editFamilyMember,
                  isDark,
                  () {
                    Navigator.pop(ctx);
                    _showMemberForm(context, isDark, l10n, allMembers,
                        editMember: member);
                  },
                ),

                // Delete
                _actionTile(
                  Icons.delete_outline_rounded,
                  l10n.deleteMember,
                  isDark,
                  () {
                    Navigator.pop(ctx);
                    _confirmDeleteMember(
                        context, member, isDark, l10n);
                  },
                  isDestructive: true,
                ),
                const SizedBox(height: 8),
              ],
            ),
        ),
      ),
    );
  }

  Widget _actionTile(IconData icon, String label, bool isDark,
      VoidCallback onTap,
      {bool isDestructive = false}) {
    final color = isDestructive
        ? Colors.red.shade400
        : isDark
            ? Colors.white70
            : Colors.black54;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        margin: const EdgeInsets.only(bottom: 6),
        decoration: BoxDecoration(
          color: isDark
              ? Colors.white.withValues(alpha: 0.04)
              : Colors.black.withValues(alpha: 0.02),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Icon(icon, size: 20, color: color),
            const SizedBox(width: 14),
            Text(
              label,
              style: GoogleFonts.outfit(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════
  // ─── Confirmations ─────────────────────────────
  // ═══════════════════════════════════════════════
  void _confirmDeleteTree(BuildContext context, String treeId,
      String treeName, bool isDark, AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor:
            isDark ? const Color(0xFF1A1A2E) : Colors.white,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          l10n.deleteFamilyTree,
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.black87,
          ),
        ),
        content: Text(
          l10n.familyTreeDeleteConfirm,
          style: GoogleFonts.outfit(
              color: isDark ? Colors.white70 : Colors.black54),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel,
                style: GoogleFonts.outfit(
                    color: isDark ? Colors.white54 : Colors.black45)),
          ),
          TextButton(
            onPressed: () {
              service.deleteFamilyTree(widget.storyId, treeId);
              if (_selectedTreeId == treeId) {
                setState(() => _selectedTreeId = null);
              }
              Navigator.pop(ctx);
            },
            child: Text(l10n.delete,
                style: GoogleFonts.outfit(color: Colors.red.shade400)),
          ),
        ],
      ),
    );
  }

  void _confirmDeleteMember(BuildContext context,
      _FamilyMember member, bool isDark, AppLocalizations l10n) {
    if (_selectedTreeId == null) return;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor:
            isDark ? const Color(0xFF1A1A2E) : Colors.white,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          l10n.deleteMember,
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.black87,
          ),
        ),
        content: Text(
          l10n.memberDeleteConfirm,
          style: GoogleFonts.outfit(
              color: isDark ? Colors.white70 : Colors.black54),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel,
                style: GoogleFonts.outfit(
                    color: isDark ? Colors.white54 : Colors.black45)),
          ),
          TextButton(
            onPressed: () {
              service.deleteFamilyMember(
                  widget.storyId, _selectedTreeId!, member.id);
              Navigator.pop(ctx);
            },
            child: Text(l10n.delete,
                style: GoogleFonts.outfit(color: Colors.red.shade400)),
          ),
        ],
      ),
    );
  }
}
