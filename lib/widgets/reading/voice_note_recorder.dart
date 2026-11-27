import 'dart:async';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../services/voice_note_service.dart';

/// Voice note recorder bottom sheet widget
class VoiceNoteRecorder extends StatefulWidget {
  final String storyId;
  final String chapterId;
  final int paragraphIndex;
  final VoidCallback? onRecordingComplete;

  const VoiceNoteRecorder({
    super.key,
    required this.storyId,
    required this.chapterId,
    required this.paragraphIndex,
    this.onRecordingComplete,
  });

  @override
  State<VoiceNoteRecorder> createState() => _VoiceNoteRecorderState();
}

class _VoiceNoteRecorderState extends State<VoiceNoteRecorder>
    with SingleTickerProviderStateMixin {
  final VoiceNoteService _voiceNoteService = VoiceNoteService();

  bool _isRecording = false;
  bool _isUploading = false;
  int _recordingSeconds = 0;
  Timer? _timer;
  List<double> _amplitudes = [];
  StreamSubscription<double>? _amplitudeSubscription;
  late AnimationController _pulseController;

  static const int maxRecordingSeconds = 60;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _amplitudeSubscription?.cancel();
    _pulseController.dispose();
    _voiceNoteService.dispose();
    super.dispose();
  }

  Future<void> _startRecording() async {
    HapticFeedback.mediumImpact();

    final started = await _voiceNoteService.startRecording();
    if (!started) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(
                  AppLocalizations.of(context)!.microphonePermissionRequired)),
        );
      }
      return;
    }

    setState(() {
      _isRecording = true;
      _recordingSeconds = 0;
      _amplitudes = [];
    });

    _pulseController.repeat(reverse: true);

    // Start timer
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() => _recordingSeconds++);
      if (_recordingSeconds >= maxRecordingSeconds) {
        _stopRecording();
      }
    });

    // Listen to amplitude
    _amplitudeSubscription = _voiceNoteService.amplitudeStream.listen((amp) {
      if (mounted) {
        setState(() {
          _amplitudes.add(amp);
          if (_amplitudes.length > 50) {
            _amplitudes.removeAt(0);
          }
        });
      }
    });
  }

  Future<void> _stopRecording() async {
    _timer?.cancel();
    _amplitudeSubscription?.cancel();
    _pulseController.stop();
    _pulseController.reset();

    final filePath = await _voiceNoteService.stopRecording();
    if (filePath == null) {
      setState(() => _isRecording = false);
      return;
    }

    setState(() {
      _isRecording = false;
      _isUploading = true;
    });

    final noteId = await _voiceNoteService.uploadVoiceNote(
      storyId: widget.storyId,
      chapterId: widget.chapterId,
      filePath: filePath,
      paragraphIndex: widget.paragraphIndex,
      duration: _recordingSeconds,
    );

    setState(() => _isUploading = false);

    if (noteId != null) {
      widget.onRecordingComplete?.call();
      if (mounted) Navigator.pop(context);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content:
                  Text(AppLocalizations.of(context)!.voiceNoteUploadError)),
        );
      }
    }
  }

  Future<void> _cancelRecording() async {
    _timer?.cancel();
    _amplitudeSubscription?.cancel();
    _pulseController.stop();
    _pulseController.reset();
    await _voiceNoteService.cancelRecording();
    setState(() => _isRecording = false);
  }

  String get _formattedTime {
    final minutes = _recordingSeconds ~/ 60;
    final seconds = _recordingSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[900] : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[400],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),

          // Title
          Text(
            _isUploading
                ? AppLocalizations.of(context)!.uploading
                : AppLocalizations.of(context)!.saveVoiceNote,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            AppLocalizations.of(context)!
                .paragraphRecordingLabel(widget.paragraphIndex + 1),
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 32),

          // Waveform visualization
          if (_isRecording || _amplitudes.isNotEmpty)
            Container(
              height: 60,
              margin: const EdgeInsets.only(bottom: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: _amplitudes.asMap().entries.map((entry) {
                  final normalizedAmp = (entry.value + 60) / 60;
                  final height = (normalizedAmp * 50).clamp(4.0, 50.0);
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 100),
                    width: 4,
                    height: height,
                    margin: const EdgeInsets.symmetric(horizontal: 1),
                    decoration: BoxDecoration(
                      color: Colors.orange
                          .withValues(alpha: 0.3 + (normalizedAmp * 0.7)),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  );
                }).toList(),
              ),
            ),

          // Timer
          if (_isRecording)
            Text(
              _formattedTime,
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.w300,
                color: Colors.orange,
                fontFamily: 'monospace',
              ),
            ),

          // Progress indicator
          if (_isRecording) ...[
            const SizedBox(height: 16),
            LinearProgressIndicator(
              value: _recordingSeconds / maxRecordingSeconds,
              backgroundColor: Colors.grey[300],
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.orange),
            ),
            const SizedBox(height: 8),
            Text(
              AppLocalizations.of(context)!
                  .maxRecordingTime('${maxRecordingSeconds ~/ 60}:00'),
              style: TextStyle(color: Colors.grey[500], fontSize: 12),
            ),
          ],

          const SizedBox(height: 32),

          // Controls
          if (_isUploading)
            const CircularProgressIndicator(color: Colors.orange)
          else
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (_isRecording) ...[
                  // Cancel button
                  IconButton(
                    onPressed: _cancelRecording,
                    icon: const Icon(Icons.close),
                    iconSize: 32,
                    color: Colors.red,
                  ),
                  const SizedBox(width: 32),
                ],

                // Record/Stop button
                GestureDetector(
                  onTap: _isRecording ? _stopRecording : _startRecording,
                  child: AnimatedBuilder(
                    animation: _pulseController,
                    builder: (context, child) {
                      return Container(
                        width: 80 +
                            (_isRecording ? _pulseController.value * 10 : 0),
                        height: 80 +
                            (_isRecording ? _pulseController.value * 10 : 0),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: _isRecording
                                ? [Colors.red, Colors.red[700]!]
                                : [Colors.orange, Colors.deepOrange],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: (_isRecording ? Colors.red : Colors.orange)
                                  .withValues(alpha: 0.4),
                              blurRadius: 20,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Icon(
                          _isRecording ? Icons.stop : Icons.mic,
                          color: Colors.white,
                          size: 36,
                        ),
                      );
                    },
                  ),
                ),

                if (_isRecording) ...[
                  const SizedBox(width: 32),
                  // Placeholder for balance
                  const SizedBox(width: 48),
                ],
              ],
            ),

          const SizedBox(height: 24),

          // Tip
          if (!_isRecording && !_isUploading)
            Text(
              AppLocalizations.of(context)!.startRecordingPrompt,
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 12,
              ),
            ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

/// Show voice note recorder as bottom sheet
Future<void> showVoiceNoteRecorder(
  BuildContext context, {
  required String storyId,
  required String chapterId,
  required int paragraphIndex,
  VoidCallback? onRecordingComplete,
}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => VoiceNoteRecorder(
      storyId: storyId,
      chapterId: chapterId,
      paragraphIndex: paragraphIndex,
      onRecordingComplete: onRecordingComplete,
    ),
  );
}
