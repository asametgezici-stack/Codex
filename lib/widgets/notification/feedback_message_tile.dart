import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class FeedbackMessageTile extends StatelessWidget {
  final DocumentSnapshot feedback;

  const FeedbackMessageTile({super.key, required this.feedback});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final data = feedback.data() as Map<String, dynamic>;
    final message = data['message'] as String? ?? '';
    final reply = data['reply'] as String?;
    final createdAt = data['createdAt'] as Timestamp?;
    final repliedAt = data['repliedAt'] as Timestamp?;
    final hasReply = reply != null && reply.isNotEmpty;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // User's sent message
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.orange.withOpacity(0.1),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.send, size: 16, color: Colors.orange.shade700),
                    const SizedBox(width: 8),
                    Text(
                      l10n.yourMessage,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        color: Colors.orange.shade700,
                      ),
                    ),
                    const Spacer(),
                    if (createdAt != null)
                      Text(
                        _formatDate(createdAt.toDate()),
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade600,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  message,
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            ),
          ),

          // Admin reply section
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: hasReply 
                  ? Colors.green.withOpacity(0.05)
                  : Colors.grey.withOpacity(0.05),
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(16)),
            ),
            child: hasReply
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.support_agent, size: 16, color: Colors.green.shade700),
                          const SizedBox(width: 8),
                          Text(
                            l10n.adminReply,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                              color: Colors.green.shade700,
                            ),
                          ),
                          const Spacer(),
                          if (repliedAt != null)
                            Text(
                              _formatDate(repliedAt.toDate()),
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey.shade600,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        reply!,
                        style: const TextStyle(fontSize: 14),
                      ),
                    ],
                  )
                : Row(
                    children: [
                      Icon(Icons.hourglass_empty, size: 16, color: Colors.grey.shade500),
                      const SizedBox(width: 8),
                      Text(
                        l10n.waitingForReply,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade500,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    
    if (diff.inDays == 0) {
      return DateFormat.Hm().format(date);
    } else if (diff.inDays == 1) {
      return 'Dün ${DateFormat.Hm().format(date)}';
    } else if (diff.inDays < 7) {
      return DateFormat.E().add_Hm().format(date);
    } else {
      return DateFormat.yMMMd().format(date);
    }
  }
}
