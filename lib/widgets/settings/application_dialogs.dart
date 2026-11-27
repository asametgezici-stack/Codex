import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/settings_service.dart';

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

    return AlertDialog(
      title: Text(l10n.subscriptionDialogTitle),
      content: Text(
        l10n.localeName == 'tr' 
            ? 'Yazar abonelik sistemine katılıp okuyucularınızdan destek almak için başvurunuzu gönderebilirsiniz. Başvurunuz yöneticiler tarafından incelenecektir.' 
            : 'You can submit your application to join the writer subscription system and get support from your readers. Your application will be reviewed by administrators.', 
        style: const TextStyle(fontSize: 14, height: 1.5)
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
