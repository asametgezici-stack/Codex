import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../services/podcast_service.dart';
import '../widgets/waveform_painter.dart'; // Shared widget

/// Professional Audio Editor for Audio-only stories
class AudioChapterEditorScreen extends StatefulWidget {
  final Map<String, dynamic> storyData;
  final Map<String, dynamic>? chapterData;
  final String? chapterId;

  const AudioChapterEditorScreen({
    super.key,
    required this.storyData,
    this.chapterData,
    this.chapterId,
  });

  @override
  State<AudioChapterEditorScreen> createState() =>
      _AudioChapterEditorScreenState();
}

class _AudioChapterEditorScreenState extends State<AudioChapterEditorScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _titleController = TextEditingController();
  final PodcastService _podcastService = PodcastService();

  bool _isRecording = false;
  bool _hasRecording = false;
  int _recordingSeconds = 0;
  Timer? _timer;
  String? _recordedFilePath;
  List<NarrationSoundEffect> _addedEffects = [];
  final List<double> _amplitudes = List.filled(50, -160.0, growable: true);

  // Settings (Simulated)
  double _micGain = 0.8;
  bool _noiseReduction = true;
  bool _reverb = false;

  @override
  void initState() {
    super.initState();
    if (widget.chapterData != null && widget.chapterData!['title'] != null) {
      _titleController.text = widget.chapterData!['title'];
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _titleController.dispose();
    _podcastService.dispose();
    super.dispose();
  }

  Future<void> _startRecording() async {
    HapticFeedback.mediumImpact();

    final started = await _podcastService.startRecording();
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
      _hasRecording = false;
      _addedEffects = [];
    });

    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) async {
      if (timer.tick % 10 == 0) {
        setState(() => _recordingSeconds++);
      }

      final amp = await _podcastService.getAmplitude();
      if (mounted) {
        setState(() {
          _amplitudes.removeAt(0);
          _amplitudes.add(amp);
        });
      }
    });
  }

  Future<void> _stopRecording() async {
    _timer?.cancel();
    final filePath = await _podcastService.stopRecording();

    if (filePath != null) {
      setState(() {
        _isRecording = false;
        _hasRecording = true;
        _recordedFilePath = filePath;
      });
    } else {
      setState(() => _isRecording = false);
    }
  }

  void _addSoundEffect(SoundEffect effect) {
    HapticFeedback.lightImpact();
    final newEffect = NarrationSoundEffect(
      effectId: effect.id,
      startTimeMs: _recordingSeconds * 1000,
    );
    setState(() {
      _addedEffects.add(newEffect);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${effect.icon} ${AppLocalizations.of(context)!.added}'),
        duration: const Duration(seconds: 1),
        backgroundColor: const Color(0xFF333333),
      ),
    );
  }

  Future<void> _saveChapter() async {
    final l10n = AppLocalizations.of(context)!;

    if (_titleController.text.isEmpty) {
        final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.pleaseEnterChapterTitle)),
      );
      return;
    }

    if (!_hasRecording || _recordedFilePath == null) {
        final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.pleaseRecordAudio)),
      );
      return;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(color: Colors.redAccent),
            const SizedBox(height: 16),
            Text(l10n.narrationUploading,
                style: const TextStyle(color: Colors.white)),
          ],
        ),
      ),
    );

    // Upload Audio
    String? audioUrl;
    try {
      // Use story ID and a temp chapter ID if new
      final chId = widget.chapterId ?? 'new_chapter';
      // Ensure we have a story ID. If missing in data, fallback or error.
      final sId = widget.storyData['id'];
      if (sId == null) {
        debugPrint("🔴 [AudioChapterEditor] Story ID is NULL in storyData!");
        // This is likely the issue if upload fails silently or with invalid path
      }
      final safeStoryId = sId ?? 'unknown_story';

      audioUrl = await _podcastService.uploadAudioFile(
          _recordedFilePath!, 'story_audio/$safeStoryId/$chId');
    } catch (e) {
      debugPrint("Upload failed: $e");
    }

    // Close loading dialog
    if (mounted) Navigator.pop(context);

    if (audioUrl == null) {
        final l10n = AppLocalizations.of(context)!;
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.narrationUploadError)),
        );
      }
      return;
    }

    // Return result to dashboard
    if (mounted) {
      Navigator.pop(context, {
        'action': 'save',
        'title': _titleController.text,
        'status': 'published',
        'isAudioChapter': true, // Flag for future reference
        'audioUrl': audioUrl, // The remote URL
        'storagePath': _recordedFilePath, // Keep local reference optionally
        'duration': _recordingSeconds,
        'soundEffects': _addedEffects.map((e) => e.toMap()).toList(),
        'cuts': _cuts, // Save cut regions
        'content': 'Sesli Bölüm: ${_titleController.text} (${_formattedTime})',
      });
    }
  }

  String get _formattedTime {
    final minutes = _recordingSeconds ~/ 60;
    final seconds = _recordingSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Theme(
      data: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF101010),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF101010),
          elevation: 0,
        ),
      ),
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              // 1. Header with Save Button
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white70),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          widget.chapterId != null
                              ? l10n.editAudioChapter.toUpperCase()
                              : l10n.newAudioChapter.toUpperCase(),
                          style: const TextStyle(
                              color: Colors.redAccent,
                              fontSize: 12,
                              letterSpacing: 2,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: _hasRecording ? _saveChapter : null,
                      child: Text(l10n.save,
                          style: TextStyle(
                              color: _hasRecording
                                  ? Colors.redAccent
                                  : Colors.white24,
                              fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),

              // 2. Title Input
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: TextField(
                  controller: _titleController,
                  style: GoogleFonts.montserrat(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                  textAlign: TextAlign.center,
                  decoration: InputDecoration(
                    hintText: l10n.chapterTitleLabel,
                    hintStyle: TextStyle(color: Colors.white24),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                  ),
                ),
              ),

              const Spacer(),

              // 3. Main Deck
              Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1E1E),
                  borderRadius: BorderRadius.circular(32),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withValues(alpha: 0.5),
                        blurRadius: 30,
                        spreadRadius: 5)
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Time
                    Text(
                      _formattedTime,
                      style: GoogleFonts.robotoMono(
                        fontSize: 64,
                        color: _isRecording ? Colors.redAccent : Colors.white,
                        fontWeight: FontWeight.w200,
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Waveform
                    SizedBox(
                      height: 100,
                      width: double.infinity,
                      child: CustomPaint(
                        painter: WaveformPainter(amplitudes: _amplitudes),
                      ),
                    ),

                    const SizedBox(height: 48),

                    // Controls Row - Swaps based on state
                    if (_hasRecording && !_isRecording)
                      _buildReviewControls(l10n)
                    else
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildDeckButton(
                              Icons.tune, () => _showSettingsSheet(l10n)),

                          // Record Button (Huge)
                          GestureDetector(
                            onTap: () {
                              if (_isRecording) {
                                _stopRecording();
                              } else {
                                _startRecording();
                              }
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: _isRecording
                                    ? Colors.red.withValues(alpha: 0.2)
                                    : Colors.red,
                                boxShadow: [
                                  BoxShadow(
                                      color: Colors.red.withValues(alpha: 0.4),
                                      blurRadius: _isRecording ? 30 : 15,
                                      spreadRadius: _isRecording ? 10 : 2)
                                ],
                              ),
                              child: Icon(
                                _isRecording ? Icons.stop : Icons.mic,
                                color: Colors.white,
                                size: 48,
                              ),
                            ),
                          ),

                          // Pause/Resume Button (Only visible when recording)
                          if (_isRecording)
                            Container(
                              margin: const EdgeInsets.only(left: 16),
                              child: IconButton(
                                icon: Icon(
                                    _podcastService.isPaused
                                        ? Icons.play_arrow
                                        : Icons.pause,
                                    color: Colors.white,
                                    size: 32),
                                onPressed: () {
                                  setState(() {
                                    if (_podcastService.isPaused) {
                                      _podcastService.resumeRecording();
                                    } else {
                                      _podcastService.pauseRecording();
                                    }
                                  });
                                },
                              ),
                            )
                          else
                            const SizedBox(
                                width: 48), // Spacer to balance layout

                          _buildDeckButton(Icons.music_note, _showEffectsSheet),
                        ],
                      ),
                  ],
                ),
              ),

              const Spacer(),

              if (_hasRecording && !_isRecording)
                Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: TextButton.icon(
                    onPressed: () {
                      // Rerecord logic
                      setState(() {
                        _hasRecording = false;
                        _recordedFilePath = null;
                        _recordingSeconds = 0;
                        _addedEffects = [];
                      });
                    },
                    icon: const Icon(Icons.refresh, color: Colors.white54),
                    label: Text(l10n.rerecordLabel,
                        style: const TextStyle(color: Colors.white54)),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDeckButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: Colors.white10,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white70),
      ),
    );
  }

  void _showSettingsSheet(AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E1E1E),
      builder: (c) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.micSettings,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 24),
              Row(
                children: [
                  const Icon(Icons.volume_up, color: Colors.grey, size: 20),
                  const SizedBox(width: 16),
                  Text(l10n.studioGain,
                      style: const TextStyle(color: Colors.white70)),
                  Expanded(
                    child: Slider(
                      value: _micGain,
                      activeColor: Colors.redAccent,
                      onChanged: (v) {
                        setState(() => _micGain = v);
                        setSheetState(() {});
                      },
                    ),
                  ),
                ],
              ),
              const Divider(color: Colors.white10),
              SwitchListTile(
                title: Text(l10n.studioNoiseReduction,
                    style: const TextStyle(color: Colors.white70)),
                value: _noiseReduction,
                activeThumbColor: Colors.redAccent,
                contentPadding: EdgeInsets.zero,
                onChanged: (v) {
                  setState(() => _noiseReduction = v);
                  setSheetState(() {});
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showEffectsSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E1E1E),
      builder: (c) => Container(
        padding: const EdgeInsets.all(16),
        height: 300,
        child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                childAspectRatio: 0.8,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10),
            itemCount: PodcastService.availableEffects.length,
            itemBuilder: (context, index) {
              final effect = PodcastService.availableEffects[index];
              return GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                  _addSoundEffect(effect);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white10,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(effect.icon, style: const TextStyle(fontSize: 24)),
                      const SizedBox(height: 4),
                      Text(effect.nameKey,
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 10),
                          textAlign: TextAlign.center),
                    ],
                  ),
                ),
              );
            }),
      ),
    );
  }

  // --- Review & Playback ---

  bool _isPlayingPreview = false;
  Duration _previewDuration = Duration.zero;
  Duration _previewPosition = Duration.zero;
  StreamSubscription? _posSub;
  StreamSubscription? _durSub;

  // Cut Logic
  final List<Map<String, int>> _cuts = []; // [{start: ms, end: ms}]
  int? _activeCutStart;

  void _togglePreview() async {
    if (_recordedFilePath == null) return;

    if (_isPlayingPreview) {
      await _podcastService.pausePlayback();
      setState(() => _isPlayingPreview = false);
    } else {
      await _podcastService.playPreview(_recordedFilePath!);
      setState(() => _isPlayingPreview = true);

      // Setup streams if not already
      _posSub?.cancel();
      _durSub?.cancel();
      _posSub = _podcastService.positionStream.listen((p) {
        setState(() => _previewPosition = p);
        _checkCuts(p);
      });
      _durSub = _podcastService.durationStream
          .listen((d) => setState(() => _previewDuration = d ?? Duration.zero));
    }
  }

  void _checkCuts(Duration position) {
    if (_cuts.isEmpty) return;
    for (final cut in _cuts) {
      final start = cut['start']!;
      final end = cut['end']!;
      if (position.inMilliseconds >= start && position.inMilliseconds < end) {
        // We are in a cut region, jump to end
        _podcastService.seekTo(Duration(milliseconds: end));
      }
    }
  }

  Widget _buildReviewControls(AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: Icon(
                  _isPlayingPreview
                      ? Icons.pause_circle_filled
                      : Icons.play_circle_fill,
                  size: 64,
                  color: Colors.redAccent),
              onPressed: _togglePreview,
            ),
          ],
        ),
        Slider(
          value: _previewPosition.inMilliseconds
              .toDouble()
              .clamp(0, _previewDuration.inMilliseconds.toDouble()),
          max: _previewDuration.inMilliseconds
              .toDouble()
              .clamp(1, double.infinity),
          activeColor: Colors.redAccent,
          inactiveColor: Colors.white24,
          onChanged: (v) {
            _podcastService.seekTo(Duration(milliseconds: v.toInt()));
          },
        ),
        Column(
          children: _cuts
              .map((cut) => Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 24, vertical: 2),
                    child: Row(
                      children: [
                        const Icon(Icons.content_cut,
                            color: Colors.redAccent, size: 16),
                        const SizedBox(width: 8),
                        Text(
                            "${_formatMs(cut['start']!)} - ${_formatMs(cut['end']!)} (Silindi)",
                            style: const TextStyle(
                                color: Colors.redAccent, fontSize: 12)),
                        const Spacer(),
                        IconButton(
                          icon: const Icon(Icons.close,
                              color: Colors.white70, size: 16),
                          onPressed: () => setState(() => _cuts.remove(cut)),
                        )
                      ],
                    ),
                  ))
              .toList(),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(_formatMs(_previewPosition.inMilliseconds),
                  style: const TextStyle(color: Colors.white54)),
              Text(_formatMs(_previewDuration.inMilliseconds),
                  style: const TextStyle(color: Colors.white54)),
            ],
          ),
        ),
        const SizedBox(height: 16),
        // Edit Tools
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_activeCutStart == null)
              TextButton.icon(
                icon: const Icon(Icons.cut, color: Colors.white),
                label: Text(l10n.kirpBaslangic, style: TextStyle(color: Colors.white)),
                style: TextButton.styleFrom(backgroundColor: Colors.white10),
                onPressed: () {
                  setState(() {
                    _activeCutStart = _previewPosition.inMilliseconds;
                  });
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text(
                          "Başlangıç seçildi. İlerletip 'Kırp Bitiş'e basın.")));
                },
              )
            else
              Row(
                children: [
                  TextButton.icon(
                    icon: const Icon(Icons.cut, color: Colors.redAccent),
                    label: Text(l10n.kirpBitisSil, style: TextStyle(color: Colors.redAccent)),
                    style:
                        TextButton.styleFrom(backgroundColor: Colors.white10),
                    onPressed: () {
                      if (_previewPosition.inMilliseconds > _activeCutStart!) {
                        setState(() {
                          _cuts.add({
                            'start': _activeCutStart!,
                            'end': _previewPosition.inMilliseconds
                          });
                          _activeCutStart = null;
                        });
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(l10n.bitisZamaniBaslangictanIleri)));
                      }
                    },
                  ),
                  const SizedBox(width: 16),
                  TextButton(
                    child: Text(l10n.cancel, style: TextStyle(color: Colors.white70)),
                    onPressed: () => setState(() => _activeCutStart = null),
                  )
                ],
              )
          ],
        )
      ],
    );
  }

  String _formatMs(int ms) {
    final d = Duration(milliseconds: ms);
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return "$m:$s";
  }
}
