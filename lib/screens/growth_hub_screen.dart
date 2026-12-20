import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../theme/mobile_folio_theme.dart';
import '../widgets/gamification/level_up_dialog.dart';
import '../widgets/mobile/folio_bento.dart';
import 'reading_challenges_screen.dart';
import 'writing_marathon_screen.dart';
import 'writing_streak_screen.dart';

/// Unified Nocturnal Growth & Motivation Hub (Mobile Parity with Web `/challenges`)
/// Consolidates Daily Quests (+2 Bonus Coins), Reading/Writing Streaks, Reading Goals,
/// 48h 2x XP Booster, and Writing Marathons into one cohesive hub.
class GrowthHubScreen extends StatefulWidget {
  final int initialTab;
  const GrowthHubScreen({super.key, this.initialTab = 0});

  @override
  State<GrowthHubScreen> createState() => _GrowthHubScreenState();
}

class _GrowthHubScreenState extends State<GrowthHubScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabCtrl;
  bool _loading = true;
  bool _busyAction = false;
  Map<String, dynamic> _userData = const {};
  Map<String, int> _readingDays = const {};

  static const List<Map<String, dynamic>> _kFrames = [
    {'id': 'amber_ember', 'label': 'Amber Ember', 'color': 0xFFF97316, 'price': 20},
    {'id': 'gold_laurel', 'label': 'Gold Laurel', 'color': 0xFFD4AF37, 'price': 20},
    {'id': 'petrol_ink', 'label': 'Petrol Ink', 'color': 0xFF3FA7B8, 'price': 20},
    {'id': 'ivory_quill', 'label': 'Ivory Quill', 'color': 0xFFFAF7F2, 'price': 20},
  ];

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(
      length: 4,
      vsync: this,
      initialIndex: widget.initialTab.clamp(0, 3),
    );
    _loadUser();
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadUser() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      if (mounted) setState(() => _loading = false);
      return;
    }
    try {
      final startDate = DateTime.now().subtract(const Duration(days: 112));
      final startKey =
          '${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}';
      final results = await Future.wait([
        FirebaseFirestore.instance.collection('users').doc(uid).get(),
        FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .collection('reading_days')
            .where(FieldPath.documentId, isGreaterThanOrEqualTo: startKey)
            .limit(120)
            .get()
            .then<QuerySnapshot<Map<String, dynamic>>?>((s) => s)
            .catchError((_) => null),
      ]);
      final userSnap = results[0] as DocumentSnapshot<Map<String, dynamic>>;
      final rdSnap = results[1] as QuerySnapshot<Map<String, dynamic>>?;
      final rdMap = <String, int>{};
      if (rdSnap != null) {
        for (final doc in rdSnap.docs) {
          final m = doc.data();
          final key = (m['date'] ?? doc.id).toString();
          rdMap[key] = ((m['minutes'] ?? m['chapters'] ?? 1) as num).toInt();
        }
      }
      if (mounted) {
        setState(() {
          _userData = userSnap.data() ?? const {};
          _readingDays = rdMap;
          _loading = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  String get _todayKey {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  Future<void> _claimDailyChest() async {
    if (_busyAction) return;
    final prevLevel = ((_userData['stats']?['level'] ?? 1) as num).toInt();
    setState(() => _busyAction = true);
    try {
      final res = await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('claimGrowthReward')
          .call({
        'kind': 'daily_quest_chest',
        'periodKey': _todayKey,
        'dateKey': _todayKey,
      });
      final d = (res.data as Map?) ?? {};
      if (!mounted) return;
      final already = d['alreadyClaimed'] == true;
      final coins = (d['bonusCoinsAwarded'] as num?)?.toInt() ?? 0;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(already
              ? AppLocalizations.of(context)!.ecoV2WrappedShareBonusClaimed
              : '+$coins Bonus Coins · +50 XP!'),
          backgroundColor: Colors.green,
        ),
      );
      await _loadUser();
      final newLevel = ((_userData['stats']?['level'] ?? 1) as num).toInt();
      if (mounted && newLevel > prevLevel) {
        await LevelUpDialog.show(context, newLevel: newLevel, bonusCoins: coins);
      }
    } on FirebaseFunctionsException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(e.message ?? e.code), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _busyAction = false);
    }
  }

  Future<void> _buyDoubleXp() async {
    if (_busyAction) return;
    setState(() => _busyAction = true);
    try {
      final res = await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('purchaseGrowthItem')
          .call({'itemType': 'double_xp_48h', 'dateKey': _todayKey});
      final d = (res.data as Map?) ?? {};
      if (!mounted) return;
      if (d['success'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('48h 2x XP Boost activated!'),
            backgroundColor: Colors.green,
          ),
        );
        await _loadUser();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.insufficientCoins),
            backgroundColor: Colors.orange,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _busyAction = false);
    }
  }

  Future<void> _buyOrEquipFrame(String frameId, bool owned) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || _busyAction) return;
    setState(() => _busyAction = true);
    try {
      if (owned) {
        await FirebaseFirestore.instance.collection('users').doc(uid).set(
          {'activeProfileFrame': frameId},
          SetOptions(merge: true),
        );
        await _loadUser();
      } else {
        final res = await FirebaseFunctions.instanceFor(region: 'us-central1')
            .httpsCallable('purchaseGrowthItem')
            .call({'itemType': 'profile_frame', 'frameId': frameId});
        final d = (res.data as Map?) ?? {};
        if (!mounted) return;
        if (d['success'] == true) {
          await FirebaseFirestore.instance.collection('users').doc(uid).set(
            {'activeProfileFrame': frameId},
            SetOptions(merge: true),
          );
          await _loadUser();
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(AppLocalizations.of(context)!.insufficientCoins),
              backgroundColor: Colors.orange,
            ),
          );
        }
      }
    } finally {
      if (mounted) setState(() => _busyAction = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.contrastBlock,
        foregroundColor: t.contrastInk,
        title: Text(
          l10n.ecoV2GrowthHubTitle,
          style: FolioTypography.display(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: t.contrastInk,
          ),
        ),
        bottom: TabBar(
          controller: _tabCtrl,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          indicatorColor: t.signalCoral,
          labelColor: t.signalCoral,
          unselectedLabelColor: t.contrastInk.withValues(alpha: 0.65),
          tabs: [
            Tab(text: l10n.ecoV2DailyQuestsTitle),
            Tab(text: l10n.challengesTitle),
            Tab(text: l10n.ecoV2WritingStreakTab),
            Tab(text: l10n.marathonTitle),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabCtrl,
        children: [
          _buildQuestsAndStreaksTab(l10n, t),
          const ReadingChallengesScreen(),
          const WritingStreakScreen(),
          const WritingMarathonScreen(),
        ],
      ),
    );
  }

  Widget _buildQuestsAndStreaksTab(AppLocalizations l10n, FolioTokens t) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    final streaks = (_userData['streaks'] as Map?) ?? {};
    final rStreak = (streaks['reading'] as Map?) ?? {};
    final wStreak = (streaks['writing'] as Map?) ?? {};
    final dqAll = (_userData['dailyQuests'] as Map?) ?? {};
    final dq = (dqAll[_todayKey] as Map?) ?? {};

    final rCur = ((rStreak['current'] ?? _userData['readingStreak'] ?? 0) as num).toInt();
    final wCur = ((wStreak['current'] ?? 0) as num).toInt();
    final freezes = ((_userData['streakFreezes'] ?? 0) as num).toInt();
    final xp = ((_userData['xp'] ?? _userData['stats']?['xp'] ?? 0) as num).toInt();
    final level = ((_userData['stats']?['level'] ?? 1) as num).toInt();

    final minsToday = ((dq['minutesRead'] ?? 0) as num).toInt();
    final chapsToday = ((dq['chaptersRead'] ?? 0) as num).toInt();
    final wordsToday = ((dq['wordsWritten'] ?? 0) as num).toInt();

    return RefreshIndicator(
      color: t.signalCoral,
      onRefresh: _loadUser,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 40),
        children: [
          // Nocturnal Hero Streak & XP Banner
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: t.contrastBlock,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: t.signalCoral.withValues(alpha: 0.4)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    FolioMonoBadge(
                      label: 'LVL $level · $xp XP',
                      backgroundColor: t.signalCoral.withValues(alpha: 0.2),
                      textColor: t.signalCoral,
                    ),
                    const Spacer(),
                    if (freezes > 0)
                      FolioMonoBadge(
                        label: '❄️ $freezes',
                        backgroundColor: Colors.blueAccent.withValues(alpha: 0.2),
                        textColor: Colors.lightBlueAccent,
                      ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: _streakBox(
                        '🔥 $rCur',
                        l10n.ecoV2ReadingStreakTab,
                        t.contrastInk,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _streakBox(
                        '✍️ $wCur',
                        l10n.ecoV2WritingStreakTab,
                        t.contrastInk,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Daily Quests Checklist
          FolioBentoCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.ecoV2DailyQuestsTitle,
                  style: FolioTypography.display(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: t.inkPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                _questRow(t, l10n.ecoV2DailyQuestRead10, '$minsToday / 10',
                    minsToday >= 10),
                _questRow(t, l10n.ecoV2DailyQuestChapter1, '$chapsToday / 1',
                    chapsToday >= 1),
                _questRow(t, l10n.ecoV2DailyQuestWriteOrComment,
                    '$wordsToday / 150', wordsToday >= 150),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _busyAction ? null : _claimDailyChest,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: t.signalCoral,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: const Icon(Icons.card_giftcard_rounded, size: 18),
                    label: Text(l10n.ecoV2DailyQuestChestBtn),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: _busyAction ? null : _buyDoubleXp,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: t.inkPrimary,
                      side: BorderSide(color: t.borderSubtle),
                      padding: const EdgeInsets.symmetric(vertical: 11),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: Icon(Icons.bolt_rounded, size: 18, color: t.signalCoral),
                    label: Text(l10n.ecoV2DoubleXpBoostBtn),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Real 16-Week Reading Activity Heatmap (`reading_days`)
          FolioBentoCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.calendar_month_rounded,
                        size: 18, color: t.signalCoral),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.ecoV2ReadingStreakTab,
                        style: FolioTypography.display(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: t.inkPrimary,
                        ),
                      ),
                    ),
                    FolioMonoBadge(
                      label: '${_readingDays.length} d',
                      backgroundColor: t.signalCoral.withValues(alpha: 0.14),
                      textColor: t.signalCoral,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: List.generate(56, (idx) {
                    final day = DateTime.now().subtract(Duration(days: 55 - idx));
                    final key =
                        '${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')}';
                    final mins = _readingDays[key] ?? 0;
                    final alpha = mins <= 0
                        ? 0.0
                        : mins < 10
                            ? 0.35
                            : mins < 25
                                ? 0.65
                                : 1.0;
                    return Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: alpha == 0
                            ? t.surfaceElevated
                            : t.signalCoral.withValues(alpha: alpha),
                        borderRadius: BorderRadius.circular(3.5),
                        border: Border.all(
                          color: t.borderSubtle.withValues(alpha: 0.5),
                          width: 0.5,
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Collectible Profile Frames (`profile_frame`)
          FolioBentoCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.auto_awesome_rounded,
                        size: 18, color: const Color(0xFFD4AF37)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Codex Frames',
                        style: FolioTypography.display(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: t.inkPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: _kFrames.map((f) {
                    final id = f['id'] as String;
                    final color = Color(f['color'] as int);
                    final ownedFrames =
                        (_userData['ownedFrames'] as List?)?.map((e) => e.toString()).toSet() ??
                            const <String>{};
                    final owned = ownedFrames.contains(id);
                    final equipped = _userData['activeProfileFrame'] == id;
                    return GestureDetector(
                      onTap: _busyAction ? null : () => _buyOrEquipFrame(id, owned),
                      child: Container(
                        width: 145,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: equipped
                              ? color.withValues(alpha: 0.14)
                              : t.surfaceElevated,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: equipped ? color : t.borderSubtle,
                            width: equipped ? 1.6 : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: color, width: 2.5),
                              ),
                              child: Icon(Icons.person_rounded,
                                  size: 15, color: color),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    f['label'] as String,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: FolioTypography.body(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w700,
                                      color: t.inkPrimary,
                                    ),
                                  ),
                                  Text(
                                    equipped
                                        ? '✓'
                                        : owned
                                            ? l10n.apply
                                            : '${f['price']} C',
                                    style: FolioTypography.mono(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: equipped ? color : t.inkMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _streakBox(String value, String label, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: FolioTypography.display(
                fontSize: 22, fontWeight: FontWeight.w800, color: fg),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: FolioTypography.mono(
                fontSize: 10, color: fg.withValues(alpha: 0.7)),
          ),
        ],
      ),
    );
  }

  Widget _questRow(FolioTokens t, String label, String progress, bool done) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(
            done ? Icons.check_circle_rounded : Icons.radio_button_unchecked,
            size: 20,
            color: done ? t.statusSuccess : t.inkMuted,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: FolioTypography.body(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: t.inkPrimary,
              ),
            ),
          ),
          FolioMonoBadge(
            label: progress,
            backgroundColor:
                done ? t.statusSuccess.withValues(alpha: 0.16) : t.surfaceElevated,
            textColor: done ? t.statusSuccess : t.inkSecondary,
          ),
        ],
      ),
    );
  }
}
