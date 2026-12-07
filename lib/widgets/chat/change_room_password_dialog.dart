import 'package:flutter/material.dart';
import 'package:codex_app/services/channel_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../mobile/folio_buttons.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class ChangeRoomPasswordDialog extends StatefulWidget {
  final String channelId;
  final String roomId;
  final String currentPassword; // In a real app, verify against backend or hash

  const ChangeRoomPasswordDialog({
    super.key,
    required this.channelId,
    required this.roomId,
    required this.currentPassword,
  });

  @override
  State<ChangeRoomPasswordDialog> createState() =>
      _ChangeRoomPasswordDialogState();
}

class _ChangeRoomPasswordDialogState extends State<ChangeRoomPasswordDialog> {
  final _formKey = GlobalKey<FormState>();
  final _oldPassController = TextEditingController();
  final _newPassController = TextEditingController();
  final _confirmPassController = TextEditingController();
  final ChannelService _channelService = ChannelService();
  bool _isLoading = false;

  @override
  void dispose() {
    _oldPassController.dispose();
    _newPassController.dispose();
    _confirmPassController.dispose();
    super.dispose();
  }

  Future<void> _changePassword() async {
    if (!_formKey.currentState!.validate()) return;

    // Verify old password
    if (_oldPassController.text.trim() != widget.currentPassword) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(AppLocalizations.of(context)!.incorrectPassword),
          backgroundColor: Colors.red));
      return;
    }

    setState(() => _isLoading = true);

    try {
      await _channelService.updateRoomPassword(
        widget.channelId,
        widget.roomId,
        _newPassController.text.trim(),
      );
      if (mounted) Navigator.pop(context); // Close
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.error(e.toString()))));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;

    InputDecoration deco(String label, IconData icon) => InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: t.signalCoral, size: 19),
          filled: true,
          fillColor: t.surfaceElevated,
          labelStyle: FolioTypography.body(fontSize: 13.5, color: t.inkSecondary),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
            borderSide: BorderSide(color: t.borderSubtle),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
            borderSide: BorderSide(color: t.borderSubtle),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
            borderSide: BorderSide(color: t.signalCoral, width: 1.4),
          ),
        );

    return AlertDialog(
      backgroundColor: t.surfaceCard,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
        side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      title: Row(
        children: [
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: FolioMonoBadge(
                label: folioUpper(context, l10n.changePassword),
                backgroundColor: t.surfaceElevated,
                textColor: t.inkPrimary,
                borderColor: t.borderSubtle,
                fontSize: 12,
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 5,
                ),
              ),
            ),
          ),
        ],
      ),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _oldPassController,
              style: FolioTypography.body(color: t.inkPrimary),
              decoration: deco(l10n.oldPassword, Icons.lock_outline_rounded),
              validator: (val) => val!.isEmpty ? l10n.required : null,
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _newPassController,
              style: FolioTypography.body(color: t.inkPrimary),
              decoration: deco(l10n.newPassword, Icons.lock_rounded),
              validator: (val) => val!.length < 4 ? "Min 4 chars" : null,
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _confirmPassController,
              style: FolioTypography.body(color: t.inkPrimary),
              decoration: deco(
                l10n.confirmPassword,
                Icons.check_circle_outline_rounded,
              ),
              validator: (val) =>
                  val != _newPassController.text ? l10n.passwordMismatch : null,
            ),
          ],
        ),
      ),
      actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            l10n.cancel,
            style: FolioTypography.body(color: t.inkMuted),
          ),
        ),
        FolioTactileButton(
          label: l10n.update,
          height: 40,
          phase: _isLoading ? FolioButtonPhase.loading : FolioButtonPhase.idle,
          onPressed: _isLoading ? null : _changePassword,
        ),
      ],
    );
  }
}
