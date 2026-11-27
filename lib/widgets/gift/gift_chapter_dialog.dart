import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/gift_service.dart';

/// Dialog for gifting a chapter to a friend
class GiftChapterDialog extends StatefulWidget {
  final String storyId;
  final String storyTitle;
  final String chapterId;
  final String chapterTitle;

  const GiftChapterDialog({
    super.key,
    required this.storyId,
    required this.storyTitle,
    required this.chapterId,
    required this.chapterTitle,
  });

  @override
  State<GiftChapterDialog> createState() => _GiftChapterDialogState();
}

class _GiftChapterDialogState extends State<GiftChapterDialog> {
  final _searchCtrl = TextEditingController();
  List<Map<String, dynamic>> _searchResults = [];
  String? _selectedUserId;
  String? _selectedUserName;
  bool _isSending = false;
  bool _isSearching = false;

  Future<void> _searchUsers(String query) async {
    if (query.length < 2) {
      setState(() => _searchResults = []);
      return;
    }
    setState(() => _isSearching = true);

    try {
      final snap = await FirebaseFirestore.instance
          .collection('users')
          .where('name', isGreaterThanOrEqualTo: query)
          .where('name', isLessThanOrEqualTo: '$query\uf8ff')
          .limit(10)
          .get();

      final uid = FirebaseAuth.instance.currentUser?.uid;
      setState(() {
        _searchResults = snap.docs
            .where((d) => d.id != uid)
            .map((d) => {'uid': d.id, ...d.data()})
            .toList();
        _isSearching = false;
      });
    } catch (e) {
      setState(() => _isSearching = false);
    }
  }

  Future<void> _sendGift() async {
    if (_selectedUserId == null) return;
    setState(() => _isSending = true);

    final result = await GiftService().giftChapter(
      receiverId: _selectedUserId!,
      storyId: widget.storyId,
      chapterId: widget.chapterId,
      chapterTitle: widget.chapterTitle,
      storyTitle: widget.storyTitle,
    );

    if (result == GiftResult.success) {
      await GiftService().sendGiftNotification(
        receiverId: _selectedUserId!,
        storyTitle: widget.storyTitle,
        chapterTitle: widget.chapterTitle,
        storyId: widget.storyId,
        chapterId: widget.chapterId,
        l10n: AppLocalizations.of(context)!,
      );
    }

    if (mounted) {
      final l10n = AppLocalizations.of(context)!;
      Navigator.pop(context);
      switch (result) {
        case GiftResult.success:
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.giftSent(_selectedUserName ?? '')),
            backgroundColor: Colors.green,
          ));
        case GiftResult.insufficientFunds:
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.giftNotEnoughCoins),
            backgroundColor: Colors.red,
          ));
        case GiftResult.alreadyOwned:
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.giftAlreadyOwned),
            backgroundColor: Colors.orange,
          ));
        default:
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.giftNotEnoughCoins),
            backgroundColor: Colors.red,
          ));
      }
    }
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return AlertDialog(
      backgroundColor: isDark ? const Color(0xFF1A1A2E) : Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Row(
        children: [
          const Text('🎁', style: TextStyle(fontSize: 24)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(l10n.giftChapterTitle,
                style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
      content: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('"${widget.chapterTitle}"',
                style: GoogleFonts.outfit(
                    color: Colors.purpleAccent,
                    fontSize: 13,
                    fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Text(l10n.giftChapterPrice,
                style: GoogleFonts.outfit(
                    color: isDark ? Colors.white54 : Colors.grey,
                    fontSize: 12)),
            const SizedBox(height: 16),
            // Search field
            TextField(
              controller: _searchCtrl,
              onChanged: _searchUsers,
              decoration: InputDecoration(
                hintText: l10n.giftSearchUser,
                prefixIcon: const Icon(Icons.search, size: 20),
                filled: true,
                fillColor: isDark ? Colors.white.withOpacity(0.08) : Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
            ),
            const SizedBox(height: 12),
            // Results
            if (_isSearching)
              const Center(child: CircularProgressIndicator(strokeWidth: 2)),
            if (_searchResults.isNotEmpty)
              SizedBox(
                height: 180,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: _searchResults.length,
                  itemBuilder: (ctx, i) {
                    final u = _searchResults[i];
                    final uid = u['uid'] as String;
                    final name = u['name'] ?? u['displayName'] ?? 'Kullanıcı';
                    final isSelected = uid == _selectedUserId;

                    return ListTile(
                      dense: true,
                      selected: isSelected,
                      selectedTileColor: Colors.purpleAccent.withOpacity(0.1),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      leading: CircleAvatar(
                        radius: 16,
                        backgroundImage: u['profilePic'] != null && (u['profilePic'] as String).isNotEmpty
                            ? NetworkImage(u['profilePic'])
                            : null,
                        child: u['profilePic'] == null || (u['profilePic'] as String).isEmpty
                            ? Text(name[0])
                            : null,
                      ),
                      title: Text(name,
                          style: GoogleFonts.outfit(
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                              fontSize: 14)),
                      trailing: isSelected
                          ? const Icon(Icons.check_circle, color: Colors.purpleAccent, size: 20)
                          : null,
                      onTap: () {
                        setState(() {
                          _selectedUserId = uid;
                          _selectedUserName = name;
                        });
                      },
                    );
                  },
                ),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        ElevatedButton(
          onPressed: _selectedUserId == null || _isSending ? null : _sendGift,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.purpleAccent,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: _isSending
              ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
              : Text(l10n.giftSendBtn),
        ),
      ],
    );
  }
}
