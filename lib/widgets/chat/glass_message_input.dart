import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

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
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDarkMode ? Colors.white : Colors.black87;
    final subtitleColor = isDarkMode ? Colors.white60 : Colors.grey[700];
    
    final inputBgColor = isDarkMode ? Colors.white.withOpacity(0.08) : Colors.black.withOpacity(0.04);
    final inputBorderColor = isDarkMode ? Colors.white.withOpacity(0.12) : Colors.black.withOpacity(0.08);

    final bannerBgColor = isDarkMode ? Colors.white.withOpacity(0.06) : Colors.black.withOpacity(0.03);
    final bannerBorderColor = isDarkMode ? Colors.white.withOpacity(0.10) : Colors.black.withOpacity(0.06);

    return Column(
      children: [
        if (replyMessage != null || isEditing)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: bannerBgColor,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: bannerBorderColor),
                  ),
                  child: Row(
                    children: [
                      // Premium Vertical Left Gradient Accent Bar
                      Container(
                        width: 3,
                        height: 32,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF7C4DFF), Color(0xFFDD2476)],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(isEditing ? Icons.edit_outlined : Icons.reply_outlined,
                          color: const Color(0xFFDD2476), size: 18),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                                isEditing
                                    ? l10n.editMessage
                                    : "${l10n.replyMessage}: ${replyMessage!['senderId'] == currentUserId ? l10n.you : otherUserName}",
                                style: GoogleFonts.outfit(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                    color: textColor)),
                            const SizedBox(height: 2),
                            Text(
                                isEditing
                                    ? ""
                                    : (replyMessage!['type'] == 'image'
                                        ? l10n.photoMessage
                                        : replyMessage!['content']),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.outfit(color: subtitleColor, fontSize: 12)),
                          ],
                        ),
                      ),
                      IconButton(
                          icon: Icon(Icons.close, color: isDarkMode ? Colors.white60 : Colors.grey, size: 20),
                          onPressed: onCancelReplyOrEdit)
                    ],
                  ),
                ),
              ),
            ),
          ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      decoration: BoxDecoration(
                        color: inputBgColor,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: inputBorderColor),
                      ),
                      child: Row(
                        children: [
                          IconButton(
                              onPressed: isUploading ? null : onPickImage,
                              icon: Icon(Icons.image_outlined, color: isDarkMode ? Colors.white70 : Colors.black54)),
                          Expanded(
                            child: TextField(
                              controller: controller,
                              onChanged: onChanged,
                              style: GoogleFonts.outfit(color: Theme.of(context).textTheme.bodyLarge?.color),
                              decoration: InputDecoration(
                                  hintText: l10n.writeMessage, 
                                  hintStyle: GoogleFonts.outfit(color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.4)),
                                  border: InputBorder.none,
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 8)
                                  ),
                              minLines: 1,
                              maxLines: 3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: onSendMessage,
                child: Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                       colors: [Color(0xFF7C4DFF), Color(0xFFDD2476)],
                       begin: Alignment.topLeft,
                       end: Alignment.bottomRight,
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFDD2476).withOpacity(0.4),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      )
                    ]
                  ),
                  child: Icon(isEditing ? Icons.check : Icons.send,
                      color: Colors.white, size: 24),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
