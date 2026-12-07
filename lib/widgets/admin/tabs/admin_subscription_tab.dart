import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../user_badge_widget.dart';
import '../../common/codex_cached_image.dart';
import '../../skeleton/skeleton_loaders.dart';

class AdminSubscriptionTab extends StatelessWidget {
  final Function(String) onApprove;
  final Function(String) onReject;
  final Function(String, String) onShowNotification;

  const AdminSubscriptionTab({
    super.key,
    required this.onApprove,
    required this.onReject,
    required this.onShowNotification,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .where('subscriptionRequested', isEqualTo: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const NotificationListSkeleton();
        if (snapshot.data!.docs.isEmpty) return Center(child: Text(l10n.bekleyenAbonelikBasvurusuYok));
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: snapshot.data!.docs.length,
          itemBuilder: (context, index) {
            final userDoc = snapshot.data!.docs[index];
            final data = userDoc.data() as Map<String, dynamic>;
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Column(
                children: [
                  ListTile(
                    leading: CodexAvatar(
                      imageUrl: data['profilePic']?.toString(),
                      name: (data['name'] ?? l10n.adminUnnamedUpper).toString(),
                      radius: 20,
                    ),
                    title: Row(
                      children: [
                        Flexible(
                          child: Text(data['name'] ?? l10n.adminUnnamedUpper, 
                              style: const TextStyle(fontWeight: FontWeight.bold),
                              overflow: TextOverflow.ellipsis),
                        ),
                        const SizedBox(width: 4),
                        UserBadgeWidget(userData: data),
                      ],
                    ),
                    subtitle: Text("${data['username']}\n${data['email'] ?? 'E-POSTA YOK'}"),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconButton(
                            icon: const Icon(Icons.message, color: Colors.blue),
                            onPressed: () => onShowNotification(userDoc.id, data['name'] ?? "")),
                        IconButton(
                            icon: const Icon(Icons.cancel, color: Colors.red),
                            onPressed: () => onReject(userDoc.id)),
                        const SizedBox(width: 8),
                        ElevatedButton.icon(
                            onPressed: () => onApprove(userDoc.id),
                            icon: const Icon(Icons.workspace_premium, size: 16),
                            label: Text(l10n.approve),
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.amber, foregroundColor: Colors.black)),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
