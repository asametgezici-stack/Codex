import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../services/challenge_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';

class ReadingChallengesScreen extends StatefulWidget {
  const ReadingChallengesScreen({super.key});
  @override
  State<ReadingChallengesScreen> createState() => _ReadingChallengesScreenState();
}

class _ReadingChallengesScreenState extends State<ReadingChallengesScreen> {
  final _service = ChallengeService();
  List<ReadingChallenge> _active = [];
  bool _isLoading = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_isLoading) _load();
  }

  Future<void> _load() async {
    final l10n = AppLocalizations.of(context)!;
    final challenges = await _service.getActiveChallenges(l10n);
    if (mounted) setState(() { _active = challenges; _isLoading = false; });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 62,
        leadingWidth: 64,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Center(
            child: FolioIconButton(
              icon: Icons.arrow_back_rounded,
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        title: Row(
          children: [
            Flexible(
              child: FolioMonoBadge(
                label: folioUpper(context, l10n.challengeGrowthMotivationTitle),
                fontSize: 12.5,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FolioIconButton(
              icon: Icons.add_rounded,
              onPressed: () => _showAddDialog(l10n),
            ),
          ),
        ],
      ),
      body: _isLoading
          ? const SingleChildScrollView(child: SearchResultSkeleton(count: 4))
          : RefreshIndicator(
              color: t.signalCoral,
              onRefresh: _load,
              child: _active.isEmpty
                  ? _buildEmptyState(l10n)
                  : _buildChallengeList(),
            ),
    );
  }

  Widget _buildEmptyState(AppLocalizations l10n) {
    final t = context.folio;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: FolioBentoCard(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('🎯', style: TextStyle(fontSize: 52)),
              const SizedBox(height: 16),
              Text(
                l10n.challengesEmpty,
                textAlign: TextAlign.center,
                style: FolioTypography.display(color: t.inkPrimary, fontSize: 20),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.challengesEmptyDesc,
                textAlign: TextAlign.center,
                style: FolioTypography.body(
                  color: t.inkSecondary,
                  fontSize: 14,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 22),
              FolioTactileButton(
                label: l10n.challengesAddGoal,
                leadingIcon: Icons.add_rounded,
                onPressed: () => _showAddDialog(l10n),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChallengeList() {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 36),
      itemCount: _active.length,
      itemBuilder: (ctx, i) => _buildChallengeCard(_active[i]),
    );
  }

  Widget _buildChallengeCard(ReadingChallenge challenge) {
    final t = context.folio;
    final progressPercent = (challenge.progress * 100).round();
    final isComplete = challenge.isCompleted;
    final accent = isComplete ? t.statusSuccess : t.signalCoral;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: FolioBentoCard(
        padding: const EdgeInsets.all(18),
        borderColor: isComplete ? t.statusSuccess.withValues(alpha: 0.6) : t.borderSubtle,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: t.surfaceElevated,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: t.borderSubtle),
                  ),
                  child: Text(challenge.icon, style: const TextStyle(fontSize: 26)),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        challenge.title,
                        style: FolioTypography.display(
                          color: t.inkPrimary,
                          fontSize: 16.5,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${challenge.current} / ${challenge.target} ${challenge.description}',
                        style: FolioTypography.body(
                          color: t.inkSecondary,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                if (isComplete)
                  Icon(Icons.check_circle_rounded, color: t.statusSuccess, size: 26)
                else
                  FolioMonoBadge(
                    label: '$progressPercent%',
                    backgroundColor: accent.withValues(alpha: 0.12),
                    textColor: accent,
                    borderColor: accent.withValues(alpha: 0.3),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: challenge.progress,
                minHeight: 8,
                backgroundColor: t.surfaceElevated,
                valueColor: AlwaysStoppedAnimation(accent),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddDialog(AppLocalizations l10n) {
    final t = context.folio;
    final templates = _service.getTemplates(l10n);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: t.surfaceCard,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(FolioMetrics.outerRadius),
        ),
        side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: t.borderSubtle,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              l10n.challengesPickGoal,
              style: FolioTypography.display(color: t.inkPrimary, fontSize: 20),
            ),
            const SizedBox(height: 14),
            ...templates.map((tpl) => _buildTemplateCard(tpl)),
            SizedBox(height: MediaQuery.of(context).padding.bottom),
          ],
        ),
      ),
    );
  }

  Widget _buildTemplateCard(ChallengeTemplate template) {
    final t = context.folio;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: FolioBentoCard(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        borderRadius: FolioMetrics.midRadius,
        backgroundColor: t.surfaceElevated,
        onTap: () => _showTargetPicker(template),
        child: Row(
          children: [
            Text(template.icon, style: const TextStyle(fontSize: 26)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    template.title,
                    style: FolioTypography.body(
                      color: t.inkPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    template.description,
                    style: FolioTypography.body(color: t.inkSecondary, fontSize: 12.5),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded, size: 15, color: t.inkMuted),
          ],
        ),
      ),
    );
  }

  void _showTargetPicker(ChallengeTemplate template) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    Navigator.pop(context); // Close template sheet
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        title: Text(
          '${template.icon} ${l10n.challengesSetTarget}',
          style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
        ),
        content: Wrap(
          spacing: 10,
          runSpacing: 10,
          children: template.suggestedTargets.map((target) => GestureDetector(
            onTap: () async {
              Navigator.pop(ctx);
              await _service.joinChallenge(challengeType: template.type, target: target);
              _load();
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(l10n.challengesGoalSet(target)),
                    backgroundColor: t.statusSuccess,
                  ),
                );
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
              decoration: BoxDecoration(
                color: t.signalCoral.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                border: Border.all(color: t.signalCoral.withValues(alpha: 0.4)),
              ),
              child: Text(
                '$target',
                style: FolioTypography.display(
                  color: t.signalCoral,
                  fontSize: 18,
                ),
              ),
            ),
          )).toList(),
        ),
      ),
    );
  }
}
