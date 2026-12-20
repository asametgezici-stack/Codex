import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/settings_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../mobile/folio_buttons.dart';

class VerificationDialog extends StatefulWidget {
  final Map<String, dynamic>? userData;
  final String userId;

  const VerificationDialog({
    super.key,
    required this.userData,
    required this.userId,
  });

  @override
  State<VerificationDialog> createState() => _VerificationDialogState();
}

class _VerificationDialogState extends State<VerificationDialog> {
  final _service = SettingsService();
  bool _submitting = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    final stats = widget.userData?['stats'] as Map<String, dynamic>? ?? {};
    final int bookCount = ((stats['published_stories'] ?? stats['works'] ?? 0) as num).toInt();
    final int totalViews = ((stats['total_views'] ?? 0) as num).toInt();
    final int followers = ((widget.userData?['followerCount'] ?? stats['followers'] ?? 0) as num).toInt();
    final bool canApply = bookCount >= 1 && totalViews >= 10000 && followers >= 1000;

    return AlertDialog(
      backgroundColor: t.surfaceCard,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
        side: BorderSide(color: t.borderSubtle),
      ),
      title: Align(
        alignment: Alignment.centerLeft,
        child: FolioMonoBadge(
          label: folioUpper(context, l10n.verificationRequest),
          backgroundColor: t.petrolTeal.withValues(alpha: 0.14),
          textColor: t.petrolTeal,
          fontSize: 12,
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.verificationRequirementMsg,
            style: FolioTypography.body(fontSize: 13.5, color: t.inkSecondary),
          ),
          const SizedBox(height: 14),
          FolioBentoCard(
            padding: const EdgeInsets.all(12),
            borderRadius: FolioMetrics.midRadius,
            backgroundColor: t.surfaceElevated,
            enableHaptics: false,
            child: Column(
              children: [
                _FolioConditionRow(
                  t: t,
                  label: l10n.subscriptionRequirement1,
                  isMet: bookCount >= 1,
                  progress: '$bookCount/1',
                ),
                const SizedBox(height: 8),
                _FolioConditionRow(
                  t: t,
                  label: l10n.subscriptionRequirement2,
                  isMet: totalViews >= 10000,
                  progress: '${(totalViews / 1000).toStringAsFixed(1)}k/10k',
                ),
                const SizedBox(height: 8),
                _FolioConditionRow(
                  t: t,
                  label: l10n.verificationRequirement3,
                  isMet: followers >= 1000,
                  progress: '$followers/1k',
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        FolioTactileButton(
          label: folioUpper(context, l10n.cancel),
          variant: FolioButtonVariant.outlineHairline,
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          onPressed: _submitting ? null : () => Navigator.pop(context),
        ),
        if (canApply)
          FolioTactileButton(
            label: l10n.submitApplication,
            variant: FolioButtonVariant.primaryCoral,
            phase: _submitting ? FolioButtonPhase.loading : FolioButtonPhase.idle,
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            onPressed: _submitting
                ? null
                : () async {
                    setState(() => _submitting = true);
                    final nav = Navigator.of(context);
                    final messenger = ScaffoldMessenger.of(context);
                    try {
                      await _service.requestVerification(widget.userId);
                      if (mounted) {
                        nav.pop();
                        messenger.showSnackBar(
                          SnackBar(
                            content: Text(l10n.applicationSent),
                            backgroundColor: Colors.green,
                          ),
                        );
                      }
                    } catch (e) {
                      if (mounted) {
                        setState(() => _submitting = false);
                        messenger.showSnackBar(
                          SnackBar(
                            content: Text(l10n.error(e.toString())),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    }
                  },
          ),
      ],
    );
  }
}

class SubscriptionDialog extends StatefulWidget {
  final Map<String, dynamic>? userData;
  final String userId;

  const SubscriptionDialog({
    super.key,
    required this.userData,
    required this.userId,
  });

  @override
  State<SubscriptionDialog> createState() => _SubscriptionDialogState();
}

class _SubscriptionDialogState extends State<SubscriptionDialog> {
  final _service = SettingsService();
  bool _submitting = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return AlertDialog(
      backgroundColor: t.surfaceCard,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
        side: BorderSide(color: t.borderSubtle),
      ),
      title: Align(
        alignment: Alignment.centerLeft,
        child: FolioMonoBadge(
          label: folioUpper(context, l10n.subscriptionDialogTitle),
          backgroundColor: t.signalCoral.withValues(alpha: 0.14),
          textColor: t.signalCoral,
          fontSize: 12,
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
        ),
      ),
      content: Text(
        l10n.yazarAbonelikSistemineKatilip,
        style: FolioTypography.body(
          fontSize: 13.5,
          height: 1.5,
          color: t.inkSecondary,
        ),
      ),
      actions: [
        FolioTactileButton(
          label: folioUpper(context, l10n.cancel),
          variant: FolioButtonVariant.outlineHairline,
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          onPressed: _submitting ? null : () => Navigator.pop(context),
        ),
        FolioTactileButton(
          label: l10n.submitApplication,
          variant: FolioButtonVariant.primaryCoral,
          phase: _submitting ? FolioButtonPhase.loading : FolioButtonPhase.idle,
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          onPressed: _submitting
              ? null
              : () async {
                  setState(() => _submitting = true);
                  final nav = Navigator.of(context);
                  final messenger = ScaffoldMessenger.of(context);
                  try {
                    await _service.requestSubscription(widget.userId);
                    if (mounted) {
                      nav.pop();
                      messenger.showSnackBar(
                        SnackBar(
                          content: Text(l10n.applicationSent),
                          backgroundColor: Colors.green,
                        ),
                      );
                    }
                  } catch (e) {
                    if (mounted) {
                      setState(() => _submitting = false);
                      messenger.showSnackBar(
                        SnackBar(
                          content: Text(l10n.error(e.toString())),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  }
                },
        ),
      ],
    );
  }
}

class _FolioConditionRow extends StatelessWidget {
  final FolioTokens t;
  final String label;
  final bool isMet;
  final String progress;

  const _FolioConditionRow({
    required this.t,
    required this.label,
    required this.isMet,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    final statusColor = isMet ? t.statusSuccess : t.statusDanger;
    return Row(
      children: [
        Icon(
          isMet ? Icons.check_circle_rounded : Icons.cancel_rounded,
          color: statusColor,
          size: 18,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: FolioTypography.body(fontSize: 13, color: t.inkPrimary),
          ),
        ),
        Text(
          progress,
          style: FolioTypography.mono(
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
            color: isMet ? t.statusSuccess : t.inkMuted,
          ),
        ),
      ],
    );
  }
}
