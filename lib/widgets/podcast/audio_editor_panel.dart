import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/audio_processing_service.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_buttons.dart';

enum _StudioPreset { original, broadcast, warmBook, deepClean, cinematic }

/// Modern Nocturnal Literary Studio Mastering & Trim Console.
/// Features 1-tap studio presets, 4-level noise removal, -16 LUFS broadcast leveling,
/// 3-band EQ, reverb, pitch/speed, visual start/end trim, and real A/B (Original vs Mastered) preview.
class AudioEditorPanel extends StatefulWidget {
  final double initialPitch;
  final double initialSpeed;
  final double initialVolume;
  final double initialBass;
  final double initialMid;
  final double initialTreble;
  final bool initialNoiseReduction;
  final bool initialVoiceClarity;
  final bool initialReverb;
  final double initialReverbLevel;
  final int initialNoiseLevel;
  final bool initialLoudnessNormalize;

  final String audioPath;
  final Duration audioDuration;
  final Function(String processedPath, {int? durationSeconds}) onProcessed;
  final void Function(
    double pitch,
    double speed,
    double volume,
    double bass,
    double mid,
    double treble,
    bool noiseReduction,
    bool voiceClarity,
    bool reverb,
    double reverbLevel, {
    int? noiseLevel,
    bool? loudnessNormalize,
  })? onSettingsChanged;
  final VoidCallback? onCancel;

  const AudioEditorPanel({
    super.key,
    required this.audioPath,
    required this.audioDuration,
    required this.onProcessed,
    this.onSettingsChanged,
    this.onCancel,
    this.initialPitch = 1.0,
    this.initialSpeed = 1.0,
    this.initialVolume = 1.0,
    this.initialBass = 0.0,
    this.initialMid = 0.0,
    this.initialTreble = 0.0,
    this.initialNoiseReduction = false,
    this.initialVoiceClarity = false,
    this.initialReverb = false,
    this.initialReverbLevel = 0.3,
    this.initialNoiseLevel = 0,
    this.initialLoudnessNormalize = true,
  });

  @override
  State<AudioEditorPanel> createState() => _AudioEditorPanelState();
}

class _AudioEditorPanelState extends State<AudioEditorPanel> {
  final AudioProcessingService _processor = AudioProcessingService();
  final AudioPlayer _previewPlayer = AudioPlayer();

  StreamSubscription<Duration>? _posSub;
  StreamSubscription<PlayerState>? _stateSub;

  _StudioPreset? _activePreset = _StudioPreset.original;

  late double _pitch;
  late double _speed;
  late double _volume;
  late double _bass;
  late double _mid;
  late double _treble;
  late int _noiseLevel; // 0=Off, 1=Light, 2=Studio, 3=Max
  late bool _voiceClarity;
  late bool _loudnessNormalize;
  late bool _reverb;
  late double _reverbLevel;

  // Trim state (ms)
  late double _totalMs;
  late RangeValues _trimRange;

  // Processing & A/B preview state
  bool _isProcessing = false;
  String? _processingStatus;
  String? _errorMsg;
  String? _masteredPreviewPath;
  int? _masteredDurationSec;
  bool _listenMastered = false;
  bool _isPlaying = false;
  Duration _playPos = Duration.zero;
  Duration _playDur = Duration.zero;
  String? _loadedPreviewPath;

