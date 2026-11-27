import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'story_detail_screen.dart';

class BookClubScreen extends StatefulWidget {
  const BookClubScreen({super.key});
  @override
  State<BookClubScreen> createState() => _BookClubScreenState();
}

class _BookClubScreenState extends State<BookClubScreen> with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;
  final uid = FirebaseAuth.instance.currentUser?.uid ?? '';

  @override
  void initState() { super.initState(); _tabCtrl = TabController(length: 2, vsync: this); }
  @override
  void dispose() { _tabCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0D0D1A) : Colors.grey.shade50,
      appBar: AppBar(
        title: Text(l10n.bookClubTitle, style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent, elevation: 0,
        bottom: TabBar(controller: _tabCtrl, indicatorColor: Colors.orangeAccent, labelColor: Colors.orangeAccent, unselectedLabelColor: Colors.grey, tabs: [
          Tab(text: l10n.bookClubDiscover), Tab(text: l10n.bookClubMine),
        ]),
      ),
      body: TabBarView(controller: _tabCtrl, children: [
        _buildDiscoverTab(isDark, l10n),
        _buildMyClubsTab(isDark, l10n),
      ]),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showCreateDialog(isDark, l10n),
        backgroundColor: Colors.orangeAccent,
        icon: const Icon(Icons.add, color: Colors.white),
        label: Text(l10n.bookClubCreate, style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.w600)),
      ),
    );
  }

  Widget _buildDiscoverTab(bool isDark, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('book_clubs').orderBy('createdAt', descending: true).limit(20).snapshots(),
      builder: (ctx, snap) {
        if (!snap.hasData) return const Center(child: CircularProgressIndicator());
        if (snap.data!.docs.isEmpty) return Center(child: Text(l10n.bookClubNoClubs, style: GoogleFonts.outfit(color: Colors.grey)));
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: snap.data!.docs.length,
          itemBuilder: (ctx, i) => _buildClubCard(snap.data!.docs[i], isDark, l10n),
        );
      },
    );
  }

  Widget _buildMyClubsTab(bool isDark, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('book_clubs').where('members', arrayContains: uid).snapshots(),
      builder: (ctx, snap) {
        if (!snap.hasData) return const Center(child: CircularProgressIndicator());
        if (snap.data!.docs.isEmpty) return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Text('📖', style: TextStyle(fontSize: 48)),
          const SizedBox(height: 12),
          Text(l10n.bookClubNoJoined, style: GoogleFonts.outfit(color: Colors.grey, fontSize: 16)),
        ]));
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: snap.data!.docs.length,
          itemBuilder: (ctx, i) => _buildClubCard(snap.data!.docs[i], isDark, l10n),
        );
      },
    );
  }

  Widget _buildClubCard(DocumentSnapshot doc, bool isDark, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    final data = doc.data() as Map<String, dynamic>;
    final name = data['name'] ?? l10n.bookClubDefaultName;
    final description = data['description'] ?? '';
    final storyTitle = data['storyTitle'] ?? '';
    final coverUrl = data['storyCoverUrl'] as String?;
    final memberCount = (data['members'] as List?)?.length ?? 0;
    final currentWeek = data['currentWeek'] ?? l10n.bookClubNotStarted;
    final isMember = (data['members'] as List?)?.contains(uid) ?? false;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? Colors.white10 : Colors.grey.shade200),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => _openClubDetail(doc.id, data),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Cover
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: coverUrl != null
                  ? CachedNetworkImage(imageUrl: coverUrl, width: 60, height: 85, fit: BoxFit.cover)
                  : Container(width: 60, height: 85, color: Colors.orangeAccent.withValues(alpha: 0.2), child: const Icon(Icons.book, color: Colors.orangeAccent)),
            ),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(name, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16, color: isDark ? Colors.white : Colors.black87)),
              if (storyTitle.isNotEmpty) Text(storyTitle, style: GoogleFonts.outfit(fontSize: 13, color: Colors.orangeAccent)),
              const SizedBox(height: 6),
              if (description.isNotEmpty) Text(description, maxLines: 2, overflow: TextOverflow.ellipsis, style: GoogleFonts.outfit(fontSize: 12, color: isDark ? Colors.white54 : Colors.grey)),
              const SizedBox(height: 8),
              Row(children: [
                Icon(Icons.people, size: 14, color: isDark ? Colors.white38 : Colors.grey),
                const SizedBox(width: 4),
                Text(l10n.bookClubMembers(memberCount), style: GoogleFonts.outfit(fontSize: 12, color: isDark ? Colors.white38 : Colors.grey)),
                const SizedBox(width: 16),
                Icon(Icons.schedule, size: 14, color: isDark ? Colors.white38 : Colors.grey),
                const SizedBox(width: 4),
                Text(currentWeek, style: GoogleFonts.outfit(fontSize: 12, color: isDark ? Colors.white38 : Colors.grey)),
              ]),
            ])),
            if (!isMember)
              ElevatedButton(
                onPressed: () => _joinClub(doc.id),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orangeAccent, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8)),
                child: Text(l10n.bookClubJoin, style: const TextStyle(fontSize: 12)),
              ),
          ]),
        ),
      ),
    );
  }

  void _openClubDetail(String clubId, Map<String, dynamic> data) {
    // Navigate to story detail if storyId exists
    final storyId = data['storyId'] as String?;
    if (storyId != null && storyId.isNotEmpty) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => StoryDetailScreen(
        storyTitle: data['storyTitle'] ?? '', imageUrl: data['storyCoverUrl'] ?? '', storyId: storyId,
      )));
    }
  }

  Future<void> _joinClub(String clubId) async {
    await FirebaseFirestore.instance.collection('book_clubs').doc(clubId).update({
      'members': FieldValue.arrayUnion([uid]),
    });
    if (mounted) {
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.bookClubJoined), backgroundColor: Colors.green));
    }
  }

  void _showCreateDialog(bool isDark, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    final nameCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final storyIdCtrl = TextEditingController();

    showDialog(context: context, builder: (ctx) => AlertDialog(
      backgroundColor: isDark ? const Color(0xFF1A1A2E) : Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(l10n.bookClubCreate, style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
      content: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(controller: nameCtrl, decoration: InputDecoration(labelText: l10n.bookClubName, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
        const SizedBox(height: 12),
        TextField(controller: descCtrl, maxLines: 3, decoration: InputDecoration(labelText: l10n.bookClubDescription, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
        const SizedBox(height: 12),
        TextField(controller: storyIdCtrl, decoration: InputDecoration(labelText: l10n.bookClubStoryId, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
      ])),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
        ElevatedButton(
          onPressed: () async {
            if (nameCtrl.text.trim().isEmpty) return;
            await FirebaseFirestore.instance.collection('book_clubs').add({
              'name': nameCtrl.text.trim(),
              'description': descCtrl.text.trim(),
              'storyId': storyIdCtrl.text.trim(),
              'createdBy': uid,
              'members': [uid],
              'currentWeek': l10n.bookClubWeek1,
              'createdAt': FieldValue.serverTimestamp(),
            });
            if (ctx.mounted) Navigator.pop(ctx);
            if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.bookClubCreated), backgroundColor: Colors.green));
          },
          style: ElevatedButton.styleFrom(backgroundColor: Colors.orangeAccent, foregroundColor: Colors.white),
          child: Text(l10n.create),
        ),
      ],
    ));
  }
}
