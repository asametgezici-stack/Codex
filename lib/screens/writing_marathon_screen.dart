import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';

class WritingMarathonScreen extends StatefulWidget {
  const WritingMarathonScreen({super.key});
  @override
  State<WritingMarathonScreen> createState() => _WritingMarathonScreenState();
}

class _WritingMarathonScreenState extends State<WritingMarathonScreen> {
  final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
  List<DocumentSnapshot> _events = [];
  List<DocumentSnapshot> _leaders = [];
  bool _loading = true;
  String? _errorMsg;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  /// One-shot `.get()` instead of permanent `.snapshots()` streams (Billing Shield).
  /// Ranks active marathon event participants first (`events/{id}/participants`), falling back cleanly to verified author words.
  Future<void> _loadData() async {
    setState(() {
      _loading = true;
      _errorMsg = null;
    });
    try {
      final eventsSnap = await FirebaseFirestore.instance
          .collection('events')
          .where('status', isEqualTo: 'active')
          .orderBy('startDate', descending: true)
          .limit(20)
          .get()
          .then<List<DocumentSnapshot>>((s) => s.docs)
          .catchError((_) => <DocumentSnapshot>[]);

      List<DocumentSnapshot> leaders = [];
      if (eventsSnap.isNotEmpty) {
        try {
          final pSnap = await FirebaseFirestore.instance
              .collection('events')
              .doc(eventsSnap.first.id)
              .collection('participants')
              .orderBy('wordsWritten', descending: true)
              .limit(20)
              .get();
          leaders = pSnap.docs;
        } catch (_) {}
      }
      if (leaders.isEmpty) {
        leaders = await FirebaseFirestore.instance
            .collection('users')
            .orderBy('stats.written_words', descending: true)
            .limit(20)
            .get()
            .then<List<DocumentSnapshot>>((s) => s.docs)
            .catchError((_) => <DocumentSnapshot>[]);
      }
      if (mounted) {
        setState(() {
          _events = eventsSnap;
          _leaders = leaders;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMsg = e.toString();
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      body: RefreshIndicator(
        color: t.signalCoral,
        onRefresh: _loadData,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: t.bgCanvas,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            leadingWidth: 58,
            leading: Center(
              child: Padding(
                padding: const EdgeInsets.only(left: 10),
                child: FolioIconButton(
                  icon: Icons.arrow_back_rounded,
                  onPressed: () => Navigator.of(context).maybePop(),
                  size: 38,
                  backgroundColor: t.surfaceCard,
                  iconColor: t.inkPrimary,
                ),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                l10n.marathonTitle,
                style: FolioTypography.display(
                    fontSize: 17, color: t.contrastInk),
              ),
              background: Container(
                padding: const EdgeInsets.fromLTRB(20, 64, 20, 46),
                decoration: BoxDecoration(
                  color: t.contrastBlock,
                  border: Border(
                    bottom: BorderSide(
                      color: t.signalCoral,
                      width: 3,
                    ),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FolioMonoBadge(
                      label: folioUpper(context, l10n.marathonTitle),
                      backgroundColor: t.signalCoral,
                      textColor: Colors.white,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      l10n.marathonStyle,
                      style: FolioTypography.body(
                        color: t.contrastInk.withValues(alpha: 0.78),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(0, 20, 0, 12),
              child: FolioSectionHeader(
                title: l10n.marathonActiveEvents,
              ),
            ),
          ),
          if (_loading)
            const SliverToBoxAdapter(child: SearchResultSkeleton(count: 2))
          else if (_errorMsg != null)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: FolioBentoCard(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    l10n.error(_errorMsg!),
                    style: FolioTypography.body(color: t.statusDanger),
                  ),
                ),
              ),
            )
          else if (_events.isEmpty)
            SliverToBoxAdapter(child: _buildNoEventsCard(t))
          else
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) => _buildEventCard(_events[i], t),
                childCount: _events.length,
              ),
            ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(0, 28, 0, 12),
              child: FolioSectionHeader(
                title: l10n.marathonLeaderboard,
              ),
            ),
          ),
          if (!_loading && _leaders.isNotEmpty)
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) => _buildLeaderRow(_leaders[i], i, t),
                childCount: _leaders.length,
              ),
            ),
          const SliverToBoxAdapter(child: SizedBox(height: 80)),
        ],
        ),
      ),
    );
  }

  Widget _buildNoEventsCard(FolioTokens t) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: FolioBentoCard(
        borderRadius: FolioMetrics.outerRadius,
        padding: const EdgeInsets.all(28),
        backgroundColor: t.surfaceCard,
        borderColor: t.borderSubtle,
        child: Column(
          children: [
            Icon(Icons.event_note_rounded, size: 38, color: t.signalCoral),
            const SizedBox(height: 12),
            Text(
              l10n.marathonNoEvents,
              style: FolioTypography.display(fontSize: 17, color: t.inkPrimary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              l10n.marathonComingSoon,
              style: FolioTypography.body(fontSize: 12.5, color: t.signalCoral),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEventCard(DocumentSnapshot doc, FolioTokens t) {
    final l10n = AppLocalizations.of(context)!;
    final data = doc.data() as Map<String, dynamic>? ?? {};
    final title = (data['title'] ?? l10n.marathonTitle).toString();
    final target = (data['target'] as num?)?.toInt() ?? 50000;
    final description = data['description'] ?? '';
    final isJoined = (data['participants'] as List?)?.contains(uid) ?? false;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: FolioBentoCard(
        borderRadius: FolioMetrics.outerRadius,
        padding: const EdgeInsets.all(18),
        backgroundColor: t.contrastBlock,
        borderColor: t.contrastBlock,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: FolioTypography.display(
                        fontSize: 18, color: t.contrastInk),
                  ),
                ),
                const SizedBox(width: 8),
                if (!isJoined)
                  FolioTactileButton(
                    label: l10n.marathonJoin,
                    variant: FolioButtonVariant.primaryCoral,
                    onPressed: () => _joinEvent(doc.id),
                  )
                else
                  FolioMonoBadge(
                    label: folioUpper(context, l10n.joined),
                    icon: Icons.check_circle_rounded,
                    backgroundColor: t.statusSuccess,
                    textColor: Colors.white,
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              l10n.marathonTargetWords(target),
              style: FolioTypography.mono(color: t.signalCoral),
            ),
            if (description.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                description,
                style: FolioTypography.body(
                  fontSize: 12.5,
                  color: t.contrastInk.withValues(alpha: 0.78),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildLeaderRow(DocumentSnapshot doc, int index, FolioTokens t) {
    final l10n = AppLocalizations.of(context)!;
    final data = doc.data() as Map<String, dynamic>;
    final name = data['name'] ?? data['displayName'] ?? l10n.author;
    final words = (data['wordsWritten'] as num?)?.toInt() ??
        ((data['stats'] as Map?)?['written_words'] as num?)?.toInt() ??
        0;
    final isMe = doc.id == uid;
    final rankLabel = (index + 1).toString().padLeft(2, '0');

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: isMe ? t.signalCoral.withValues(alpha: 0.1) : t.surfaceCard,
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        border: Border.all(
          color: isMe ? t.signalCoral : t.borderSubtle,
          width: FolioMetrics.hairline,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 30,
            decoration: BoxDecoration(
              color: index < 3 ? t.contrastBlock : t.surfaceElevated,
              borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
            ),
            child: Center(
              child: Text(
                rankLabel,
                style: FolioTypography.mono(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: index < 3 ? t.contrastInk : t.inkPrimary,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              name,
              style: FolioTypography.body(
                fontWeight: isMe ? FontWeight.w700 : FontWeight.w600,
                color: t.inkPrimary,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            '$words',
            style: FolioTypography.mono(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: t.signalCoral,
            ),
          ),
          Text(
            ' ${l10n.marathonWords}',
            style: FolioTypography.mono(fontSize: 10.5, color: t.inkMuted),
          ),
        ],
      ),
    );
  }

  Future<void> _joinEvent(String eventId) async {
    if (uid.isEmpty) return;
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    try {
      await FirebaseFirestore.instance.collection('events').doc(eventId).update({
        'participants': FieldValue.arrayUnion([uid]),
      });
      final userName = FirebaseAuth.instance.currentUser?.displayName ?? '';
      await FirebaseFirestore.instance
          .collection('events')
          .doc(eventId)
          .collection('participants')
          .doc(uid)
          .set({
        'uid': uid,
        'name': userName,
        'wordsWritten': FieldValue.increment(0),
        'joinedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true)).catchError((_) {});
      await _loadData();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.marathonJoined),
            backgroundColor: t.statusSuccess,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.error(e.toString())),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
