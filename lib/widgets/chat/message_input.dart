import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class MessageInput extends StatelessWidget {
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

  const MessageInput({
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
    return Column(
      children: [
        if (replyMessage != null || isEditing)
          Container(
            padding: const EdgeInsets.all(8),
            color: Colors.grey[200],
            child: Row(
              children: [
                Icon(isEditing ? Icons.edit : Icons.reply,
                    color: Colors.orange),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                          isEditing
                              ? l10n.editMessage
                              : "${l10n.replyMessage}: ${replyMessage!['senderId'] == currentUserId ? l10n.you : otherUserName}",
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text(
                          isEditing
                              ? ""
                              : (replyMessage!['type'] == 'image'
                                  ? l10n.photoMessage
                                  : replyMessage!['content']),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
                IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: onCancelReplyOrEdit)
              ],
            ),
          ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.white,
          child: Row(
            children: [
              IconButton(
                  onPressed: isUploading ? null : onPickImage,
                  icon: const Icon(Icons.image, color: Colors.grey)),
              Expanded(
                child: TextField(
                  controller: controller,
                  onChanged: onChanged,
                  decoration: InputDecoration(
                      hintText: l10n.writeMessage, border: InputBorder.none),
                  minLines: 1,
                  maxLines: 3,
                ),
              ),
              IconButton(
                  onPressed: onSendMessage,
                  icon: Icon(isEditing ? Icons.check : Icons.send,
                      color: Colors.orange)),
            ],
          ),
        ),
      ],
    );
  }
}
