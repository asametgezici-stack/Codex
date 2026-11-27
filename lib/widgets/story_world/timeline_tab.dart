import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/story_world_service.dart';

class TimelineTab extends StatefulWidget {
  final String storyId;
  final bool isAuthor;
  final String searchQuery;

  const TimelineTab({
    super.key,
    required this.storyId,
    required this.isAuthor,
    required this.searchQuery,
  });

  @override
  State<TimelineTab> createState() => _TimelineTabState();
}

class _TimelineTabState extends State<TimelineTab> {
  final _service = StoryWorldService();

  void _addOrEditEvent(BuildContext context, [DocumentSnapshot? doc]) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final titleController = TextEditingController(text: doc?['title']);
    final dateController = TextEditingController(text: doc?['date'] ?? '');
    final descController = TextEditingController(text: doc?['description']);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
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
          top: 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              doc == null ? l10n.addEvent : l10n.editEvent,
              style: GoogleFonts.merriweather(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 20),
            _buildField(titleController, l10n.eventHint, isDark),
            const SizedBox(height: 12),
            _buildField(dateController, l10n.timelineDateLabel, isDark),
            const SizedBox(height: 12),
            _buildField(descController, l10n.descriptionLabel, isDark,
                maxLines: 3),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  await _service.saveTimelineEvent(widget.storyId, doc?.id, {
                    'title': titleController.text,
                    'date': dateController.text,
                    'description': descController.text,
                  });
                  if (mounted) Navigator.pop(ctx);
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
                    style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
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
            ? Colors.white.withOpacity(0.05)
            : Colors.black.withOpacity(0.03),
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

