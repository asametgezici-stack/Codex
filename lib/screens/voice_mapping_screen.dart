import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../services/edge_tts_service.dart';

class VoiceMappingScreen extends StatefulWidget {
  final String storyId;
  final String storyTitle;
  const VoiceMappingScreen({super.key, required this.storyId, required this.storyTitle});
  @override
  State<VoiceMappingScreen> createState() => _VoiceMappingScreenState();
}

class _VoiceMappingScreenState extends State<VoiceMappingScreen> {
  final _tts = EdgeTtsService();
  Map<String, String> _mapping = {}; // characterName -> voiceId
  List<Map<String, dynamic>> _characters = [];
  bool _isLoading = true;

  final List<Map<String, String>> _voices = [
    {'id': 'tr-TR-AhmetNeural', 'name': 'Ahmet', 'lang': '🇹🇷', 'gender': '♂️'},
    {'id': 'tr-TR-EmelNeural', 'name': 'Emel', 'lang': '🇹🇷', 'gender': '♀️'},
    {'id': 'en-US-AndrewMultilingualNeural', 'name': 'Andrew', 'lang': '🇺🇸', 'gender': '♂️'},
    {'id': 'en-US-EmmaMultilingualNeural', 'name': 'Emma', 'lang': '🇺🇸', 'gender': '♀️'},
    {'id': 'en-US-GuyNeural', 'name': 'Guy', 'lang': '🇺🇸', 'gender': '♂️'},
    {'id': 'en-GB-SoniaNeural', 'name': 'Sonia', 'lang': '🇬🇧', 'gender': '♀️'},
    {'id': 'de-DE-ConradNeural', 'name': 'Conrad', 'lang': '🇩🇪', 'gender': '♂️'},
    {'id': 'fr-FR-DeniseNeural', 'name': 'Denise', 'lang': '🇫🇷', 'gender': '♀️'},
    {'id': 'es-ES-AlvaroNeural', 'name': 'Alvaro', 'lang': '🇪🇸', 'gender': '♂️'},
    {'id': 'ja-JP-NanamiNeural', 'name': 'Nanami', 'lang': '🇯🇵', 'gender': '♀️'},
    {'id': 'ko-KR-SunHiNeural', 'name': 'SunHi', 'lang': '🇰🇷', 'gender': '♀️'},
    {'id': 'ru-RU-SvetlanaNeural', 'name': 'Svetlana', 'lang': '🇷🇺', 'gender': '♀️'},
  ];

  @override
  void initState() { super.initState(); _loadData(); }

  Future<void> _loadData() async {
    try {
      // Load characters
      final charSnap = await FirebaseFirestore.instance
          .collection('stories').doc(widget.storyId)
          .collection('characters').get();
      _characters = charSnap.docs.map((d) => {'id': d.id, ...d.data()}).toList();

      // Always include narrator
      _characters.insert(0, {'name': 'Anlatıcı', 'role': 'narrator'});

      // Load existing mapping
      final mapDoc = await FirebaseFirestore.instance
          .collection('stories').doc(widget.storyId)
          .get();
      final existing = (mapDoc.data()?['voiceMapping'] as Map<String, dynamic>?) ?? {};
      _mapping = existing.map((k, v) => MapEntry(k, v.toString()));

      // Set defaults
      for (var c in _characters) {
        final name = c['name'] ?? 'Unknown';
        _mapping.putIfAbsent(name, () => 'tr-TR-AhmetNeural');
      }
    } catch (e) { debugPrint('VoiceMapping load error: $e'); }
    if (mounted) setState(() => _isLoading = false);
  }

  Future<void> _save() async {
      final l10n = AppLocalizations.of(context)!;
    try {
      await FirebaseFirestore.instance.collection('stories').doc(widget.storyId).update({
        'voiceMapping': _mapping,
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.sesEslemeleriKaydedildi), backgroundColor: Colors.green));
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.hataE), backgroundColor: Colors.red));
    }
  }

  void _previewVoice(String voiceId, String characterName) {
    _tts.setVoice(voiceId);
    _tts.speak('Merhaba, ben $characterName. Bu benim sesim.');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0D0D1A) : Colors.grey.shade50,
      appBar: AppBar(
        title: Text(l10n.sesEsleme, style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent, elevation: 0,
        actions: [
          Padding(padding: const EdgeInsets.only(right: 12), child: ElevatedButton(
            onPressed: _save,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 0,
            ),
            child: Text(l10n.save, style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
          )),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(padding: const EdgeInsets.all(16), children: [
              // Info
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [Colors.orange.withValues(alpha: 0.15), Colors.transparent]),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.orange.withValues(alpha: 0.2)),
                ),
                child: Row(children: [
                  const Text('🎙️', style: TextStyle(fontSize: 28)),
                  const SizedBox(width: 12),
                  Expanded(child: Text(l10n.herKarakterIcinFarkli, style: GoogleFonts.outfit(fontSize: 13, color: isDark ? Colors.white70 : Colors.grey.shade700),
                  )),
                ]),
              ),
              const SizedBox(height: 20),
              // Character list
              ..._characters.map((c) => _buildCharacterVoiceCard(c, isDark)),
            ]),
    );
  }

  Widget _buildCharacterVoiceCard(Map<String, dynamic> character, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    final rawName = character['name'] ?? 'Unknown';
    final name = rawName == '__narrator__' ? l10n.voiceMappingNarrator : rawName;
    final role = character['role'] ?? '';
    final currentVoice = _mapping[name] ?? 'tr-TR-AhmetNeural';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.grey.shade200),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: Colors.orange.withValues(alpha: 0.15),
            child: Text(name[0], style: GoogleFonts.outfit(color: Colors.orange, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(name, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 15, color: isDark ? Colors.white : Colors.black87)),
            if (role.isNotEmpty) Text(role, style: GoogleFonts.outfit(fontSize: 12, color: isDark ? Colors.white38 : Colors.grey)),
          ])),
          // Preview button
          IconButton(
            icon: const Icon(Icons.play_circle_fill_rounded, color: Colors.orange, size: 30),
            onPressed: () => _previewVoice(currentVoice, name),
          ),
        ]),
        const SizedBox(height: 12),
        // Voice selector
        SizedBox(height: 44, child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: _voices.length,
          itemBuilder: (ctx, i) {
            final v = _voices[i];
            final isSelected = v['id'] == currentVoice;
            return GestureDetector(
              onTap: () => setState(() => _mapping[name] = v['id']!),
              child: Container(
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.orange : (isDark ? Colors.white.withValues(alpha: 0.08) : Colors.grey.shade100),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: isSelected ? Colors.orange : Colors.transparent),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Text(v['lang']!, style: const TextStyle(fontSize: 14)),
                  const SizedBox(width: 4),
                  Text('${v['name']} ${v['gender']}', style: GoogleFonts.outfit(fontSize: 12, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal, color: isSelected ? Colors.white : (isDark ? Colors.white70 : Colors.black54))),
                ]),
              ),
            );
          },
        )),
      ]),
    );
  }
}
