import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../../services/story_world_service.dart';
import '../../theme/app_theme.dart';

Color _parseFactionColor(dynamic raw, {Color fallback = Colors.purple}) {
  if (raw is int) return Color(raw);
  if (raw is num) return Color(raw.toInt());
  if (raw is String) {
    final clean = raw.replaceAll('#', '').trim();
    if (clean.length == 6) {
      final parsed = int.tryParse('FF$clean', radix: 16);
      if (parsed != null) return Color(parsed);
    } else if (clean.length == 8) {
      final parsed = int.tryParse(clean, radix: 16);
      if (parsed != null) return Color(parsed);
    }
  }
  return fallback;
}

class FactionsTab extends StatefulWidget {
  final String storyId;
  final bool isAuthor;
  final String searchQuery;

  const FactionsTab({
    super.key,
    required this.storyId,
    required this.isAuthor,
    this.searchQuery = '',
  });

  @override
  State<FactionsTab> createState() => _FactionsTabState();
}

class _FactionsTabState extends State<FactionsTab> {
  final _service = StoryWorldService();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Tek bir StreamBuilder ile karakterleri çekip Map haline getiriyoruz.
    return StreamBuilder<QuerySnapshot>(
      stream: _service.getCharacters(widget.storyId),
      builder: (context, charSnapshot) {
        final Map<String, Map<String, dynamic>> charactersMap = {};
        final List<Map<String, dynamic>> allCharactersList = [];

        if (charSnapshot.hasData) {
          for (var doc in charSnapshot.data!.docs) {
            final data = doc.data() as Map<String, dynamic>;
            data['id'] = doc.id;
            charactersMap[doc.id] = data;
            allCharactersList.add(data);
          }
        }

        return StreamBuilder<QuerySnapshot>(
          stream: _service.getFactions(widget.storyId),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            var docs = snapshot.data?.docs ?? [];
            if (widget.searchQuery.isNotEmpty) {
              docs = docs.where((d) {
                final data = d.data() as Map<String, dynamic>;
                final name = (data['name'] ?? '').toString().toLowerCase();
                final motto = (data['motto'] ?? '').toString().toLowerCase();
                return name.contains(widget.searchQuery.toLowerCase()) ||
                    motto.contains(widget.searchQuery.toLowerCase());
              }).toList();
            }

            if (docs.isEmpty && !widget.isAuthor) {
              return _buildEmptyState(isDark, l10n);
            }

            return Stack(
              children: [
                if (docs.isEmpty)
                  _buildEmptyState(isDark, l10n)
                else
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final isGrid = constraints.maxWidth > 750;
                      if (isGrid) {
                        final crossAxisCount = constraints.maxWidth > 1150 ? 3 : 2;
                        return GridView.builder(
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 80),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: crossAxisCount,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 16,
                            childAspectRatio: 1.55,
                          ),
                          itemCount: docs.length,
                          itemBuilder: (context, index) {
                            final doc = docs[index];
                            final data = doc.data() as Map<String, dynamic>;
                            return _FactionCard(
                              data: data,
                              isDark: isDark,
                              isAuthor: widget.isAuthor,
                              storyId: widget.storyId,
                              docId: doc.id,
                              charactersMap: charactersMap,
                              onTap: () => _showFactionDetail(context, data, charactersMap),
                              onEdit: () => _showFactionForm(context, allCharactersList, doc: doc),
                              onDelete: () => _service.deleteFaction(widget.storyId, doc.id),
                            );
                          },
                        );
                      }
                      return ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 80),
                        itemCount: docs.length,
                        itemBuilder: (context, index) {
                          final doc = docs[index];
                          final data = doc.data() as Map<String, dynamic>;
                          return _FactionCard(
                            data: data,
                            isDark: isDark,
                            isAuthor: widget.isAuthor,
                            storyId: widget.storyId,
                            docId: doc.id,
                            charactersMap: charactersMap,
                            onTap: () => _showFactionDetail(context, data, charactersMap),
                            onEdit: () => _showFactionForm(context, allCharactersList, doc: doc),
                            onDelete: () => _service.deleteFaction(widget.storyId, doc.id),
                          );
                        },
                      );
                    },
                  ),
                if (widget.isAuthor)
                  Positioned(
                    right: 16,
                    bottom: 16,
                    child: _buildAddButton(context, allCharactersList, isDark, l10n),
                  ),
              ],
            );
          },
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
          Icon(
            Icons.shield_outlined,
            size: 60,
            color: isDark ? Colors.white12 : Colors.black12,
          ),
          const SizedBox(height: 12),
          Text(
            l10n.noFactionsYet,
            style: GoogleFonts.outfit(
              fontSize: 14,
              color: isDark ? Colors.white38 : Colors.black38,
            ),
          ),
        ],
      ),
    );
  }

  void _showFactionDetail(
      BuildContext context, Map<String, dynamic> data, Map<String, Map<String, dynamic>> charactersMap) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final factionColor = _parseFactionColor(data['color']);

    final membersIds = List<String>.from(data['members'] ?? []);
    final leaderId = data['leader'] as String?;
    final leaderData = leaderId != null ? charactersMap[leaderId] : null;

    final powerValue = ((data['power'] ?? 50.0) as num).toDouble();
    final influenceValue = ((data['influence'] ?? 50.0) as num).toDouble();

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) {
        final codex = CodexTokens.of(ctx);
        return Container(
          height: MediaQuery.of(context).size.height * 0.8,
          decoration: BoxDecoration(
            color: codex.surfaceCard,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
            border: Border.all(
              color: factionColor.withValues(alpha: 0.35),
              width: 1.2,
            ),
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: isDark ? Colors.white24 : Colors.black12,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Banner Top Section
                      Center(
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: factionColor.withValues(alpha: 0.1),
                            border: Border.all(color: factionColor.withValues(alpha: 0.3), width: 2),
                            boxShadow: [
                              BoxShadow(
                                color: factionColor.withValues(alpha: 0.2),
                                blurRadius: 20,
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.shield_rounded,
                            size: 64,
                            color: factionColor,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Center(
                        child: Text(
                          data['name'] ?? '',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.merriweather(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                      ),
                      if ((data['motto'] ?? '').isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Center(
                          child: Text(
                            '"${data['motto']}"',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.outfit(
                              fontSize: 15,
                              fontStyle: FontStyle.italic,
                              color: factionColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 24),

                      // Description
                      Text(
                        l10n.factionDescription,
                        style: GoogleFonts.merriweather(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        data['description'] ?? l10n.noDescription,
                        style: GoogleFonts.outfit(
                          fontSize: 14,
                          height: 1.6,
                          color: isDark ? Colors.white70 : Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Power & Influence
                      Text(
                        l10n.factionPowerInfluence,
                        style: GoogleFonts.merriweather(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildDetailStatBar(l10n.factionPower, powerValue / 100, factionColor, isDark),
                      const SizedBox(height: 12),
                      _buildDetailStatBar(l10n.factionInfluence, influenceValue / 100, factionColor, isDark),
                      const SizedBox(height: 24),

                      // Leader Info
                      if (leaderData != null) ...[
                        Text(
                          l10n.factionLeader,
                          style: GoogleFonts.merriweather(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.black.withValues(alpha: 0.02),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: factionColor.withValues(alpha: 0.2)),
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 24,
                                backgroundColor: factionColor.withValues(alpha: 0.2),
                                backgroundImage: (leaderData['imageUrl'] != null && (leaderData['imageUrl'] as String).isNotEmpty)
                                    ? NetworkImage(leaderData['imageUrl'])
                                    : null,
                                child: (leaderData['imageUrl'] == null || (leaderData['imageUrl'] as String).isEmpty)
                                    ? Icon(Icons.person_rounded, color: factionColor)
                                    : null,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      leaderData['name'] ?? '',
                                      style: GoogleFonts.outfit(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: isDark ? Colors.white : Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      leaderData['role'] ?? l10n.factionLeaderRole,
                                      style: GoogleFonts.outfit(
                                        fontSize: 12,
                                        color: isDark ? Colors.white54 : Colors.black54,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: (leaderData['status']?.toString().toLowerCase() == 'alive' || leaderData['status'] == 'Yaşıyor')
                                      ? Colors.green.withValues(alpha: 0.15)
                                      : Colors.red.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  () {
                                    final raw = (leaderData['status'] ?? '').toString().trim();
                                    final lower = raw.toLowerCase();
                                    if (raw.isEmpty || lower == 'alive' || raw == 'Yaşıyor') return l10n.statusAlive;
                                    if (lower == 'deceased' || lower == 'dead' || raw == 'Öldü') return l10n.statusDead;
                                    if (lower == 'missing' || raw == 'Kayıp') return l10n.statusMissing;
                                    if (lower == 'unknown' || raw == 'Bilinmiyor') return l10n.statusUnknown;
                                    return raw;
                                  }(),
                                  style: GoogleFonts.outfit(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: (leaderData['status']?.toString().toLowerCase() == 'alive' || leaderData['status'] == 'Yaşıyor')
                                        ? Colors.green
                                        : Colors.red,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],

                      // Faction Members list
                      Text(
                        l10n.currentMembers,
                        style: GoogleFonts.merriweather(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 10),
                      if (membersIds.isEmpty)
                        Text(
                          l10n.factionNoMembers,
                          style: GoogleFonts.outfit(
                            fontSize: 13,
                            color: isDark ? Colors.white38 : Colors.black38,
                          ),
                        )
                      else
                        Column(
                          children: [
                            for (final mId in membersIds)
                              if (charactersMap[mId] != null)
                                Builder(builder: (context) {
                                  final mData = charactersMap[mId]!;
                                  return Container(
                                    margin: const EdgeInsets.only(bottom: 8),
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: isDark ? Colors.white.withValues(alpha: 0.03) : Colors.black.withValues(alpha: 0.01),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: isDark ? Colors.white10 : Colors.black12,
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 18,
                                          backgroundColor: factionColor.withValues(alpha: 0.1),
                                          backgroundImage: (mData['imageUrl'] != null && (mData['imageUrl'] as String).isNotEmpty)
                                              ? NetworkImage(mData['imageUrl'])
                                              : null,
                                          child: (mData['imageUrl'] == null || (mData['imageUrl'] as String).isEmpty)
                                              ? Icon(Icons.person_rounded, size: 16, color: factionColor)
                                              : null,
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                mData['name'] ?? '',
                                                style: GoogleFonts.outfit(
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w600,
                                                  color: isDark ? Colors.white : Colors.black87,
                                                ),
                                              ),
                                              Text(
                                                mData['role'] ?? '',
                                                style: GoogleFonts.outfit(
                                                  fontSize: 11,
                                                  color: isDark ? Colors.white38 : Colors.black38,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Icon(
                                          Icons.arrow_forward_ios_rounded,
                                          size: 12,
                                          color: isDark ? Colors.white24 : Colors.black26,
                                        ),
                                      ],
                                    ),
                                  );
                                }),
                          ],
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

  Widget _buildDetailStatBar(String title, double percentage, Color color, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: GoogleFonts.outfit(
                fontSize: 13,
                color: isDark ? Colors.white70 : Colors.black87,
              ),
            ),
            Text(
              "${(percentage * 100).toInt()}%",
              style: GoogleFonts.outfit(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        _FactionRatioBar(
          ratio: percentage,
          color: color,
          isDark: isDark,
          height: 8,
          radius: 10,
          useGradient: true,
        ),
      ],
    );
  }

  Widget _buildAddButton(
      BuildContext context, List<Map<String, dynamic>> allCharacters, bool isDark, AppLocalizations l10n) {
    final l10n = AppLocalizations.of(context)!;
    return GestureDetector(
      onTap: () => _showFactionForm(context, allCharacters),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.purple.shade600, Colors.purple.shade900],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.purple.withValues(alpha: 0.3),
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
              l10n.addFaction,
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

  void _showFactionForm(BuildContext context, List<Map<String, dynamic>> allCharacters, {DocumentSnapshot? doc}) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final data = doc?.data() as Map<String, dynamic>?;
    final nameCtrl = TextEditingController(text: data?['name'] ?? '');
    final descCtrl = TextEditingController(text: data?['description'] ?? '');
    final mottoCtrl = TextEditingController(text: data?['motto'] ?? '');
    int selectedColorValue = _parseFactionColor(data?['color']).toARGB32();
    final validCharIds = allCharacters.map((c) => c['id']?.toString() ?? '').toSet();
    final rawLeader = data?['leader']?.toString();
    String? selectedLeaderId =
        (rawLeader != null && validCharIds.contains(rawLeader)) ? rawLeader : null;
    final Set<String> selectedMemberIds = (data?['members'] is List)
        ? (data!['members'] as List)
            .map((e) => e.toString())
            .where((id) => validCharIds.contains(id))
            .toSet()
        : <String>{};
    double powerValue = ((data?['power'] ?? 50.0) as num).toDouble().clamp(0.0, 100.0);
    double influenceValue = ((data?['influence'] ?? 50.0) as num).toDouble().clamp(0.0, 100.0);

    final colorOptions = [
      Colors.purple,
      Colors.blue,
      Colors.red,
      Colors.green,
      Colors.orange,
      Colors.teal,
      Colors.indigo,
      Colors.pink,
      Colors.amber,
      Colors.cyan,
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Container(
          height: MediaQuery.of(context).size.height * 0.85,
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF0F0F1E) : Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
          ),
          padding: const EdgeInsets.all(24),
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
                const SizedBox(height: 20),
                Text(
                  doc == null ? l10n.addFaction : l10n.editFaction,
                  style: GoogleFonts.merriweather(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 20),
                _buildField(nameCtrl, l10n.factionName, isDark),
                const SizedBox(height: 12),
                _buildField(mottoCtrl, l10n.factionMottoHint, isDark),
                const SizedBox(height: 12),
                _buildField(descCtrl, l10n.factionDescription, isDark, maxLines: 3),
                const SizedBox(height: 16),

                // Leader selector
                Text(l10n.factionLeader, style: GoogleFonts.outfit(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white70 : Colors.black54,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.03),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String?>(
                      value: selectedLeaderId,
                      hint: Text(
                        l10n.factionNoLeaderSelected,
                        style: GoogleFonts.outfit(
                          color: isDark ? Colors.white30 : Colors.black38,
                        ),
                      ),
                      dropdownColor: isDark ? const Color(0xFF1E1E30) : Colors.white,
                      style: GoogleFonts.outfit(
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                      items: [
                        DropdownMenuItem<String?>(
                          value: null,
                          child: Text(l10n.factionNoLeader, style: GoogleFonts.outfit()),
                        ),
                        ...allCharacters.map((c) {
                          return DropdownMenuItem<String?>(
                            value: c['id'] as String,
                            child: Text(c['name'] ?? '', style: GoogleFonts.outfit()),
                          );
                        }),
                      ],
                      onChanged: (val) {
                        setSheetState(() => selectedLeaderId = val);
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Power & Influence Sliders
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.factionPowerPercent(powerValue.toInt().toString()),
                      style: GoogleFonts.outfit(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white70 : Colors.black54,
                      ),
                    ),
                  ],
                ),
                Slider(
                  value: powerValue,
                  min: 0,
                  max: 100,
                  activeColor: Color(selectedColorValue),
                  inactiveColor: isDark ? Colors.white10 : Colors.black12,
                  onChanged: (val) {
                    setSheetState(() => powerValue = val);
                  },
                ),
                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.factionInfluencePercent(influenceValue.toInt().toString()),
                      style: GoogleFonts.outfit(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white70 : Colors.black54,
                      ),
                    ),
                  ],
                ),
                Slider(
                  value: influenceValue,
                  min: 0,
                  max: 100,
                  activeColor: Color(selectedColorValue),
                  inactiveColor: isDark ? Colors.white10 : Colors.black12,
                  onChanged: (val) {
                    setSheetState(() => influenceValue = val);
                  },
                ),
                const SizedBox(height: 16),

                // Color picker
                Text(
                  l10n.factionColor,
                  style: GoogleFonts.outfit(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white70 : Colors.black54,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: colorOptions.map((c) {
                    final isSelected = selectedColorValue == c.toARGB32();
                    return GestureDetector(
                      onTap: () => setSheetState(() => selectedColorValue = c.toARGB32()),
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: c,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isSelected ? Colors.white : Colors.transparent,
                            width: 3,
                          ),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: c.withValues(alpha: 0.5),
                                    blurRadius: 8,
                                  )
                                ]
                              : [],
                        ),
                        child: isSelected
                            ? const Icon(Icons.check, color: Colors.white, size: 18)
                            : null,
                      ),
                    );
                  }).toList(),
                ),

                // Faction Members Multi-Select
                if (allCharacters.isNotEmpty) ...[
                  const SizedBox(height: 18),
                  Text(
                    l10n.currentMembers,
                    style: GoogleFonts.outfit(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white70 : Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: allCharacters.map((c) {
                      final cid = c['id'].toString();
                      final isSelected = selectedMemberIds.contains(cid);
                      return FilterChip(
                        label: Text(c['name']?.toString() ?? ''),
                        selected: isSelected,
                        selectedColor: Color(selectedColorValue).withValues(alpha: 0.25),
                        checkmarkColor: Color(selectedColorValue),
                        labelStyle: GoogleFonts.outfit(
                          fontSize: 12,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                        onSelected: (checked) {
                          setSheetState(() {
                            if (checked) {
                              selectedMemberIds.add(cid);
                            } else {
                              selectedMemberIds.remove(cid);
                            }
                          });
                        },
                      );
                    }).toList(),
                  ),
                ],

                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      final factionData = {
                        'name': nameCtrl.text.trim(),
                        'description': descCtrl.text.trim(),
                        'motto': mottoCtrl.text.trim(),
                        'color': selectedColorValue,
                        'leader': selectedLeaderId,
                        'members': selectedMemberIds.toList(),
                        'power': powerValue,
                        'influence': influenceValue,
                      };
                      _service.saveFaction(widget.storyId, doc?.id, factionData);
                      Navigator.pop(ctx);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(selectedColorValue),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(
                      l10n.save,
                      style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        nameCtrl.dispose();
        descCtrl.dispose();
        mottoCtrl.dispose();
      });
    });
  }

  Widget _buildField(TextEditingController ctrl, String label, bool isDark, {int maxLines = 1}) {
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
        fillColor: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.03),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════
// ─── Faction Card Widget ─────────────────────
// ═══════════════════════════════════════════════
class _FactionCard extends StatefulWidget {
  final Map<String, dynamic> data;
  final bool isDark;
  final bool isAuthor;
  final String storyId;
  final String docId;
  final Map<String, Map<String, dynamic>> charactersMap;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _FactionCard({
    required this.data,
    required this.isDark,
    required this.isAuthor,
    required this.storyId,
    required this.docId,
    required this.charactersMap,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  State<_FactionCard> createState() => _FactionCardState();
}

class _FactionCardState extends State<_FactionCard> with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.97).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final name = widget.data['name'] ?? '';
    final motto = widget.data['motto'] ?? '';
    final description = widget.data['description'] ?? '';
    final factionColor = _parseFactionColor(widget.data['color']);
    final members = List<String>.from(widget.data['members'] ?? []);

    final leaderId = widget.data['leader'] as String?;
    final leaderName = leaderId != null ? (widget.charactersMap[leaderId]?['name'] as String?) : null;

    final powerValue = ((widget.data['power'] ?? 50.0) as num).toDouble();
    final influenceValue =
        ((widget.data['influence'] ?? 50.0) as num).toDouble();

    return GestureDetector(
      onTapDown: (_) => _animController.forward(),
      onTapUp: (_) {
        _animController.reverse();
        widget.onTap();
      },
      onTapCancel: () => _animController.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: widget.isDark
                  ? [
                      const Color(0xFF181726).withValues(alpha: 0.92),
                      factionColor.withValues(alpha: 0.08),
                    ]
                  : [
                      Colors.white.withValues(alpha: 0.94),
                      factionColor.withValues(alpha: 0.06),
                    ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: factionColor.withValues(alpha: 0.35),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: factionColor.withValues(alpha: 0.12),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Stack(
              children: [
                // Radial gradient glow instead of ImageFiltered(sigma: 30)
                Positioned(
                  right: -30,
                  top: -30,
                  child: Container(
                    width: 130,
                    height: 130,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          factionColor.withValues(alpha: 0.22),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),

                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header (Shield emblem & Titles)
                          Row(
                            children: [
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    colors: [
                                      factionColor,
                                      factionColor.withValues(alpha: 0.6),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: factionColor.withValues(alpha: 0.4),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: const Center(
                                  child: Icon(
                                    Icons.shield_rounded,
                                    color: Colors.white,
                                    size: 26,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      name,
                                      style: GoogleFonts.merriweather(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: widget.isDark ? Colors.white : Colors.black87,
                                      ),
                                    ),
                                    if (motto.isNotEmpty)
                                      Text(
                                        '"$motto"',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: GoogleFonts.outfit(
                                          fontSize: 12,
                                          fontStyle: FontStyle.italic,
                                          color: factionColor,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              if (widget.isAuthor)
                                PopupMenuButton<String>(
                                  onSelected: (v) {
                                    if (v == 'edit') widget.onEdit();
                                    if (v == 'delete') widget.onDelete();
                                  },
                                  itemBuilder: (ctx) => [
                                    PopupMenuItem(
                                        value: 'edit',
                                        child: Row(
                                          children: [
                                            const Icon(Icons.edit_rounded, size: 18),
                                            const SizedBox(width: 8),
                                            Text(l10n.edit),
                                          ],
                                        )),
                                    PopupMenuItem(
                                        value: 'delete',
                                        child: Row(
                                          children: [
                                            const Icon(Icons.delete_rounded, size: 18, color: Colors.red),
                                            const SizedBox(width: 8),
                                            Text(l10n.delete, style: const TextStyle(color: Colors.red)),
                                          ],
                                        )),
                                  ],
                                  icon: Icon(
                                    Icons.more_vert_rounded,
                                    color: widget.isDark ? Colors.white54 : Colors.black38,
                                    size: 20,
                                  ),
                                ),
                            ],
                          ),

                          // Description
                          if (description.isNotEmpty) ...[
                            const SizedBox(height: 14),
                            Text(
                              description,
                              style: GoogleFonts.outfit(
                                fontSize: 13,
                                height: 1.5,
                                color: widget.isDark ? Colors.white60 : Colors.black54,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],

                          // Leader info badge
                          if (leaderName != null) ...[
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: widget.isDark ? Colors.white.withValues(alpha: 0.04) : Colors.black.withValues(alpha: 0.02),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: factionColor.withValues(alpha: 0.15)),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.workspace_premium_rounded, size: 14, color: factionColor),
                                  const SizedBox(width: 6),
                                  Text(
                                    l10n.factionLeaderName(leaderName),
                                    style: GoogleFonts.outfit(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: widget.isDark ? Colors.white70 : Colors.black87,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],

                          // Stats Mini neon bar
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: _buildMiniStat(l10n.factionPowerLabel, powerValue / 100, factionColor, widget.isDark),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: _buildMiniStat(l10n.factionInfluenceLabel, influenceValue / 100, factionColor, widget.isDark),
                              ),
                            ],
                          ),

                          const SizedBox(height: 14),
                          // Bottom: Avatars list stack
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildOverlappingAvatars(members),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                  color: factionColor.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  "${members.length} ${l10n.charactersCount}",
                                  style: GoogleFonts.outfit(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: factionColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
    );
  }

  Widget _buildMiniStat(String label, double val, Color color, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: GoogleFonts.outfit(
                fontSize: 11,
                color: isDark ? Colors.white38 : Colors.black45,
              ),
            ),
            Text(
              "${(val * 100).toInt()}%",
              style: GoogleFonts.outfit(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        _FactionRatioBar(
          ratio: val,
          color: color,
          isDark: isDark,
          height: 4,
          radius: 4,
          useGradient: false,
        ),
      ],
    );
  }

  Widget _buildOverlappingAvatars(List<String> memberIds) {
    if (memberIds.isEmpty) return const SizedBox.shrink();

    const maxAvatars = 4;
    final displayCount = memberIds.length > maxAvatars ? maxAvatars : memberIds.length;
    final remainingCount = memberIds.length - maxAvatars;

    final avatarWidgets = <Widget>[];

    for (int i = 0; i < displayCount; i++) {
      final mId = memberIds[i];
      final mData = widget.charactersMap[mId];
      final imageUrl = mData != null ? mData['imageUrl'] as String? : null;

      avatarWidgets.add(
        Positioned(
          left: i * 22.0,
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: widget.isDark ? const Color(0xFF0F0F1E) : Colors.white,
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 4,
                ),
              ],
            ),
            child: CircleAvatar(
              radius: 14,
              backgroundColor: Colors.grey.shade800,
              backgroundImage: (imageUrl != null && imageUrl.isNotEmpty) ? NetworkImage(imageUrl) : null,
              child: (imageUrl == null || imageUrl.isEmpty)
                  ? const Icon(Icons.person_rounded, size: 14, color: Colors.white70)
                  : null,
            ),
          ),
        ),
      );
    }

    if (remainingCount > 0) {
      avatarWidgets.add(
        Positioned(
          left: maxAvatars * 22.0,
          child: Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.amber.shade700,
              border: Border.all(
                color: widget.isDark ? const Color(0xFF0F0F1E) : Colors.white,
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 4,
                ),
              ],
            ),
            child: Center(
              child: Text(
                "+$remainingCount",
                style: GoogleFonts.outfit(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      );
    }

    final totalWidth = 28 + (displayCount - 1) * 22 + (remainingCount > 0 ? 28 : 0);

    return SizedBox(
      height: 32,
      width: totalWidth.toDouble() + 8,
      child: Stack(
        alignment: Alignment.centerLeft,
        children: avatarWidgets,
      ),
    );
  }
}

class _FactionRatioBar extends StatelessWidget {
  final double ratio;
  final Color color;
  final bool isDark;
  final double height;
  final double radius;
  final bool useGradient;

  const _FactionRatioBar({
    required this.ratio,
    required this.color,
    required this.isDark,
    this.height = 8,
    this.radius = 10,
    this.useGradient = false,
  });

  @override
  Widget build(BuildContext context) {
    final int filledFlex = (ratio.clamp(0.0, 1.0) * 100).round();
    final int emptyFlex = 100 - filledFlex;

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Container(
        height: height,
        color: isDark
            ? Colors.white.withValues(alpha: 0.05)
            : Colors.black.withValues(alpha: 0.05),
        child: Row(
          children: [
            if (filledFlex > 0)
              Expanded(
                flex: filledFlex,
                child: Container(
                  decoration: BoxDecoration(
                    color: useGradient ? null : color,
                    gradient: useGradient
                        ? LinearGradient(
                            colors: [color.withValues(alpha: 0.7), color],
                          )
                        : null,
                    boxShadow: useGradient
                        ? [
                            BoxShadow(
                              color: color.withValues(alpha: 0.4),
                              blurRadius: 4,
                              spreadRadius: 1,
                            ),
                          ]
                        : null,
                  ),
                ),
              ),
            if (emptyFlex > 0)
              Expanded(
                flex: emptyFlex,
                child: const SizedBox.shrink(),
              ),
          ],
        ),
      ),
    );
  }
}
