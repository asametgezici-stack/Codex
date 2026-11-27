import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class WritingMarathonScreen extends StatefulWidget {
  const WritingMarathonScreen({super.key});
  @override
  State<WritingMarathonScreen> createState() => _WritingMarathonScreenState();
}

class _WritingMarathonScreenState extends State<WritingMarathonScreen> {
  final uid = FirebaseAuth.instance.currentUser?.uid ?? '';

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0D0D1A) : Colors.grey.shade50,
      body: CustomScrollView(slivers: [
        SliverAppBar(
          expandedHeight: 220,
          pinned: true,
          backgroundColor: Colors.transparent,
          flexibleSpace: FlexibleSpaceBar(
            title: Text(l10n.marathonTitle, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 18)),
            background: Container(
              decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF667eea), Color(0xFF764ba2)], begin: Alignment.topLeft, end: Alignment.bottomRight)),
              child: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
                const Text('✍️', style: TextStyle(fontSize: 48)),
                const SizedBox(height: 8),
                Text(l10n.marathonStyle, style: GoogleFonts.outfit(color: Colors.white70, fontSize: 14)),
              ])),
            ),
          ),
        ),
        // Active events
        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l10n.marathonActiveEvents, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 18, color: isDark ? Colors.white : Colors.black87)),
            const SizedBox(height: 12),
          ]),
        )),
        StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance.collection('events').where('status', isEqualTo: 'active').orderBy('startDate', descending: true).snapshots(),
          builder: (ctx, snap) {
            if (!snap.hasData) return const SliverToBoxAdapter(child: Center(child: CircularProgressIndicator()));
            if (snap.data!.docs.isEmpty) {
              return SliverToBoxAdapter(child: _buildNoEventsCard(isDark));
            }
            return SliverList(delegate: SliverChildBuilderDelegate(
              (ctx, i) => _buildEventCard(snap.data!.docs[i], isDark),
              childCount: snap.data!.docs.length,
            ));
          },
        ),
        // Leaderboard
        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const SizedBox(height: 16),
            Text(l10n.marathonLeaderboard, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 18, color: isDark ? Colors.white : Colors.black87)),
            const SizedBox(height: 12),
          ]),
        )),
        StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance.collection('users').orderBy('stats.written_words', descending: true).limit(20).snapshots(),
          builder: (ctx, snap) {
            if (!snap.hasData) return const SliverToBoxAdapter(child: SizedBox());
            return SliverList(delegate: SliverChildBuilderDelegate(
              (ctx, i) => _buildLeaderRow(snap.data!.docs[i], i, isDark),
              childCount: snap.data!.docs.length,
            ));
          },
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 80)),
      ]),
    );
  }

  Widget _buildNoEventsCard(bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? Colors.white10 : Colors.grey.shade200),
      ),
      child: Column(children: [
        const Text('🗓️', style: TextStyle(fontSize: 40)),
        const SizedBox(height: 12),
        Text(l10n.marathonNoEvents, style: GoogleFonts.outfit(fontSize: 16, color: isDark ? Colors.white54 : Colors.grey)),
        const SizedBox(height: 4),
        Text(l10n.marathonComingSoon, style: GoogleFonts.outfit(fontSize: 13, color: Colors.orangeAccent)),
      ]),
    );
  }

  Widget _buildEventCard(DocumentSnapshot doc, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    final data = doc.data() as Map<String, dynamic>;
    final title = data['title'] ?? 'Maraton';
    final target = (data['target'] as num?)?.toInt() ?? 50000;
    final description = data['description'] ?? '';
    final isJoined = (data['participants'] as List?)?.contains(uid) ?? false;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF43e97b), Color(0xFF38f9d7)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(child: Text(title, style: GoogleFonts.outfit(color: Colors.black87, fontSize: 18, fontWeight: FontWeight.bold))),
          if (!isJoined) ElevatedButton(
            onPressed: () => _joinEvent(doc.id),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.black87, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
            child: Text(l10n.marathonJoin),
          ),
          if (isJoined) const Icon(Icons.check_circle, color: Colors.black54),
        ]),
        const SizedBox(height: 8),
        Text(l10n.marathonTargetWords(target), style: GoogleFonts.outfit(color: Colors.black54, fontWeight: FontWeight.w600)),
        if (description.isNotEmpty) ...[const SizedBox(height: 4), Text(description, style: GoogleFonts.outfit(color: Colors.black45, fontSize: 13))],
      ]),
    );
  }

  Widget _buildLeaderRow(DocumentSnapshot doc, int index, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    final data = doc.data() as Map<String, dynamic>;
    final name = data['name'] ?? data['displayName'] ?? 'Yazar';
    final words = ((data['stats'] as Map?)?['written_words'] as num?)?.toInt() ?? 0;
    final isMe = doc.id == uid;
    final medal = index == 0 ? '🥇' : index == 1 ? '🥈' : index == 2 ? '🥉' : '${index + 1}';

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isMe ? Colors.orangeAccent.withValues(alpha: 0.15) : (isDark ? Colors.white.withValues(alpha: 0.03) : Colors.white),
        borderRadius: BorderRadius.circular(14),
        border: isMe ? Border.all(color: Colors.orangeAccent.withValues(alpha: 0.4)) : null,
      ),
      child: Row(children: [
        SizedBox(width: 32, child: Text(medal, style: GoogleFonts.outfit(fontSize: index < 3 ? 20 : 14, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black87), textAlign: TextAlign.center)),
        const SizedBox(width: 12),
        Expanded(child: Text(name, style: GoogleFonts.outfit(fontWeight: isMe ? FontWeight.bold : FontWeight.w500, color: isDark ? Colors.white : Colors.black87))),
        Text('$words', style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: Colors.orangeAccent)),
        Text(' ${l10n.marathonWords}', style: GoogleFonts.outfit(fontSize: 12, color: isDark ? Colors.white38 : Colors.grey)),
      ]),
    );
  }

  Future<void> _joinEvent(String eventId) async {
    final l10n = AppLocalizations.of(context)!;
    await FirebaseFirestore.instance.collection('events').doc(eventId).update({
      'participants': FieldValue.arrayUnion([uid]),
    });
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.marathonJoined), backgroundColor: Colors.green));
  }
}
