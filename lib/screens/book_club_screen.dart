import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';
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
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Center(
            child: FolioIconButton(
              icon: Icons.arrow_back_rounded,
              size: 40,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ),
        title: Row(
          children: [
            Flexible(
              child: FolioMonoBadge(
                label: folioUpper(context, l10n.bookClubTitle),
                backgroundColor: t.petrolTeal.withValues(alpha: 0.14),
                textColor: t.petrolTeal,
                borderColor: t.petrolTeal.withValues(alpha: 0.35),
                fontSize: 12.5,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: t.surfaceCard,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Container(
            decoration: BoxDecoration(
              color: t.surfaceCard,
              border: Border(
                top: BorderSide(
                    color: t.borderSubtle, width: FolioMetrics.hairline),
                bottom: BorderSide(
                    color: t.borderSubtle, width: FolioMetrics.hairline),
              ),
            ),
            child: TabBar(
              controller: _tabCtrl,
              indicatorColor: t.signalCoral,
              indicatorWeight: 2.5,
              dividerColor: Colors.transparent,
              labelColor: t.inkPrimary,
              unselectedLabelColor: t.inkMuted,
              labelStyle: FolioTypography.mono(
                  fontSize: 11.5, color: t.inkPrimary),
              tabs: [
                Tab(text: l10n.bookClubDiscover.toUpperCase()),
                Tab(text: l10n.bookClubMine.toUpperCase()),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabCtrl,
        children: [
          _buildDiscoverTab(l10n),
          _buildMyClubsTab(l10n),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showCreateDialog(l10n),
        backgroundColor: t.signalCoral,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        ),
        icon: const Icon(Icons.add_rounded),
        label: Text(
          l10n.bookClubCreate,
          style: FolioTypography.display(color: Colors.white, fontSize: 14),
        ),
      ),
    );
  }

  Widget _buildDiscoverTab(AppLocalizations l10n) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('book_clubs')
          .orderBy('createdAt', descending: true)
          .limit(20)
          .snapshots(),
      builder: (ctx, snap) {
        if (!snap.hasData) {
          return const SingleChildScrollView(child: SearchResultSkeleton(count: 4));
        }
        if (snap.data!.docs.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: FolioBentoCard(
                padding: const EdgeInsets.all(24),
                child: Text(
                  l10n.bookClubNoClubs,
                  style: FolioTypography.body(color: t.inkMuted),
                ),
              ),
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
          itemCount: snap.data!.docs.length,
          itemBuilder: (ctx, i) => _buildClubCard(snap.data!.docs[i], l10n),
        );
      },
    );
  }

  Widget _buildMyClubsTab(AppLocalizations l10n) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('book_clubs')
          .where('members', arrayContains: uid)
          .snapshots(),
      builder: (ctx, snap) {
        if (!snap.hasData) {
          return const SingleChildScrollView(child: SearchResultSkeleton(count: 4));
        }
        if (snap.data!.docs.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: FolioBentoCard(
                padding: const EdgeInsets.symmetric(
                    horizontal: 24, vertical: 30),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.menu_book_rounded,
                        size: 46, color: t.petrolTeal),
                    const SizedBox(height: 12),
                    Text(
                      l10n.bookClubNoJoined,
                      textAlign: TextAlign.center,
                      style: FolioTypography.body(
                          color: t.inkSecondary, fontSize: 15),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
          itemCount: snap.data!.docs.length,
          itemBuilder: (ctx, i) => _buildClubCard(snap.data!.docs[i], l10n),
        );
      },
    );
  }

  Widget _buildClubCard(DocumentSnapshot doc, AppLocalizations l10n) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final data = doc.data() as Map<String, dynamic>;
    final name = data['name'] ?? l10n.bookClubDefaultName;
    final description = data['description'] ?? '';
    final storyTitle = data['storyTitle'] ?? '';
    final coverUrl = data['storyCoverUrl'] as String?;
    final memberCount = (data['members'] as List?)?.length ?? 0;
    final currentWeek = data['currentWeek'] ?? l10n.bookClubNotStarted;
    final isMember = (data['members'] as List?)?.contains(uid) ?? false;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: FolioBentoCard(
        onTap: () => _openClubDetail(doc.id, data),
        borderRadius: FolioMetrics.outerRadius,
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius - 2),
              child: coverUrl != null && coverUrl.isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: coverUrl,
                      width: 60,
                      height: 86,
                      fit: BoxFit.cover,
                    )
                  : Container(
                      width: 60,
                      height: 86,
                      decoration: BoxDecoration(
                        color: t.petrolTeal.withValues(alpha: 0.12),
                        border: Border.all(
                          color: t.borderSubtle,
                          width: FolioMetrics.hairline,
                        ),
                      ),
                      child: Icon(Icons.menu_book_rounded,
                          color: t.petrolTeal),
                    ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: FolioTypography.display(
                      fontSize: 16,
                      color: t.inkPrimary,
                    ),
                  ),
                  if (storyTitle.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Text(
                      storyTitle,
                      style: FolioTypography.mono(
                        fontSize: 11,
                        color: t.signalCoral,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  if (description.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: FolioTypography.body(
                        fontSize: 12.5,
                        color: t.inkSecondary,
                      ),
                    ),
                  ],
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 6,
                    children: [
                      FolioMonoBadge(
                        icon: Icons.people_rounded,
                        label: l10n.bookClubMembers(memberCount),
                        backgroundColor: t.surfaceElevated,
                        textColor: t.inkSecondary,
                        borderColor: t.borderSubtle,
                        fontSize: 10,
                      ),
                      FolioMonoBadge(
                        icon: Icons.schedule_rounded,
                        label: currentWeek,
                        backgroundColor: t.petrolTeal.withValues(alpha: 0.12),
                        textColor: t.petrolTeal,
                        borderColor: t.petrolTeal.withValues(alpha: 0.3),
                        fontSize: 10,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (!isMember) ...[
              const SizedBox(width: 8),
              FolioTactileButton(
                label: l10n.bookClubJoin,
                variant: FolioButtonVariant.primaryCoral,
                height: 36,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                onPressed: () => _joinClub(doc.id),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _openClubDetail(String clubId, Map<String, dynamic> data) {
    final storyId = data['storyId'] as String?;
    if (storyId != null && storyId.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => StoryDetailScreen(
            storyTitle: data['storyTitle'] ?? '',
            imageUrl: data['storyCoverUrl'] ?? '',
            storyId: storyId,
          ),
        ),
      );
    }
  }

  Future<void> _joinClub(String clubId) async {
    final t = context.folio;
    await FirebaseFirestore.instance.collection('book_clubs').doc(clubId).update({
      'members': FieldValue.arrayUnion([uid]),
    });
    if (mounted) {
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.bookClubJoined),
          backgroundColor: t.statusSuccess,
        ),
      );
    }
  }

  void _showCreateDialog(AppLocalizations l10n) {
    final t = context.folio;
    final nameCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    String? selectedStoryId;
    String selectedStoryTitle = '';
    String selectedStoryCover = '';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          backgroundColor: t.surfaceCard,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
            side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
          ),
          title: Text(
            l10n.bookClubCreate,
            style: FolioTypography.display(color: t.inkPrimary, fontSize: 19),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  style: FolioTypography.body(color: t.inkPrimary),
                  decoration: InputDecoration(
                    labelText: l10n.bookClubName,
                    labelStyle: FolioTypography.body(color: t.inkMuted),
                    filled: true,
                    fillColor: t.surfaceElevated,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                      borderSide: BorderSide(color: t.borderSubtle),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descCtrl,
                  maxLines: 3,
                  style: FolioTypography.body(color: t.inkPrimary),
                  decoration: InputDecoration(
                    labelText: l10n.bookClubDescription,
                    labelStyle: FolioTypography.body(color: t.inkMuted),
                    filled: true,
                    fillColor: t.surfaceElevated,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                      borderSide: BorderSide(color: t.borderSubtle),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                FutureBuilder<QuerySnapshot>(
                  future: FirebaseFirestore.instance
                      .collection('stories')
                      .where('isPublished', isEqualTo: true)
                      .orderBy('stats.views', descending: true)
                      .limit(20)
                      .get(),
                  builder: (context, storySnap) {
                    final docs = storySnap.data?.docs ?? [];
                    return DropdownButtonFormField<String>(
                      initialValue: selectedStoryId,
                      isExpanded: true,
                      dropdownColor: t.surfaceCard,
                      style: FolioTypography.body(color: t.inkPrimary),
                      decoration: InputDecoration(
                        labelText: l10n.localeName == 'tr'
                            ? 'Kulüp Kitabı Seç (İsteğe bağlı)'
                            : 'Pick Club Story (Optional)',
                        labelStyle: FolioTypography.body(color: t.inkMuted),
                        filled: true,
                        fillColor: t.surfaceElevated,
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.midRadius),
                          borderSide: BorderSide(color: t.borderSubtle),
                        ),
                      ),
                      items: docs.map((d) {
                        final sData = d.data() as Map<String, dynamic>;
                        return DropdownMenuItem<String>(
                          value: d.id,
                          child: Text(
                            (sData['title'] ?? '').toString(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val == null) return;
                        final match = docs.firstWhere((d) => d.id == val);
                        final sData = match.data() as Map<String, dynamic>;
                        setDialogState(() {
                          selectedStoryId = val;
                          selectedStoryTitle = (sData['title'] ?? '').toString();
                          selectedStoryCover =
                              (sData['coverUrl'] ?? '').toString();
                        });
                      },
                    );
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(
                l10n.cancel,
                style: FolioTypography.body(color: t.inkMuted),
              ),
            ),
            FolioTactileButton(
              label: l10n.create,
              variant: FolioButtonVariant.primaryCoral,
              height: 40,
              onPressed: () async {
                if (nameCtrl.text.trim().isEmpty) return;
                await FirebaseFirestore.instance.collection('book_clubs').add({
                  'name': nameCtrl.text.trim(),
                  'description': descCtrl.text.trim(),
                  'storyId': selectedStoryId ?? '',
                  'storyTitle': selectedStoryTitle,
                  'storyCoverUrl': selectedStoryCover,
                  'createdBy': uid,
                  'members': [uid],
                  'currentWeek': l10n.bookClubWeek1,
                  'createdAt': FieldValue.serverTimestamp(),
                });
                if (ctx.mounted) Navigator.pop(ctx);
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(l10n.bookClubCreated),
                      backgroundColor: t.statusSuccess,
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        nameCtrl.dispose();
        descCtrl.dispose();
      });
    });
  }
}
