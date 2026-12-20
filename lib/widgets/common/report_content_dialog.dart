import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../services/discussion_service.dart';
import '../auth/login_dialog.dart';

class ReportContentDialog {
  static final DiscussionService _discussionService = DiscussionService();

  static Future<void> show(
    BuildContext context, {
    required String targetType,
    required String targetId,
    required String storyId,
    String? chapterId,
  }) async {
    if (FirebaseAuth.instance.currentUser == null) {
      await LoginDialog.show(context);
      return;
    }

    await showDialog<void>(
      context: context,
      builder: (_) => _ReportContentDialog(
        targetType: targetType,
        targetId: targetId,
        storyId: storyId,
        chapterId: chapterId,
      ),
    );
  }
}

class _ReportContentDialog extends StatefulWidget {
  final String targetType;
  final String targetId;
  final String storyId;
  final String? chapterId;

  const _ReportContentDialog({
    required this.targetType,
    required this.targetId,
    required this.storyId,
    this.chapterId,
  });

  @override
  State<_ReportContentDialog> createState() => _ReportContentDialogState();
}

class _ReportContentDialogState extends State<_ReportContentDialog> {
  final TextEditingController _reasonController = TextEditingController();
  bool _isSending = false;

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  Future<void> _sendReport() async {
    if (_isSending || _reasonController.text.trim().isEmpty) return;

    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _isSending = true);
    try {
      await ReportContentDialog._discussionService.reportContent(
        targetType: widget.targetType,
        targetId: widget.targetId,
        storyId: widget.storyId,
        chapterId: widget.chapterId,
        reason: _reasonController.text,
      );
      if (!mounted) return;
      Navigator.of(context).pop();
      messenger.showSnackBar(SnackBar(content: Text(l10n.reportSent)));
    } catch (_) {
      if (!mounted) return;
      setState(() => _isSending = false);
      messenger.showSnackBar(SnackBar(content: Text(l10n.unknownError)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AlertDialog(
      title: Text(l10n.reportPost),
      content: TextField(
        controller: _reasonController,
        minLines: 2,
        maxLines: 5,
        maxLength: 500,
        textCapitalization: TextCapitalization.sentences,
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(hintText: l10n.reportReason),
      ),
      actions: [
        TextButton(
          onPressed: _isSending ? null : () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _isSending || _reasonController.text.trim().isEmpty
              ? null
              : _sendReport,
          child: _isSending
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(l10n.send),
        ),
      ],
    );
  }
}
