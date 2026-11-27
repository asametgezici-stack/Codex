import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class ManageSubscriptionDialog extends StatefulWidget {
  final String userId;
  final Map<String, dynamic> userData;

  const ManageSubscriptionDialog({super.key, required this.userId, required this.userData});

  @override
  State<ManageSubscriptionDialog> createState() => _ManageSubscriptionDialogState();
}

class _ManageSubscriptionDialogState extends State<ManageSubscriptionDialog> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  int _selectedPrice = 50;
  final TextEditingController _benefitsController = TextEditingController();
  bool _isLoading = false;

  final List<int> _priceOptions = [50, 100, 200, 500];

  @override
  void initState() {
    super.initState();
    _selectedPrice = widget.userData['subscriptionPriceCoins'] ?? 50;
    _benefitsController.text = widget.userData['subscriptionBenefits'] ?? '';
  }

  @override
  void dispose() {
    _benefitsController.dispose();
    super.dispose();
  }

  Future<void> _saveSubscriptionSettings() async {
      final l10n = AppLocalizations.of(context)!;
    setState(() => _isLoading = true);
    try {
      await FirebaseFirestore.instance.collection('users').doc(widget.userId).update({
        'subscriptionPriceCoins': _selectedPrice,
        'subscriptionBenefits': _benefitsController.text.trim(),
      });
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context)?.close ?? 'Güncellendi')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.hataE)),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isTr = l10n.localeName == 'tr';
    
    return AlertDialog(
      title: Text(l10n.abonelikAyarlariniYonet),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.aylikAbonelikUcretiCodex),
            const SizedBox(height: 8),
            DropdownButtonFormField<int>(
              value: _selectedPrice,
              items: _priceOptions.map((price) => DropdownMenuItem(
                value: price,
                child: Text(l10n.priceCoinAy(price.toString())),
              )).toList(),
              onChanged: (val) {
                if (val != null) setState(() => _selectedPrice = val);
              },
              decoration: InputDecoration(border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16),
            Text(l10n.abonelereSunulanAvantajlar),
            const SizedBox(height: 8),
            TextField(
              controller: _benefitsController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: l10n.ornekYeniBolumlere1,
                border: const OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isLoading ? null : () => Navigator.pop(context),
          child: Text(l10n?.cancel.toUpperCase() ?? 'İPTAL'),
        ),
        ElevatedButton(
          onPressed: _isLoading ? null : _saveSubscriptionSettings,
          child: _isLoading 
            ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
            : Text(l10n.editorPicksSave),
        ),
      ],
    );
  }
}
