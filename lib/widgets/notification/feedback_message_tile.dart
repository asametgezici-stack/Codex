import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../theme/mobile_folio_theme.dart';

class FeedbackMessageTile extends StatelessWidget {
  final DocumentSnapshot feedback;

  const FeedbackMessageTile({super.key, required this.feedback});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final data = feedback.data() as Map<String, dynamic>;
    final message = data['message'] as String? ?? '';
    final reply = data['reply'] as String?;
    final createdAt = data['createdAt'] as Timestamp?;
    final repliedAt = data['repliedAt'] as Timestamp?;
    final hasReply = reply != null && reply.isNotEmpty;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
        border: Border.all(
          color: t.borderSubtle,
          width: FolioMetrics.hairline,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // User's sent message
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: t.signalCoral.withValues(alpha: 0.08),
              border: Border(
                bottom: BorderSide(
                  color: t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.send_rounded, size: 15, color: t.signalCoral),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.yourMessage,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.mono(
                          fontWeight: FontWeight.w700,
                          fontSize: 11,
                          color: t.signalCoral,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    if (createdAt != null)
                      Text(
                        _formatDate(createdAt.toDate(), l10n),
                        style: FolioTypography.mono(
                          fontSize: 10.5,
                          color: t.inkMuted,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  message,
                  style: FolioTypography.body(
                    fontSize: 14,
                    color: t.inkPrimary,
                  ),
                ),
              ],
            ),
          ),

          // Admin reply section
          Container(
            padding: const EdgeInsets.all(16),
            color: hasReply
                ? t.statusSuccess.withValues(alpha: 0.06)
                : t.surfaceElevated,
            child: hasReply
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.support_agent_rounded,
                            size: 15,
                            color: t.statusSuccess,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              l10n.adminReply,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: FolioTypography.mono(
                                fontWeight: FontWeight.w700,
                                fontSize: 11,
                                color: t.statusSuccess,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          if (repliedAt != null)
                            Text(
                              _formatDate(repliedAt.toDate(), l10n),
                              style: FolioTypography.mono(
                                fontSize: 10.5,
                                color: t.inkMuted,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        reply,
                        style: FolioTypography.body(
                          fontSize: 14,
                          color: t.inkPrimary,
                        ),
                      ),
                    ],
                  )
                : Row(
                    children: [
                      Icon(
                        Icons.hourglass_empty_rounded,
                        size: 15,
                        color: t.inkMuted,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          l10n.waitingForReply,
                          style: FolioTypography.body(
                            fontSize: 12.5,
                            color: t.inkMuted,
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

  String _formatDate(DateTime date, AppLocalizations l10n) {
    final now = DateTime.now();
    final diff = now.difference(date);
    
    if (diff.inDays == 0) {
      return DateFormat.Hm().format(date);
    } else if (diff.inDays == 1) {
      return l10n.yesterdayAtTime(DateFormat.Hm().format(date));
    } else if (diff.inDays < 7) {
      return DateFormat.E().add_Hm().format(date);
    } else {
      return DateFormat.yMMMd().format(date);
    }
  }
}
