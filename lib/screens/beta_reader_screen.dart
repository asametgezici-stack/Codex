import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class BetaReaderScreen extends StatefulWidget {
  final String storyId;
  final String storyTitle;
  final String chapterId;
  final String chapterTitle;
  const BetaReaderScreen({super.key, required this.storyId, required this.storyTitle, required this.chapterId, required this.chapterTitle});
  @override
  State<BetaReaderScreen> createState() => _BetaReaderScreenState();
}

class _BetaReaderScreenState extends State<BetaReaderScreen> {
  final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
  List<Map<String, dynamic>> _followers = [];
  final Set<String> _selected = {};
  bool _isLoading = true;

  @override
  void initState() { super.initState(); _loadFollowers(); }

  Future<void> _loadFollowers() async {
    try {
      final snap = await FirebaseFirestore.instance.collection('users').doc(uid).collection('followers').limit(50).get();
      final list = <Map<String, dynamic>>[];
      for (final doc in snap.docs) {
        final userDoc = await FirebaseFirestore.instance.collection('users').doc(doc.id).get();
        if (userDoc.exists) {
          final data = userDoc.data()!;
          list.add({'uid': doc.id, 'name': data['name'] ?? data['displayName'] ?? 'Kullanıcı', 'pic': data['profilePic'] ?? ''});
        }
      }
      if (mounted) setState(() { _followers = list; _isLoading = false; });
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _sendBeta() async {
    if (_selected.isEmpty) return;
    final l10n = AppLocalizations.of(context)!;
    try {
      // Update chapter as beta
      await FirebaseFirestore.instance.collection('stories').doc(widget.storyId).collection('chapters').doc(widget.chapterId).update({
        'status': 'beta',
        'betaReaders': _selected.toList(),
        'betaSentAt': FieldValue.serverTimestamp(),
      });
      // Notify each beta reader
      for (final readerId in _selected) {
        await FirebaseFirestore.instance.collection('users').doc(readerId).collection('notifications').add({
          'type': 'beta_invite',
          'title': l10n.betaInviteTitle,
          'body': l10n.betaInviteBody(widget.storyTitle, widget.chapterTitle),
          'storyId': widget.storyId,
          'chapterId': widget.chapterId,
          'senderId': uid,
          'read': false,
          'createdAt': FieldValue.serverTimestamp(),
        });
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.betaReaderSent(_selected.length)), backgroundColor: Colors.green));
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.hataE), backgroundColor: Colors.red));
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0D0D1A) : Colors.grey.shade50,
      appBar: AppBar(
        title: Text(l10n.betaReaderTitle, style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent, elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ElevatedButton(
              onPressed: _selected.isEmpty ? null : _sendBeta,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                disabledBackgroundColor: isDark ? Colors.white12 : Colors.grey.shade300,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(l10n.betaReaderSend(_selected.length), style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _followers.isEmpty
              ? Center(child: Text(l10n.betaReaderNoFollowers, style: GoogleFonts.outfit(color: Colors.grey, fontSize: 16)))
              : Column(children: [
                  // Info bar
                  Container(
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.orange.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.orange.withValues(alpha: 0.3)),
                    ),
                    child: Row(children: [
                      const Icon(Icons.info_outline_rounded, color: Colors.orange, size: 20),
                      const SizedBox(width: 12),
                      Expanded(child: Text(
                        l10n.betaReaderInfo,
                        style: GoogleFonts.outfit(fontSize: 12, color: isDark ? Colors.white70 : Colors.grey.shade700),
                      )),
                    ]),
                  ),
                  // Follower list
                  Expanded(child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _followers.length,
                    itemBuilder: (ctx, i) {
                      final f = _followers[i];
                      final isSelected = _selected.contains(f['uid']);
                      return Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.orange.withValues(alpha: 0.12)
                              : (isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isSelected
                                ? Colors.orange
                                : (isDark ? Colors.white.withValues(alpha: 0.08) : Colors.grey.shade200),
                          ),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                          leading: CircleAvatar(
                            backgroundImage: f['pic'] != null && (f['pic'] as String).isNotEmpty ? NetworkImage(f['pic']) : null,
                            child: f['pic'] == null || (f['pic'] as String).isEmpty ? Text(f['name'][0]) : null,
                          ),
                          title: Text(f['name'], style: GoogleFonts.outfit(fontWeight: FontWeight.w600, color: isDark ? Colors.white : Colors.black87)),
                          trailing: Checkbox(
                            value: isSelected,
                            activeColor: Colors.orange,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                            onChanged: (val) {
                              setState(() {
                                if (val == true && _selected.length < 5) {
                                  _selected.add(f['uid']);
                                } else {
                                  _selected.remove(f['uid']);
                                }
                              });
                            },
                          ),
                          onTap: () {
                            setState(() {
                              if (isSelected) { _selected.remove(f['uid']); }
                              else if (_selected.length < 5) { _selected.add(f['uid']); }
                            });
                          },
                        ),
                      );
                    },
                  )),
                ]),
    );
  }
}
