import 'package:flutter/material.dart';
import 'package:codex_app/services/channel_service.dart';
import 'package:codex_app/theme/channel_theme.dart';
import 'package:google_fonts/google_fonts.dart';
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
      if (mounted)
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Error: $e")));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: ChannelTheme.matteSurface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      title: Text(AppLocalizations.of(context)!.changePassword,
          style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.bold)),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _oldPassController,
              style: GoogleFonts.outfit(color: Colors.white),
              decoration: ChannelTheme.inputDecoration(
                label: AppLocalizations.of(context)!.oldPassword,
                icon: Icons.lock_outline_rounded,
              ),
              validator: (val) =>
                  val!.isEmpty ? AppLocalizations.of(context)!.required : null,
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _newPassController,
              style: GoogleFonts.outfit(color: Colors.white),
              decoration: ChannelTheme.inputDecoration(
                label: AppLocalizations.of(context)!.newPassword,
                icon: Icons.lock_rounded,
              ),
              validator: (val) => val!.length < 4 ? "Min 4 chars" : null,
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _confirmPassController,
              style: GoogleFonts.outfit(color: Colors.white),
              decoration: ChannelTheme.inputDecoration(
                label: AppLocalizations.of(context)!.confirmPassword,
                icon: Icons.check_circle_outline_rounded,
              ),
              validator: (val) => val != _newPassController.text
                  ? AppLocalizations.of(context)!.passwordMismatch
                  : null,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppLocalizations.of(context)!.cancel, style: GoogleFonts.outfit(color: Colors.white54))),
        if (_isLoading)
          const Center(child: CircularProgressIndicator(color: ChannelTheme.accentColor))
        else
          TextButton(
              onPressed: _changePassword,
              child: Text(AppLocalizations.of(context)!.update, style: GoogleFonts.outfit(color: ChannelTheme.accentColor, fontWeight: FontWeight.bold))),
      ],
    );
  }
}
