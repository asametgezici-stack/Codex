import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';
import 'package:just_audio/just_audio.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:file_picker/file_picker.dart';
import '../services/podcast_service.dart';
import '../widgets/podcast/script_editor_panel.dart';
import '../widgets/podcast/audio_editor_panel.dart';
import '../widgets/podcast/vu_meter.dart'; // Bu widget'ın var olduğunu varsayıyorum
import 'package:firebase_auth/firebase_auth.dart';

enum StudioState { idle, recording, paused, reviewing, editing, processing }

/// Professional Podcast Studio Screen
/// Enhanced with script editor, audio editing, and premium UI
class PodcastStudioScreen extends StatefulWidget {
  final String storyId;
  final String chapterId;
  final String chapterTitle;
  final String chapterContent;

  const PodcastStudioScreen({
    super.key,
    required this.storyId,
    required this.chapterId,
    required this.chapterTitle,
    required this.chapterContent,
  });

  @override
  State<PodcastStudioScreen> createState() => _PodcastStudioScreenState();
}

class _PodcastStudioScreenState extends State<PodcastStudioScreen>
    with TickerProviderStateMixin {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  final PodcastService _podcastService = PodcastService();
  final AudioRecorder _audioRecorder = AudioRecorder();
  final AudioPlayer _audioPlayer = AudioPlayer();

  StudioState _studioState = StudioState.idle;
  int _recordingSeconds = 0;
  Timer? _timer;
  String? _recordedFilePath;
  String? _originalFilePath;
  String? _processedFilePath;

  // Audio Settings Persistence
  double _currentPitch = 1.0;
  double _currentSpeed = 1.0;
  double _currentVolume = 1.0;
  double _currentBass = 0.0;
  double _currentMid = 0.0;
  double _currentTreble = 0.0;
  bool _currentNoiseReduction = false;
  bool _currentVoiceClarity = false;
  bool _currentReverb = false;
  double _currentReverbLevel = 0.3;

  // Script editor
  final GlobalKey<ScriptEditorPanelState> _scriptEditorKey = GlobalKey();
  final ScrollController _scriptController = ScrollController();
  late TextEditingController _titleController;
  bool _autoScroll = true;
  Timer? _autoScrollTimer;

  // Visualizer
  final List<double> _waveformData = List.filled(50, 0.05);
  Timer? _waveformTimer;
  double _currentAmplitude = 0.0;
  double _scrollSpeed = 1.0;

  // Markers
  final List<_RecordingMarker> _markers = [];

  // Animation
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.chapterTitle);
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    // Listen to audio player position
    _audioPlayer.positionStream.listen((position) {
      if (_studioState == StudioState.reviewing) {
        setState(() {
          _recordingSeconds = position.inSeconds;
        });
      }
    });

    // Listen to playback state to handle completion
    _audioPlayer.playerStateStream.listen((state) {
      if (state.processingState == ProcessingState.completed) {
        _audioPlayer.stop();
        _audioPlayer.seek(Duration.zero);
        if (_studioState == StudioState.reviewing) {
          setState(() {
            _recordingSeconds = 0;
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _autoScrollTimer?.cancel();
    _waveformTimer?.cancel();
    _audioRecorder.dispose();
    _audioPlayer.dispose();
    _scriptController.dispose();
    _titleController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  // --- Recording Logic ---

  Future<void> _startRecording() async {
    final l10n = AppLocalizations.of(context)!;
    final status = await Permission.microphone.request();
    if (status != PermissionStatus.granted) {
        final l10n = AppLocalizations.of(context)!;
      if (mounted)
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content:
                Text(l10n.micPermissionRequired ?? "Mikrofon izni gerekli")));
      return;
    }

    final dir = await getApplicationDocumentsDirectory();
    final fileName = 'recording_${DateTime.now().millisecondsSinceEpoch}.m4a';
    final path = '${dir.path}/$fileName';

    await _audioRecorder.start(const RecordConfig(), path: path);

    // Switch to reading tab if recording
    _scriptEditorKey.currentState?.switchToReadingTab();

    // Reset scroll to top for teleprompter
    if (_scriptController.hasClients) {
      _scriptController.jumpTo(0);
    }

    setState(() {
      _studioState = StudioState.recording;
      _autoScroll = true;
      _recordingSeconds = 0;
      _markers.clear();
      _originalFilePath = null;
      _processedFilePath = null;
      _currentPitch = 1.0;
      _currentSpeed = 1.0;
       // Reset other settings to defaults if needed
    });

    _startTimer();
    _startWaveformSimulation();
    if (_autoScroll) _startAutoScroll();
  }

  Future<void> _stopRecording() async {
    final path = await _audioRecorder.stop();
    _timer?.cancel();
    _waveformTimer?.cancel();
    _autoScrollTimer?.cancel();

    setState(() {
      _studioState = StudioState.reviewing;
      _recordedFilePath = path;
      _originalFilePath = path; // Set original
    });
  }

  Future<void> _pauseRecording() async {
    await _audioRecorder.pause();
    _timer?.cancel();
    _waveformTimer?.cancel();
    _autoScrollTimer?.cancel();
    setState(() => _studioState = StudioState.paused);
  }

  Future<void> _resumeRecording() async {
    await _audioRecorder.resume();
    setState(() => _studioState = StudioState.recording);
    _startTimer();
    _startWaveformSimulation();
    if (_autoScroll) _startAutoScroll();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) setState(() => _recordingSeconds++);
      if (_recordingSeconds >= 1800) _stopRecording(); // 30 min limit
    });
  }

  void _startWaveformSimulation() {
    _waveformTimer =
        Timer.periodic(const Duration(milliseconds: 50), (timer) async {
      if (mounted) {
        double amplitude = 0.05 + math.Random().nextDouble() * 0.5;

        // Try to get real amplitude
        try {
          final amp = await _audioRecorder.getAmplitude();
          // Convert dB to normalized value (roughly -60 to 0 dB -> 0 to 1)
          amplitude = ((amp.current + 60) / 60).clamp(0.05, 1.0);
        } catch (_) {}

        setState(() {
          _currentAmplitude = amplitude;
          for (int i = 0; i < _waveformData.length - 1; i++) {
            _waveformData[i] = _waveformData[i + 1];
          }
          _waveformData[_waveformData.length - 1] = amplitude;
        });
      }
    });
  }

  void _startAutoScroll() {
    _autoScrollTimer?.cancel(); // Cancel existing timer
    _autoScrollTimer =
        Timer.periodic(const Duration(milliseconds: 50), (timer) {
      if (_scriptController.hasClients &&
          _scriptController.offset <
              _scriptController.position.maxScrollExtent) {
        _scriptController
            .jumpTo(_scriptController.offset + (0.8 * _scrollSpeed));
      }
    });
  }

  void _addMarker() {
      final l10n = AppLocalizations.of(context)!;
    HapticFeedback.heavyImpact();
    setState(() {
        final l10n = AppLocalizations.of(context)!;
      _markers.add(_RecordingMarker(
        time: Duration(seconds: _recordingSeconds),
        label: l10n.markerIndex(_markers.length + 1),
      ));
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.markerEklendiformattimerecordingseconds(_formatTime(_recordingSeconds))),
        duration: const Duration(seconds: 1),
        backgroundColor: Colors.orangeAccent,
      ),
    );
  }

  Future<void> _playPreview() async {
      final l10n = AppLocalizations.of(context)!;
    try {
      if (_audioPlayer.playing) {
        await _audioPlayer.pause();
        return;
      }

      final String? path = _processedFilePath ?? _recordedFilePath;
      if (path == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.oynatilacakDosyaBulunamadi)),
        );
        return;
      }

      // Load if not loaded or if path changed
      // Not: Just Audio'da setFilePath her zaman duration dönmeyebilir, await ekledim.
      if (_audioPlayer.processingState == ProcessingState.idle ||
          _audioPlayer.audioSource == null) {
        await _audioPlayer.setFilePath(path);
      }
      await _audioPlayer.play();
    } catch (e) {
      debugPrint("Preview Error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.oynatmaHatasiE)),
      );
    }
  }

  void _resetStudio() {
    _audioPlayer.stop();
    setState(() {
      _studioState = StudioState.idle;
      _recordingSeconds = 0;
      _recordedFilePath = null;
      _processedFilePath = null;
      _markers.clear();
      _waveformData.fillRange(0, _waveformData.length, 0.05);
      _originalFilePath = null;
      _currentPitch = 1.0;
      _currentSpeed = 1.0;
    });
  }

  Future<void> _pickAudioFile() async {
      final l10n = AppLocalizations.of(context)!;
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.audio,
        allowMultiple: false,
      );

      if (result != null && result.files.single.path != null) {
        final path = result.files.single.path!;

        // Use a temporary player to get duration
        final player = AudioPlayer();
        final duration = await player.setFilePath(path);
        await player.dispose();

        setState(() {
          _recordedFilePath = path;
          _originalFilePath = path; // Set original
          _recordingSeconds = duration?.inSeconds ?? 0;
          _studioState = StudioState.reviewing;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.sesDosyasiBasariylaYuklendi)),
        );
      }
    } catch (e) {
      debugPrint("Error picking audio file: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(l10n.sesDosyasiSecilirkenHata),
            backgroundColor: Colors.red),
      );
    }
  }

  void _openAudioEditor() {
    setState(() => _studioState = StudioState.editing);
  }

  // --- SAVE LOGIC ---
  // İki tane _saveRecording vardı, en kapsamlı olanı (Dialog pencereli olanı) ana metod yaptım.
  Future<void> _saveRecording() async {
    if (_recordedFilePath == null && _processedFilePath == null) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() => _studioState = StudioState.processing);

    try {
      final user = FirebaseAuth.instance.currentUser;
      final narratorName = user?.displayName ?? "Anonim";
      final audioPath = _processedFilePath ?? _recordedFilePath!;

      // Get timestamps from script editor
      // final timestamps = _scriptEditorKey.currentState?.getTimestamps() ?? [];

      await _podcastService.createNarration(
        storyId: widget.storyId,
        chapterId: widget.chapterId,
        audioPath: audioPath,
        duration: _recordingSeconds,
        narratorName: narratorName,
        chapterTitle: _titleController.text.trim(),
      );

      if (mounted) {
          final l10n = AppLocalizations.of(context)!;
        showDialog(
            context: context,
            barrierDismissible: false,
            builder: (c) => AlertDialog(
                  backgroundColor: const Color(0xFF1E1E1E),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [Colors.greenAccent, Colors.green],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: const Icon(Icons.check,
                            color: Colors.white, size: 48),
                      ),
                      const SizedBox(height: 20),
                      Text(l10n.uploadSuccess ?? "Başarılı",
                          style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text(l10n.narrationBasariylaYuklendi, style: GoogleFonts.poppins(
                            color: Colors.white54, fontSize: 14),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  actions: [
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(c);
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.greenAccent,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        child: Text(l10n.ok ?? "Tamam",
                            style:
                                const TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    )
                  ],
                ));
      }
    } catch (e) {
      if (mounted) {
          final l10n = AppLocalizations.of(context)!;
        setState(() => _studioState = StudioState.reviewing);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text("${l10n.uploadFailed}: $e"),
              backgroundColor: Colors.red),
        );
      }
    }
  }

  String _formatTime(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  // --- Navigation & Exit Logic ---

  Future<bool> _onWillPop() async {
      final l10n = AppLocalizations.of(context)!;
    // If editing, go back to reviewing logic is handled better by keeping the state
    if (_studioState == StudioState.editing) {
      setState(() => _studioState = StudioState.reviewing);
      return false;
    }

    // Check if we have any active session data
    final bool hasRecording = _recordedFilePath != null;
    final bool isRecording = _studioState == StudioState.recording;
    final bool isPaused = _studioState == StudioState.paused;

    // If nothing to lose, allow exit
    if (!hasRecording && !isRecording && !isPaused) {
      return true;
    }

    // Show confirmation dialog
    final shouldPop = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(l10n.studyodanCik, style: GoogleFonts.poppins(
              color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: Text(l10n.cikarsanizKaydinizSilinecekEmin, style: GoogleFonts.poppins(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel, style: GoogleFonts.poppins(color: Colors.white54),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.cikVeSil, style: GoogleFonts.poppins(
                  color: Colors.redAccent, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );

    return shouldPop ?? false;
  }

  // --- UI ---

  @override
  Widget build(BuildContext context) {
    final bool isRecording = _studioState == StudioState.recording;
    final Color accentColor =
        isRecording ? Colors.redAccent : Colors.orangeAccent;

    // Show audio editor in editing state
    Widget content;
    if (_studioState == StudioState.editing && _recordedFilePath != null) {
      content = Scaffold(
        backgroundColor: const Color(0xFF0D0D12),
        body: SafeArea(
          child: Column(
            children: [
              _buildHeader(context),
              Expanded(
                child: AudioEditorPanel(
                  audioPath: _originalFilePath ?? _recordedFilePath!, // Always edit original if possible
                  audioDuration: Duration(seconds: _recordingSeconds),
                  // Initial Values
                  initialPitch: _currentPitch,
                  initialSpeed: _currentSpeed,
                  initialVolume: _currentVolume,
                  initialBass: _currentBass,
                  initialMid: _currentMid,
                  initialTreble: _currentTreble,
                  initialNoiseReduction: _currentNoiseReduction,
                  initialVoiceClarity: _currentVoiceClarity,
                  initialReverb: _currentReverb,
                  initialReverbLevel: _currentReverbLevel,
                  
                  onSettingsChanged: (pitch, speed, volume, bass, mid, treble, nr, vc, rev, revLvl) {
                    setState(() {
                      _currentPitch = pitch;
                      _currentSpeed = speed;
                      _currentVolume = volume;
                      _currentBass = bass;
                      _currentMid = mid;
                      _currentTreble = treble;
                      _currentNoiseReduction = nr;
                      _currentVoiceClarity = vc;
                      _currentReverb = rev;
                      _currentReverbLevel = revLvl;
                    });
                    
                    // Live Preview for supported props
                    _audioPlayer.setPitch(pitch);
                    _audioPlayer.setSpeed(speed);
                    _audioPlayer.setVolume(volume);
                  },
                  onProcessed: (newPath) {
                    setState(() {
                      _recordedFilePath = newPath; // Update current playback file
                      _processedFilePath = newPath;
                      _studioState = StudioState.reviewing;
                    });
                  },
                  onCancel: () =>
                      setState(() => _studioState = StudioState.reviewing),
                ),
              ),
            ],
          ),
        ),
      );
    } else {
      content = Scaffold(
        backgroundColor: const Color(0xFF0D0D12),
        body: Stack(
          children: [
            // Background mesh/gradient effects
            _buildBackgroundEffects(accentColor),

            SafeArea(
              child: Column(
                children: [
                  // Minimal Header
                  _buildHeader(context),

                  // Main Content (Script / Preview)
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 400),
                      child: _buildMainContentArea(),
                    ),
                  ),

                  // Bottom Spacing for Floating Deck
                  const SizedBox(height: 120),
                ],
              ),
            ),

            // Floating Studio Deck
            Positioned(
              bottom: 24,
              left: 20,
              right: 20,
              child: _buildFloatingStudioDeck(accentColor),
            ),
          ],
        ),
      );
    }

    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = kIsWeb || screenWidth >= 900;

    final studioWidget = isDesktop
        ? Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1060),
              child: content,
            ),
          )
        : content;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final shouldPop = await _onWillPop();
        if (shouldPop && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: studioWidget,
    );
  }

  Widget _buildBackgroundEffects(Color accent) {
    return Stack(
      children: [
        Positioned(
          top: -100,
          right: -100,
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: accent.withValues(alpha: 0.05),
            ),
          ),
        ),
        Positioned(
          bottom: -50,
          left: -50,
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: accent.withValues(alpha: 0.08),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new,
                color: Colors.white70, size: 20),
            onPressed: () => Navigator.maybePop(context),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: _titleController,
              style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600),
              decoration: InputDecoration(hintText: l10n.bolumBasligi,
                hintStyle: TextStyle(color: Colors.white24),
                border: InputBorder.none,
              ),
            ),
          ),
          if (_studioState == StudioState.reviewing)
            TextButton.icon(
              onPressed: _saveRecording,
              icon: const Icon(Icons.cloud_upload_outlined,
                  color: Colors.greenAccent),
              label: Text(l10n.publish, style: GoogleFonts.poppins(
                      color: Colors.greenAccent, fontWeight: FontWeight.w600)),
              style: TextButton.styleFrom(
                  backgroundColor: Colors.greenAccent.withValues(alpha: 0.1),
                  padding: const EdgeInsets.symmetric(horizontal: 16)),
            ),
        ],
      ),
    );
  }

  Widget _buildMainContentArea() {
    // (Editing state handled in build method)

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Stack(
        children: [
          ScriptEditorPanel(
            key: _scriptEditorKey,
            initialContent: widget.chapterContent,
            isRecording: _studioState == StudioState.recording,
            recordingSeconds: _recordingSeconds,
            scrollController: _scriptController,
            autoScroll: _autoScroll,
            onTextChanged: (_) {},
            onTimestampAdded: (index, timestamp) {},
          ),
          if (_studioState == StudioState.recording && _autoScroll)
            IgnorePointer(
              child: Center(
                child: Container(
                  height: 2,
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric(horizontal: 40),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.orangeAccent.withValues(alpha: 0),
                        Colors.orangeAccent.withValues(alpha: 0.5),
                        Colors.orangeAccent.withValues(alpha: 0),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildFloatingStudioDeck(Color accent) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(32),
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(32),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildStudioDeckStatus(accent),
              const SizedBox(height: 20),
              _buildStudioDeckControls(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStudioDeckStatus(Color accent) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Time Indicator
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: accent.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: StreamBuilder<Duration>(
            stream: _audioPlayer.positionStream,
            builder: (context, snapshot) {
              final position = snapshot.data ?? Duration.zero;
              final displaySeconds = _studioState == StudioState.reviewing
                  ? position.inSeconds
                  : _recordingSeconds;
              return Row(
                children: [
                  Icon(
                      _studioState == StudioState.recording
                          ? Icons.radio_button_checked
                          : Icons.timer_outlined,
                      size: 16,
                      color: accent),
                  const SizedBox(width: 8),
                  Text(
                    _formatTime(displaySeconds),
                    style: GoogleFonts.robotoMono(
                        color: accent,
                        fontWeight: FontWeight.bold,
                        fontSize: 16),
                  ),
                ],
              );
            },
          ),
        ),

        // VU Meter / Visualizer Placeholder
        if (_studioState == StudioState.recording)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              // RecordingWaveform widget'ının tanımlı olduğu varsayılıyor (vu_meter.dart içinde)
              child: RecordingWaveform(
                amplitudes: _waveformData,
                isRecording: true,
                activeColor: accent,
              ),
            ),
          )
        else
          const Spacer(),

        // Settings / Options
        Row(
          children: [
            _buildDeckActionBtn(Icons.speed, () => _showSpeedControl()),
            const SizedBox(width: 8),
            _buildDeckActionBtn(Icons.menu_open, () {
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.ayarlarYakindaEklenecek)));
            }),
          ],
        ),
      ],
    );
  }

  Widget _buildDeckActionBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.05),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white70, size: 20),
      ),
    );
  }

  void _showSpeedControl() {
      final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E1E24),
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l10n.okumaHizi, style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  const Icon(Icons.slow_motion_video, color: Colors.white54),
                  Expanded(
                    child: Slider(
                      value: _scrollSpeed,
                      min: 0.1,
                      max: 5.0,
                      divisions: 50,
                      activeColor: Colors.orangeAccent,
                      onChanged: (val) {
                        setState(() => _scrollSpeed = val);
                        setModalState(() {});
                      },
                    ),
                  ),
                  const Icon(Icons.speed, color: Colors.white54),
                ],
              ),
              Text(
                "${_scrollSpeed.toStringAsFixed(1)}x Hız",
                style: GoogleFonts.robotoMono(
                    color: Colors.orangeAccent, fontSize: 14),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCircleBtn(IconData icon, Color bg, Color fg, VoidCallback onTap,
      {double size = 60}) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: bg,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
                color: bg.withValues(alpha: 0.3), blurRadius: 8, spreadRadius: 1),
          ],
        ),
        child: Icon(icon, color: fg, size: size * 0.5),
      ),
    );
  }

  Widget _buildStudioDeckControls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        if (_studioState == StudioState.idle) ...[
          _buildCircleBtn(
              Icons.audio_file_outlined,
              Colors.orangeAccent.withValues(alpha: 0.1),
              Colors.orangeAccent,
              _pickAudioFile,
              size: 55),
          _buildMainStudioBtn(),
          const SizedBox(width: 55), // Mirror for balance
        ] else if (_studioState == StudioState.recording ||
            _studioState == StudioState.paused) ...[
          // Yarım kalan blok tamamlandı:
          _buildCircleBtn(Icons.stop, Colors.redAccent.withValues(alpha: 0.1),
              Colors.redAccent, _stopRecording,
              size: 55),
          _buildMainStudioBtn(),
          _buildCircleBtn(Icons.bookmark_add_outlined,
              Colors.white.withValues(alpha: 0.1), Colors.white, _addMarker,
              size: 55),
        ] else if (_studioState == StudioState.reviewing) ...[
          _buildCircleBtn(Icons.replay, Colors.white.withValues(alpha: 0.05),
              Colors.white70, _resetStudio,
              size: 50),
          _buildActionBtn(
              'Düzenle', Icons.tune, Colors.orangeAccent, _openAudioEditor),
          StreamBuilder<PlayerState>(
            stream: _audioPlayer.playerStateStream,
            builder: (context, snapshot) {
              final playerState = snapshot.data;
              final playing = playerState?.playing ?? false;
              return _buildActionBtn(
                  playing ? 'Duraklat' : 'Önizle',
                  playing ? Icons.pause : Icons.play_arrow,
                  Colors.blueAccent,
                  _playPreview);
            },
          ),
          _buildCircleBtn(
              Icons.check, Colors.greenAccent, Colors.black, _saveRecording,
              size: 50),
        ],
      ],
    );
  }

  Widget _buildMainStudioBtn() {
    final bool isRecording = _studioState == StudioState.recording;
    return GestureDetector(
      onTap: () {
        HapticFeedback.heavyImpact();
        if (_studioState == StudioState.idle ||
            _studioState == StudioState.paused) {
          if (_studioState == StudioState.paused)
            _resumeRecording();
          else
            _startRecording();
        } else {
          _pauseRecording();
        }
      },
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          if (isRecording)
            RepaintBoundary(
              child: CustomPaint(
                size: const Size(200, 200),
                painter: _VoiceWaveformPainter(
                  amplitude: _currentAmplitude,
                  color: Colors.redAccent,
                ),
              ),
            ),
          AnimatedBuilder(
            animation: _pulseController,
            builder: (context, child) {
              return Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: isRecording
                        ? [Colors.redAccent, Colors.red]
                        : [Colors.orangeAccent, Colors.orange],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: (isRecording ? Colors.red : Colors.orangeAccent)
                          .withValues(alpha: 0.4 * _pulseController.value),
                      blurRadius: 15 + (10 * _pulseController.value),
                      spreadRadius: 2 + (4 * _pulseController.value),
                    ),
                  ],
                ),
                child: Icon(
                  isRecording ? Icons.pause : Icons.mic,
                  color: Colors.white,
                  size: 35,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildActionBtn(
      String label, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: color.withValues(alpha: 0.2)),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 4),
          Text(label,
              style: GoogleFonts.poppins(
                  color: color.withValues(alpha: 0.8),
                  fontSize: 10,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
} // Class kapandı

// Marker sınıfı
class _RecordingMarker {
  final Duration time;
  final String label;

  _RecordingMarker({required this.time, required this.label});
}

class _VoiceWaveformPainter extends CustomPainter {
  final double amplitude;
  final Color color;

  _VoiceWaveformPainter({required this.amplitude, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    if (amplitude < 0.01) return;

    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()
      ..color = color
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final double radius = 45.0; // Button radius + spacing
    const int count = 30; // Number of bars

    for (int i = 0; i < count; i++) {
      final double angle = (i * 2 * math.pi) / count;
      // Use index as seed for consistent randomness per bar
      final double randomScale = 0.5 + (math.Random(i).nextDouble() * 0.5);
      final double length = 5 + (amplitude * 50 * randomScale);

      final Offset start = Offset(
        center.dx + math.cos(angle) * radius,
        center.dy + math.sin(angle) * radius,
      );

      final Offset end = Offset(
        center.dx + math.cos(angle) * (radius + length),
        center.dy + math.sin(angle) * (radius + length),
      );

      paint.color = color.withValues(alpha: (0.3 + (amplitude * 0.7)).clamp(0.0, 1.0));
      canvas.drawLine(start, end, paint);
    }

    // Optional: Subtle outward rings
    final ringPaint = Paint()
      ..color = color.withValues(alpha: 0.05 + (0.1 * amplitude))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    canvas.drawCircle(center, radius + (amplitude * 30), ringPaint);
    canvas.drawCircle(center, radius + (amplitude * 50), ringPaint);
  }

  @override
  bool shouldRepaint(covariant _VoiceWaveformPainter oldDelegate) {
    return oldDelegate.amplitude != amplitude;
  }
}

