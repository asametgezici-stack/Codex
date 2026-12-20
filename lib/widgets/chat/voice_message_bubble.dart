import 'dart:async';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import '../../theme/mobile_folio_theme.dart';

class VoiceMessageBubble extends StatefulWidget {
  final String audioUrl;
  final int? durationMs;
  final List<double> waveform;
  final bool isMe;
  final bool useContrastInk;

  const VoiceMessageBubble({
    super.key,
    required this.audioUrl,
    this.durationMs,
    this.waveform = const [],
    required this.isMe,
    required this.useContrastInk,
  });

  @override
  State<VoiceMessageBubble> createState() => _VoiceMessageBubbleState();
}

class _VoiceMessageBubbleState extends State<VoiceMessageBubble> {
  AudioPlayer? _player;
  StreamSubscription<Duration>? _posSub;
  StreamSubscription<PlayerState>? _stateSub;
  StreamSubscription<Duration?>? _durSub;

  bool _isLoading = false;
  bool _isPlaying = false;
  bool _hasError = false;
  double _speed = 1.0;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;

  static const List<double> _fallbackBars = [
    0.28, 0.55, 0.78, 0.42, 0.92, 0.64, 0.35, 0.74, 0.88, 0.50,
    0.32, 0.68, 0.95, 0.60, 0.40, 0.82, 0.72, 0.48, 0.62, 0.36,
    0.58, 0.80, 0.44, 0.30,
  ];

  @override
  void initState() {
    super.initState();
    if (widget.durationMs != null && widget.durationMs! > 0) {
      _duration = Duration(milliseconds: widget.durationMs!);
    }
  }

  @override
  void dispose() {
    _posSub?.cancel();
    _stateSub?.cancel();
    _durSub?.cancel();
    _player?.dispose();
    super.dispose();
  }

  Future<void> _ensurePlayerLoaded() async {
    if (_player != null) return;
    setState(() {
      _isLoading = true;
      _hasError = false;
    });
    final player = AudioPlayer();
    _player = player;
    try {
      final loadedDuration = await player.setUrl(widget.audioUrl);
      if (loadedDuration != null && loadedDuration.inMilliseconds > 0) {
        _duration = loadedDuration;
      }
      _posSub = player.positionStream.listen((pos) {
        if (mounted) setState(() => _position = pos);
      });
      _durSub = player.durationStream.listen((dur) {
        if (dur != null && dur.inMilliseconds > 0 && mounted) {
          setState(() => _duration = dur);
        }
      });
      _stateSub = player.playerStateStream.listen((state) {
        if (!mounted) return;
        if (state.processingState == ProcessingState.completed) {
          player.seek(Duration.zero);
          player.pause();
          setState(() {
            _isPlaying = false;
            _position = Duration.zero;
          });
        } else {
          setState(() => _isPlaying = state.playing);
        }
      });
    } catch (_) {
      if (mounted) setState(() => _hasError = true);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _togglePlay() async {
    if (widget.audioUrl.isEmpty) return;
    await _ensurePlayerLoaded();
    if (_hasError || _player == null) return;
    if (_isPlaying) {
      await _player!.pause();
    } else {
      await _player!.setSpeed(_speed);
      await _player!.play();
    }
  }

  Future<void> _cycleSpeed() async {
    final next = _speed == 1.0 ? 1.5 : (_speed == 1.5 ? 2.0 : 1.0);
    setState(() => _speed = next);
    if (_player != null) {
      await _player!.setSpeed(next);
    }
  }

  Future<void> _seekToRatio(double ratio) async {
    await _ensurePlayerLoaded();
    if (_player == null || _duration.inMilliseconds <= 0) return;
    final targetMs = (_duration.inMilliseconds * ratio.clamp(0.0, 1.0)).round();
    await _player!.seek(Duration(milliseconds: targetMs));
  }

  String _formatDuration(Duration d) {
    final totalSecs = d.inSeconds.clamp(0, 3599);
    final mins = totalSecs ~/ 60;
    final secs = totalSecs % 60;
    return '$mins:${secs.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final primaryFg = widget.useContrastInk ? t.contrastInk : t.inkPrimary;
    final mutedFg = widget.useContrastInk
        ? t.contrastInk.withValues(alpha: 0.42)
        : t.inkMuted.withValues(alpha: 0.45);
    final accent = t.signalCoral;

    final bars =
        widget.waveform.length >= 8 ? widget.waveform.take(28).toList() : _fallbackBars;
    final double progress = (_duration.inMilliseconds > 0)
        ? (_position.inMilliseconds / _duration.inMilliseconds).clamp(0.0, 1.0)
        : 0.0;

    return SizedBox(
      width: 232,
      child: Row(
        children: [
          GestureDetector(
            onTap: _togglePlay,
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: accent,
                shape: BoxShape.circle,
              ),
              child: _isLoading
                  ? const Padding(
                      padding: EdgeInsets.all(10),
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Icon(
                      _hasError
                          ? Icons.error_outline_rounded
                          : (_isPlaying
                              ? Icons.pause_rounded
                              : Icons.play_arrow_rounded),
                      color: Colors.white,
                      size: 22,
                    ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                LayoutBuilder(
                  builder: (ctx, constraints) {
                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTapDown: (details) {
                        if (constraints.maxWidth > 0) {
                          _seekToRatio(
                              details.localPosition.dx / constraints.maxWidth);
                        }
                      },
                      child: SizedBox(
                        height: 26,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: List.generate(bars.length, (i) {
                            final barRatio = (i + 1) / bars.length;
                            final isPlayed = barRatio <= progress;
                            final h = (bars[i].clamp(0.15, 1.0) * 22).clamp(4.0, 22.0);
                            return Container(
                              width: 3,
                              height: h,
                              decoration: BoxDecoration(
                                color: isPlayed ? accent : mutedFg,
                                borderRadius: BorderRadius.circular(2),
                              ),
                            );
                          }),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _isPlaying || _position.inMilliseconds > 0
                          ? _formatDuration(_position)
                          : _formatDuration(_duration),
                      style: FolioTypography.mono(
                        color: primaryFg.withValues(alpha: 0.78),
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    GestureDetector(
                      onTap: _cycleSpeed,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 1.5),
                        decoration: BoxDecoration(
                          color: widget.useContrastInk
                              ? t.contrastInk.withValues(alpha: 0.14)
                              : t.surfaceElevated,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          '${_speed == _speed.roundToDouble() ? _speed.toInt() : _speed}x',
                          style: FolioTypography.mono(
                            color: primaryFg,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
