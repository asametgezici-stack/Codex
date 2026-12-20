import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';
import 'package:just_audio/just_audio.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/podcast_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/podcast/script_editor_panel.dart';
import '../widgets/podcast/audio_editor_panel.dart';
import '../widgets/podcast/vu_meter.dart';

enum StudioState { idle, recording, paused, reviewing, editing, processing }

/// Modern Codex Nocturnal Literary Audio Studio.
/// - Robust Android/iOS recording (AAC-LC 44.1kHz + legacy fallback)
/// - TRUE voice-reactive 60fps waveform + real dBFS VU meter & CLIP indicator
/// - External audio import (MP3/M4A/WAV/OGG) with full studio mastering & trim
/// - Fixed preview reload after mastering + saves edited script text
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
  Duration _playbackPosition = Duration.zero;
  Duration _playbackDuration = Duration.zero;

  Timer? _timer;
  StreamSubscription<Duration>? _positionSub;
  StreamSubscription<Duration?>? _durationSub;
  StreamSubscription<PlayerState>? _playerStateSub;

  String? _recordedFilePath;
  String? _originalFilePath;
  String? _processedFilePath;
  String? _loadedPreviewPath;
  bool _isImportedExternalFile = false;
  final List<String> _tempFilesToClean = [];

  // Audio Settings Persistence
  double _currentPitch = 1.0;
  double _currentSpeed = 1.0;
  double _currentVolume = 1.0;
  double _currentBass = 0.0;
  double _currentMid = 0.0;
  double _currentTreble = 0.0;
  bool _currentNoiseReduction = false;
  int _currentNoiseLevel = 0;
  bool _currentVoiceClarity = false;
  bool _currentLoudnessNormalize = true;
  bool _currentReverb = false;
  double _currentReverbLevel = 0.3;

  // Optional 3-2-1 Recording Countdown
  bool _countdownEnabled = false;
  int _countdownValue = 0;
  Timer? _countdownTimer;

  // Script & Teleprompter
  final GlobalKey<ScriptEditorPanelState> _scriptEditorKey = GlobalKey();
  final ScrollController _scriptController = ScrollController();
  late TextEditingController _titleController;
  late String _latestScriptText;
  bool _autoScroll = true;
  Timer? _autoScrollTimer;
  double _scrollSpeed = 1.0;

  // TRUE Real-Time Voice Meter & Waveform (normalized 0.0..1.0 + real dBFS)
  final ValueNotifier<List<double>> _waveformNotifier =
      ValueNotifier<List<double>>(List.filled(48, 0.03));
  final ValueNotifier<double> _dbNotifier = ValueNotifier<double>(-60.0);
  double _peakDb = -60.0;
  double _smoothedAmp = 0.03;
  Timer? _waveformTimer;

  // Markers
  final List<_RecordingMarker> _markers = [];

  // Animation
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.chapterTitle);
    _latestScriptText = widget.chapterContent;
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    )..repeat(reverse: true);

    _positionSub = _audioPlayer.positionStream.listen((position) {
      if (!mounted) return;
      if (_studioState == StudioState.reviewing) {
        setState(() {
          _playbackPosition = position;
          _playbackSeconds = position.inSeconds;
        });
      }
    });

    _durationSub = _audioPlayer.durationStream.listen((dur) {
      if (!mounted || dur == null) return;
      setState(() {
        _playbackDuration = dur;
        if (dur.inSeconds > 0 && _recordingSeconds == 0) {
          _recordingSeconds = dur.inSeconds;
        }
      });
    });

    _playerStateSub = _audioPlayer.playerStateStream.listen((state) {
      if (state.processingState == ProcessingState.completed) {
        _audioPlayer.stop();
        _audioPlayer.seek(Duration.zero);
        if (mounted && _studioState == StudioState.reviewing) {
          setState(() {
            _playbackSeconds = 0;
            _playbackPosition = Duration.zero;
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _countdownTimer?.cancel();
    _autoScrollTimer?.cancel();
    _waveformTimer?.cancel();
    _positionSub?.cancel();
    _durationSub?.cancel();
    _playerStateSub?.cancel();
    _audioRecorder.dispose();
    _audioPlayer.dispose();
    _scriptController.dispose();
    _titleController.dispose();
    _pulseController.dispose();
    _waveformNotifier.dispose();
    _dbNotifier.dispose();
    _cleanupTempFiles();
    super.dispose();
  }

  void _cleanupTempFiles() {
    if (kIsWeb) return;
    for (final p in _tempFilesToClean) {
      try {
        final f = File(p);
        if (f.existsSync()) f.deleteSync();
      } catch (_) {}
    }
    _tempFilesToClean.clear();
  }

  // --- Robust Recording Logic ---

  void _cancelCountdown() {
    _countdownTimer?.cancel();
    _countdownTimer = null;
    if (mounted && _countdownValue != 0) {
      setState(() => _countdownValue = 0);
    }
  }

  Future<void> _startRecordingWithOptionalCountdown() async {
    if (_countdownValue > 0) {
      _cancelCountdown();
      return;
    }
    if (!_countdownEnabled) {
      await _startRecording();
      return;
    }
    final l10n = AppLocalizations.of(context)!;
    final status = await Permission.microphone.request();
    if (status != PermissionStatus.granted) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.micPermissionRequired)),
        );
      }
      return;
    }
    if (!mounted) return;
    HapticFeedback.mediumImpact();
    setState(() => _countdownValue = 3);
    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_countdownValue > 1) {
        HapticFeedback.mediumImpact();
        setState(() => _countdownValue--);
      } else {
        timer.cancel();
        _countdownTimer = null;
        HapticFeedback.heavyImpact();
        setState(() => _countdownValue = 0);
        _startRecording(skipPermissionCheck: true);
      }
    });
  }

  Future<void> _startRecording({bool skipPermissionCheck = false}) async {
    final l10n = AppLocalizations.of(context)!;
    if (!skipPermissionCheck) {
      final status = await Permission.microphone.request();
      if (status != PermissionStatus.granted) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.micPermissionRequired)),
          );
        }
        return;
      }
    }

    try {
      await _audioPlayer.stop();
      _loadedPreviewPath = null;

      final dir = await getTemporaryDirectory();
      final fileName =
          'codex_studio_${DateTime.now().millisecondsSinceEpoch}.m4a';
      final path = '${dir.path}/$fileName';

      try {
        await _audioRecorder.start(
          const RecordConfig(
            encoder: AudioEncoder.aacLc,
            bitRate: 128000,
            sampleRate: 44100,
            numChannels: 1,
            androidConfig: AndroidRecordConfig(
              audioSource: AndroidAudioSource.mic,
            ),
          ),
          path: path,
        );
      } catch (_) {
        await _audioRecorder.start(
          const RecordConfig(
            encoder: AudioEncoder.aacLc,
            bitRate: 128000,
            sampleRate: 44100,
            numChannels: 1,
            androidConfig: AndroidRecordConfig(
              useLegacy: true,
              audioSource: AndroidAudioSource.mic,
            ),
          ),
          path: path,
        );
      }

      _tempFilesToClean.add(path);
      _scriptEditorKey.currentState?.switchToReadingTab();
      if (_scriptController.hasClients) {
        _scriptController.jumpTo(0);
      }

      setState(() {
        _studioState = StudioState.recording;
        _isImportedExternalFile = false;
        _autoScroll = true;
        _recordingSeconds = 0;
        _playbackSeconds = 0;
        _playbackPosition = Duration.zero;
        _markers.clear();
        _originalFilePath = null;
        _processedFilePath = null;
        _peakDb = -60.0;
        _smoothedAmp = 0.03;
        _waveformNotifier.value = List.filled(48, 0.03);
        _dbNotifier.value = -60.0;
      });

      _startTimer();
      _startRealWaveformMeter();
      if (_autoScroll) _startAutoScroll();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.audioSetupHatasiE(e.toString())),
            backgroundColor: context.folio.statusDanger,
          ),
        );
      }
    }
  }

  Future<void> _stopRecording() async {
    _timer?.cancel();
    _waveformTimer?.cancel();
    _autoScrollTimer?.cancel();

    String? path;
    try {
      path = await _audioRecorder.stop();
    } catch (_) {}

    if (!mounted) return;
    if (path == null || path.isEmpty) {
      setState(() => _studioState = StudioState.idle);
      return;
    }

    // Measure exact recorded duration
    int exactSec = _recordingSeconds;
    try {
      final dur = await _audioPlayer.setFilePath(path);
      _loadedPreviewPath = path;
      if (dur != null && dur.inSeconds > 0) {
        exactSec = dur.inSeconds;
        _playbackDuration = dur;
      }
    } catch (_) {}

    if (!mounted) return;
    setState(() {
      _studioState = StudioState.reviewing;
      _recordedFilePath = path;
      _originalFilePath = path;
      _processedFilePath = null;
      _recordingSeconds = exactSec;
      _playbackSeconds = 0;
      _playbackPosition = Duration.zero;
    });
  }

  Future<void> _pauseRecording() async {
    try {
      await _audioRecorder.pause();
    } catch (_) {}
    _timer?.cancel();
    _waveformTimer?.cancel();
    _autoScrollTimer?.cancel();
    if (mounted) setState(() => _studioState = StudioState.paused);
  }

  Future<void> _resumeRecording() async {
    try {
      await _audioRecorder.resume();
    } catch (_) {}
    if (mounted) setState(() => _studioState = StudioState.recording);
    _startTimer();
    _startRealWaveformMeter();
    if (_autoScroll) _startAutoScroll();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _recordingSeconds++);
      if (_recordingSeconds >= 1800) _stopRecording();
    });
  }

  /// TRUE real-time voice amplitude sampler — ZERO fake Random(), ZERO double normalization!
  void _startRealWaveformMeter() {
    _waveformTimer?.cancel();
    _waveformTimer =
        Timer.periodic(const Duration(milliseconds: 45), (_) async {
      if (!mounted || _studioState != StudioState.recording) return;
      try {
        final amp = await _audioRecorder.getAmplitude();
        final db = amp.current.isFinite ? amp.current.clamp(-60.0, 0.0) : -60.0;
        // Track peak hold with gentle decay
        if (db > _peakDb) {
          _peakDb = db;
        } else {
          _peakDb = (_peakDb - 0.65).clamp(-60.0, 0.0);
        }
        _dbNotifier.value = db;

        // Expressive perceptual curve (-52 dBFS silence -> 0.03, -4 dBFS loud -> 1.0)
        final rawNorm = ((db + 52.0) / 48.0).clamp(0.0, 1.0);
        // Fast attack, smooth release for natural studio waveform
        if (rawNorm > _smoothedAmp) {
          _smoothedAmp = _smoothedAmp * 0.25 + rawNorm * 0.75;
        } else {
          _smoothedAmp = _smoothedAmp * 0.65 + rawNorm * 0.35;
        }

        final nextBars = List<double>.from(_waveformNotifier.value);
        nextBars.removeAt(0);
        nextBars.add(_smoothedAmp.clamp(0.03, 1.0));
        _waveformNotifier.value = nextBars;
      } catch (_) {}
    });
  }

  void _startAutoScroll() {
    _autoScrollTimer?.cancel();
    _autoScrollTimer =
        Timer.periodic(const Duration(milliseconds: 50), (_) {
      if (_scriptController.hasClients &&
          _scriptController.offset <
              _scriptController.position.maxScrollExtent) {
        _scriptController
            .jumpTo(_scriptController.offset + (0.75 * _scrollSpeed));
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
        content: Text(l10n.markerEklendiformattimerecordingseconds(
            _formatTime(_recordingSeconds))),
        duration: const Duration(seconds: 1),
        backgroundColor: context.folio.signalCoral,
      ),
    );
  }

  /// FIXED Preview Playback: Always reloads player whenever mastered/new path changes!
  Future<void> _playPreview() async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final String? path = _processedFilePath ?? _recordedFilePath;
      if (path == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.oynatilacakDosyaBulunamadi)),
        );
        return;
      }

      if (_audioPlayer.playing && _loadedPreviewPath == path) {
        await _audioPlayer.pause();
        return;
      }

      if (_loadedPreviewPath != path ||
          _audioPlayer.processingState == ProcessingState.idle) {
        await _audioPlayer.stop();
        final dur = await _audioPlayer.setFilePath(path);
        _loadedPreviewPath = path;
        if (dur != null && mounted) {
          setState(() {
            _playbackDuration = dur;
            if (dur.inSeconds > 0) _recordingSeconds = dur.inSeconds;
          });
        }
      }
      await _audioPlayer.play();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${l10n.oynatmaHatasiE}: $e')),
        );
      }
    }
  }

  void _resetStudio() {
    _cancelCountdown();
    _audioPlayer.stop();
    _loadedPreviewPath = null;
    _cleanupTempFiles();
    setState(() {
      _studioState = StudioState.idle;
      _recordingSeconds = 0;
      _playbackSeconds = 0;
      _playbackPosition = Duration.zero;
      _playbackDuration = Duration.zero;
      _recordedFilePath = null;
      _processedFilePath = null;
      _originalFilePath = null;
      _isImportedExternalFile = false;
      _markers.clear();
      _waveformNotifier.value = List.filled(48, 0.03);
      _dbNotifier.value = -60.0;
      _peakDb = -60.0;
      _currentPitch = 1.0;
      _currentSpeed = 1.0;
      _currentVolume = 1.0;
      _currentBass = 0.0;
      _currentMid = 0.0;
      _currentTreble = 0.0;
      _currentNoiseReduction = false;
      _currentNoiseLevel = 0;
      _currentVoiceClarity = false;
      _currentLoudnessNormalize = true;
      _currentReverb = false;
      _currentReverbLevel = 0.3;
    });
  }

  /// Import external audio recording (MP3, M4A, WAV, OGG, AAC) -> Review & Studio Mix!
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
        await _audioPlayer.stop();
        final duration = await _audioPlayer.setFilePath(path);
        _loadedPreviewPath = path;
        if (!mounted) return;

        setState(() {
          _recordedFilePath = path;
          _originalFilePath = path;
          _processedFilePath = null;
          _isImportedExternalFile = true;
          _recordingSeconds = duration?.inSeconds ?? 0;
          _playbackDuration = duration ?? Duration.zero;
          _playbackSeconds = 0;
          _playbackPosition = Duration.zero;
          _studioState = StudioState.reviewing;
        });

        messenger.showSnackBar(
          SnackBar(content: Text(l10n.sesDosyasiBasariylaYuklendi)),
        );
      }
    } catch (e) {
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(
          content: Text('${l10n.sesDosyasiSecilirkenHata}: $e'),
          backgroundColor: context.folio.statusDanger,
        ),
      );
    }
  }

  Future<void> _openAudioEditor() async {
    await _audioPlayer.pause();
    if (mounted) setState(() => _studioState = StudioState.editing);
  }

  Future<void> _saveRecording() async {
    if (_recordedFilePath == null && _processedFilePath == null) return;
    final l10n = AppLocalizations.of(context)!;
    await _audioPlayer.stop();
    setState(() => _studioState = StudioState.processing);

    try {
      final user = FirebaseAuth.instance.currentUser;
      final audioPath = _processedFilePath ?? _recordedFilePath!;
      final scriptText =
          _scriptEditorKey.currentState?.currentText ?? _latestScriptText;

      await _podcastService.createNarration(
        storyId: widget.storyId,
        chapterId: widget.chapterId,
        audioPath: audioPath,
        duration: _recordingSeconds,
        narratorName: user?.displayName,
        chapterTitle: _titleController.text.trim(),
        scriptContent: scriptText,
        deleteLocalFileAfterUpload: !_isImportedExternalFile,
      );

      if (mounted) {
        final t = context.folio;
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (c) => AlertDialog(
            backgroundColor: t.surfaceCard,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
              side: BorderSide(
                color: t.borderSubtle,
                width: FolioMetrics.hairline,
              ),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 68,
                  height: 68,
                  decoration: BoxDecoration(
                    color: t.statusSuccess.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: t.statusSuccess.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Icon(Icons.check_rounded,
                      color: t.statusSuccess, size: 38),
                ),
                const SizedBox(height: 16),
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
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _studioState = StudioState.reviewing);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.uploadFailed(e.toString())),
            backgroundColor: context.folio.statusDanger,
          ),
        );
      }
    }
  }

  String _formatTime(int seconds) {
    final s = seconds < 0 ? 0 : seconds;
    final m = (s ~/ 60).toString().padLeft(2, '0');
    final rem = (s % 60).toString().padLeft(2, '0');
    return '$m:$rem';
  }

  Future<bool> _onWillPop() async {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    if (_countdownValue > 0) {
      _cancelCountdown();
      return false;
    }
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
          child: AudioEditorPanel(
            audioPath: _originalFilePath ?? _recordedFilePath!,
            audioDuration: _playbackDuration.inSeconds > 0
                ? _playbackDuration
                : Duration(seconds: _recordingSeconds > 0 ? _recordingSeconds : 10),
            initialPitch: _currentPitch,
            initialSpeed: _currentSpeed,
            initialVolume: _currentVolume,
            initialBass: _currentBass,
            initialMid: _currentMid,
            initialTreble: _currentTreble,
            initialNoiseReduction: _currentNoiseReduction,
            initialNoiseLevel: _currentNoiseLevel,
            initialVoiceClarity: _currentVoiceClarity,
            initialLoudnessNormalize: _currentLoudnessNormalize,
            initialReverb: _currentReverb,
            initialReverbLevel: _currentReverbLevel,
            onSettingsChanged: (pitch, speed, volume, bass, mid, treble, nr, vc,
                rev, revLvl, {int? noiseLevel, bool? loudnessNormalize}) {
              setState(() {
                _currentPitch = pitch;
                _currentSpeed = speed;
                _currentVolume = volume;
                _currentBass = bass;
                _currentMid = mid;
                _currentTreble = treble;
                _currentNoiseReduction = nr;
                _currentNoiseLevel = noiseLevel ?? (nr ? 2 : 0);
                _currentVoiceClarity = vc;
                if (loudnessNormalize != null) {
                  _currentLoudnessNormalize = loudnessNormalize;
                }
                _currentReverb = rev;
                _currentReverbLevel = revLvl;
              });
            },
            onProcessed: (newPath, {int? durationSeconds}) {
              _tempFilesToClean.add(newPath);
              // Force preview player to load the freshly mastered file!
              _audioPlayer.stop();
              _loadedPreviewPath = null;
              setState(() {
                _recordedFilePath = newPath;
                _processedFilePath = newPath;
                if (durationSeconds != null && durationSeconds > 0) {
                  _recordingSeconds = durationSeconds;
                  _playbackDuration = Duration(seconds: durationSeconds);
                }
                _playbackPosition = Duration.zero;
                _playbackSeconds = 0;
                _studioState = StudioState.reviewing;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(l10n.audioV2MasteringApplied)),
              );
            },
            onCancel: () =>
                setState(() => _studioState = StudioState.reviewing),
          ),
        ),
      );
    } else {
      content = Scaffold(
        backgroundColor: t.bgCanvas,
        body: SafeArea(
          child: Column(
            children: [
              _buildHeader(context),
              _buildStepBar(context),
              Expanded(child: _buildMainContentArea()),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
                child: _buildStudioDeck(accentColor),
              ),
            ],
          ),
        ),
      );
    }

    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = kIsWeb || screenWidth >= 900;
    final studioWidget = isDesktop
        ? Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1020),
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

  Widget _buildStepBar(BuildContext context) {
    final t = context.folio;
    final int currentStep = _studioState == StudioState.editing
        ? 1
        : (_studioState == StudioState.reviewing ||
                _studioState == StudioState.processing
            ? (_processedFilePath != null ? 2 : 1)
            : 0);

    final steps = [
      (0, l10n.audioV2StepRecord),
      (1, l10n.audioV2StepMaster),
      (2, l10n.audioV2StepPublish),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: t.bgCanvas,
      child: Row(
        children: steps.map((s) {
          final active = currentStep == s.$1;
          final done = currentStep > s.$1;
          return Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 20,
                  height: 20,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: active || done ? t.signalCoral : t.surfaceCard,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: active || done ? t.signalCoral : t.borderSubtle,
                    ),
                  ),
                  child: Text(
                    done ? '✓' : '${s.$1 + 1}',
                    style: FolioTypography.mono(
                      color: active || done ? Colors.white : t.inkMuted,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    s.$2,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: FolioTypography.mono(
                      color: active ? t.inkPrimary : t.inkMuted,
                      fontSize: 10.5,
                      fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final t = context.folio;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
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
            size: 38,
            onPressed: () => Navigator.maybePop(context),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  folioUpper(context, l10n.audioV2StudioTitle),
                  style: FolioTypography.mono(
                    fontSize: 9.5,
                    color: _studioState == StudioState.recording
                        ? t.statusDanger
                        : t.signalCoral,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                TextField(
                  controller: _titleController,
                  style: FolioTypography.display(
                    color: t.inkPrimary,
                    fontSize: 16.5,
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
            const SizedBox(width: 8),
            FolioTactileButton(
              label: l10n.publish,
              leadingIcon: Icons.cloud_upload_outlined,
              variant: FolioButtonVariant.primaryCoral,
              height: 38,
              padding: const EdgeInsets.symmetric(horizontal: 12),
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
      padding: const EdgeInsets.fromLTRB(14, 4, 14, 0),
      child: Stack(
        children: [
          ScriptEditorPanel(
            key: _scriptEditorKey,
            initialContent: widget.chapterContent,
            isRecording: _studioState == StudioState.recording,
            recordingSeconds: _recordingSeconds,
            scrollController: _scriptController,
            autoScroll: _autoScroll,
            onTextChanged: (txt) => _latestScriptText = txt,
            onTimestampAdded: (index, timestamp) {},
          ),
          if (_studioState == StudioState.recording && _autoScroll)
            IgnorePointer(
              child: Center(
                child: Container(
                  height: 2,
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric(horizontal: 26),
                  color: t.signalCoral.withValues(alpha: 0.45),
                ),
              ),
            ),
          if (_countdownValue > 0)
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  color: t.bgCanvas.withValues(alpha: 0.88),
                  borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
                ),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        child: Text(
                          '$_countdownValue',
                          key: ValueKey<int>(_countdownValue),
                          style: FolioTypography.display(
                            color: t.signalCoral,
                            fontSize: 72,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextButton(
                        onPressed: _cancelCountdown,
                        child: Text(
                          l10n.cancel,
                          style: FolioTypography.body(
                            color: t.inkSecondary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          if (_studioState == StudioState.processing)
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  color: t.bgCanvas.withValues(alpha: 0.85),
                  borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
                ),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(color: t.signalCoral),
                      const SizedBox(height: 14),
                      Text(
                        l10n.processing,
                        style: FolioTypography.display(
                            color: t.inkPrimary, fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStudioDeck(Color accent) {
    final t = context.folio;
    final bool isRecording = _studioState == StudioState.recording;
    final bool isReviewing = _studioState == StudioState.reviewing;

    return FolioBentoCard(
      backgroundColor: t.surfaceCard,
      borderColor: isRecording ? t.statusDanger.withValues(alpha: 0.6) : t.borderSubtle,
      borderRadius: FolioMetrics.outerRadius,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Top row: Timer + Real-Time Voice-Reactive Waveform + Teleprompter speed
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: accent.withValues(alpha: 0.35)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isRecording
                          ? Icons.fiber_manual_record_rounded
                          : Icons.timer_outlined,
                      size: 14,
                      color: accent,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      isReviewing
                          ? '${_formatTime(_playbackSeconds)} / ${_formatTime(_recordingSeconds)}'
                          : _formatTime(_recordingSeconds),
                      style: FolioTypography.mono(
                        color: t.inkPrimary,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SizedBox(
                  height: 36,
                  child: ValueListenableBuilder<List<double>>(
                    valueListenable: _waveformNotifier,
                    builder: (context, amplitudes, _) => RecordingWaveform(
                      amplitudes: amplitudes,
                      isRecording: isRecording,
                      activeColor: accent,
                      inactiveColor: t.inkMuted,
                      playheadProgress: isReviewing &&
                              _playbackDuration.inMilliseconds > 0
                          ? (_playbackPosition.inMilliseconds /
                                  _playbackDuration.inMilliseconds)
                              .clamp(0.0, 1.0)
                          : null,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              GestureDetector(
                onTap: _showSpeedControl,
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: t.surfaceElevated,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: t.borderSubtle),
                  ),
                  child: Icon(Icons.speed_rounded, color: t.inkPrimary, size: 18),
                ),
              ),
            ],
          ),

          // Live dBFS VU Meter + Clipping Indicator during recording
          if (isRecording || _studioState == StudioState.paused) ...[
            const SizedBox(height: 10),
            ValueListenableBuilder<double>(
              valueListenable: _dbNotifier,
              builder: (_, db, __) => StudioLevelMeter(
                dbLevel: isRecording ? db : -60.0,
                peakDb: isRecording ? _peakDb : -60.0,
                isRecording: isRecording,
              ),
            ),
          ],

          // Scrub slider + Mastered badge during review
          if (isReviewing) ...[
            const SizedBox(height: 6),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                trackHeight: 3,
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
                activeTrackColor: t.signalCoral,
                inactiveTrackColor: t.borderSubtle,
                thumbColor: t.signalCoral,
              ),
              child: Slider(
                value: _playbackPosition.inMilliseconds
                    .toDouble()
                    .clamp(0.0, _playbackDuration.inMilliseconds > 0
                        ? _playbackDuration.inMilliseconds.toDouble()
                        : 1.0),
                min: 0,
                max: _playbackDuration.inMilliseconds > 0
                    ? _playbackDuration.inMilliseconds.toDouble()
                    : 1.0,
                onChanged: (v) =>
                    _audioPlayer.seek(Duration(milliseconds: v.round())),
              ),
            ),
            if (_processedFilePath != null)
              Align(
                alignment: Alignment.centerLeft,
                child: FolioMonoBadge(
                  label: '✨ ${l10n.audioV2MasteringApplied}',
                  backgroundColor: t.statusSuccess.withValues(alpha: 0.14),
                  textColor: t.statusSuccess,
                  borderColor: t.statusSuccess.withValues(alpha: 0.35),
                ),
              ),
          ],

          const SizedBox(height: 12),
          _buildStudioDeckControls(),
        ],
      ),
    );
  }

  void _showSpeedControl() {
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
                const SizedBox(height: 14),
                Row(
                  children: [
                    Icon(Icons.slow_motion_video, color: t.inkMuted),
                    Expanded(
                      child: Slider(
                        value: _scrollSpeed,
                        min: 0.2,
                        max: 4.0,
                        activeColor: t.signalCoral,
                        inactiveColor: t.borderSubtle,
                        onChanged: (val) {
                          setState(() => _scrollSpeed = val);
                          setModalState(() {});
                        },
                      ),
                    ),
                    Icon(Icons.speed, color: t.inkMuted),
                  ],
                ),
                FolioMonoBadge(
                  label: '${_scrollSpeed.toStringAsFixed(1)}x',
                  backgroundColor: t.signalCoral.withValues(alpha: 0.14),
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
      {double size = 48, String? label}) {
    final t = context.folio;
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: fg.withValues(alpha: 0.28),
                width: FolioMetrics.hairline,
              ),
            ),
            child: Icon(icon, color: fg, size: size * 0.46),
          ),
          if (label != null) ...[
            const SizedBox(height: 4),
            Text(
              label,
              style: FolioTypography.mono(
                color: t.inkSecondary,
                fontSize: 9.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ],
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
            Icons.upload_file_rounded,
            t.surfaceElevated,
            t.signalCoral,
            _pickAudioFile,
            size: 50,
            label: l10n.audioV2ImportAudio,
          ),
          _buildMainStudioBtn(),
          _buildCircleBtn(
            Icons.timer_3_outlined,
            _countdownEnabled
                ? t.signalCoral.withValues(alpha: 0.18)
                : t.surfaceElevated,
            _countdownEnabled ? t.signalCoral : t.inkMuted,
            () => setState(() => _countdownEnabled = !_countdownEnabled),
            size: 50,
            label: '3-2-1',
          ),
        ] else if (_studioState == StudioState.recording ||
            _studioState == StudioState.paused) ...[
          _buildCircleBtn(
            Icons.stop_rounded,
            t.statusDanger.withValues(alpha: 0.16),
            t.statusDanger,
            _stopRecording,
            size: 50,
          ),
          _buildMainStudioBtn(),
          _buildCircleBtn(
            Icons.bookmark_add_outlined,
            t.surfaceElevated,
            t.inkPrimary,
            _addMarker,
            size: 50,
          ),
        ] else if (_studioState == StudioState.reviewing) ...[
          _buildCircleBtn(
            Icons.replay_rounded,
            t.surfaceElevated,
            t.inkPrimary,
            _resetStudio,
            size: 46,
            label: l10n.audioV2ResetEffects,
          ),
          _buildCircleBtn(
            Icons.auto_fix_high_rounded,
            t.signalCoral.withValues(alpha: 0.16),
            t.signalCoral,
            _openAudioEditor,
            size: 46,
            label: l10n.audioV2StepMaster,
          ),
          StreamBuilder<PlayerState>(
            stream: _audioPlayer.playerStateStream,
            builder: (context, snapshot) {
              final playing = snapshot.data?.playing ?? false;
              return _buildCircleBtn(
                playing ? Icons.pause_rounded : Icons.play_arrow_rounded,
                t.petrolTeal.withValues(alpha: 0.16),
                t.petrolTeal,
                _playPreview,
                size: 46,
                label: playing ? l10n.podcastPauseAction : l10n.previewAction,
              );
            },
          ),
          _buildCircleBtn(
            Icons.check_rounded,
            t.statusSuccess,
            Colors.white,
            _saveRecording,
            size: 46,
            label: l10n.publish,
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
        if (_studioState == StudioState.idle) {
          _startRecordingWithOptionalCountdown();
        } else if (_studioState == StudioState.paused) {
          _resumeRecording();
        } else {
          _pauseRecording();
        }
      },
      child: AnimatedBuilder(
        animation: _pulseController,
        builder: (context, child) {
          return Container(
            width: 68,
            height: 68,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: btnColor,
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.3),
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: btnColor.withValues(
                      alpha: isRecording ? (0.25 + 0.3 * _pulseController.value) : 0.28),
                  blurRadius: isRecording ? 18 : 12,
                  spreadRadius: isRecording ? 3 * _pulseController.value : 0,
                ),
              ],
            ),
            child: _countdownValue > 0
                ? Center(
                    child: Text(
                      '$_countdownValue',
                      style: FolioTypography.display(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  )
                : Icon(
                    isRecording ? Icons.pause_rounded : Icons.mic_rounded,
                    color: Colors.white,
                    size: 30,
                  ),
          );
        },
      ),
    );
  }
}

class _RecordingMarker {
  final Duration time;
  final String label;

  _RecordingMarker({required this.time, required this.label});
}
