import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/wallet_service.dart';

class WithdrawalModal extends StatefulWidget {
  final double maxWithdrawable;
  final String uid;
  final bool isLocalUser;
  final String currencySym;
  final double minLimit;

  const WithdrawalModal({
    super.key,
    required this.maxWithdrawable,
    required this.uid,
    required this.isLocalUser,
    required this.currencySym,
    required this.minLimit,
  });

  @override
  State<WithdrawalModal> createState() => _WithdrawalModalState();
}

class _WithdrawalModalState extends State<WithdrawalModal> {
  final _nameController = TextEditingController();
  final _ibanController = TextEditingController();
  final _amountController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _ibanController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 20, right: 20, top: 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.withdrawalRequest, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          Text("${l10n.withdrawableAmount}: ${widget.maxWithdrawable.toStringAsFixed(2)} ${widget.currencySym}", style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 20),
          TextField(
            controller: _nameController,
            decoration: InputDecoration(labelText: l10n.fullName, border: const OutlineInputBorder(), prefixIcon: const Icon(Icons.person)),
          ),
          const SizedBox(height: 15),
          TextField(
            controller: _ibanController,
            decoration: InputDecoration(
              labelText: widget.isLocalUser ? l10n.iban : l10n.paymentMethodInfo,
              hintText: widget.isLocalUser ? "TR..." : l10n.paymentMethodHint,
              border: const OutlineInputBorder(),
              prefixIcon: const Icon(Icons.credit_card),
            ),
          ),
          const SizedBox(height: 15),
          TextField(
            controller: _amountController,
            decoration: InputDecoration(
              labelText: "${l10n.amount} (${widget.currencySym})",
              border: const OutlineInputBorder(),
              prefixIcon: Icon(widget.isLocalUser ? Icons.currency_lira : Icons.attach_money),
            ),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity, height: 50,
            child: ElevatedButton(
              onPressed: _isLoading ? null : _handleSubmit,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
              child: _isLoading ? const CircularProgressIndicator(color: Colors.white) : Text(l10n.submitRequest, style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Future<void> _handleSubmit() async {
    final l10n = AppLocalizations.of(context)!;
    final double reqAmount = double.tryParse(_amountController.text) ?? 0;

    if (reqAmount < widget.minLimit) {
        final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${l10n.minWithdrawLimit} ${widget.minLimit} ${widget.currencySym}")));
      return;
    }

    if (reqAmount > widget.maxWithdrawable) {
        final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.insufficientBalance)));
      return;
    }

    setState(() => _isLoading = true);
    try {
      await WalletService.submitWithdrawalRequest(
        uid: widget.uid,
        fullName: _nameController.text,
        paymentInfo: _ibanController.text,
        amount: reqAmount,
        currency: widget.currencySym,
      );
      if (mounted) {
          final l10n = AppLocalizations.of(context)!;
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.requestReceived), backgroundColor: Colors.green));
      }
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }
}
