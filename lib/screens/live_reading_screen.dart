import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class LiveReadingScreen extends StatefulWidget {
  final String? sessionId; // null = create, non-null = join
  final String storyTitle;
  final String storyId;
  const LiveReadingScreen({super.key, this.sessionId, required this.storyTitle, required this.storyId});
  @override
  State<LiveReadingScreen> createState() => _LiveReadingScreenState();
}

class _LiveReadingScreenState extends State<LiveReadingScreen> {
  final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
  final userName = FirebaseAuth.instance.currentUser?.displayName ?? 'Anonim';
  final TextEditingController _chatCtrl = TextEditingController();
  String? _activeSessionId;
  bool _isHost = false;
  bool _isMuted = false;
  int _listenerCount = 0;

  @override
  void initState() {
    super.initState();
    if (widget.sessionId != null) {
      _activeSessionId = widget.sessionId;
      _joinSession();
    } else {
      _createSession();
    }
  }

  Future<void> _createSession() async {
    final ref = await FirebaseFirestore.instance.collection('live_sessions').add({
      'hostId': uid,
      'hostName': userName,
      'storyId': widget.storyId,
      'storyTitle': widget.storyTitle,
      'status': 'live',
      'listeners': [uid],
      'listenerCount': 1,
      'createdAt': FieldValue.serverTimestamp(),
    });
    setState(() { _activeSessionId = ref.id; _isHost = true; });
  }

  Future<void> _joinSession() async {
    if (_activeSessionId == null) return;
    await FirebaseFirestore.instance.collection('live_sessions').doc(_activeSessionId).update({
      'listeners': FieldValue.arrayUnion([uid]),
      'listenerCount': FieldValue.increment(1),
    });
  }

  Future<void> _leaveSession() async {
    if (_activeSessionId == null) return;
    if (_isHost) {
      await FirebaseFirestore.instance.collection('live_sessions').doc(_activeSessionId).update({'status': 'ended'});
    } else {
      await FirebaseFirestore.instance.collection('live_sessions').doc(_activeSessionId).update({
        'listeners': FieldValue.arrayRemove([uid]),
        'listenerCount': FieldValue.increment(-1),
      });
    }
  }

  @override
  void dispose() { _leaveSession(); _chatCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    if (_activeSessionId == null) return const Scaffold(body: Center(child: CircularProgressIndicator()));

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      body: SafeArea(child: Column(children: [
        // Header
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(children: [
            IconButton(icon: const Icon(Icons.close, color: Colors.white), onPressed: () { _leaveSession(); Navigator.pop(context); }),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(color: Colors.red.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Container(width: 8, height: 8, decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle)),
                const SizedBox(width: 6),
                Text(l10n.liveLabel, style: GoogleFonts.outfit(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold)),
              ]),
            ),
            const Spacer(),
            // Listener count
            StreamBuilder<DocumentSnapshot>(
              stream: FirebaseFirestore.instance.collection('live_sessions').doc(_activeSessionId).snapshots(),
              builder: (ctx, snap) {
                final count = (snap.data?.data() as Map?)?['listenerCount'] ?? 0;
                return Row(children: [
                  const Icon(Icons.headphones, color: Colors.white54, size: 18),
                  const SizedBox(width: 4),
                  Text('$count', style: GoogleFonts.outfit(color: Colors.white54, fontSize: 14)),
                ]);
              },
            ),
          ]),
        ),
        // Story info
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [Colors.orangeAccent.withValues(alpha: 0.2), Colors.transparent]),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(children: [
            Text(widget.storyTitle, style: GoogleFonts.merriweather(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(_isHost ? l10n.liveReading : l10n.liveListening, style: GoogleFonts.outfit(color: Colors.white54)),
          ]),
        ),
        const SizedBox(height: 16),
        // Emoji reactions
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            for (final emoji in ['❤️', '🔥', '😢', '😲', '👏', '💯'])
              GestureDetector(
                onTap: () => _sendReaction(emoji),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.08), shape: BoxShape.circle),
                  child: Text(emoji, style: const TextStyle(fontSize: 22)),
                ),
              ),
          ]),
        ),
        const SizedBox(height: 16),
        // Chat
        Expanded(child: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance.collection('live_sessions').doc(_activeSessionId).collection('chat').orderBy('timestamp', descending: true).limit(50).snapshots(),
          builder: (ctx, snap) {
            if (!snap.hasData) return const SizedBox();
            return ListView.builder(
              reverse: true,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: snap.data!.docs.length,
              itemBuilder: (ctx, i) {
                final msg = snap.data!.docs[i].data() as Map<String, dynamic>;
                final isEmoji = msg['type'] == 'reaction';
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(children: [
                    Text(msg['userName'] ?? '', style: GoogleFonts.outfit(color: Colors.orangeAccent, fontSize: 13, fontWeight: FontWeight.w600)),
                    const SizedBox(width: 8),
                    Expanded(child: Text(msg['text'] ?? '', style: GoogleFonts.outfit(color: Colors.white70, fontSize: isEmoji ? 20 : 14))),
                  ]),
                );
              },
            );
          },
        )),
        // Chat input
        Container(
          padding: const EdgeInsets.all(12),
          child: Row(children: [
            if (_isHost) IconButton(
              icon: Icon(_isMuted ? Icons.mic_off : Icons.mic, color: _isMuted ? Colors.red : Colors.white),
              onPressed: () => setState(() => _isMuted = !_isMuted),
            ),
            Expanded(child: TextField(
              controller: _chatCtrl,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: l10n.liveChatHint, hintStyle: const TextStyle(color: Colors.white38),
                filled: true, fillColor: Colors.white.withValues(alpha: 0.08),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              ),
            )),
            const SizedBox(width: 8),
            IconButton(icon: const Icon(Icons.send, color: Colors.orangeAccent), onPressed: _sendChat),
          ]),
        ),
      ])),
    );
  }

  Future<void> _sendChat() async {
    if (_chatCtrl.text.trim().isEmpty || _activeSessionId == null) return;
    await FirebaseFirestore.instance.collection('live_sessions').doc(_activeSessionId).collection('chat').add({
      'userId': uid, 'userName': userName,
      'text': _chatCtrl.text.trim(), 'type': 'message',
      'timestamp': FieldValue.serverTimestamp(),
    });
    _chatCtrl.clear();
  }

  Future<void> _sendReaction(String emoji) async {
    if (_activeSessionId == null) return;
    await FirebaseFirestore.instance.collection('live_sessions').doc(_activeSessionId).collection('chat').add({
      'userId': uid, 'userName': userName,
      'text': emoji, 'type': 'reaction',
      'timestamp': FieldValue.serverTimestamp(),
    });
  }
}
