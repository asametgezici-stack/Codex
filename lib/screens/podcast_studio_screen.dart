import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';
import 'package:just_audio/just_audio.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:file_picker/file_picker.dart';
import '../services/podcast_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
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
  int _playbackSeconds = 0;
  Timer? _timer;
  StreamSubscription<Duration>? _positionSub;
  StreamSubscription<PlayerState>? _playerStateSub;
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
  final ValueNotifier<List<double>> _waveformNotifier =
      ValueNotifier<List<double>>(List.filled(50, 0.05));
  final ValueNotifier<double> _amplitudeNotifier = ValueNotifier<double>(0.0);
  Timer? _waveformTimer;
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

    // Listen to audio player position without overwriting total recording duration
    _positionSub = _audioPlayer.positionStream.listen((position) {
      if (!mounted) return;
      if (_studioState == StudioState.reviewing) {
        setState(() {
          _playbackSeconds = position.inSeconds;
        });
      }
    });

    // Listen to playback state to handle completion
    _playerStateSub = _audioPlayer.playerStateStream.listen((state) {
      if (state.processingState == ProcessingState.completed) {
        _audioPlayer.stop();
        _audioPlayer.seek(Duration.zero);
        if (mounted && _studioState == StudioState.reviewing) {
          setState(() {
            _playbackSeconds = 0;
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
    _positionSub?.cancel();
    _playerStateSub?.cancel();
    _audioRecorder.dispose();
    _audioPlayer.dispose();
    _scriptController.dispose();
    _titleController.dispose();
    _pulseController.dispose();
    _waveformNotifier.dispose();
    _amplitudeNotifier.dispose();
    super.dispose();
  }

  // --- Recording Logic ---

  Future<void> _startRecording() async {
    final l10n = AppLocalizations.of(context)!;
    final status = await Permission.microphone.request();
    if (status != PermissionStatus.granted) {
      if (mounted)
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content:
                Text(l10n.micPermissionRequired)));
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
      _playbackSeconds = 0;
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

        // Update only ValueNotifiers instead of calling setState every 50ms
        _amplitudeNotifier.value = amplitude;
        final current = List<double>.from(_waveformNotifier.value);
        for (int i = 0; i < current.length - 1; i++) {
          current[i] = current[i + 1];
        }
        current[current.length - 1] = amplitude;
        _waveformNotifier.value = current;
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
        SnackBar(content: Text('${l10n.oynatmaHatasiE}: $e')),
      );
    }
  }

  void _resetStudio() {
    _audioPlayer.stop();
    setState(() {
      _studioState = StudioState.idle;
      _recordingSeconds = 0;
      _playbackSeconds = 0;
      _recordedFilePath = null;
      _processedFilePath = null;
      _markers.clear();
      _waveformNotifier.value = List.filled(50, 0.05);
      _amplitudeNotifier.value = 0.0;
      _originalFilePath = null;
      _currentPitch = 1.0;
      _currentSpeed = 1.0;
    });
  }

  Future<void> _pickAudioFile() async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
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
        if (!mounted) return;

        setState(() {
          _recordedFilePath = path;
          _originalFilePath = path; // Set original
          _recordingSeconds = duration?.inSeconds ?? 0;
          _playbackSeconds = 0;
          _studioState = StudioState.reviewing;
        });

        messenger.showSnackBar(
          SnackBar(content: Text(l10n.sesDosyasiBasariylaYuklendi)),
        );
      }
    } catch (e) {
      debugPrint("Error picking audio file: $e");
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(
            content: Text('${l10n.sesDosyasiSecilirkenHata}: $e'),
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
        final t = context.folio;
        showDialog(
            context: context,
            barrierDismissible: false,
            builder: (c) => AlertDialog(
                  backgroundColor: t.surfaceCard,
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.outerRadius),
                    side: BorderSide(
                      color: t.borderSubtle,
                      width: FolioMetrics.hairline,
                    ),
                  ),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: t.statusSuccess.withValues(alpha: 0.14),
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.midRadius),
                          border: Border.all(
                            color: t.statusSuccess.withValues(alpha: 0.35),
                            width: FolioMetrics.hairline,
                          ),
                        ),
                        child: Icon(Icons.check_rounded,
                            color: t.statusSuccess, size: 42),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        l10n.uploadSuccess,
                        style: FolioTypography.display(
                          color: t.inkPrimary,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l10n.narrationBasariylaYuklendi,
                        style: FolioTypography.body(
                          color: t.inkSecondary,
                          fontSize: 13.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  actions: [
                    FolioTactileButton(
                      label: l10n.ok,
                      variant: FolioButtonVariant.primaryCoral,
                      expanded: true,
                      onPressed: () {
                        Navigator.pop(c);
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ));
      }
    } catch (e) {
      if (mounted) {
          final l10n = AppLocalizations.of(context)!;
        setState(() => _studioState = StudioState.reviewing);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(l10n.uploadFailed(e.toString())),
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
    final t = context.folio;
    if (_studioState == StudioState.editing) {
      setState(() => _studioState = StudioState.reviewing);
      return false;
    }

    final bool hasRecording = _recordedFilePath != null;
    final bool isRecording = _studioState == StudioState.recording;
    final bool isPaused = _studioState == StudioState.paused;

    if (!hasRecording && !isRecording && !isPaused) {
      return true;
    }

    final shouldPop = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        title: Text(
          l10n.studyodanCik,
          style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
        ),
        content: Text(
          l10n.cikarsanizKaydinizSilinecekEmin,
          style: FolioTypography.body(color: t.inkSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(
              l10n.cancel,
              style: FolioTypography.body(color: t.inkMuted),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(
              l10n.cikVeSil,
              style: FolioTypography.body(
                color: t.statusDanger,
                fontWeight: FontWeight.w700,
              ),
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
    final t = context.folio;
    final bool isRecording = _studioState == StudioState.recording;
    final Color accentColor = isRecording ? t.statusDanger : t.signalCoral;

    Widget content;
    if (_studioState == StudioState.editing && _recordedFilePath != null) {
      content = Scaffold(
        backgroundColor: t.bgCanvas,
        body: SafeArea(
          child: Column(
            children: [
              _buildHeader(context),
              Expanded(
                child: AudioEditorPanel(
                  audioPath: _originalFilePath ?? _recordedFilePath!,
                  audioDuration: Duration(seconds: _recordingSeconds),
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
                  onSettingsChanged: (pitch, speed, volume, bass, mid, treble,
                      nr, vc, rev, revLvl) {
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
                    _audioPlayer.setPitch(pitch);
                    _audioPlayer.setSpeed(speed);
                    _audioPlayer.setVolume(volume);
                  },
                  onProcessed: (newPath) {
                    setState(() {
                      _recordedFilePath = newPath;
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
        backgroundColor: t.bgCanvas,
        body: Stack(
          children: [
            SafeArea(
              child: Column(
                children: [
                  _buildHeader(context),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: _buildMainContentArea(),
                    ),
                  ),
                  const SizedBox(height: 150),
                ],
              ),
            ),
            Positioned(
              bottom: 18,
              left: 16,
              right: 16,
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

  Widget _buildHeader(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        border: Border(
          bottom: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
      ),
      child: Row(
        children: [
          FolioIconButton(
            icon: Icons.arrow_back_rounded,
            size: 40,
            onPressed: () => Navigator.maybePop(context),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.podcastAudioStudioHeader,
                  style: FolioTypography.mono(
                    fontSize: 9.5,
                    color: _studioState == StudioState.recording
                        ? t.statusDanger
                        : t.signalCoral,
                  ),
                ),
                TextField(
                  controller: _titleController,
                  style: FolioTypography.display(
                    color: t.inkPrimary,
                    fontSize: 17,
                  ),
                  decoration: InputDecoration(
                    hintText: l10n.bolumBasligi,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                    hintStyle: TextStyle(color: t.inkMuted),
                    border: InputBorder.none,
                  ),
                ),
              ],
            ),
          ),
          if (_studioState == StudioState.reviewing) ...[
            const SizedBox(width: 10),
            FolioTactileButton(
              label: l10n.publish,
              leadingIcon: Icons.cloud_upload_outlined,
              variant: FolioButtonVariant.primaryCoral,
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              onPressed: _saveRecording,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMainContentArea() {
    final t = context.folio;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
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
                  margin: const EdgeInsets.symmetric(horizontal: 32),
                  color: t.signalCoral.withValues(alpha: 0.45),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildFloatingStudioDeck(Color accent) {
    final t = context.folio;
    return FolioBentoCard(
      backgroundColor: t.contrastBlock,
      borderColor: t.contrastBlock,
      borderRadius: FolioMetrics.outerRadius,
      padding: const EdgeInsets.all(18),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildStudioDeckStatus(accent),
          const SizedBox(height: 18),
          _buildStudioDeckControls(),
        ],
      ),
    );
  }

  Widget _buildStudioDeckStatus(Color accent) {
    final t = context.folio;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: accent.withValues(alpha: 0.18),
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius - 2),
            border: Border.all(
              color: accent.withValues(alpha: 0.4),
              width: FolioMetrics.hairline,
            ),
          ),
          child: StreamBuilder<Duration>(
            stream: _audioPlayer.positionStream,
            builder: (context, snapshot) {
              final position = snapshot.data ?? Duration.zero;
              final displaySeconds = _studioState == StudioState.reviewing
                  ? (_audioPlayer.playing || _playbackSeconds > 0
                      ? position.inSeconds
                      : _recordingSeconds)
                  : _recordingSeconds;
              final timeText = _studioState == StudioState.reviewing &&
                      _recordingSeconds > 0 &&
                      (_audioPlayer.playing || _playbackSeconds > 0)
                  ? '${_formatTime(displaySeconds)} / ${_formatTime(_recordingSeconds)}'
                  : _formatTime(displaySeconds);
              return Row(
                children: [
                  Icon(
                    _studioState == StudioState.recording
                        ? Icons.radio_button_checked
                        : Icons.timer_outlined,
                    size: 16,
                    color: accent,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    timeText,
                    style: FolioTypography.mono(
                      color: t.contrastInk,
                      fontSize: 15,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        if (_studioState == StudioState.recording)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ValueListenableBuilder<List<double>>(
                valueListenable: _waveformNotifier,
                builder: (context, amplitudes, _) => RecordingWaveform(
                  amplitudes: amplitudes,
                  isRecording: true,
                  activeColor: accent,
                ),
              ),
            ),
          )
        else
          const Spacer(),
        _buildDeckActionBtn(Icons.speed, () => _showSpeedControl()),
      ],
    );
  }

  Widget _buildDeckActionBtn(IconData icon, VoidCallback onTap) {
    final t = context.folio;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: t.contrastInk.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(FolioMetrics.innerRadius + 4),
          border: Border.all(
            color: t.contrastInk.withValues(alpha: 0.2),
            width: FolioMetrics.hairline,
          ),
        ),
        child: Icon(icon, color: t.contrastInk, size: 19),
      ),
    );
  }

  void _showSpeedControl() {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final t = context.folio;
        return StatefulBuilder(
          builder: (context, setModalState) => Container(
            padding: const EdgeInsets.fromLTRB(22, 14, 22, 26),
            decoration: BoxDecoration(
              color: t.surfaceCard,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(FolioMetrics.outerRadius),
              ),
              border: Border.all(
                color: t.borderSubtle,
                width: FolioMetrics.hairline,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: t.inkMuted.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.okumaHizi,
                  style: FolioTypography.display(
                    color: t.inkPrimary,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Icon(Icons.slow_motion_video, color: t.inkMuted),
                    Expanded(
                      child: SliderTheme(
                        data: SliderThemeData(
                          activeTrackColor: t.signalCoral,
                          inactiveTrackColor: t.borderSubtle,
                          thumbColor: t.signalCoral,
                        ),
                        child: Slider(
                          value: _scrollSpeed,
                          min: 0.1,
                          max: 5.0,
                          divisions: 50,
                          onChanged: (val) {
                            setState(() => _scrollSpeed = val);
                            setModalState(() {});
                          },
                        ),
                      ),
                    ),
                    Icon(Icons.speed, color: t.inkMuted),
                  ],
                ),
                FolioMonoBadge(
                  label: "${_scrollSpeed.toStringAsFixed(1)}x",
                  backgroundColor: t.signalCoral.withValues(alpha: 0.12),
                  textColor: t.signalCoral,
                  borderColor: t.signalCoral.withValues(alpha: 0.3),
                  fontSize: 12,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCircleBtn(IconData icon, Color bg, Color fg, VoidCallback onTap,
      {double size = 56}) {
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
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          border: Border.all(
            color: fg.withValues(alpha: 0.25),
            width: FolioMetrics.hairline,
          ),
        ),
        child: Icon(icon, color: fg, size: size * 0.48),
      ),
    );
  }

  Widget _buildStudioDeckControls() {
    final t = context.folio;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        if (_studioState == StudioState.idle) ...[
          _buildCircleBtn(
            Icons.audio_file_outlined,
            t.contrastInk.withValues(alpha: 0.1),
            t.signalCoral,
            _pickAudioFile,
            size: 52,
          ),
          _buildMainStudioBtn(),
          const SizedBox(width: 52),
        ] else if (_studioState == StudioState.recording ||
            _studioState == StudioState.paused) ...[
          _buildCircleBtn(
            Icons.stop_rounded,
            t.statusDanger.withValues(alpha: 0.18),
            t.statusDanger,
            _stopRecording,
            size: 52,
          ),
          _buildMainStudioBtn(),
          _buildCircleBtn(
            Icons.bookmark_add_outlined,
            t.contrastInk.withValues(alpha: 0.12),
            t.contrastInk,
            _addMarker,
            size: 52,
          ),
        ] else if (_studioState == StudioState.reviewing) ...[
          _buildCircleBtn(
            Icons.replay_rounded,
            t.contrastInk.withValues(alpha: 0.1),
            t.contrastInk,
            _resetStudio,
            size: 48,
          ),
          _buildActionBtn(
              l10n.edit, Icons.tune, t.signalCoral, _openAudioEditor),
          StreamBuilder<PlayerState>(
            stream: _audioPlayer.playerStateStream,
            builder: (context, snapshot) {
              final playerState = snapshot.data;
              final playing = playerState?.playing ?? false;
              return _buildActionBtn(
                  playing ? l10n.podcastPauseAction : l10n.previewAction,
                  playing ? Icons.pause_rounded : Icons.play_arrow_rounded,
                  t.petrolTeal,
                  _playPreview);
            },
          ),
          _buildCircleBtn(
            Icons.check_rounded,
            t.statusSuccess,
            Colors.white,
            _saveRecording,
            size: 48,
          ),
        ],
      ],
    );
  }

  Widget _buildMainStudioBtn() {
    final t = context.folio;
    final bool isRecording = _studioState == StudioState.recording;
    final btnColor = isRecording ? t.statusDanger : t.signalCoral;
    return GestureDetector(
      onTap: () {
        HapticFeedback.heavyImpact();
        if (_studioState == StudioState.idle ||
            _studioState == StudioState.paused) {
          if (_studioState == StudioState.paused) {
            _resumeRecording();
          } else {
            _startRecording();
          }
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
              child: ValueListenableBuilder<double>(
                valueListenable: _amplitudeNotifier,
                builder: (context, amp, _) => CustomPaint(
                  size: const Size(180, 180),
                  painter: _VoiceWaveformPainter(
                    amplitude: amp,
                    color: t.statusDanger,
                  ),
                ),
              ),
            ),
          AnimatedBuilder(
            animation: _pulseController,
            builder: (context, child) {
              return Container(
                width: 74,
                height: 74,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: btnColor,
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.35),
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: btnColor
                          .withValues(alpha: 0.32 * _pulseController.value),
                      blurRadius: 12 + (8 * _pulseController.value),
                      spreadRadius: 1 + (3 * _pulseController.value),
                    ),
                  ],
                ),
                child: Icon(
                  isRecording ? Icons.pause_rounded : Icons.mic_rounded,
                  color: Colors.white,
                  size: 32,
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
    final t = context.folio;
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
              border: Border.all(
                color: color.withValues(alpha: 0.35),
                width: FolioMetrics.hairline,
              ),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(height: 4),
          Text(
            label.toUpperCase(),
            style: FolioTypography.mono(
              color: t.contrastInk.withValues(alpha: 0.85),
              fontSize: 9.5,
            ),
          ),
        ],
      ),
    );
  }
}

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

