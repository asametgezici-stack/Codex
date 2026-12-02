import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/settings_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../mobile/folio_buttons.dart';

class VerificationDialog extends StatelessWidget {
  final Map<String, dynamic>? userData;
  final String userId;

  const VerificationDialog({super.key, required this.userData, required this.userId});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final service = SettingsService();
    
    int bookCount = userData?['stats']?['published_stories'] ?? 0;
    int totalViews = userData?['stats']?['total_views'] ?? 0;
    int followers = userData?['followerCount'] ?? 0;

    bool canApply = bookCount >= 1 && totalViews >= 10000 && followers >= 1000;

    if (!kIsWeb) {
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
            label: folioUpper(context, l10n.verificationRequest),
            backgroundColor: t.petrolTeal.withValues(alpha: 0.14),
            textColor: t.petrolTeal,
            fontSize: 12,
            padding: const EdgeInsets.symmetric(
              horizontal: 11,
              vertical: 5,
            ),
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
                    progress: "$bookCount/1",
                  ),
                  const SizedBox(height: 8),
                  _FolioConditionRow(
                    t: t,
                    label: l10n.subscriptionRequirement2,
                    isMet: totalViews >= 10000,
                    progress: "${(totalViews / 1000).toStringAsFixed(1)}k/10k",
                  ),
                  const SizedBox(height: 8),
                  _FolioConditionRow(
                    t: t,
                    label: l10n.verificationRequirement3,
                    isMet: followers >= 1000,
                    progress: "$followers/1k",
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          FolioTactileButton(
            label: l10n.cancel.toUpperCase(),
            variant: FolioButtonVariant.outlineHairline,
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            onPressed: () => Navigator.pop(context),
          ),
          if (canApply)
            FolioTactileButton(
              label: l10n.submitApplication,
              variant: FolioButtonVariant.primaryCoral,
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              onPressed: () async {
                await service.requestVerification(userId);
                if (context.mounted) {
                  final l10n = AppLocalizations.of(context)!;
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.applicationSent)),
                  );
                }
              },
            ),
        ],
      );
    }

    return AlertDialog(
      title: Text(l10n.verificationRequest),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l10n.verificationRequirementMsg, style: const TextStyle(fontSize: 14)),
          const SizedBox(height: 15),
          _ConditionRow(label: l10n.subscriptionRequirement1, isMet: bookCount >= 1, progress: "$bookCount/1"),
          _ConditionRow(label: l10n.subscriptionRequirement2, isMet: totalViews >= 10000, progress: "${(totalViews / 1000).toStringAsFixed(1)}k/10k"),
          _ConditionRow(label: l10n.verificationRequirement3, isMet: followers >= 1000, progress: "$followers/1k"),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel.toUpperCase())),
        if (canApply) ElevatedButton(
          onPressed: () async {
            await service.requestVerification(userId);
            if (context.mounted) {
                final l10n = AppLocalizations.of(context)!;
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.applicationSent)));
            }
          },
          child: Text(l10n.submitApplication),
        ),
      ],
    );
  }
}

class SubscriptionDialog extends StatelessWidget {
  final Map<String, dynamic>? userData;
  final String userId;

  const SubscriptionDialog({super.key, required this.userData, required this.userId});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final service = SettingsService();
    final description = l10n.localeName == 'tr'
        ? 'Yazar abonelik sistemine katılıp okuyucularınızdan destek almak için başvurunuzu gönderebilirsiniz. Başvurunuz yöneticiler tarafından incelenecektir.'
        : 'You can submit your application to join the writer subscription system and get support from your readers. Your application will be reviewed by administrators.';

    if (!kIsWeb) {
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
            padding: const EdgeInsets.symmetric(
              horizontal: 11,
              vertical: 5,
            ),
          ),
        ),
        content: Text(
          description,
          style: FolioTypography.body(
            fontSize: 13.5,
            height: 1.5,
            color: t.inkSecondary,
          ),
        ),
        actions: [
          FolioTactileButton(
            label: l10n.cancel.toUpperCase(),
            variant: FolioButtonVariant.outlineHairline,
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            onPressed: () => Navigator.pop(context),
          ),
          FolioTactileButton(
            label: l10n.submitApplication,
            variant: FolioButtonVariant.primaryCoral,
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            onPressed: () async {
              await service.requestSubscription(userId);
              if (context.mounted) {
                final l10n = AppLocalizations.of(context)!;
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.applicationSent)),
                );
              }
            },
          ),
        ],
      );
    }

    return AlertDialog(
      title: Text(l10n.subscriptionDialogTitle),
      content: Text(
        description,
        style: const TextStyle(fontSize: 14, height: 1.5),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel.toUpperCase())),
        ElevatedButton(
          onPressed: () async {
            await service.requestSubscription(userId);
            if (context.mounted) {
                final l10n = AppLocalizations.of(context)!;
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.applicationSent)));
            }
          },
          child: Text(l10n.submitApplication),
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

class _ConditionRow extends StatelessWidget {
  final String label;
  final bool isMet;
  final String progress;

  const _ConditionRow({required this.label, required this.isMet, required this.progress});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(isMet ? Icons.check_circle : Icons.cancel, color: isMet ? Colors.green : Colors.red, size: 18),
          const SizedBox(width: 10),
          Expanded(child: Text(label, style: const TextStyle(fontSize: 13))),
          Text(progress, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: isMet ? Colors.green : Colors.grey)),
        ],
      ),
    );
  }
}
