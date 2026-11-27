import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/voice_note_service.dart';

/// Widget for recording and playing audio comments on chapters
class AudioCommentWidget extends StatefulWidget {
  final String storyId;
  final String chapterId;

  const AudioCommentWidget({
    super.key,
    required this.storyId,
    required this.chapterId,
  });

  @override
  State<AudioCommentWidget> createState() => _AudioCommentWidgetState();
}

class _AudioCommentWidgetState extends State<AudioCommentWidget> {
  final _voiceService = VoiceNoteService();
  bool _isRecording = false;
  bool _isPlaying = false;
  String? _playingId;

  @override
  void dispose() {
    _voiceService.stopRecording();
    _voiceService.stopPlayback();
    super.dispose();
  }

  Future<void> _toggleRecording() async {
    if (_isRecording) {
      final filePath = await _voiceService.stopRecording();
      if (filePath != null && mounted) {
        // Upload as audio comment
        await _voiceService.uploadVoiceNote(
          filePath: filePath,
          storyId: widget.storyId,
          chapterId: widget.chapterId,
          paragraphIndex: 0,
          duration: 0,
        );
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context)!.audioCommentAdded), backgroundColor: Colors.green),
        );
      }
      setState(() => _isRecording = false);
    } else {
      final started = await _voiceService.startRecording();
      if (started) {
        setState(() => _isRecording = true);
      }
    }
  }

  Future<void> _playComment(String audioUrl, String noteId) async {
    if (_isPlaying && _playingId == noteId) {
      await _voiceService.stopPlayback();
      setState(() { _isPlaying = false; _playingId = null; });
    } else {
      setState(() { _isPlaying = true; _playingId = noteId; });
      await _voiceService.playVoiceNote(noteId, audioUrl);
      if (mounted) setState(() { _isPlaying = false; _playingId = null; });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final uid = FirebaseAuth.instance.currentUser?.uid;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Row(
          children: [
            const Icon(Icons.mic, size: 18, color: Colors.purpleAccent),
            const SizedBox(width: 6),
            Text(l10n.audioComments,
                style: GoogleFonts.outfit(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: isDark ? Colors.white : Colors.black87)),
            const Spacer(),
            // Record button
            Material(
              color: _isRecording
                  ? Colors.red.withOpacity(0.15)
                  : Colors.purpleAccent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              child: InkWell(
                onTap: _toggleRecording,
                borderRadius: BorderRadius.circular(20),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _isRecording ? Icons.stop : Icons.mic,
                        size: 16,
                        color: _isRecording ? Colors.red : Colors.purpleAccent,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        _isRecording ? l10n.audioCommentsStop : l10n.audioCommentsRecord,
                        style: GoogleFonts.outfit(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: _isRecording ? Colors.red : Colors.purpleAccent,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Voice notes list
        StreamBuilder<List<VoiceNote>>(
          stream: _voiceService.streamVoiceNotes(
            storyId: widget.storyId,
            chapterId: widget.chapterId,
          ),
          builder: (ctx, snap) {
            if (!snap.hasData || snap.data!.isEmpty) {
                final l10n = AppLocalizations.of(context)!;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Center(
                  child: Text(
                    l10n.audioCommentsEmpty,
                    style: GoogleFonts.outfit(
                        color: isDark ? Colors.white38 : Colors.grey,
                        fontSize: 13),
                  ),
                ),
              );
            }

            return Column(
              children: snap.data!.map((note) {
                final noteId = note.id;
                final audioUrl = note.audioUrl;
                final userName = note.userName;
                final duration = note.duration;
                final isOwn = note.userId == uid;
                final isCurrentPlaying = _playingId == noteId && _isPlaying;

                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isDark
                        ? Colors.white.withOpacity(0.04)
                        : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      // Play button
                      GestureDetector(
                        onTap: () => _playComment(audioUrl, noteId),
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: Colors.purpleAccent.withOpacity(0.15),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            isCurrentPlaying ? Icons.stop : Icons.play_arrow,
                            color: Colors.purpleAccent,
                            size: 20,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      // Info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(userName,
                                style: GoogleFonts.outfit(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                    color: isDark
                                        ? Colors.white
                                        : Colors.black87)),
                            Text('${duration}s',
                                style: GoogleFonts.outfit(
                                    fontSize: 11,
                                    color: isDark
                                        ? Colors.white38
                                        : Colors.grey)),
                          ],
                        ),
                      ),
                      // Waveform placeholder
                      if (isCurrentPlaying)
                        Row(
                          children: List.generate(
                            5,
                            (i) => AnimatedContainer(
                              duration: Duration(milliseconds: 200 + i * 50),
                              width: 3,
                              height: 8.0 + (i % 3) * 6,
                              margin: const EdgeInsets.symmetric(horizontal: 1),
                              decoration: BoxDecoration(
                                color: Colors.purpleAccent,
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }
}
