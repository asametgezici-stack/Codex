import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/services/story_service.dart';
import '../services/notification_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/dashboard/collaborators_section.dart';
import '../widgets/dashboard/story_analytics_v2_card.dart';
import 'interactive_node_editor_screen.dart';
import 'story_pricing_settings_screen.dart';
import 'story_world_screen.dart';
import 'story_quiz_editor_screen.dart';

class InteractiveStoryDashboardScreen extends StatefulWidget {
  final Map<String, dynamic> storyData;
  final String storyId;
  final bool isPublished;

  const InteractiveStoryDashboardScreen({
    super.key,
    required this.storyData,
    required this.storyId,
    required this.isPublished,
  });

  @override
  State<InteractiveStoryDashboardScreen> createState() =>
      _InteractiveStoryDashboardScreenState();
}

class _InteractiveStoryDashboardScreenState
    extends State<InteractiveStoryDashboardScreen>
    with SingleTickerProviderStateMixin {
  static const List<String> _choiceLetters = ['A', 'B', 'C', 'D'];

  AppLocalizations get l10n => AppLocalizations.of(context)!;

  late TabController _tabController;
  late Map<String, dynamic> _storyData;
  late bool _isPublished;
  late bool _isScheduled;
  DateTime? _scheduledPublishAt;
  bool _generatingStarter = false;

  // Live Playtest state (runs in memory off loaded nodes — 0 extra reads)
  String? _playNodeId;
  final List<String> _playHistory = [];
  final Set<String> _playFoundEndings = {};

  @override
  void initState() {
    super.initState();
    _storyData = Map<String, dynamic>.from(widget.storyData);
    _isPublished = widget.isPublished;
    _isScheduled = _storyData['isScheduled'] == true;
    final rawSched = _storyData['scheduledPublishAt'];
    if (rawSched is Timestamp) {
      _scheduledPublishAt = rawSched.toDate();
    } else if (rawSched is DateTime) {
      _scheduledPublishAt = rawSched;
    } else if (rawSched is String) {
      _scheduledPublishAt = DateTime.tryParse(rawSched);
    }
    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(_handleTabChanged);
  }

  void _handleTabChanged() {
    if (mounted) setState(() {});
  }

  Future<void> _refreshStoryMeta() async {
    try {
      final snap = await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .get();
      if (snap.exists && snap.data() != null && mounted) {
        setState(() {
          _storyData = Map<String, dynamic>.from(snap.data()!);
        });
      }
    } catch (_) {}
  }

  void _openPricingSettings() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const StoryPricingSettingsScreen()),
    ).then((_) => _refreshStoryMeta());
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  ({String emoji, String label, Color color}) _endingMeta(
    String? tone,
    AppLocalizations l10n,
    FolioTokens t,
  ) {
    switch (tone) {
      case 'good':
        return (
          emoji: '✨',
          label: l10n.interactiveV2EndingGood,
          color: t.statusSuccess,
        );
      case 'bad':
        return (
          emoji: '💀',
          label: l10n.interactiveV2EndingBad,
          color: t.statusDanger,
        );
      case 'secret':
        return (
          emoji: '🔮',
          label: l10n.interactiveV2EndingSecret,
          color: const Color(0xFFD97706),
        );
      default:
        return (
          emoji: '🏁',
          label: l10n.interactiveV2EndingNeutral,
          color: t.petrolTeal,
        );
    }
  }

  void _openNodeEditor(DocumentSnapshot? doc, {bool? initialIsRoot}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => InteractiveNodeEditorScreen(
          storyId: widget.storyId,
          nodeDoc: doc,
          initialIsRoot: initialIsRoot,
        ),
      ),
    );
  }

  Future<void> _generateQuickStarter(int existingCount) async {
    if (_generatingStarter) return;
    final l10n = AppLocalizations.of(context)!;
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
    setState(() => _generatingStarter = true);

    try {
      final colRef = FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('chapters');

      Future<String> createNode({
        required String title,
        required String content,
        required int idx,
        bool isRoot = false,
        bool isEndNode = false,
        String endingType = 'neutral',
      }) async {
        final ref = await colRef.add({
          'title': title,
          'content': content,
          'wordCount': content.trim().split(RegExp(r'\s+')).length,
          'index': existingCount + idx,
          'status': 'published',
          'isPublished': true,
          'isRoot': isRoot,
          'isEndNode': isEndNode,
          'endingType': endingType,
          'options': [],
          'hasPrivateContent': false,
          'isPaidLocked': false,
          'views': 0,
          'likes': 0,
          'comments': 0,
          'authorId': uid,
          'createdAt': FieldValue.serverTimestamp(),
          'publishedDate': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
        });
        return ref.id;
      }

      final goodId = await createNode(
        title: l10n.interactiveV2EndingGood,
        content: l10n.nodeContentHint,
        idx: 1,
        isEndNode: true,
        endingType: 'good',
      );
      final secretId = await createNode(
        title: l10n.interactiveV2EndingSecret,
        content: l10n.nodeContentHint,
        idx: 2,
        isEndNode: true,
        endingType: 'secret',
      );
      final rootId = await createNode(
        title: l10n.interactiveV2RoleStart,
        content: l10n.nodeContentHint,
        idx: 0,
        isRoot: existingCount == 0,
      );

      final nowMs = DateTime.now().millisecondsSinceEpoch;
      await colRef.doc(rootId).update({
        'options': [
          {
            'id': 'opt_${nowMs}_a',
            'text': l10n.webPathALabel,
            'targetNodeId': goodId,
          },
          {
            'id': 'opt_${nowMs}_b',
            'text': l10n.webPathBLabel,
            'targetNodeId': secretId,
          },
        ],
      });

      await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .update({
        'stats.chapters': FieldValue.increment(3),
        'updatedAt': FieldValue.serverTimestamp(),
      }).catchError((_) {});

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.interactiveV2StarterTemplateBtn),
            backgroundColor: Colors.green,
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
    } finally {
      if (mounted) setState(() => _generatingStarter = false);
    }
  }

  Future<void> _setAsRoot(
    String targetId,
    List<QueryDocumentSnapshot> nodes,
  ) async {
    try {
      for (final n in nodes) {
        final d = n.data() as Map<String, dynamic>? ?? {};
        if (n.id == targetId && d['isRoot'] != true) {
          await n.reference.update({
            'isRoot': true,
            'isEndNode': false,
            'updatedAt': FieldValue.serverTimestamp(),
          });
        } else if (n.id != targetId && d['isRoot'] == true) {
          await n.reference.update({
            'isRoot': false,
            'updatedAt': FieldValue.serverTimestamp(),
          });
        }
      }
    } catch (_) {}
  }

  Future<void> _createAndLinkFromOption({
    required QueryDocumentSnapshot parentDoc,
    required int optionIndex,
    required String optionText,
    required int totalNodes,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
    final cleanTitle = optionText.trim().isEmpty
        ? '${l10n.interactiveV2RoleScene} ${totalNodes + 1}'
        : optionText.trim();

    try {
      final colRef = FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('chapters');

      final newRef = await colRef.add({
        'title': cleanTitle,
        'content': '',
        'wordCount': 0,
        'index': totalNodes,
        'status': 'published',
        'isPublished': true,
        'isRoot': false,
        'isEndNode': false,
        'endingType': 'neutral',
        'options': [],
        'hasPrivateContent': false,
        'isPaidLocked': false,
        'views': 0,
        'likes': 0,
        'comments': 0,
        'authorId': uid,
        'createdAt': FieldValue.serverTimestamp(),
        'publishedDate': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      final pData = parentDoc.data() as Map<String, dynamic>? ?? {};
      final opts = (pData['options'] as List? ?? [])
          .whereType<Map>()
          .map((m) => Map<String, dynamic>.from(m))
          .toList();
      if (optionIndex >= 0 && optionIndex < opts.length) {
        opts[optionIndex]['targetNodeId'] = newRef.id;
        await parentDoc.reference.update({
          'options': opts,
          'updatedAt': FieldValue.serverTimestamp(),
        });
      }

      await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .update({
        'stats.chapters': FieldValue.increment(1),
        'updatedAt': FieldValue.serverTimestamp(),
      }).catchError((_) {});

      final newSnap = await newRef.get();
      if (!mounted) return;
      _openNodeEditor(newSnap);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.error(e.toString()))),
        );
      }
    }
  }

  Future<void> _deleteNode(
    QueryDocumentSnapshot doc,
    List<QueryDocumentSnapshot> allNodes,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(l10n.delete),
            content: Text(l10n.buBolumuSilmekIstediginize),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(l10n.cancel),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(l10n.yesDelete),
              ),
            ],
          ),
        ) ??
        false;
    if (!confirmed) return;

    try {
      // Unlink any incoming options pointing to this scene
      for (final other in allNodes) {
        if (other.id == doc.id) continue;
        final d = other.data() as Map<String, dynamic>? ?? {};
        final opts = (d['options'] as List? ?? [])
            .whereType<Map>()
            .map((m) => Map<String, dynamic>.from(m))
            .toList();
        bool changed = false;
        for (final o in opts) {
          if (o['targetNodeId'] == doc.id) {
            o['targetNodeId'] = null;
            changed = true;
          }
        }
        if (changed) {
          await other.reference.update({'options': opts}).catchError((_) {});
        }
      }

      await doc.reference.delete();
      await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .update({
        'stats.chapters': FieldValue.increment(-1),
        'updatedAt': FieldValue.serverTimestamp(),
      }).catchError((_) {});
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.error(e.toString()))),
        );
      }
    }
  }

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
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              (_storyData['title'] ?? l10n.formatInteractive).toString(),
              style: FolioTypography.display(
                fontSize: 16.5,
                color: t.inkPrimary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              l10n.webBranchingFictionUpper,
              style: FolioTypography.mono(
                fontSize: 9.5,
                color: t.signalCoral,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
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
                  color: t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
                bottom: BorderSide(
                  color: t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
            ),
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              indicatorColor: t.signalCoral,
              indicatorWeight: 2.5,
              dividerColor: Colors.transparent,
              labelColor: t.inkPrimary,
              unselectedLabelColor: t.inkMuted,
              labelStyle: FolioTypography.mono(
                fontSize: 11,
                color: t.inkPrimary,
              ),
              tabs: [
                Tab(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.layers_rounded, size: 15),
                      const SizedBox(width: 5),
                      Text(l10n.interactiveV2ScenesTab),
                    ],
                  ),
                ),
                Tab(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.account_tree_rounded, size: 15),
                      const SizedBox(width: 5),
                      Text(l10n.interactiveV2MapTab),
                    ],
                  ),
                ),
                Tab(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.play_arrow_rounded, size: 17),
                      const SizedBox(width: 4),
                      Text(l10n.interactiveV2PlaytestTab),
                    ],
                  ),
                ),
                Tab(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.insights_rounded, size: 15),
                      const SizedBox(width: 5),
                      Text(l10n.analytics),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          if (!_isPublished) ...[
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: Center(
                child: FolioIconButton(
                  icon: Icons.schedule_send_rounded,
                  size: 36,
                  iconColor: const Color(0xFFD97706),
                  tooltip: _isScheduled
                      ? l10n.studioScheduleEditBtn
                      : l10n.studioSchedulePublish,
                  onPressed: _schedulePublishStory,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: Center(
                child: FolioTactileButton(
                  label: l10n.publishNow,
                  leadingIcon: Icons.rocket_launch_rounded,
                  variant: FolioButtonVariant.primaryCoral,
                  height: 36,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  onPressed: _publishStory,
                ),
              ),
            ),
          ],
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'story_world') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => StoryWorldScreen(
                      storyId: widget.storyId,
                      isAuthor: true,
                      storyTitle: (_storyData['title'] ?? '').toString(),
                    ),
                  ),
                );
              } else if (value == 'pricing') {
                _openPricingSettings();
              } else if (value == 'quiz') {
                final rawMain = _storyData['mainCharacters'];
                final mainChars = rawMain is List
                    ? rawMain.map((e) => e.toString()).toList()
                    : const <String>[];
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => StoryQuizEditorScreen(
                      storyId: widget.storyId,
                      storyTitle: (_storyData['title'] ?? '').toString(),
                      initialMainCharacters: mainChars,
                    ),
                  ),
                );
              } else if (value == 'collaborators') {
                final currentUid =
                    FirebaseAuth.instance.currentUser?.uid ?? '';
                final authorId =
                    (_storyData['authorId'] ?? currentUid).toString();
                final rawCo = _storyData['coAuthorIds'];
                final coIds = rawCo is List
                    ? rawCo.map((e) => e.toString()).toList()
                    : <String>[];
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (sheetCtx) => Container(
                    height: MediaQuery.of(sheetCtx).size.height * 0.82,
                    decoration: BoxDecoration(
                      color: t.surfaceCard,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(FolioMetrics.outerRadius),
                      ),
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 10),
                        Container(
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                            color: t.inkMuted.withValues(alpha: 0.35),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Expanded(
                          child: CollaboratorsSection(
                            storyId: widget.storyId,
                            coAuthorIds: coIds,
                            authorId: authorId,
                            currentUserId: currentUid,
                          ),
                        ),
                      ],
                    ),
                  ),
                ).whenComplete(_refreshStoryMeta);
              } else if (value == 'delete') {
                _deleteEntireStory();
              }
            },
            icon: Icon(Icons.more_vert_rounded, color: t.inkPrimary),
            color: t.surfaceCard,
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'pricing',
                child: Row(
                  children: [
                    const Icon(Icons.monetization_on_rounded,
                        color: Color(0xFFD97706)),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        l10n.storyPricingSettings,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.body(color: t.inkPrimary),
                      ),
                    ),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'story_world',
                child: Row(
                  children: [
                    Icon(Icons.public_rounded, color: t.petrolTeal),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        l10n.storyWorldTitle,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.body(color: t.inkPrimary),
                      ),
                    ),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'quiz',
                child: Row(
                  children: [
                    Icon(Icons.quiz_outlined, color: t.signalCoral),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        l10n.quizTitle,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.body(color: t.inkPrimary),
                      ),
                    ),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'collaborators',
                child: Row(
                  children: [
                    const Icon(Icons.groups_rounded, color: Color(0xFF2563EB)),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        l10n.coAuthors,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.body(color: t.inkPrimary),
                      ),
                    ),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              PopupMenuItem(
                value: 'delete',
                child: Row(
                  children: [
                    Icon(Icons.delete_forever_rounded, color: t.statusDanger),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        l10n.delete,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.body(color: t.statusDanger),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(width: 4),
        ],
      ),
      floatingActionButton: _tabController.index == 3
          ? null
          : FloatingActionButton.extended(
              onPressed: () => _openNodeEditor(null),
              backgroundColor: t.signalCoral,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
              ),
              icon: const Icon(Icons.add_rounded),
              label: Text(
                l10n.interactiveV2AddSceneBtn,
                style:
                    FolioTypography.display(fontSize: 14, color: Colors.white),
              ),
            ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('stories')
            .doc(widget.storyId)
            .collection('chapters')
            .orderBy('createdAt', descending: false)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(color: t.signalCoral),
            );
          }

          final nodes = snapshot.data?.docs ?? [];
          return TabBarView(
            controller: _tabController,
            children: [
              _buildScenesTab(nodes),
              _buildFlowMapTab(nodes),
              _buildPlaytestTab(nodes),
              _buildAnalyticsTab(),
            ],
          );
        },
      ),
    );
  }

  // ==================== TAB 1: SCENES ====================
  Widget _buildScenesTab(List<QueryDocumentSnapshot> nodes) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;

    if (nodes.isEmpty) {
      return SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 100),
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF0E1017), Color(0xFF1A1620)],
            ),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: const Color(0xFFF97316).withValues(alpha: 0.4),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFFF97316).withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xFFF97316).withValues(alpha: 0.4),
                  ),
                ),
                child: Text(
                  '✨ ${l10n.webBranchingFictionUpper}',
                  style: FolioTypography.mono(
                    fontSize: 10,
                    color: const Color(0xFFF97316),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                l10n.interactiveV2QuickStartTitle,
                style: FolioTypography.display(
                  fontSize: 22,
                  color: const Color(0xFFFAF7F2),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.interactiveV2QuickStartSubtitle,
                style: FolioTypography.body(
                  fontSize: 13.5,
                  color: const Color(0xFFFAF7F2).withValues(alpha: 0.78),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 20),
              FolioTactileButton(
                label: _generatingStarter
                    ? l10n.saving
                    : l10n.interactiveV2StarterTemplateBtn,
                leadingIcon: Icons.auto_awesome_rounded,
                variant: FolioButtonVariant.primaryCoral,
                expanded: true,
                height: 48,
                onPressed: _generatingStarter
                    ? null
                    : () => _generateQuickStarter(0),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.interactiveV2StarterTemplateDesc,
                style: FolioTypography.body(
                  fontSize: 11.5,
                  color: const Color(0xFFFAF7F2).withValues(alpha: 0.65),
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFFFAF7F2),
                    side: BorderSide(
                      color: Colors.white.withValues(alpha: 0.25),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: const Icon(Icons.edit_note_rounded, size: 18),
                  label: Text(
                    l10n.interactiveV2WriteFirstSceneBtn,
                    style: FolioTypography.body(
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFFFAF7F2),
                    ),
                  ),
                  onPressed: () => _openNodeEditor(null, initialIsRoot: true),
                ),
              ),
            ],
          ),
        ),
      );
    }

    final nodeById = {for (final n in nodes) n.id: n};
    int endingsCount = 0;
    int unlinkedChoices = 0;
    int deadEnds = 0;

    for (final n in nodes) {
      final d = n.data() as Map<String, dynamic>? ?? {};
      if (d['isEndNode'] == true) {
        endingsCount++;
      } else {
        final opts = (d['options'] as List? ?? []).whereType<Map>().toList();
        if (opts.isEmpty) {
          deadEnds++;
        } else {
          for (final o in opts) {
            final tid = (o['targetNodeId'] ?? '').toString().trim();
            if (tid.isEmpty || !nodeById.containsKey(tid)) {
              unlinkedChoices++;
            }
          }
        }
      }
    }

    final isReady =
        nodes.isNotEmpty && endingsCount > 0 && unlinkedChoices == 0 && deadEnds == 0;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 100),
      children: [
        // Live Health Strip
        FolioBentoCard(
          borderRadius: FolioMetrics.midRadius,
          padding: const EdgeInsets.all(14),
          backgroundColor: t.surfaceCard,
          borderColor: t.borderSubtle,
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              FolioMonoBadge(
                label: '${nodes.length} ${l10n.interactiveV2ScenesTab}',
                backgroundColor: t.surfaceElevated,
                textColor: t.inkPrimary,
              ),
              FolioMonoBadge(
                label: '$endingsCount ${l10n.interactiveV2RoleEnding}',
                backgroundColor: t.petrolTeal.withValues(alpha: 0.12),
                textColor: t.petrolTeal,
              ),
              if (isReady)
                FolioMonoBadge(
                  label: '✓ ${l10n.interactiveV2ReadyToPublish}',
                  backgroundColor: t.statusSuccess.withValues(alpha: 0.14),
                  textColor: t.statusSuccess,
                )
              else ...[
                if (unlinkedChoices > 0)
                  FolioMonoBadge(
                    label:
                        '⚠ ${l10n.interactiveV2MissingLinksWarning(unlinkedChoices)}',
                    backgroundColor: const Color(0xFFD97706).withValues(alpha: 0.14),
                    textColor: const Color(0xFFD97706),
                  ),
                if (endingsCount == 0)
                  FolioMonoBadge(
                    label: '⚠ ${l10n.interactiveV2MissingEndingWarning}',
                    backgroundColor: const Color(0xFFD97706).withValues(alpha: 0.14),
                    textColor: const Color(0xFFD97706),
                  ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),
        ...nodes.asMap().entries.map(
              (entry) => _buildSceneCard(
                doc: entry.value,
                index: entry.key,
                allNodes: nodes,
                nodeById: nodeById,
              ),
            ),
      ],
    );
  }

  Widget _buildSceneCard({
    required QueryDocumentSnapshot doc,
    required int index,
    required List<QueryDocumentSnapshot> allNodes,
    required Map<String, QueryDocumentSnapshot> nodeById,
  }) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;
    final d = doc.data() as Map<String, dynamic>? ?? {};
    final title = (d['title'] ?? '${l10n.chapter} ${index + 1}').toString();
    final content = (d['content'] ?? '').toString().replaceAll('\n', ' ').trim();
    final isRoot = d['isRoot'] == true;
    final isEnd = d['isEndNode'] == true;
    final endingMeta = isEnd
        ? _endingMeta(d['endingType']?.toString(), l10n, t)
        : null;
    final opts = (d['options'] as List? ?? []).whereType<Map>().toList();

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: FolioBentoCard(
        borderRadius: FolioMetrics.midRadius,
        padding: const EdgeInsets.all(14),
        backgroundColor: t.surfaceCard,
        borderColor: isRoot
            ? t.signalCoral.withValues(alpha: 0.65)
            : (isEnd ? t.petrolTeal.withValues(alpha: 0.55) : t.borderSubtle),
        onTap: () => _openNodeEditor(doc),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: isRoot
                        ? FolioMonoBadge(
                            label: '🚀 ${l10n.interactiveV2RoleStart}',
                            backgroundColor:
                                t.signalCoral.withValues(alpha: 0.14),
                            textColor: t.signalCoral,
                          )
                        : (isEnd && endingMeta != null)
                            ? FolioMonoBadge(
                                label: '${endingMeta.emoji} ${endingMeta.label}',
                                backgroundColor:
                                    endingMeta.color.withValues(alpha: 0.14),
                                textColor: endingMeta.color,
                              )
                            : FolioMonoBadge(
                                label: '#${index + 1} ${l10n.interactiveV2RoleScene}',
                                backgroundColor: t.surfaceElevated,
                                textColor: t.inkSecondary,
                              ),
                  ),
                ),
                const SizedBox(width: 6),
                if (!isRoot)
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    tooltip: l10n.interactiveV2RoleStart,
                    icon: Icon(Icons.rocket_launch_outlined,
                        size: 18, color: t.inkMuted),
                    onPressed: () => _setAsRoot(doc.id, allNodes),
                  ),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  tooltip: l10n.edit,
                  icon: Icon(Icons.edit_outlined, size: 18, color: t.signalCoral),
                  onPressed: () => _openNodeEditor(doc),
                ),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  tooltip: l10n.delete,
                  icon: Icon(Icons.delete_outline_rounded,
                      size: 18, color: t.statusDanger),
                  onPressed: () => _deleteNode(doc, allNodes),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              title,
              style: FolioTypography.display(fontSize: 16, color: t.inkPrimary),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            if (content.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                content,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: FolioTypography.body(
                  fontSize: 12.5,
                  color: t.inkSecondary,
                  height: 1.4,
                ),
              ),
            ],
            if (!isEnd) ...[
              const SizedBox(height: 10),
              if (opts.isEmpty)
                Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD97706).withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: const Color(0xFFD97706).withValues(alpha: 0.35),
                    ),
                  ),
                  child: Text(
                    l10n.webNoChoicesAssigned,
                    style: FolioTypography.body(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFFD97706),
                    ),
                  ),
                )
              else
                ...opts.asMap().entries.map((entry) {
                  final oi = entry.key;
                  final o = entry.value;
                  final optText = (o['text'] ?? '...').toString();
                  final tid = (o['targetNodeId'] ?? '').toString().trim();
                  final targetDoc = tid.isNotEmpty ? nodeById[tid] : null;
                  final targetTitle = targetDoc != null
                      ? ((targetDoc.data() as Map<String, dynamic>?)?['title'] ??
                              l10n.unnamed)
                          .toString()
                      : null;
                  final letter =
                      oi < _choiceLetters.length ? _choiceLetters[oi] : '${oi + 1}';

                  return Container(
                    margin: const EdgeInsets.only(bottom: 6),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    decoration: BoxDecoration(
                      color: t.bgCanvas,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: t.borderSubtle),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 22,
                          height: 22,
                          decoration: BoxDecoration(
                            color: t.contrastBlock,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Center(
                            child: Text(
                              letter,
                              style: FolioTypography.mono(
                                fontSize: 10.5,
                                color: t.contrastInk,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            optText,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: FolioTypography.body(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: t.inkPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        if (targetDoc != null)
                          GestureDetector(
                            onTap: () => _openNodeEditor(targetDoc),
                            child: Container(
                              constraints: const BoxConstraints(maxWidth: 130),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: t.statusSuccess.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(7),
                              ),
                              child: Text(
                                '→ $targetTitle',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: FolioTypography.mono(
                                  fontSize: 10.5,
                                  color: t.statusSuccess,
                                ),
                              ),
                            ),
                          )
                        else
                          GestureDetector(
                            onTap: () => _createAndLinkFromOption(
                              parentDoc: doc,
                              optionIndex: oi,
                              optionText: optText,
                              totalNodes: allNodes.length,
                            ),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: t.signalCoral.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(7),
                                border: Border.all(
                                  color: t.signalCoral.withValues(alpha: 0.45),
                                ),
                              ),
                              child: Text(
                                '+ ${l10n.add}',
                                style: FolioTypography.mono(
                                  fontSize: 10.5,
                                  color: t.signalCoral,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                }),
            ],
          ],
        ),
      ),
    );
  }

  // ==================== TAB 2: BFS VISUAL FLOW MAP ====================
  Widget _buildFlowMapTab(List<QueryDocumentSnapshot> nodes) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;

    if (nodes.isEmpty) {
      return Center(
        child: Text(
          l10n.interactiveV2QuickStartSubtitle,
          textAlign: TextAlign.center,
          style: FolioTypography.body(color: t.inkMuted),
        ),
      );
    }

    final nodeById = {for (final n in nodes) n.id: n};
    QueryDocumentSnapshot root = nodes.first;
    for (final n in nodes) {
      final d = n.data() as Map<String, dynamic>? ?? {};
      if (d['isRoot'] == true) {
        root = n;
        break;
      }
    }

    final List<List<QueryDocumentSnapshot>> layers = [];
    final Set<String> visited = {root.id};
    List<QueryDocumentSnapshot> current = [root];

    while (current.isNotEmpty && layers.length < 12) {
      layers.add(current);
      final List<QueryDocumentSnapshot> next = [];
      for (final n in current) {
        final d = n.data() as Map<String, dynamic>? ?? {};
        final opts = (d['options'] as List? ?? []).whereType<Map>().toList();
        for (final o in opts) {
          final tid = (o['targetNodeId'] ?? '').toString().trim();
          if (tid.isNotEmpty &&
              !visited.contains(tid) &&
              nodeById.containsKey(tid)) {
            visited.add(tid);
            next.add(nodeById[tid]!);
          }
        }
      }
      current = next;
    }

    final orphans = nodes.where((n) => !visited.contains(n.id)).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
      children: [
        ...layers.asMap().entries.map((layerEntry) {
          final depth = layerEntry.key;
          final layerNodes = layerEntry.value;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  FolioMonoBadge(
                    label: depth == 0
                        ? '1 · ${l10n.interactiveV2RoleStart}'
                        : l10n.interactiveV2StepCounter(depth + 1),
                    backgroundColor: depth == 0
                        ? t.signalCoral.withValues(alpha: 0.14)
                        : t.surfaceElevated,
                    textColor: depth == 0 ? t.signalCoral : t.inkMuted,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Divider(
                      color: t.borderSubtle,
                      thickness: FolioMetrics.hairline,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ...layerNodes.map((n) {
                final d = n.data() as Map<String, dynamic>? ?? {};
                final isEnd = d['isEndNode'] == true;
                final isRoot = d['isRoot'] == true;
                final opts =
                    (d['options'] as List? ?? []).whereType<Map>().toList();
                final em = isEnd
                    ? _endingMeta(d['endingType']?.toString(), l10n, t)
                    : null;

                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    color: t.surfaceCard,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isRoot
                          ? t.signalCoral
                          : (isEnd ? t.petrolTeal : t.borderSubtle),
                      width: isRoot || isEnd ? 1.3 : FolioMetrics.hairline,
                    ),
                  ),
                  child: InkWell(
                    onTap: () => _openNodeEditor(n),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                (d['title'] ?? l10n.untitled).toString(),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: FolioTypography.display(
                                  fontSize: 15,
                                  color: t.inkPrimary,
                                ),
                              ),
                            ),
                            if (isEnd && em != null) ...[
                              const SizedBox(width: 8),
                              FolioMonoBadge(
                                label: '${em.emoji} ${em.label}',
                                backgroundColor: em.color.withValues(alpha: 0.14),
                                textColor: em.color,
                              ),
                            ],
                          ],
                        ),
                        if (!isEnd && opts.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.only(left: 10),
                            decoration: BoxDecoration(
                              border: Border(
                                left: BorderSide(
                                  color: t.signalCoral.withValues(alpha: 0.45),
                                  width: 2,
                                ),
                              ),
                            ),
                            child: Column(
                              children: opts.asMap().entries.map((oe) {
                                final oi = oe.key;
                                final o = oe.value;
                                final tid =
                                    (o['targetNodeId'] ?? '').toString().trim();
                                final target =
                                    tid.isNotEmpty ? nodeById[tid] : null;
                                final targetName = target != null
                                    ? ((target.data()
                                                as Map<String, dynamic>?)?[
                                            'title'] ??
                                        l10n.unnamed)
                                        .toString()
                                    : null;
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 5),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          '${_choiceLetters[oi % 4]}. ${(o['text'] ?? '...').toString()}',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: FolioTypography.body(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: t.inkPrimary,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      if (target != null)
                                        ConstrainedBox(
                                          constraints: const BoxConstraints(
                                            maxWidth: 130,
                                          ),
                                          child: Text(
                                            '→ $targetName',
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: FolioTypography.mono(
                                              fontSize: 10.5,
                                              color: t.statusSuccess,
                                            ),
                                          ),
                                        )
                                      else
                                        GestureDetector(
                                          onTap: () => _createAndLinkFromOption(
                                            parentDoc: n,
                                            optionIndex: oi,
                                            optionText:
                                                (o['text'] ?? '').toString(),
                                            totalNodes: nodes.length,
                                          ),
                                          child: Text(
                                            '+ ${l10n.add}',
                                            style: FolioTypography.mono(
                                              fontSize: 10.5,
                                              color: t.signalCoral,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              }),
              const SizedBox(height: 8),
            ],
          );
        }),
        if (orphans.isNotEmpty) ...[
          const SizedBox(height: 8),
          FolioSectionHeader(
            title:
                '${l10n.interactiveV2UnconnectedScenes} (${orphans.length})',
            accentColor: const Color(0xFFD97706),
            padding: const EdgeInsets.only(bottom: 8),
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: orphans.map((or) {
              final d = or.data() as Map<String, dynamic>? ?? {};
              return ActionChip(
                label: Text((d['title'] ?? l10n.untitled).toString()),
                avatar: const Icon(Icons.link_off_rounded, size: 15),
                onPressed: () => _openNodeEditor(or),
              );
            }).toList(),
          ),
        ],
      ],
    );
  }

  // ==================== TAB 3: LIVE PLAYTEST SIMULATOR ====================
  Widget _buildPlaytestTab(List<QueryDocumentSnapshot> nodes) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;

    if (nodes.isEmpty) {
      return Center(
        child: Text(
          l10n.noContentYet,
          style: FolioTypography.body(color: t.inkMuted),
        ),
      );
    }

    final nodeById = {for (final n in nodes) n.id: n};
    QueryDocumentSnapshot root = nodes.first;
    int totalEndings = 0;
    for (final n in nodes) {
      final d = n.data() as Map<String, dynamic>? ?? {};
      if (d['isRoot'] == true) root = n;
      if (d['isEndNode'] == true) totalEndings++;
    }

    final current =
        (_playNodeId != null ? nodeById[_playNodeId] : null) ?? root;
    final data = current.data() as Map<String, dynamic>? ?? {};
    final title = (data['title'] ?? l10n.untitled).toString();
    final content = (data['content'] ?? '').toString();
    final isEnd = data['isEndNode'] == true;
    final opts = (data['options'] as List? ?? []).whereType<Map>().toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF0E1017), Color(0xFF171A25)],
            ),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Playtest Top Bar
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  FolioMonoBadge(
                    label:
                        '▶ ${l10n.interactiveV2StepCounter(_playHistory.length + 1)}',
                    backgroundColor:
                        const Color(0xFFF97316).withValues(alpha: 0.18),
                    textColor: const Color(0xFFF97316),
                  ),
                  if (totalEndings > 0)
                    FolioMonoBadge(
                      label:
                          '🏆 ${l10n.interactiveV2EndingsDiscovered(_playFoundEndings.length, totalEndings)}',
                      backgroundColor: Colors.white.withValues(alpha: 0.08),
                      textColor: const Color(0xFFFAF7F2),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Wrap(
                      spacing: 4,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        if (_playHistory.isNotEmpty)
                          TextButton.icon(
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 6,
                              ),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            onPressed: () {
                              setState(() {
                                _playNodeId = _playHistory.removeLast();
                              });
                            },
                            icon: const Icon(
                              Icons.undo_rounded,
                              size: 16,
                              color: Color(0xFFFAF7F2),
                            ),
                            label: Text(
                              l10n.goBack,
                              style: FolioTypography.body(
                                fontSize: 12,
                                color: const Color(0xFFFAF7F2),
                              ),
                            ),
                          ),
                        TextButton.icon(
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 6,
                            ),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          onPressed: () {
                            setState(() {
                              _playHistory.clear();
                              _playNodeId = root.id;
                            });
                          },
                          icon: const Icon(
                            Icons.refresh_rounded,
                            size: 16,
                            color: Color(0xFFF97316),
                          ),
                          label: Text(
                            l10n.playAgainDiff,
                            style: FolioTypography.body(
                              fontSize: 12,
                              color: const Color(0xFFF97316),
                            ),
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      tooltip: l10n.edit,
                      icon: const Icon(
                        Icons.edit_rounded,
                        size: 18,
                        color: Color(0xFFFAF7F2),
                      ),
                      onPressed: () => _openNodeEditor(current),
                    ),
                  ],
                ),
              ),
              Divider(color: Colors.white.withValues(alpha: 0.1)),
              const SizedBox(height: 10),
              Text(
                title,
                style: FolioTypography.display(
                  fontSize: 20,
                  color: const Color(0xFFFAF7F2),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                content.trim().isEmpty
                    ? l10n.noContentYet
                    : content.replaceAll('\\n', '\n'),
                style: GoogleFonts.merriweather(
                  fontSize: 15.5,
                  height: 1.8,
                  color: const Color(0xFFFAF7F2).withValues(alpha: 0.88),
                ),
              ),
              const SizedBox(height: 22),
              if (isEnd)
                Builder(builder: (_) {
                  final em =
                      _endingMeta(data['endingType']?.toString(), l10n, t);
                  return Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF97316).withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: const Color(0xFFF97316).withValues(alpha: 0.45),
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(em.emoji, style: const TextStyle(fontSize: 28)),
                        const SizedBox(height: 8),
                        Text(
                          em.label,
                          style: FolioTypography.display(
                            fontSize: 18,
                            color: const Color(0xFFFAF7F2),
                          ),
                        ),
                        const SizedBox(height: 14),
                        FolioTactileButton(
                          label: l10n.playAgainDiff,
                          leadingIcon: Icons.refresh_rounded,
                          variant: FolioButtonVariant.primaryCoral,
                          onPressed: () {
                            setState(() {
                              _playHistory.clear();
                              _playNodeId = root.id;
                            });
                          },
                        ),
                      ],
                    ),
                  );
                })
              else if (opts.isEmpty)
                Center(
                  child: Text(
                    l10n.yolunSonuBelirsiz,
                    style: FolioTypography.body(
                      color: Colors.amberAccent,
                      fontSize: 13,
                    ),
                  ),
                )
              else
                ...opts.asMap().entries.map((oe) {
                  final oi = oe.key;
                  final o = oe.value;
                  final tid = (o['targetNodeId'] ?? '').toString().trim();
                  final valid = tid.isNotEmpty && nodeById.containsKey(tid);
                  final letter = _choiceLetters[oi % 4];

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: !valid
                          ? null
                          : () {
                              final nextDoc = nodeById[tid]!;
                              final nextData =
                                  nextDoc.data() as Map<String, dynamic>? ?? {};
                              setState(() {
                                _playHistory.add(current.id);
                                _playNodeId = tid;
                                if (nextData['isEndNode'] == true) {
                                  _playFoundEndings.add(tid);
                                }
                              });
                            },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 14),
                        decoration: BoxDecoration(
                          color: valid
                              ? Colors.white.withValues(alpha: 0.07)
                              : Colors.white.withValues(alpha: 0.03),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: valid
                                ? const Color(0xFFF97316).withValues(alpha: 0.5)
                                : Colors.white.withValues(alpha: 0.12),
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                color: valid
                                    ? const Color(0xFFF97316)
                                    : Colors.white.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: Text(
                                  letter,
                                  style: FolioTypography.mono(
                                    fontSize: 12,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                valid
                                    ? (o['text'] ?? '...').toString()
                                    : '${o['text'] ?? '...'} (${l10n.unlinked})',
                                style: FolioTypography.body(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: valid
                                      ? const Color(0xFFFAF7F2)
                                      : Colors.white.withValues(alpha: 0.4),
                                ),
                              ),
                            ),
                            if (valid)
                              const Icon(
                                Icons.arrow_forward_rounded,
                                size: 17,
                                color: Color(0xFFF97316),
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
            ],
          ),
        ),
      ],
    );
  }

  // ==================== TAB 4: ANALYTICS & MONETIZATION ====================
  Widget _buildAnalyticsTab() {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;
    final isTr = Localizations.localeOf(context).languageCode == 'tr';
    final isOriginal = _storyData['isOriginal'] == true;
    final isPaid = isOriginal && _storyData['isPaid'] != false;
    final chapterPrice =
        ((_storyData['customChapterPrice'] as num?)?.toInt() ?? 5).clamp(1, 100);
    final freeChapters =
        ((_storyData['freeChapters'] as num?)?.toInt() ?? 3).clamp(0, 50);
    final discount =
        ((_storyData['buyAllDiscount'] as num?)?.toInt() ?? 20).clamp(0, 50);
    final currentUid = FirebaseAuth.instance.currentUser?.uid ?? '';
    final isPrimaryOwner = currentUid.isNotEmpty &&
        (_storyData['authorId']?.toString() ?? currentUid) == currentUid;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Pricing & Monetization Parity Card
          FolioBentoCard(
            padding: const EdgeInsets.all(14),
            borderRadius: FolioMetrics.outerRadius,
            borderColor: const Color(0xFFD97706).withValues(alpha: 0.35),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD97706).withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.monetization_on_rounded,
                        size: 18,
                        color: Color(0xFFD97706),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.storyPricingSettings,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: FolioTypography.display(
                              fontSize: 15,
                              color: t.inkPrimary,
                            ),
                          ),
                          Text(
                            isPaid
                                ? (isTr
                                    ? 'Jetonlu bölüm kilidi ve toplu alım indirimi aktif'
                                    : 'Paid scene unlocks & bulk discount active')
                                : (isTr
                                    ? 'Ücretsiz erişim — fiyatlandırma ayarlarını buradan yönet'
                                    : 'Free access — manage monetization settings here'),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: FolioTypography.body(
                              fontSize: 11.5,
                              color: t.inkSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: isPaid
                      ? [
                          FolioMonoBadge(
                            icon: Icons.offline_bolt_rounded,
                            label: l10n.pricingCoinsPerChapterBadge(
                                chapterPrice.toString()),
                            backgroundColor:
                                t.signalCoral.withValues(alpha: 0.12),
                            textColor: t.signalCoral,
                            borderColor: t.signalCoral.withValues(alpha: 0.3),
                          ),
                          FolioMonoBadge(
                            icon: Icons.lock_open_rounded,
                            label: '${l10n.freeChapters}: $freeChapters',
                            backgroundColor: t.surfaceElevated,
                            textColor: t.inkSecondary,
                            borderColor: t.borderSubtle,
                          ),
                          FolioMonoBadge(
                            icon: Icons.percent_rounded,
                            label: l10n.pricingBulkDiscountBadge(
                                discount.toString()),
                            backgroundColor:
                                t.petrolTeal.withValues(alpha: 0.12),
                            textColor: t.petrolTeal,
                            borderColor: t.petrolTeal.withValues(alpha: 0.3),
                          ),
                        ]
                      : [
                          FolioMonoBadge(
                            icon: Icons.volunteer_activism_rounded,
                            label: folioUpper(context, l10n.ucretsizEser),
                            backgroundColor:
                                t.statusSuccess.withValues(alpha: 0.12),
                            textColor: t.statusSuccess,
                            borderColor:
                                t.statusSuccess.withValues(alpha: 0.3),
                          ),
                        ],
                ),
                if (isPrimaryOwner) ...[
                  const SizedBox(height: 12),
                  FolioTactileButton(
                    label: l10n.storyPricingSettings,
                    leadingIcon: Icons.tune_rounded,
                    variant: FolioButtonVariant.outlineHairline,
                    expanded: true,
                    height: 40,
                    onPressed: _openPricingSettings,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 18),
          FolioSectionHeader(title: l10n.detailedAnalysis),
          const SizedBox(height: 6),
          Text(
            l10n.analyticsSubtitle,
            style: FolioTypography.body(fontSize: 13, color: t.inkMuted),
          ),
          const SizedBox(height: 14),
          StoryAnalyticsV2Card(
            storyId: widget.storyId,
            storyData: _storyData,
          ),
        ],
      ),
    );
  }

  // ==================== PUBLISH / SCHEDULE / DELETE ====================
  Future<void> _schedulePublishStory() async {
    final l10n = AppLocalizations.of(context)!;
    final now = DateTime.now();

    if (_isScheduled && _scheduledPublishAt != null) {
      final d = _scheduledPublishAt!.day.toString().padLeft(2, '0');
      final m = _scheduledPublishAt!.month.toString().padLeft(2, '0');
      final h = _scheduledPublishAt!.hour.toString().padLeft(2, '0');
      final min = _scheduledPublishAt!.minute.toString().padLeft(2, '0');
      final formatted = '$d.$m.${_scheduledPublishAt!.year} $h:$min';

      final action = await showDialog<String>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(l10n.studioScheduleTitle),
          content: Text(l10n.studioScheduledForLabel(formatted)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, 'cancel_schedule'),
              child: Text(
                l10n.studioScheduleCancelBtn,
                style: const TextStyle(color: Colors.red),
              ),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx, 'reschedule'),
              child: Text(l10n.studioScheduleEditBtn),
            ),
          ],
        ),
      );
      if (!mounted || action == null) return;
      if (action == 'cancel_schedule') {
        await _cancelScheduledPublish();
        return;
      }
    }

    final initial = (_scheduledPublishAt != null &&
            _scheduledPublishAt!.isAfter(now))
        ? _scheduledPublishAt!
        : now.add(const Duration(days: 1));
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (pickedDate == null || !mounted) return;
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );
    if (pickedTime == null || !mounted) return;
    final selected = DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );
    if (!selected.isAfter(DateTime.now())) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.studioScheduleMustBeFuture),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    try {
      await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .update({
        'isScheduled': true,
        'scheduledPublishAt': Timestamp.fromDate(selected),
      });
      if (mounted) {
        final d = selected.day.toString().padLeft(2, '0');
        final m = selected.month.toString().padLeft(2, '0');
        final h = selected.hour.toString().padLeft(2, '0');
        final min = selected.minute.toString().padLeft(2, '0');
        final formatted = '$d.$m.${selected.year} $h:$min';
        setState(() {
          _isScheduled = true;
          _scheduledPublishAt = selected;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.studioScheduleSavedMsg(formatted)),
            backgroundColor: const Color(0xFFD97706),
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

  Future<void> _cancelScheduledPublish() async {
    final l10n = AppLocalizations.of(context)!;
    try {
      await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .update({
        'isScheduled': false,
        'scheduledPublishAt': FieldValue.delete(),
      });
      if (mounted) {
        setState(() {
          _isScheduled = false;
          _scheduledPublishAt = null;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.studioScheduleCancelledMsg)),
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

  Future<void> _publishStory() async {
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;
    if (currentUserId == null) return;

    try {
      await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .update({
        'isPublished': true,
        'isScheduled': false,
        'scheduledPublishAt': FieldValue.delete(),
        'publishedDate': FieldValue.serverTimestamp(),
      });

      await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .update({'stats.works': FieldValue.increment(1)}).catchError((_) {});

      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        NotificationService.notifyFollowersOfNewStory(
          authorId: currentUserId,
          authorName: user.displayName ?? l10n.anAuthor,
          storyId: widget.storyId,
          storyTitle: (widget.storyData['title'] ?? l10n.unnamed).toString(),
          authorImg: user.photoURL,
        );
      }

      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        setState(() {
          _isPublished = true;
          _isScheduled = false;
          _scheduledPublishAt = null;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.storyPublishedSuccess),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.error(e.toString())),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _deleteEntireStory() async {
    final l10n = AppLocalizations.of(context)!;
    final confirm = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(
              l10n.deleteStoryQuestion,
              style: const TextStyle(color: Colors.red),
            ),
            content: Text(l10n.deleteStoryWarning),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(folioUpper(context, l10n.cancel)),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(ctx, true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                child: Text(l10n.yesDelete),
              ),
            ],
          ),
        ) ??
        false;
    if (!confirm) return;

    try {
      await StoryService.instance.deleteStory(widget.storyId);
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.error(e.toString()))),
        );
      }
    }
  }
}