    return StreamBuilder<QuerySnapshot>(
      stream: _service.getTimeline(widget.storyId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final docs = (snapshot.data?.docs ?? []).where((doc) {
          if (widget.searchQuery.isEmpty) return true;
          final title = (doc['title'] as String? ?? '').toLowerCase();
          final desc = (doc['description'] as String? ?? '').toLowerCase();
          return title.contains(widget.searchQuery.toLowerCase()) ||
              desc.contains(widget.searchQuery.toLowerCase());
        }).toList();

        if (docs.isEmpty && !widget.isAuthor) {
          return _buildEmptyState(isDark, l10n);
        }

        return Stack(
          children: [
            if (docs.isEmpty)
              _buildEmptyState(isDark, l10n)
            else if (!widget.isAuthor)
              // ─── Reader View: Alternating Premium Timeline ───
              ListView.builder(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 80),
                itemCount: docs.length,
                itemBuilder: (context, index) {
                  final doc = docs[index];
                  final data = doc.data() as Map<String, dynamic>;
                  return _PremiumTimelineNode(
                    title: data['title'] ?? '',
                    date: data['date'] ?? '',
                    description: data['description'] ?? '',
                    isFirst: index == 0,
                    isLast: index == docs.length - 1,
                    index: index,
                    isDark: isDark,
                    onTap: () => _showChronicleDetailSheet(context, data, index, isDark, l10n),
                  );
                },
              )
            else
              // ─── Author View: Reorderable List for dragging ───
              ReorderableListView.builder(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 80),
                itemCount: docs.length,
                onReorder: (oldIdx, newIdx) {
                  final list =
                      List<DocumentSnapshot>.from(snapshot.data!.docs);
                  if (oldIdx < newIdx) newIdx -= 1;
                  final item = list.removeAt(oldIdx);
                  list.insert(newIdx, item);
                  _service.reorderTimeline(widget.storyId, list);
                },
                itemBuilder: (context, index) {
                  final doc = docs[index];
                  final data = doc.data() as Map<String, dynamic>;
                  return _PremiumTimelineCard(
                    key: ValueKey(doc.id),
                    data: data,
                    isDark: isDark,
                    index: index,
                    onTap: () => _showChronicleDetailSheet(context, data, index, isDark, l10n),
                    onEdit: () => _addOrEditEvent(context, doc),
                    onDelete: () =>
                        _service.deleteTimelineEvent(widget.storyId, doc.id),
                  );
                },
              ),
            if (widget.isAuthor)
              Positioned(
                right: 16,
                bottom: 16,
                child: GestureDetector(
                  onTap: () => _addOrEditEvent(context),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.orange.shade500,
                          Colors.deepOrange.shade700
                        ],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.orange.withOpacity(0.3),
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
                          l10n.addEvent,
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
    );
  }

  Widget _buildEmptyState(bool isDark, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.timeline_rounded,
              size: 60, color: isDark ? Colors.white12 : Colors.black12),
          const SizedBox(height: 12),
          Text(
            l10n.noEventsYet,
            style: GoogleFonts.outfit(
              fontSize: 14,
              color: isDark ? Colors.white38 : Colors.black38,
            ),
          ),
        ],
      ),
    );
  }

  // ─── Chronicle Detail Sheets ───
  void _showChronicleDetailSheet(
      BuildContext context, Map<String, dynamic> data, int index, bool isDark, AppLocalizations l10n) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          height: MediaQuery.of(context).size.height * 0.55,
          decoration: BoxDecoration(
            color: isDark ? const Color(0xE60D0D1E) : Colors.white.withOpacity(0.9),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(36)),
            border: Border.all(
              color: Colors.amber.withOpacity(0.3),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.amber.withOpacity(0.15),
                blurRadius: 30,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              // Drag handle
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Large gold star emblem
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.amber.withOpacity(0.1),
                          border: Border.all(
                            color: Colors.amber.withOpacity(0.4),
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.amber.withOpacity(0.2),
                              blurRadius: 15,
                            ),
                          ],
                        ),
                        child: Text(
                          '#${index + 1}',
                          style: GoogleFonts.outfit(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.amber,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Date label
                      if ((data['date'] as String? ?? '').isNotEmpty)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.amber.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.amber.withOpacity(0.35)),
                          ),
                          child: Text(
                            data['date'].toString().toUpperCase(),
                            style: GoogleFonts.outfit(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Colors.amber,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ),
                      const SizedBox(height: 16),

                      // Title
                      Text(
                        data['title'] ?? '',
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
                            colors: [Colors.transparent, Colors.amber, Colors.transparent],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Description
                      Text(
                        data['description'] ?? l10n.noDescription,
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
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════
// ─── Premium Alternating Timeline Node ─────────
// ═══════════════════════════════════════════════
class _PremiumTimelineNode extends StatelessWidget {
  final String title;
  final String date;
  final String description;
  final bool isFirst;
  final bool isLast;
  final int index;
  final bool isDark;
  final VoidCallback onTap;

  const _PremiumTimelineNode({
    required this.title,
    required this.date,
    required this.description,
    required this.isFirst,
    required this.isLast,
    required this.index,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isLeft = index % 2 == 0;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Left side
          Expanded(
            child: isLeft
                ? _buildCardSection(context)
                : _buildDateSection(),
          ),

          // Glowing neon path & pulsing dot
          _PulsingTimelineNode(isFirst: isFirst, isLast: isLast),

          // Right side
          Expanded(
            child: isLeft
                ? _buildDateSection()
                : _buildCardSection(context),
          ),
        ],
      ),
    );
  }

  Widget _buildCardSection(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.white.withOpacity(0.05)
                    : Colors.white.withOpacity(0.65),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.amber.withOpacity(0.2),
                  width: 1.2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.amber.withOpacity(isDark ? 0.04 : 0.02),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.merriweather(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  if (description.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.outfit(
                        fontSize: 10,
                        color: isDark ? Colors.white54 : Colors.black54,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDateSection() {
    return Align(
      alignment: index % 2 == 0 ? Alignment.centerRight : Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: index % 2 == 0 ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Text(
              '#${index + 1}',
              style: GoogleFonts.outfit(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.amber,
              ),
            ),
            if (date.isNotEmpty)
              Text(
                date,
                textAlign: index % 2 == 0 ? TextAlign.right : TextAlign.left,
                style: GoogleFonts.outfit(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: Colors.amber.shade700,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════
// ─── Pulsing Timeline Path Node ───────────────
// ═══════════════════════════════════════════════
class _PulsingTimelineNode extends StatefulWidget {
  final bool isFirst;
  final bool isLast;

  const _PulsingTimelineNode({required this.isFirst, required this.isLast});

  @override
  State<_PulsingTimelineNode> createState() => _PulsingTimelineNodeState();
}

class _PulsingTimelineNodeState extends State<_PulsingTimelineNode>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
    _animation = Tween<double>(begin: 1.0, end: 2.2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 32,
      child: Column(
        children: [
          Expanded(
            child: Container(
              width: 2.5,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: widget.isFirst
                      ? [Colors.transparent, Colors.amber.shade500]
                      : [Colors.amber.shade500, Colors.amber.shade500],
                ),
              ),
            ),
          ),
          
          // Glowing Pulse Dot
          Stack(
            alignment: Alignment.center,
            children: [
              AnimatedBuilder(
                animation: _animation,
                builder: (context, child) {
                  return Container(
                    width: 12 * _animation.value,
                    height: 12 * _animation.value,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.amber.withOpacity((1 - _controller.value).clamp(0.0, 1.0)),
                    ),
                  );
                },
              ),
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Colors.amber.shade400, Colors.orange.shade600],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.amber.withOpacity(0.6),
                      blurRadius: 8,
                      spreadRadius: 1.5,
                    ),
                  ],
                ),
              ),
            ],
          ),
          
          Expanded(
            child: Container(
              width: 2.5,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: widget.isLast
                      ? [Colors.amber.shade500, Colors.transparent]
                      : [Colors.amber.shade500, Colors.amber.shade500],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════
// ─── Premium Timeline Card Widget (Author) ─────
// ═══════════════════════════════════════════════
class _PremiumTimelineCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final bool isDark;
  final int index;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _PremiumTimelineCard({
    super.key,
    required this.data,
    required this.isDark,
    required this.index,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withOpacity(0.05)
                  : Colors.white.withOpacity(0.65),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.amber.withOpacity(0.25),
                width: 1.2,
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.drag_handle_rounded,
                    color: isDark ? Colors.white24 : Colors.black26),
                const SizedBox(width: 12),
                
                // Index Badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.amber.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.amber.withOpacity(0.3)),
                  ),
                  child: Text(
                    '#${index + 1}',
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.amber,
                    ),
                  ),
                ),
                const SizedBox(width: 12),

                Expanded(
                  child: GestureDetector(
                    onTap: onTap,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data['title'] ?? '',
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                        if (data['date'] != null && (data['date'] as String).isNotEmpty)
                          Text(
                            data['date'],
                            style: GoogleFonts.outfit(
                              fontSize: 11,
                              color: isDark ? Colors.white38 : Colors.black38,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.edit_rounded,
                      size: 18,
                      color: isDark ? Colors.blue.shade300 : Colors.blue),
                  onPressed: onEdit,
                ),
                IconButton(
                  icon: Icon(Icons.delete_rounded,
                      size: 18, color: Colors.red.shade400),
                  onPressed: onDelete,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
