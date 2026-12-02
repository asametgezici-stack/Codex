import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../theme/mobile_folio_theme.dart';

class GlassMessageInput extends StatelessWidget {
  final TextEditingController controller;
  final bool isUploading;
  final bool isEditing;
  final Map<String, dynamic>? replyMessage;
  final String currentUserId;
  final String otherUserName;
  final VoidCallback onPickImage;
  final VoidCallback onSendMessage;
  final VoidCallback onCancelReplyOrEdit;
  final Function(String) onChanged;

  const GlassMessageInput({
    super.key,
    required this.controller,
    required this.isUploading,
    required this.isEditing,
    this.replyMessage,
    required this.currentUserId,
    required this.otherUserName,
    required this.onPickImage,
    required this.onSendMessage,
    required this.onCancelReplyOrEdit,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return Container(
      decoration: BoxDecoration(
        color: t.bgCanvas,
        border: Border(
          top: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (replyMessage != null || isEditing)
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 8, 14, 0),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: t.surfaceCard,
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  border: Border.all(
                    color: t.borderSubtle,
                    width: FolioMetrics.hairline,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 3,
                      height: 32,
                      decoration: BoxDecoration(
                        color: isEditing ? t.petrolTeal : t.signalCoral,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Icon(
                      isEditing ? Icons.edit_outlined : Icons.reply_rounded,
                      color: isEditing ? t.petrolTeal : t.signalCoral,
                      size: 18,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isEditing
                                ? l10n.editMessage
                                : "${l10n.replyMessage}: ${replyMessage!['senderId'] == currentUserId ? l10n.you : otherUserName}",
                            style: FolioTypography.body(
                              color: t.inkPrimary,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            isEditing
                                ? ""
                                : (replyMessage!['type'] == 'image'
                                    ? l10n.photoMessage
                                    : (replyMessage!['content'] ?? '')),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: FolioTypography.body(
                              color: t.inkSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close_rounded, color: t.inkMuted, size: 18),
                      onPressed: onCancelReplyOrEdit,
                      visualDensity: VisualDensity.compact,
                    ),
                  ],
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: t.surfaceCard,
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                      border: Border.all(
                        color: t.borderSubtle,
                        width: FolioMetrics.hairline,
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: isUploading ? null : onPickImage,
                          icon: Icon(
                            Icons.image_outlined,
                            color: isUploading ? t.inkMuted : t.inkSecondary,
                            size: 20,
                          ),
                        ),
                        Expanded(
                          child: TextField(
                            controller: controller,
                            onChanged: onChanged,
                            style: FolioTypography.body(
                              color: t.inkPrimary,
                              fontSize: 14.5,
                            ),
                            decoration: InputDecoration(
                              hintText: l10n.writeMessage,
                              hintStyle: FolioTypography.body(
                                color: t.inkMuted,
                                fontSize: 14.5,
                              ),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 10,
                              ),
                            ),
                            minLines: 1,
                            maxLines: 4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: onSendMessage,
                  child: Container(
                    height: 48,
                    width: 48,
                    decoration: BoxDecoration(
                      color: isEditing ? t.petrolTeal : t.signalCoral,
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                      border: Border.all(
                        color: t.contrastBlock,
                        width: 1.2,
                      ),
                    ),
                    child: Icon(
                      isEditing ? Icons.check_rounded : Icons.arrow_upward_rounded,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