  @override
  void initState() {
    super.initState();
    _pitch = widget.initialPitch;
    _speed = widget.initialSpeed;
    _volume = widget.initialVolume;
    _bass = widget.initialBass;
    _mid = widget.initialMid;
    _treble = widget.initialTreble;
    _noiseLevel = widget.initialNoiseLevel > 0
        ? widget.initialNoiseLevel.clamp(0, 3)
        : (widget.initialNoiseReduction ? 2 : 0);
    _voiceClarity = widget.initialVoiceClarity;
    _loudnessNormalize = widget.initialLoudnessNormalize;
    _reverb = widget.initialReverb;
    _reverbLevel = widget.initialReverbLevel;
    _activePreset = _detectMatchingPreset();

    final ms = widget.audioDuration.inMilliseconds > 1000
        ? widget.audioDuration.inMilliseconds.toDouble()
        : 10000.0;
    _totalMs = ms;
    _trimRange = RangeValues(0, ms);
    _playDur = widget.audioDuration;

    _posSub = _previewPlayer.positionStream.listen((p) {
      if (mounted) setState(() => _playPos = p);
    });
    _stateSub = _previewPlayer.playerStateStream.listen((s) {
      if (!mounted) return;
      if (s.processingState == ProcessingState.completed) {
        _previewPlayer.seek(Duration.zero);
        _previewPlayer.pause();
        setState(() {
          _isPlaying = false;
          _playPos = Duration.zero;
        });
      } else {
        setState(() => _isPlaying = s.playing);
      }
    });
  }

  @override
  void dispose() {
    _posSub?.cancel();
    _stateSub?.cancel();
    _previewPlayer.dispose();
    super.dispose();
  }

  _StudioPreset? _detectMatchingPreset() {
    if (_noiseLevel == 0 &&
        !_voiceClarity &&
        !_loudnessNormalize &&
        _bass.abs() < 0.05 &&
        _mid.abs() < 0.05 &&
        _treble.abs() < 0.05 &&
        !_reverb &&
        (_pitch - 1.0).abs() < 0.01 &&
        (_speed - 1.0).abs() < 0.01) {
      return _StudioPreset.original;
    }
    if (_noiseLevel == 2 &&
        _voiceClarity &&
        _loudnessNormalize &&
        (_bass - 1.5).abs() < 0.05 &&
        (_mid - 0.5).abs() < 0.05 &&
        (_treble - 2.0).abs() < 0.05 &&
        !_reverb) {
      return _StudioPreset.broadcast;
    }
    if (_noiseLevel == 1 &&
        _voiceClarity &&
        _loudnessNormalize &&
        (_bass - 2.5).abs() < 0.05 &&
        _mid.abs() < 0.05 &&
        (_treble + 0.5).abs() < 0.05 &&
        !_reverb) {
      return _StudioPreset.warmBook;
    }
    if (_noiseLevel == 3 &&
        _voiceClarity &&
        _loudnessNormalize &&
        _bass.abs() < 0.05 &&
        (_mid - 1.0).abs() < 0.05 &&
        (_treble - 1.5).abs() < 0.05 &&
        !_reverb) {
      return _StudioPreset.deepClean;
    }
    if (_noiseLevel == 1 &&
        _voiceClarity &&
        _loudnessNormalize &&
        (_bass - 3.0).abs() < 0.05 &&
        (_mid + 0.5).abs() < 0.05 &&
        (_treble - 1.5).abs() < 0.05 &&
        _reverb) {
      return _StudioPreset.cinematic;
    }
    return null;
  }

  void _notifyChanges() {
    widget.onSettingsChanged?.call(
      _pitch,
      _speed,
      _volume,
      _bass,
      _mid,
      _treble,
      _noiseLevel > 0,
      _voiceClarity,
      _reverb,
      _reverbLevel,
      noiseLevel: _noiseLevel,
      loudnessNormalize: _loudnessNormalize,
    );
  }

