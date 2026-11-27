import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/discussion_service.dart';
import '../../services/app_config_service.dart';

class DiscussionActions {
  final DiscussionService _service = DiscussionService();
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

  void showRepostOptions(BuildContext context, DocumentSnapshot doc) async {
    final l10n = AppLocalizations.of(context)!;
    final data = doc.data() as Map<String, dynamic>;
    final reposts = data['reposts'] ?? [];
    final bool isReposted = reposts.contains(currentUserId);

    final userDoc = await FirebaseFirestore.instance.collection('users').doc(currentUserId).get();
    final String myName = userDoc.data()?['name'] ?? l10n.defaultUserName;

    showModalBottomSheet(
      context: context,
      useRootNavigator: true, // Navigasyon çubuğunun üstünde çıkmasını sağlar
      backgroundColor: Theme.of(context).cardColor,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => SafeArea(
        child: Container(
          padding: const EdgeInsets.only(bottom: 24),
          child: Wrap(
            children: [
              Center(
                child: Container(
                  margin: const EdgeInsets.only(top: 8, bottom: 4),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              ListTile(
                leading: Icon(isReposted ? Icons.repeat_on_rounded : Icons.repeat, color: Colors.green),
                title: Text(l10n.repost, style: const TextStyle(fontWeight: FontWeight.w600)),
                onTap: () { 
                  Navigator.pop(ctx); 
                  _service.toggleRepost(
                    postId: doc.id, 
                    postOwnerId: data['authorId'],
                    isReposted: isReposted,
                    notificationTitle: l10n.socialRepostNotifTitle,
                    notificationBody: l10n.socialRepostNotifBody(myName),
                  ); 
                },
              ),
              ListTile(
                leading: const Icon(Icons.format_quote, color: Colors.blue),
                title: Text(l10n.quote, style: const TextStyle(fontWeight: FontWeight.w600)),
                onTap: () { Navigator.pop(ctx); showQuoteDialog(context, doc); },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showQuoteDialog(BuildContext context, DocumentSnapshot doc) async {
    final l10n = AppLocalizations.of(context)!;
    final data = doc.data() as Map<String, dynamic>;
    final TextEditingController quoteController = TextEditingController();
    final String? userPhotoUrl = FirebaseAuth.instance.currentUser?.photoURL;

    final userDoc = await FirebaseFirestore.instance.collection('users').doc(currentUserId).get();
    final String myName = userDoc.data()?['name'] ?? l10n.defaultUserName;

    showModalBottomSheet(
      context: context,
      useRootNavigator: true, // Navigasyon çubuğunun üstünde çıkmasını sağlar
      isScrollControlled: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => Container(
        height: MediaQuery.of(ctx).size.height * 0.9,
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom, top: 16, left: 16, right: 16),
        child: Column(children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel, style: const TextStyle(fontSize: 16))),
            ElevatedButton(
              onPressed: () async {
                final content = quoteController.text.trim();
                if (content.isNotEmpty) {
                    final l10n = AppLocalizations.of(context)!;
                  Navigator.pop(ctx);
                  
                  final postContent = data['content'] ?? "";
                  final postSnippet = postContent.length > 30 
                      ? "${postContent.substring(0, 30)}..." 
                      : postContent;

                  await _service.createQuotePost(
                    content: content, 
                    originalPostData: data, 
                    originalPostId: doc.id,
                    notificationTitle: l10n.socialQuoteNotifTitle,
                    notificationBody: l10n.socialQuoteNotifBody(myName, postSnippet),
                  );
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: AppConfig.primaryColor, shape: const StadiumBorder(), padding: const EdgeInsets.symmetric(horizontal: 24)),
              child: Text(l10n.sharePost, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ]),
          const SizedBox(height: 16),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            CircleAvatar(radius: 20, backgroundImage: userPhotoUrl != null ? NetworkImage(userPhotoUrl) : null, backgroundColor: Colors.grey[300]),
            const SizedBox(width: 12),
            Expanded(child: Column(children: [
              TextField(
                controller: quoteController, 
                maxLength: 220, 
                autofocus: true, 
                maxLines: null, 
                style: const TextStyle(fontSize: 17),
                decoration: InputDecoration(hintText: l10n.writeSomething, border: InputBorder.none, counterText: "")
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16), 
                  border: Border.all(color: Colors.grey.withOpacity(0.2))
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(radius: 8, backgroundImage: NetworkImage(data['authorImage'] ?? "https://picsum.photos/50")),
                        const SizedBox(width: 8),
                        Text(data['authorName'] ?? "", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(data['content'] ?? "", maxLines: 3, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.grey, fontSize: 14)),
                  ],
                ),
              ),
            ])),
          ]),
        ]),
      ),
    );
  }

  void showMoreOptions(BuildContext context, DocumentSnapshot doc, {VoidCallback? onDeleteSuccess}) {
    final l10n = AppLocalizations.of(context)!;
    final data = doc.data() as Map<String, dynamic>;
    
    showModalBottomSheet(
      context: context,
      useRootNavigator: true, // Navigasyon çubuğunun üstünde çıkmasını sağlar
      backgroundColor: Theme.of(context).cardColor,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => SafeArea(
        child: Container(
          padding: const EdgeInsets.only(bottom: 32),
          child: Wrap(children: [
            Center(
              child: Container(
                margin: const EdgeInsets.only(top: 8, bottom: 4),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            if (data['authorId'] == currentUserId) ...[
              ListTile(
                leading: const Icon(Icons.edit, color: Colors.blue),
                title: Text(l10n.edit),
                onTap: () {
                  Navigator.pop(ctx);
                  _showEditPostDialog(context, doc, l10n);
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete_outline, color: Colors.red),
                title: Text(l10n.delete, style: const TextStyle(color: Colors.red)),
                onTap: () {
                  Navigator.pop(ctx);
                  _service.deletePost(doc.id);
                  if (onDeleteSuccess != null) onDeleteSuccess();
                },
              ),
            ]
            else ...[
              ListTile(
                leading: const Icon(Icons.report_gmailerrorred),
                title: Text(l10n.reportPost),
                onTap: () { Navigator.pop(ctx); _showReportReasonDialog(context, doc.id, l10n); },
              ),
              ListTile(
                leading: const Icon(Icons.block),
                title: Text(l10n.blockUser),
                onTap: () async {
                  Navigator.pop(ctx);
                  await _service.blockUser(data['authorId'], data['authorName'] ?? 'Unknown', data['authorImage']);
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(l10n.userBlocked),
                      behavior: SnackBarBehavior.floating,
                      margin: EdgeInsets.only(
                        bottom: 90 + MediaQuery.of(context).padding.bottom,
                        left: 16,
                        right: 16,
                      ),
                    ),
                  );
                },
              ),
            ]
          ]),
        ),
      ),
    );
  }

  void _showEditPostDialog(BuildContext context, DocumentSnapshot doc, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    final data = doc.data() as Map<String, dynamic>;
    final TextEditingController editController = TextEditingController(text: data['content'] ?? "");
    
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => Container(
        height: MediaQuery.of(ctx).size.height * 0.6,
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom, top: 16, left: 16, right: 16),
        child: Column(children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
            ElevatedButton(
              onPressed: () async {
                if (editController.text.trim().isNotEmpty) {
                  Navigator.pop(ctx);
                  await _service.updatePost(doc.id, editController.text.trim());
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(l10n.postUpdated),
                      behavior: SnackBarBehavior.floating,
                      margin: EdgeInsets.only(
                        bottom: 90 + MediaQuery.of(context).padding.bottom,
                        left: 16,
                        right: 16,
                      ),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: AppConfig.primaryColor, shape: const StadiumBorder()),
              child: Text(l10n.save, style: const TextStyle(color: Colors.white)),
            ),
          ]),
          const SizedBox(height: 16),
          Expanded(
            child: TextField(
              controller: editController,
              maxLength: 220,
              maxLines: null,
              expands: true,
              textAlignVertical: TextAlignVertical.top,
              decoration: InputDecoration(
                hintText: l10n.writeSomething,
                border: const OutlineInputBorder(),
                counterText: "",
              ),
            ),
          ),
        ]),
      ),
    );
  }

  void _showReportReasonDialog(BuildContext context, String postId, AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    TextEditingController reasonController = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.reportPost),
        content: TextField(controller: reasonController, decoration: InputDecoration(hintText: l10n.reportReason)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
          TextButton(onPressed: () async {
            if (reasonController.text.isNotEmpty) {
              await _service.reportPost(postId, reasonController.text);
              if (!ctx.mounted) return;
              Navigator.pop(ctx);
              ScaffoldMessenger.of(ctx).showSnackBar(
                SnackBar(
                  content: Text(l10n.reportSent),
                  behavior: SnackBarBehavior.floating,
                  margin: EdgeInsets.only(
                    bottom: 90 + MediaQuery.of(ctx).padding.bottom,
                    left: 16,
                    right: 16,
                  ),
                ),
              );
            }
          }, child: Text(l10n.send)),
        ],
      ),
    );
  }
}
