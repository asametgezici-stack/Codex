import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../services/notification_service.dart';
import 'package:codex_app/services/story_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';

import 'interactive_node_editor_screen.dart';
import 'story_world_screen.dart';
import 'story_quiz_editor_screen.dart';
import '../widgets/dashboard/collaborators_section.dart';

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
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  late TabController _tabController;
  bool _showGuide = true;
  late bool _isPublished;
  late bool _isScheduled;
  DateTime? _scheduledPublishAt;

  @override
  void initState() {
    super.initState();
    _isPublished = widget.isPublished;
    _isScheduled = widget.storyData['isScheduled'] == true;
    final rawSched = widget.storyData['scheduledPublishAt'];
    if (rawSched is Timestamp) {
      _scheduledPublishAt = rawSched.toDate();
    } else if (rawSched is DateTime) {
      _scheduledPublishAt = rawSched;
    } else if (rawSched is String) {
      _scheduledPublishAt = DateTime.tryParse(rawSched);
    }
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    if (!kIsWeb) {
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
                widget.storyData['title'] ?? l10n.formatInteractive,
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
                controller: _tabController,
                indicatorColor: t.signalCoral,
                indicatorWeight: 2.5,
                dividerColor: Colors.transparent,
                labelColor: t.inkPrimary,
                unselectedLabelColor: t.inkMuted,
                labelStyle: FolioTypography.mono(
                    fontSize: 11.5, color: t.inkPrimary),
                tabs: [
                  Tab(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.list_alt_rounded, size: 16),
                        const SizedBox(width: 6),
                        Text(l10n.nodes),
                      ],
                    ),
                  ),
                  Tab(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.account_tree_rounded, size: 16),
                        const SizedBox(width: 6),
                        Text(l10n.roadmap),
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
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: Center(
                child: FolioIconButton(
                  icon: Icons.help_outline_rounded,
                  size: 38,
                  iconColor: t.signalCoral,
                  tooltip: l10n.nasilYapilir,
                  onPressed: () => _showTutorialDialog(context),
                ),
              ),
            ),
            PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'story_world') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => StoryWorldScreen(
                        storyId: widget.storyId,
                        isAuthor: true,
                        storyTitle: (widget.storyData['title'] ?? '').toString(),
                      ),
                    ),
                  );
                } else if (value == 'quiz') {
                  final rawMain = widget.storyData['mainCharacters'];
                  final mainChars = rawMain is List
                      ? rawMain.map((e) => e.toString()).toList()
                      : const <String>[];
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => StoryQuizEditorScreen(
                        storyId: widget.storyId,
                        storyTitle: (widget.storyData['title'] ?? '').toString(),
                        initialMainCharacters: mainChars,
                      ),
                    ),
                  );
                } else if (value == 'collaborators') {
                  final currentUid = FirebaseAuth.instance.currentUser?.uid ?? '';
                  final authorId = (widget.storyData['authorId'] ?? currentUid).toString();
                  final rawCo = widget.storyData['coAuthorIds'];
                  final coIds = rawCo is List
                      ? rawCo.map((e) => e.toString()).toList()
                      : <String>[];
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (sheetCtx) => Container(
                      height: MediaQuery.of(sheetCtx).size.height * 0.78,
                      decoration: BoxDecoration(
                        color: t.surfaceCard,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(FolioMetrics.outerRadius),
                        ),
                      ),
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                      child: SingleChildScrollView(
                        child: CollaboratorsSection(
                          storyId: widget.storyId,
                          coAuthorIds: coIds,
                          authorId: authorId,
                          currentUserId: currentUid,
                        ),
                      ),
                    ),
                  );
                } else if (value == 'delete') {
                  _deleteEntireStory();
                }
              },
              icon: Icon(Icons.more_vert_rounded, color: t.inkPrimary),
              color: t.surfaceCard,
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'story_world',
                  child: Row(
                    children: [
                      Icon(Icons.public_rounded, color: t.petrolTeal),
                      const SizedBox(width: 8),
                      Text(
                        l10n.storyWorldTitle,
                        style: FolioTypography.body(color: t.inkPrimary),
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
                      Text(
                        l10n.quizTitle,
                        style: FolioTypography.body(color: t.inkPrimary),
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
                      Text(
                        l10n.coAuthors,
                        style: FolioTypography.body(color: t.inkPrimary),
                      ),
                    ],
                  ),
                ),
                const PopupMenuDivider(),
                PopupMenuItem(
                  value: 'delete',
                  child: Row(
                    children: [
                      Icon(Icons.delete_forever_rounded,
                          color: t.statusDanger),
                      const SizedBox(width: 8),
                      Text(
                        l10n.delete,
                        style: FolioTypography.body(color: t.statusDanger),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(width: 6),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _openNodeEditor(null),
          backgroundColor: t.signalCoral,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          ),
          icon: const Icon(Icons.add_rounded),
          label: Text(
            l10n.addNode,
            style: FolioTypography.display(fontSize: 14, color: Colors.white),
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
                _buildNodeListTab(nodes, isDark),
                _buildTreeMapTab(nodes, isDark),
              ],
            );
          },
        ),
      );
    }

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF0F0F0F) : const Color(0xFFF5F5FA),
      appBar: AppBar(
        automaticallyImplyLeading: !kIsWeb,
        title: Text(
          widget.storyData['title'] ??
              AppLocalizations.of(context)!.formatInteractive,
          style:
              GoogleFonts.montserrat(fontSize: 16, fontWeight: FontWeight.bold),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        backgroundColor: isDark ? const Color(0xFF1A1A2E) : Colors.white,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.orange,
          labelColor: Colors.orange,
          unselectedLabelColor: Colors.grey,
          tabs: [
            Tab(
                icon: const Icon(Icons.list_alt_rounded),
                text: AppLocalizations.of(context)!.nodes),
            Tab(
                icon: const Icon(Icons.account_tree_rounded),
                text: AppLocalizations.of(context)!.roadmap),
          ],
        ),
        actions: [
          if (!_isPublished) ...[
            IconButton(
              onPressed: _schedulePublishStory,
              icon: const Icon(Icons.schedule_send_rounded,
                  color: Color(0xFFD97706), size: 20),
              tooltip: _isScheduled
                  ? l10n.studioScheduleEditBtn
                  : l10n.studioSchedulePublish,
            ),
            TextButton.icon(
              onPressed: _publishStory,
              icon: const Icon(Icons.rocket_launch_rounded,
                  color: Colors.orange, size: 20),
              label: Text(
                AppLocalizations.of(context)!.publishNow,
                style: const TextStyle(
                    color: Colors.orange, fontWeight: FontWeight.bold),
              ),
            ),
          ],
          IconButton(
            icon: const Icon(Icons.help_outline_rounded, color: Colors.orange),
            onPressed: () => _showTutorialDialog(context),
            tooltip: l10n.nasilYapilir,
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'delete') _deleteEntireStory();
            },
            icon: const Icon(Icons.more_vert_rounded),
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'delete',
                child: Row(
                  children: [
                    const Icon(Icons.delete_forever_rounded, color: Colors.red),
                    const SizedBox(width: 8),
                    Text(AppLocalizations.of(context)!.delete,
                        style: const TextStyle(color: Colors.red)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openNodeEditor(null),
        backgroundColor: Colors.orange,
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: Text(AppLocalizations.of(context)!.addNode,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold)),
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
            return const Center(
                child: CircularProgressIndicator(color: Colors.orange));
          }

          final nodes = snapshot.data?.docs ?? [];

          return TabBarView(
            controller: _tabController,
            children: [
              _buildNodeListTab(nodes, isDark),
              _buildTreeMapTab(nodes, isDark),
            ],
          );
        },
      ),
    );
  }

  // ==================== SEKME 1: DÜĞÜM LİSTESİ ====================
  Widget _buildNodeListTab(List<QueryDocumentSnapshot> nodes, bool isDark) {
    return CustomScrollView(
      slivers: [
        // Rehber Kartı
        if (_showGuide)
          SliverToBoxAdapter(child: _buildGuideCard(isDark, nodes.isEmpty)),

        // İstatistik Özeti
        if (nodes.isNotEmpty)
          SliverToBoxAdapter(child: _buildStatsBar(nodes, isDark)),

        // Düğüm Listesi
        if (nodes.isEmpty)
          SliverFillRemaining(child: _buildEmptyState())
        else
          SliverPadding(
            padding:
                const EdgeInsets.only(bottom: 80, top: 8, left: 16, right: 16),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) =>
                    _buildNodeCard(nodes[index], index, nodes, isDark),
                childCount: nodes.length,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildGuideCard(bool isDark, bool isEmpty) {
    if (!kIsWeb) {
      final t = context.folio;
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: FolioBentoCard(
          backgroundColor: t.contrastBlock,
          borderColor: t.contrastBlock,
          borderRadius: FolioMetrics.outerRadius,
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: t.signalCoral.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: t.signalCoral.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Icon(
                      Icons.lightbulb_rounded,
                      color: t.signalCoral,
                      size: 16,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      AppLocalizations.of(context)!.howToWriteInteractive,
                      style: FolioTypography.display(
                        fontSize: 16,
                        color: t.contrastInk,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.close_rounded,
                        size: 18, color: t.contrastInk.withValues(alpha: 0.7)),
                    onPressed: () => setState(() => _showGuide = false),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _buildGuideStep(
                  "1",
                  AppLocalizations.of(context)!.howToWriteStep1Title,
                  AppLocalizations.of(context)!.howToWriteStep1Desc,
                  Icons.play_arrow_rounded,
                  t.statusSuccess),
              _buildGuideStep(
                  "2",
                  AppLocalizations.of(context)!.howToWriteStep2Title,
                  AppLocalizations.of(context)!.howToWriteStep2Desc,
                  Icons.edit_note_rounded,
                  t.petrolTeal),
              _buildGuideStep(
                  "3",
                  AppLocalizations.of(context)!.howToWriteStep3Title,
                  AppLocalizations.of(context)!.howToWriteStep3Desc,
                  Icons.call_split_rounded,
                  t.signalCoral),
              _buildGuideStep(
                  "4",
                  AppLocalizations.of(context)!.howToWriteStep4Title,
                  AppLocalizations.of(context)!.howToWriteStep4Desc,
                  Icons.link_rounded,
                  t.signalCoral),
              _buildGuideStep(
                  "5",
                  AppLocalizations.of(context)!.howToWriteStep5Title,
                  AppLocalizations.of(context)!.howToWriteStep5Desc,
                  Icons.flag_rounded,
                  t.statusDanger),
              if (!isEmpty) ...[
                const SizedBox(height: 8),
                Center(
                  child: TextButton(
                    onPressed: () => setState(() => _showGuide = false),
                    child: Text(
                      AppLocalizations.of(context)!.gotItClose,
                      style: FolioTypography.mono(
                          fontSize: 11.5, color: t.signalCoral),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [const Color(0xFF2D1B69), const Color(0xFF1A1A2E)]
              : [const Color(0xFFEDE7F6), const Color(0xFFF3E5F5)],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.orange.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.lightbulb_rounded,
                  color: Colors.amber, size: 24),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  AppLocalizations.of(context)!.howToWriteInteractive,
                  style: GoogleFonts.montserrat(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: isDark ? Colors.white : const Color(0xFF2C1810)),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close, size: 18),
                onPressed: () => setState(() => _showGuide = false),
                color: Colors.grey,
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildGuideStep(
              "1",
              AppLocalizations.of(context)!.howToWriteStep1Title,
              AppLocalizations.of(context)!.howToWriteStep1Desc,
              Icons.play_arrow_rounded,
              Colors.green),
          _buildGuideStep(
              "2",
              AppLocalizations.of(context)!.howToWriteStep2Title,
              AppLocalizations.of(context)!.howToWriteStep2Desc,
              Icons.edit_note_rounded,
              Colors.blue),
          _buildGuideStep(
              "3",
              AppLocalizations.of(context)!.howToWriteStep3Title,
              AppLocalizations.of(context)!.howToWriteStep3Desc,
              Icons.call_split_rounded,
              Colors.orange),
          _buildGuideStep(
              "4",
              AppLocalizations.of(context)!.howToWriteStep4Title,
              AppLocalizations.of(context)!.howToWriteStep4Desc,
              Icons.link_rounded,
              Colors.orange),
          _buildGuideStep(
              "5",
              AppLocalizations.of(context)!.howToWriteStep5Title,
              AppLocalizations.of(context)!.howToWriteStep5Desc,
              Icons.flag_rounded,
              Colors.red),
          if (!isEmpty) ...[
            const SizedBox(height: 12),
            Center(
              child: TextButton(
                onPressed: () => setState(() => _showGuide = false),
                child: Text(AppLocalizations.of(context)!.gotItClose,
                    style: const TextStyle(color: Colors.orange)),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildGuideStep(
      String number, String title, String desc, IconData icon, Color color) {
    if (!kIsWeb) {
      final t = context.folio;
      return Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
              ),
              child: Center(
                child: Text(
                  number,
                  style: FolioTypography.mono(
                    color: Colors.white,
                    fontSize: 11,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: FolioTypography.body(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      color: t.contrastInk,
                    ),
                  ),
                  Text(
                    desc,
                    style: FolioTypography.body(
                      fontSize: 11.5,
                      color: t.contrastInk.withValues(alpha: 0.72),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
              radius: 14,
              backgroundColor: color,
              child: Text(number,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold))),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 13)),
                Text(desc,
                    style: TextStyle(fontSize: 11, color: Colors.grey[600])),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsBar(List<QueryDocumentSnapshot> nodes, bool isDark) {
    int totalNodes = nodes.length;
    int endNodes = 0;
    int unlinkedOptions = 0;
    int noOptionNodes = 0;

    for (var doc in nodes) {
      final data = doc.data() as Map<String, dynamic>;
      if (data['isEndNode'] == true) {
        endNodes++;
      } else {
        final options = data['options'] as List? ?? [];
        if (options.isEmpty) {
          noOptionNodes++;
        } else {
          for (var opt in options) {
            if (opt['targetNodeId'] == null) unlinkedOptions++;
          }
        }
      }
    }

    if (!kIsWeb) {
      final t = context.folio;
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: FolioBentoCard(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          borderRadius: FolioMetrics.midRadius,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatChip("$totalNodes",
                  AppLocalizations.of(context)!.totalNodes, t.signalCoral),
              _buildStatChip("$endNodes",
                  AppLocalizations.of(context)!.endPoints, t.statusDanger),
              _buildStatChip(
                  "$noOptionNodes",
                  AppLocalizations.of(context)!.noChoiceNodes,
                  noOptionNodes > 0 ? t.signalCoral : t.statusSuccess),
              _buildStatChip(
                  "$unlinkedOptions",
                  AppLocalizations.of(context)!.unlinkedOptions,
                  unlinkedOptions > 0 ? t.statusDanger : t.statusSuccess),
            ],
          ),
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[900] : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8)
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatChip("$totalNodes",
              AppLocalizations.of(context)!.totalNodes, Colors.orange),
          _buildStatChip(
              "$endNodes", AppLocalizations.of(context)!.endPoints, Colors.red),
          _buildStatChip(
              "$noOptionNodes",
              AppLocalizations.of(context)!.noChoiceNodes,
              noOptionNodes > 0 ? Colors.orange : Colors.green),
          _buildStatChip(
              "$unlinkedOptions",
              AppLocalizations.of(context)!.unlinkedOptions,
              unlinkedOptions > 0 ? Colors.red : Colors.green),
        ],
      ),
    );
  }

  Widget _buildStatChip(String value, String label, Color color) {
    if (!kIsWeb) {
      final t = context.folio;
      return Column(
        children: [
          Text(value, style: FolioTypography.display(fontSize: 20, color: color)),
          const SizedBox(height: 2),
          Text(label.toUpperCase(),
              style: FolioTypography.mono(fontSize: 9.5, color: t.inkMuted)),
        ],
      );
    }
    return Column(
      children: [
        Text(value,
            style: GoogleFonts.montserrat(
                fontSize: 20, fontWeight: FontWeight.bold, color: color)),
        Text(label, style: TextStyle(fontSize: 10, color: Colors.grey[600])),
      ],
    );
  }

  Widget _buildEmptyState() {
    final l10n = AppLocalizations.of(context)!;
    if (!kIsWeb) {
      final t = context.folio;
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: FolioBentoCard(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: t.signalCoral.withValues(alpha: 0.12),
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.midRadius),
                    border: Border.all(
                      color: t.signalCoral.withValues(alpha: 0.3),
                      width: FolioMetrics.hairline,
                    ),
                  ),
                  child: Icon(Icons.auto_awesome_rounded,
                      size: 32, color: t.signalCoral),
                ),
                const SizedBox(height: 18),
                Text(
                  l10n.henuzBirBolumYok,
                  textAlign: TextAlign.center,
                  style: FolioTypography.display(
                    color: t.inkPrimary,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.sifirdanBaslayabilirVeyaHazir,
                  textAlign: TextAlign.center,
                  style: FolioTypography.body(
                      color: t.inkSecondary, fontSize: 13),
                ),
                const SizedBox(height: 22),
                FolioTactileButton(
                  label: l10n.sihirbazlaBaslaGiris2,
                  leadingIcon: Icons.auto_awesome_rounded,
                  variant: FolioButtonVariant.primaryCoral,
                  onPressed: _setupBinaryTemplate,
                ),
                const SizedBox(height: 10),
                TextButton.icon(
                  onPressed: () => _openNodeEditor(null),
                  icon: Icon(Icons.add_rounded, color: t.signalCoral),
                  label: Text(l10n.bosBolumEkle,
                      style: FolioTypography.body(
                          color: t.signalCoral, fontWeight: FontWeight.w700)),
                ),
              ],
            ),
          ),
        ),
      );
    }
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.auto_awesome_rounded,
              size: 64, color: Colors.orange.withValues(alpha: 0.5)),
          const SizedBox(height: 24),
          Text(l10n.henuzBirBolumYok, textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
                color: Colors.grey[600],
                fontSize: 18,
                fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(l10n.sifirdanBaslayabilirVeyaHazir, textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[500], fontSize: 13),
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: _setupBinaryTemplate,
            icon: const Icon(Icons.auto_awesome_rounded, color: Colors.white),
            label: Text(l10n.sihirbazlaBaslaGiris2, style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold)),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              elevation: 4,
            ),
          ),
          const SizedBox(height: 12),
          TextButton.icon(
            onPressed: () => _openNodeEditor(null),
            icon: const Icon(Icons.add_rounded, color: Colors.orange),
            label: Text(l10n.bosBolumEkle, style: TextStyle(color: Colors.orange)),
          ),
        ],
      ),
    );
  }

  Widget _buildNodeCard(QueryDocumentSnapshot doc, int index,
      List<QueryDocumentSnapshot> allNodes, bool isDark) {
    final data = doc.data() as Map<String, dynamic>;
    final String title = data['title'] ?? l10n.isimsizDugum;
    final String content = data['content'] ?? '';
    final bool isRoot = data['isRoot'] == true || index == 0;
    final bool isEndNode = data['isEndNode'] == true;
    final List options = data['options'] ?? [];

    // Bağlantı durumu hesapla
    String statusText;
    Color statusColor;
    IconData statusIcon;

    if (isEndNode) {
      statusText = "🏁 ${l10n.storyEnd}";
      statusColor = Colors.redAccent;
      statusIcon = Icons.flag_circle_rounded;
    } else if (options.isEmpty) {
      statusText = "❗ ${l10n.secenekEklenmemisYolKesik}";
      statusColor = Colors.orange;
      statusIcon = Icons.warning_amber_rounded;
    } else {
      int unlinked = options.where((o) => o['targetNodeId'] == null).length;
      if (unlinked > 0) {
        statusText =
            "⚠️ $unlinked ${l10n.missingLink}";
        statusColor = Colors.orange;
        statusIcon = Icons.link_off_rounded;
      } else {
        statusText =
            "✅ ${l10n.fullyLinked} (${options.length})";
        statusColor = Colors.green;
        statusIcon = Icons.check_circle_outline_rounded;
      }
    }

    return Dismissible(
      key: Key(doc.id),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
            color: Colors.red, borderRadius: BorderRadius.circular(16)),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.delete_forever, color: Colors.white, size: 32),
      ),
      confirmDismiss: (direction) async {
        return await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(
                "${l10n.deleteNodeWarning.split('?')[0]}?"),
            content: Text(
                l10n.dugumuSilmekIstediginizeEminMisiniz(title)),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: Text(l10n.cancel)),
              ElevatedButton(
                onPressed: () => Navigator.pop(ctx, true),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                child: Text(l10n.yesDelete,
                    style: const TextStyle(color: Colors.white)),
              ),
            ],
          ),
        );
      },
      onDismissed: (_) async {
        await doc.reference.delete();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text(l10n.dugumSilindi(title)),
              backgroundColor: Colors.red));
        }
      },
      child: !kIsWeb
          ? Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Builder(builder: (context) {
                final t = context.folio;
                final nodeAccent = isRoot
                    ? t.statusSuccess
                    : (isEndNode ? t.statusDanger : t.signalCoral);
                final mappedStatusColor = statusColor == Colors.green
                    ? t.statusSuccess
                    : (statusColor == Colors.redAccent
                        ? t.statusDanger
                        : t.signalCoral);
                return FolioBentoCard(
                  onTap: () => _openNodeEditor(doc),
                  padding: const EdgeInsets.all(14),
                  borderRadius: FolioMetrics.outerRadius,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: nodeAccent,
                              borderRadius: BorderRadius.circular(
                                  FolioMetrics.midRadius - 2),
                            ),
                            child: Icon(
                              isRoot
                                  ? Icons.play_arrow_rounded
                                  : (isEndNode
                                      ? Icons.stop_rounded
                                      : Icons.route_rounded),
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    if (isRoot)
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(right: 6),
                                        child: FolioMonoBadge(
                                          label: l10n.str1BuradanBasla
                                              .toUpperCase(),
                                          backgroundColor: t.statusSuccess,
                                          textColor: Colors.white,
                                          borderColor: t.statusSuccess,
                                          fontSize: 8.5,
                                        ),
                                      ),
                                    Expanded(
                                      child: Text(
                                        title,
                                        style: FolioTypography.display(
                                          fontSize: 15.5,
                                          color: t.inkPrimary,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  content.isEmpty ? l10n.icerikBos : content,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: FolioTypography.body(
                                    color: t.inkSecondary,
                                    fontSize: 12.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(Icons.chevron_right_rounded, color: t.inkMuted),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Divider(height: 1, color: t.borderSubtle),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Icon(statusIcon,
                              size: 15, color: mappedStatusColor),
                          const SizedBox(width: 6),
                          Text(
                            statusText,
                            style: FolioTypography.mono(
                              fontSize: 10.5,
                              color: mappedStatusColor,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            l10n.detayIcinTikla,
                            style: FolioTypography.mono(
                              fontSize: 9.5,
                              color: t.inkMuted,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }),
            )
          : Card(
        margin: const EdgeInsets.only(bottom: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        color: isDark ? const Color(0xFF1A1A2E) : Colors.white,
        elevation: 2,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _openNodeEditor(doc),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: isRoot
                          ? Colors.green
                          : (isEndNode ? Colors.red : Colors.orange),
                      child: Icon(
                        isRoot
                            ? Icons.play_arrow_rounded
                            : (isEndNode
                                ? Icons.stop_rounded
                                : Icons.route_rounded),
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              if (isRoot)
                                Container(
                                  margin: const EdgeInsets.only(right: 8),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                      color: Colors.green,
                                      borderRadius: BorderRadius.circular(4)),
                                  child: Text(l10n.str1BuradanBasla, style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 8,
                                          fontWeight: FontWeight.bold)),
                                ),
                              Expanded(
                                child: Text(title,
                                    style: GoogleFonts.montserrat(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            content.isEmpty ? l10n.icerikBos : content,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                color: isDark ? Colors.white54 : Colors.black45,
                                fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded, color: Colors.grey),
                  ],
                ),
                const Divider(height: 20),
                Row(
                  children: [
                    Icon(statusIcon, size: 16, color: statusColor),
                    const SizedBox(width: 8),
                    Text(statusText,
                        style: TextStyle(
                            fontSize: 11,
                            color: statusColor,
                            fontWeight: FontWeight.w700)),
                    const Spacer(),
                    Text(l10n.detayIcinTikla, style: TextStyle(fontSize: 9, color: Colors.grey[500])),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ==================== SEKME 2: YOL HARİTASI ====================
  Widget _buildTreeMapTab(List<QueryDocumentSnapshot> nodes, bool isDark) {
      final l10n = AppLocalizations.of(context)!;
    if (nodes.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.account_tree_rounded, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(l10n.dugumEkledikcenyolHaritasiOtomatik, textAlign: TextAlign.center,
                style:
                    GoogleFonts.outfit(color: Colors.grey[600], fontSize: 16)),
          ],
        ),
      );
    }

    // Düğüm verilerini haritaya dönüştür
    final nodeDataList = nodes.map((doc) {
      final data = doc.data() as Map<String, dynamic>;
      return {
        'id': doc.id,
        'title': data['title'] ?? l10n.unnamed,
        'isRoot': data['isRoot'] == true,
        'isEndNode': data['isEndNode'] == true,
        'options': (data['options'] as List? ?? []),
      };
    }).toList();

    // Root'u en başa taşı
    nodeDataList.sort((a, b) {
      if (a['isRoot'] == true) return -1;
      if (b['isRoot'] == true) return 1;
      return 0;
    });

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Başlık
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              children: [
                const Icon(Icons.map_rounded, color: Colors.orange),
                const SizedBox(width: 8),
                Text(l10n.hikayeDallanmaHaritasi, style: GoogleFonts.montserrat(
                        fontWeight: FontWeight.bold, fontSize: 16)),
              ],
            ),
          ),
          // Renk açıklaması
          _buildLegend(isDark),
          const SizedBox(height: 16),
          // Ağaç yapısı
          ...nodeDataList
              .map((node) => _buildTreeNode(node, nodeDataList, isDark, 0)),
        ],
      ),
    );
  }

  Widget _buildLegend(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[900] : Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _legendItem(Colors.green, l10n.baslangic),
          _legendItem(Colors.orange, l10n.dugum),
          _legendItem(Colors.red, l10n.son),
          _legendItem(Colors.orange, l10n.eksik),
        ],
      ),
    );
  }

  Widget _legendItem(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 4),
        Text(label, style: TextStyle(fontSize: 10, color: Colors.grey[600])),
      ],
    );
  }

  static const int _maxTreeDepth = 20;

  Widget _buildTreeNode(Map<String, dynamic> node,
      List<Map<String, dynamic>> allNodes, bool isDark, int depth,
      [Set<String> visited = const {}]) {
    final bool isRoot = node['isRoot'] == true;
    final bool isEndNode = node['isEndNode'] == true;
    final List options = (node['options'] as List?) ?? const [];
    final String? nodeId = node['id']?.toString();
    final Set<String> pathVisited = {
      ...visited,
      if (nodeId != null && nodeId.isNotEmpty) nodeId,
    };

    Color nodeColor = isRoot
        ? Colors.green
        : (isEndNode ? Colors.redAccent : Colors.orangeAccent);

    return Padding(
      padding: EdgeInsets.only(left: depth * 28.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- Düğüm Kartı (Premium Görünüm) ---
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            decoration: BoxDecoration(
              color: isDark ? nodeColor.withValues(alpha: 0.12) : Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                  color: nodeColor.withValues(alpha: isDark ? 0.4 : 0.6), width: 2),
              boxShadow: [
                BoxShadow(
                  color: nodeColor.withValues(alpha: 0.15),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: nodeColor.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isRoot
                        ? Icons.play_circle_fill_rounded
                        : (isEndNode
                            ? Icons.emoji_events_rounded
                            : Icons.auto_awesome_motion_rounded),
                    color: nodeColor,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 14),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isRoot
                            ? l10n.buradanBaslaUst
                            : (isEndNode ? l10n.hikayeSonuUst : l10n.kararNoktasiUst),
                        style: TextStyle(
                            color: nodeColor,
                            fontSize: 9,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.2),
                      ),
                      Text(
                        (node['title'] ?? '').toString(),
                        style: GoogleFonts.outfit(
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                            color: isDark ? Colors.white : Colors.black87),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // --- Dallanma (Seçenekler) ---
          if (!isEndNode && options.isNotEmpty)
            ...options.map((opt) {
              final targetId = opt['targetNodeId'];
              final targetNode = targetId != null
                  ? allNodes.where((n) => n['id'] == targetId).toList()
                  : [];

              return Padding(
                padding: const EdgeInsets.only(left: 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Bağlantı Çizgisi ve Seçenek Butonu
                    Row(
                      children: [
                        // L-şeklinde çizgi simülasyonu
                        Container(
                          width: 2,
                          height: 40,
                          color: Colors.grey.withValues(alpha: 0.3),
                        ),
                        Container(
                          width: 20,
                          height: 2,
                          color: Colors.grey.withValues(alpha: 0.3),
                        ),
                        const SizedBox(width: 8),
                        // Seçenek Baloncuğu
                        Flexible(
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? Colors.orange.withValues(alpha: 0.1)
                                  : Colors.orange.withValues(alpha: 0.05),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  color: Colors.orange.withValues(alpha: 0.2)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.touch_app_rounded,
                                    size: 14, color: Colors.orange),
                                const SizedBox(width: 8),
                                Flexible(
                                  child: Text(
                                    opt['text']?.toString().isEmpty ?? true
                                        ? "???"
                                        : "${opt['text']}",
                                    style: GoogleFonts.outfit(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: isDark
                                            ? Colors.white70
                                            : Colors.black54),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    // Hedef Düğüm
                    if (targetNode.isNotEmpty)
                      if ((targetId != null &&
                              pathVisited.contains(targetId.toString())) ||
                          depth >= _maxTreeDepth)
                        Padding(
                          padding: const EdgeInsets.only(left: 30, bottom: 16),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 10),
                            decoration: BoxDecoration(
                              color: Colors.blueAccent.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                  color:
                                      Colors.blueAccent.withValues(alpha: 0.5),
                                  width: 1.5),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.loop_rounded,
                                    size: 18, color: Colors.blueAccent),
                                const SizedBox(width: 8),
                                Flexible(
                                  child: Text(
                                    '↺ ${(targetNode.first['title'] ?? targetId).toString()}',
                                    style: GoogleFonts.outfit(
                                        fontSize: 12,
                                        color: Colors.blueAccent,
                                        fontWeight: FontWeight.w700),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      else
                        _buildTreeNode(targetNode.first, allNodes, isDark,
                            depth + 1, pathVisited)
                    else
                      Padding(
                        padding: const EdgeInsets.only(left: 30, bottom: 16),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.orange.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                                color: Colors.orange.withValues(alpha: 0.5),
                                width: 2),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.link_off_rounded,
                                  size: 18, color: Colors.orange),
                              const SizedBox(width: 8),
                              Text(l10n.burasiHenuzBaglanmadi, style: GoogleFonts.outfit(
                                      fontSize: 12,
                                      color: Colors.orange,
                                      fontWeight: FontWeight.w800)),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              );
            }),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  // ==================== ORTAK ====================
  void _openNodeEditor(DocumentSnapshot? existingNode) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => InteractiveNodeEditorScreen(
          storyId: widget.storyId,
          nodeDoc: existingNode,
        ),
      ),
    );
  }

  Future<void> _setupBinaryTemplate() async {
    final batch = FirebaseFirestore.instance.batch();
    final chaptersRef = FirebaseFirestore.instance
        .collection('stories')
        .doc(widget.storyId)
        .collection('chapters');

    try {
      // --- SEVİYE 3: SONLAR (4 Adet) ---
      final end1 = chaptersRef.doc();
      batch.set(end1, {
        'title': l10n.interactiveTplEnd1Title,
        'content': l10n.tebriklerOrmaninDerinliklerindeKayip,
        'isEndNode': true,
        'options': [],
        'isRoot': false,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      final end2 = chaptersRef.doc();
      batch.set(end2, {
        'title': l10n.gizliSehir,
        'content': l10n.tuzagaDustugunuSanmistinAma,
        'isEndNode': true,
        'options': [],
        'isRoot': false,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      final end3 = chaptersRef.doc();
      batch.set(end3, {
        'title': l10n.mutluDonus,
        'content': l10n.gemiSeniFarkEtti,
        'isEndNode': true,
        'options': [],
        'isRoot': false,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      final end4 = chaptersRef.doc();
      batch.set(end4, {
        'title': l10n.interactiveTplEnd4Title,
        'content': l10n.firtinaHerSeyiYok,
        'isEndNode': true,
        'options': [],
        'isRoot': false,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      // --- SEVİYE 2: ARA YOLLAR (2 Adet) ---
      final pathForest = chaptersRef.doc();
      batch.set(pathForest, {
        'title': l10n.interactiveTplPath1Title,
        'content': l10n.agaclarinArasindanGelenTuhaf,
        'isEndNode': false,
        'isRoot': false,
        'options': [
          {
            'id': 'f1',
            'text': l10n.interactiveTplOptFollowSound,
            'targetNodeId': end1.id
          },
          {'id': 'f2', 'text': l10n.magarayaSaklan, 'targetNodeId': end2.id}
        ],
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      final pathBeach = chaptersRef.doc();
      batch.set(pathBeach, {
        'title': l10n.issizSahil,
        'content': l10n.sicakKumlarVeUcsuz,
        'isEndNode': false,
        'isRoot': false,
        'options': [
          {'id': 'b1', 'text': l10n.yardimCagir, 'targetNodeId': end3.id},
          {
            'id': 'b2',
            'text': l10n.interactiveTplOptTakeBoat,
            'targetNodeId': end4.id
          }
        ],
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      // --- SEVİYE 1: BAŞLANGIÇ ---
      final start = chaptersRef.doc();
      batch.set(start, {
        'title': l10n.gizemliAdaIlkAdim,
        'content': l10n.gozleriniActigindaKendiniTanimadigin,
        'isEndNode': false,
        'isRoot': true,
        'options': [
          {
            'id': 's1',
            'text': l10n.interactiveTplOptEnterForest,
            'targetNodeId': pathForest.id
          },
          {
            'id': 's2',
            'text': l10n.interactiveTplOptGoBeach,
            'targetNodeId': pathBeach.id
          }
        ],
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      await batch.commit();

      if (mounted) {
        _showTutorialDialog(context);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.sihirbazMaceraniziHazirladi),
          backgroundColor: Colors.green,
        ));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(l10n.error(e.toString())),
          backgroundColor: Colors.red,
        ));
      }
    }
  }

  void _showTutorialDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (!kIsWeb) {
      final t = context.folio;
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: t.surfaceCard,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
            side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
          ),
          title: Row(
            children: [
              Icon(Icons.auto_awesome_rounded, color: t.signalCoral),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n.harikaBirHikayeYaz,
                  style: FolioTypography.display(
                    fontSize: 18,
                    color: t.inkPrimary,
                  ),
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _tutorialStep("1", l10n.interactiveTutorialStep1Title,
                  l10n.ilkBolumeTiklaVe),
              const SizedBox(height: 12),
              _tutorialStep("2", l10n.interactiveTutorialStep2Title,
                  l10n.okurunYapabilecegi2Farkli),
              const SizedBox(height: 12),
              _tutorialStep("3", l10n.interactiveTutorialStep3Title,
                  l10n.okurunSecimineGoreVaracagi),
              const SizedBox(height: 18),
              FolioBentoCard(
                backgroundColor: t.signalCoral.withValues(alpha: 0.08),
                borderColor: t.signalCoral.withValues(alpha: 0.3),
                borderRadius: FolioMetrics.midRadius,
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Icon(Icons.lightbulb_outline,
                        color: t.signalCoral, size: 18),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.isaretledigimizYerlereDokunarakHemen,
                        style: FolioTypography.body(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: t.inkPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            FolioTactileButton(
              label: l10n.hemenBaslayalim,
              variant: FolioButtonVariant.primaryCoral,
              height: 42,
              onPressed: () => Navigator.pop(ctx),
            ),
          ],
        ),
      );
      return;
    }
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Row(
          children: [
            const Icon(Icons.auto_awesome_rounded, color: Colors.orange),
            const SizedBox(width: 12),
            Text(l10n.harikaBirHikayeYaz),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _tutorialStep("1", l10n.interactiveTutorialStep1Title,
                l10n.ilkBolumeTiklaVe),
            const SizedBox(height: 12),
            _tutorialStep("2", l10n.interactiveTutorialStep2Title,
                l10n.okurunYapabilecegi2Farkli),
            const SizedBox(height: 12),
            _tutorialStep("3", l10n.interactiveTutorialStep3Title,
                l10n.okurunSecimineGoreVaracagi),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.lightbulb_outline, color: Colors.orange, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(l10n.isaretledigimizYerlereDokunarakHemen, style:
                          const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            child: Text(l10n.hemenBaslayalim, style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _tutorialStep(String num, String title, String desc) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 12,
          backgroundColor: Colors.orange,
          child: Text(num,
              style: const TextStyle(
                  fontSize: 12,
                  color: Colors.white,
                  fontWeight: FontWeight.bold)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 14)),
              Text(desc,
                  style: const TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
        ),
      ],
    );
  }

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
              child: Text(l10n.studioScheduleCancelBtn,
                  style: const TextStyle(color: Colors.red)),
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
        'publishedDate': FieldValue.serverTimestamp()
      });

      await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .update({"stats.works": FieldValue.increment(1)});

      // Notify Followers
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        NotificationService.notifyFollowersOfNewStory(
          authorId: currentUserId,
          authorName: user.displayName ?? l10n.anAuthor,
          storyId: widget.storyId,
          storyTitle: widget.storyData['title'] ?? l10n.unnamed,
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
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.storyPublishedSuccess),
            backgroundColor: Colors.green));
      }
    } catch (e) {
      if (mounted) {
          final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.error(e.toString())),
            backgroundColor: Colors.red));
      }
    }
  }

  Future<void> _deleteEntireStory() async {
    final l10n = AppLocalizations.of(context)!;
    final confirm = await showDialog<bool>(
            context: context,
            builder: (ctx) => AlertDialog(
                  title: Text(l10n.deleteStoryQuestion,
                      style: const TextStyle(color: Colors.red)),
                  content: Text(l10n.deleteStoryWarning),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(ctx, false),
                        child: Text(l10n.cancel.toUpperCase())),
                    ElevatedButton(
                        onPressed: () => Navigator.pop(ctx, true),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white),
                        child: Text(l10n.yesDelete)),
                  ],
                )) ??
        false;
    if (!confirm) return;

    try {
      // Use centralized service logic
      await StoryService.instance.deleteStory(widget.storyId);

      if (mounted) {
        Navigator.pop(context); // Go back to Write screen
      }
    } catch (e) {
      if (mounted) {
          final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.error(e.toString()))));
      }
    }
  }
}