  void _applyPreset(_StudioPreset preset) {
    HapticFeedback.selectionClick();
    setState(() {
      _activePreset = preset;
      _errorMsg = null;
      switch (preset) {
        case _StudioPreset.original:
          _noiseLevel = 0;
          _voiceClarity = false;
          _loudnessNormalize = false;
          _bass = 0;
          _mid = 0;
          _treble = 0;
          _reverb = false;
          _reverbLevel = 0.25;
          _pitch = 1.0;
          _speed = 1.0;
          break;
        case _StudioPreset.broadcast:
          _noiseLevel = 2;
          _voiceClarity = true;
          _loudnessNormalize = true;
          _bass = 1.5;
          _mid = 0.5;
          _treble = 2.0;
          _reverb = false;
          _reverbLevel = 0.15;
          _pitch = 1.0;
          _speed = 1.0;
          break;
        case _StudioPreset.warmBook:
          _noiseLevel = 1;
          _voiceClarity = true;
          _loudnessNormalize = true;
          _bass = 2.5;
          _mid = 0.0;
          _treble = -0.5;
          _reverb = false;
          _reverbLevel = 0.2;
          _pitch = 1.0;
          _speed = 1.0;
          break;
        case _StudioPreset.deepClean:
          _noiseLevel = 3;
          _voiceClarity = true;
          _loudnessNormalize = true;
          _bass = 0.0;
          _mid = 1.0;
          _treble = 1.5;
          _reverb = false;
          _reverbLevel = 0.0;
          _pitch = 1.0;
          _speed = 1.0;
          break;
        case _StudioPreset.cinematic:
          _noiseLevel = 1;
          _voiceClarity = true;
          _loudnessNormalize = true;
          _bass = 3.0;
          _mid = -0.5;
          _treble = 1.5;
          _reverb = true;
          _reverbLevel = 0.32;
          _pitch = 0.97;
          _speed = 1.0;
          break;
      }
    });
    _notifyChanges();
  }

  Future<void> _togglePreviewPlayback({bool? forceMastered}) async {
    if (forceMastered != null) {
      setState(() => _listenMastered = forceMastered);
    }
    final useMastered = _listenMastered && _masteredPreviewPath != null;
    final path = useMastered ? _masteredPreviewPath! : widget.audioPath;

    try {
      if (_isPlaying && _loadedPreviewPath == path && forceMastered == null) {
        await _previewPlayer.pause();
        return;
      }
      if (_loadedPreviewPath != path) {
        await _previewPlayer.stop();
        final dur = await _previewPlayer.setFilePath(path);
        _loadedPreviewPath = path;
        if (dur != null && mounted) setState(() => _playDur = dur);
      }
      await _previewPlayer.play();
    } catch (e) {
      if (mounted) setState(() => _errorMsg = e.toString());
    }
  }

  Future<String?> _runMasteringPass() async {
    final l10n = AppLocalizations.of(context)!;
    await _previewPlayer.stop();

    setState(() {
      _isProcessing = true;
      _errorMsg = null;
      _processingStatus = l10n.efektlerUygulaniyor;
    });

    try {
      final bool trimmed =
          _trimRange.start > 250 || (_totalMs - _trimRange.end) > 250;

      final result = await _processor.applyMultipleEffects(
        inputPath: widget.audioPath,
        noiseLevel: _noiseLevel,
        voiceClarity: _voiceClarity,
        loudnessNormalize: _loudnessNormalize,
        bass: _bass,
        mid: _mid,
        treble: _treble,
        pitch: _pitch,
        speed: _speed,
        reverb: _reverb,
        reverbLevel: _reverbLevel,
        trimStartMs: trimmed ? _trimRange.start.round() : null,
        trimEndMs: trimmed ? _trimRange.end.round() : null,
      );

      if (!result.success || result.outputPath == null) {
        if (mounted) {
          setState(() {
            _errorMsg = l10n.audioV2ProcessingFailed(
                result.errorMessage ?? l10n.unknownError);
          });
        }
        return null;
      }

      final newSec = result.duration?.inSeconds;
      if (mounted) {
        setState(() {
          _masteredPreviewPath = result.outputPath;
          _masteredDurationSec = newSec;
          _listenMastered = true;
          _loadedPreviewPath = null;
        });
      }
      return result.outputPath;
    } catch (e) {
      if (mounted) {
        setState(() => _errorMsg = l10n.audioV2ProcessingFailed(e.toString()));
      }
      return null;
    } finally {
      if (mounted) {
        setState(() {
          _isProcessing = false;
          _processingStatus = null;
        });
      }
    }
  }

  Future<void> _processAndPreview() async {
    final outPath = await _runMasteringPass();
    if (outPath != null && mounted) {
      await _togglePreviewPlayback(forceMastered: true);
    }
  }

  Future<void> _applyAndReturn() async {
    final outPath = await _runMasteringPass();
    if (outPath != null && mounted) {
      widget.onProcessed(outPath, durationSeconds: _masteredDurationSec);
    }
  }

  String _fmtMs(double ms) {
    final totalSec = (ms / 1000).round().clamp(0, 3599);
    final m = (totalSec ~/ 60).toString().padLeft(2, '0');
    final s = (totalSec % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return Container(
      color: t.bgCanvas,
      child: Column(
        children: [
          // Top Studio Mix Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: t.surfaceCard,
              border: Border(
                bottom: BorderSide(
                    color: t.borderSubtle, width: FolioMetrics.hairline),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: t.signalCoral.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Icon(Icons.auto_fix_high_rounded,
                      color: t.signalCoral, size: 19),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.audioV2StepMaster,
                    style: FolioTypography.display(
                      color: t.inkPrimary,
                      fontSize: 18,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => _applyPreset(_StudioPreset.original),
                  child: Text(
                    l10n.audioV2ResetEffects,
                    style: FolioTypography.mono(
                      color: t.inkSecondary,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (widget.onCancel != null)
                  IconButton(
                    icon: Icon(Icons.close_rounded, color: t.inkMuted),
                    onPressed: widget.onCancel,
                  ),
              ],
            ),
          ),

          // Live A/B Preview Strip
          _buildABPreviewBar(l10n, t),

          if (_errorMsg != null)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.fromLTRB(16, 10, 16, 0),
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: t.statusDanger.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: t.statusDanger.withValues(alpha: 0.4)),
              ),
              child: Text(
                _errorMsg!,
                style: FolioTypography.body(color: t.statusDanger, fontSize: 12),
              ),
            ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. One-Tap Studio Presets
                  _sectionHeader(t, l10n.audioV2PresetsTitle, Icons.stars_rounded),
                  const SizedBox(height: 10),
                  _buildPresetGrid(l10n, t),

                  const SizedBox(height: 22),

                  // 2. Start/End Trim
                  _sectionHeader(t, l10n.audioV2TrimSection, Icons.content_cut_rounded),
                  const SizedBox(height: 10),
                  _buildTrimCard(l10n, t),

                  const SizedBox(height: 22),

                  // 3. Background Noise Cleaning + Broadcast Mastering
                  _sectionHeader(t, l10n.studyoAraclari, Icons.graphic_eq_rounded),
                  const SizedBox(height: 10),
                  _buildNoiseLevelCard(l10n, t),
                  const SizedBox(height: 10),
                  _buildToggleTool(
                    t: t,
                    icon: Icons.record_voice_over_rounded,
                    title: l10n.sesNetlestirme,
                    subtitle: l10n.insanSesiniOnPlana,
                    value: _voiceClarity,
                    onChanged: (v) {
                      setState(() {
                        _voiceClarity = v;
                        _activePreset = _detectMatchingPreset();
                      });
                      _notifyChanges();
                    },
                  ),
                  const SizedBox(height: 10),
                  _buildToggleTool(
                    t: t,
                    icon: Icons.surround_sound_rounded,
                    title: l10n.audioV2LoudnessNorm,
                    subtitle: l10n.audioV2LoudnessNormDesc,
                    value: _loudnessNormalize,
                    onChanged: (v) {
                      setState(() {
                        _loudnessNormalize = v;
                        _activePreset = _detectMatchingPreset();
                      });
                      _notifyChanges();
                    },
                  ),
                  const SizedBox(height: 10),
                  _buildToggleTool(
                    t: t,
                    icon: Icons.waves_rounded,
                    title: l10n.studyoYankisi,
                    subtitle: l10n.audioReverbDesc,
                    value: _reverb,
                    onChanged: (v) {
                      setState(() {
                        _reverb = v;
                        _activePreset = _detectMatchingPreset();
                      });
                      _notifyChanges();
                    },
                    sliderValue: _reverbLevel,
                    onSliderChanged: (v) {
                      setState(() {
                        _reverbLevel = v;
                        _activePreset = _detectMatchingPreset();
                      });
                      _notifyChanges();
                    },
                  ),

                  const SizedBox(height: 22),

                  // 4. 3-Band EQ
                  _sectionHeader(t, l10n.audioProEq, Icons.equalizer_rounded),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: t.surfaceCard,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: t.borderSubtle),
                    ),
                    child: Column(
                      children: [
                        _eqRow(t, l10n.bass, _bass, (v) {
                          setState(() {
                            _bass = v;
                            _activePreset = _detectMatchingPreset();
                          });
                          _notifyChanges();
                        }),
                        _eqRow(
                          t,
                          Localizations.localeOf(context).languageCode == 'tr'
                              ? 'Orta'
                              : 'Mid',
                          _mid,
                          (v) {
                            setState(() {
                              _mid = v;
                              _activePreset = _detectMatchingPreset();
                            });
                            _notifyChanges();
                          },
                        ),
                        _eqRow(t, l10n.treble, _treble, (v) {
                          setState(() {
                            _treble = v;
                            _activePreset = _detectMatchingPreset();
                          });
                          _notifyChanges();
                        }),
                      ],
                    ),
                  ),

                  const SizedBox(height: 22),

                  // 5. Pitch & Speed
                  _sectionHeader(t, l10n.audioBasicControls, Icons.tune_rounded),
                  const SizedBox(height: 10),
                  _sliderCard(
                    t: t,
                    label: l10n.perdePitch,
                    value: _pitch,
                    min: 0.7,
                    max: 1.3,
                    display: '${((_pitch - 1.0) * 100).round()}%',
                    onChanged: (v) {
                      setState(() => _pitch = v);
                      _notifyChanges();
                    },
                  ),
                  const SizedBox(height: 10),
                  _sliderCard(
                    t: t,
                    label: l10n.hizSpeed,
                    value: _speed,
                    min: 0.7,
                    max: 1.5,
                    display: '${_speed.toStringAsFixed(2)}x',
                    onChanged: (v) {
                      setState(() => _speed = v);
                      _notifyChanges();
                    },
                  ),
                ],
              ),
            ),
          ),

          // Footer Action Bar: Process & Preview + Apply Changes
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            decoration: BoxDecoration(
              color: t.surfaceCard,
              border: Border(
                top: BorderSide(
                    color: t.borderSubtle, width: FolioMetrics.hairline),
              ),
            ),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _isProcessing ? null : _processAndPreview,
                      icon: const Icon(Icons.headphones_rounded, size: 18),
                      label: Text(
                        l10n.audioV2RenderPreview,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.body(
                          color: t.inkPrimary,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: t.inkPrimary,
                        side: BorderSide(color: t.signalCoral),
                        minimumSize: const Size(0, 48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FolioTactileButton(
                      label: _isProcessing
                          ? (_processingStatus ?? l10n.processing)
                          : l10n.applyChanges,
                      leadingIcon: _isProcessing ? null : Icons.check_rounded,
                      variant: FolioButtonVariant.primaryCoral,
                      height: 48,
                      expanded: true,
                      onPressed: _isProcessing ? null : _applyAndReturn,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildABPreviewBar(AppLocalizations l10n, FolioTokens t) {
    final maxMs = _playDur.inMilliseconds > 0
        ? _playDur.inMilliseconds.toDouble()
        : _totalMs;
    final posMs = _playPos.inMilliseconds.toDouble().clamp(0.0, maxMs);

    return Container(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
      decoration: BoxDecoration(
        color: t.contrastBlock,
        border: Border(
          bottom: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: _isProcessing ? null : () => _togglePreviewPlayback(),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: t.signalCoral,
                shape: BoxShape.circle,
              ),
              child: Icon(
                _isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 3,
                    thumbShape:
                        const RoundSliderThumbShape(enabledThumbRadius: 6),
                    overlayShape:
                        const RoundSliderOverlayShape(overlayRadius: 12),
                    activeTrackColor: t.signalCoral,
                    inactiveTrackColor: t.contrastInk.withValues(alpha: 0.2),
                    thumbColor: t.contrastInk,
                  ),
                  child: Slider(
                    value: posMs,
                    min: 0,
                    max: maxMs > 0 ? maxMs : 1,
                    onChanged: (v) =>
                        _previewPlayer.seek(Duration(milliseconds: v.round())),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${_fmtMs(posMs)} / ${_fmtMs(maxMs)}',
                        style: FolioTypography.mono(
                          color: t.contrastInk.withValues(alpha: 0.78),
                          fontSize: 10,
                        ),
                      ),
                      if (_masteredPreviewPath != null)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _abChip(
                              t,
                              l10n.audioV2CompareOriginal,
                              !_listenMastered,
                              () => _togglePreviewPlayback(forceMastered: false),
                            ),
                            const SizedBox(width: 5),
                            _abChip(
                              t,
                              l10n.audioV2CompareMastered,
                              _listenMastered,
                              () => _togglePreviewPlayback(forceMastered: true),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _abChip(
      FolioTokens t, String label, bool selected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: selected
              ? t.signalCoral
              : t.contrastInk.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: FolioTypography.mono(
            color: selected ? Colors.white : t.contrastInk,
            fontSize: 9.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  Widget _buildPresetGrid(AppLocalizations l10n, FolioTokens t) {
    final presets = [
      (_StudioPreset.broadcast, '🎙️', l10n.audioV2PresetBroadcast),
      (_StudioPreset.warmBook, '📖', l10n.audioV2PresetWarmBook),
      (_StudioPreset.deepClean, '🧹', l10n.audioV2PresetDeepClean),
      (_StudioPreset.cinematic, '🎭', l10n.audioV2PresetCinematic),
      (_StudioPreset.original, '🎚️', l10n.audioV2PresetOriginal),
    ];

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: presets.map((item) {
        final selected = _activePreset == item.$1;
        return GestureDetector(
          onTap: () => _applyPreset(item.$1),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            decoration: BoxDecoration(
              color: selected
                  ? t.signalCoral.withValues(alpha: 0.15)
                  : t.surfaceCard,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: selected ? t.signalCoral : t.borderSubtle,
                width: selected ? 1.5 : FolioMetrics.hairline,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(item.$2, style: const TextStyle(fontSize: 14)),
                const SizedBox(width: 6),
                Text(
                  item.$3,
                  style: FolioTypography.body(
                    color: selected ? t.signalCoral : t.inkPrimary,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTrimCard(AppLocalizations l10n, FolioTokens t) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: t.borderSubtle),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${l10n.audioV2TrimStart}: ${_fmtMs(_trimRange.start)}',
                style: FolioTypography.mono(
                    color: t.signalCoral,
                    fontSize: 11,
                    fontWeight: FontWeight.w700),
              ),
              Text(
                '${l10n.audioV2TrimEnd}: ${_fmtMs(_trimRange.end)}',
                style: FolioTypography.mono(
                    color: t.signalCoral,
                    fontSize: 11,
                    fontWeight: FontWeight.w700),
              ),
            ],
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: t.signalCoral,
              inactiveTrackColor: t.borderSubtle,
              thumbColor: t.signalCoral,
            ),
            child: RangeSlider(
              values: _trimRange,
              min: 0,
              max: _totalMs,
              onChanged: (range) {
                if (range.end - range.start >= 500) {
                  setState(() => _trimRange = range);
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoiseLevelCard(AppLocalizations l10n, FolioTokens t) {
    final labels = [
      l10n.audioV2NoiseOff,
      l10n.audioV2NoiseLight,
      l10n.audioV2NoiseStudio,
      l10n.audioV2NoiseMax,
    ];
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _noiseLevel > 0
              ? t.signalCoral.withValues(alpha: 0.45)
              : t.borderSubtle,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.noise_control_off_rounded,
                  color: _noiseLevel > 0 ? t.signalCoral : t.inkMuted, size: 19),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.audioV2NoiseLevel,
                  style: FolioTypography.body(
                    color: t.inkPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: List.generate(4, (idx) {
              final active = _noiseLevel == idx;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: idx < 3 ? 6 : 0),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _noiseLevel = idx;
                        _activePreset = _detectMatchingPreset();
                      });
                      _notifyChanges();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: active ? t.signalCoral : t.bgCanvas,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: active ? t.signalCoral : t.borderSubtle,
                        ),
                      ),
                      child: Text(
                        labels[idx],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.mono(
                          color: active ? Colors.white : t.inkSecondary,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleTool({
    required FolioTokens t,
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
    double? sliderValue,
    Function(double)? onSliderChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: value ? t.signalCoral.withValues(alpha: 0.08) : t.surfaceCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: value ? t.signalCoral.withValues(alpha: 0.4) : t.borderSubtle,
        ),
      ),
      child: Column(
        children: [
          SwitchListTile(
            secondary: Icon(icon,
                color: value ? t.signalCoral : t.inkMuted, size: 20),
            title: Text(
              title,
              style: FolioTypography.body(
                color: t.inkPrimary,
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
              ),
            ),
            subtitle: Text(
              subtitle,
              style: FolioTypography.body(color: t.inkSecondary, fontSize: 11.5),
            ),
            value: value,
            onChanged: onChanged,
            activeThumbColor: t.signalCoral,
          ),
          if (value && sliderValue != null && onSliderChanged != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: Slider(
                value: sliderValue,
                min: 0.05,
                max: 0.7,
                activeColor: t.signalCoral,
                inactiveColor: t.borderSubtle,
                onChanged: onSliderChanged,
              ),
            ),
        ],
      ),
    );
  }

  Widget _eqRow(
      FolioTokens t, String label, double val, Function(double) onChanged) {
    return Row(
      children: [
        SizedBox(
          width: 56,
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: FolioTypography.mono(
              color: t.inkSecondary,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Expanded(
          child: Slider(
            value: val,
            min: -10,
            max: 10,
            activeColor: t.signalCoral,
            inactiveColor: t.borderSubtle,
            onChanged: onChanged,
          ),
        ),
        SizedBox(
          width: 46,
          child: Text(
            '${val >= 0 ? '+' : ''}${val.toStringAsFixed(1)}',
            textAlign: TextAlign.right,
            style: FolioTypography.mono(color: t.inkMuted, fontSize: 10.5),
          ),
        ),
      ],
    );
  }

  Widget _sliderCard({
    required FolioTokens t,
    required String label,
    required double value,
    required double min,
    required double max,
    required String display,
    required Function(double) onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 4),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: t.borderSubtle),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                label,
                style: FolioTypography.body(
                  color: t.inkPrimary,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Text(
                display,
                style: FolioTypography.mono(
                  color: t.signalCoral,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          Slider(
            value: value.clamp(min, max),
            min: min,
            max: max,
            activeColor: t.signalCoral,
            inactiveColor: t.borderSubtle,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader(FolioTokens t, String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: t.signalCoral, size: 17),
        const SizedBox(width: 7),
        Text(
          title,
          style: FolioTypography.display(color: t.inkPrimary, fontSize: 15),
        ),
      ],
    );
  }
}
