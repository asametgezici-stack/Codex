import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

/// Recording state enum
enum RecordingState { idle, recording, paused, reviewing }

/// Professional Studio Control Deck Widget
class StudioControlDeck extends StatefulWidget {
  final RecordingState state;
  final int recordingSeconds;
  final VoidCallback onRecord;
  final VoidCallback onPause;
  final VoidCallback onResume;
  final VoidCallback onStop;
  final VoidCallback? onSettings;
  final VoidCallback? onEffects;
  final VoidCallback? onMarker;

  const StudioControlDeck({
    super.key,
    required this.state,
    required this.recordingSeconds,
    required this.onRecord,
    required this.onPause,
    required this.onResume,
    required this.onStop,
    this.onSettings,
    this.onEffects,
    this.onMarker,
  });

  @override
  State<StudioControlDeck> createState() => _StudioControlDeckState();
}

class _StudioControlDeckState extends State<StudioControlDeck>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  String get _formattedTime {
    final hours = widget.recordingSeconds ~/ 3600;
    final minutes = (widget.recordingSeconds % 3600) ~/ 60;
    final seconds = widget.recordingSeconds % 60;
    
    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    }
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1E1E1E), Color(0xFF141414)],
        ),
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 30,
            spreadRadius: 5,
            offset: const Offset(0, 10),
          ),
        ],
        border: Border.all(
          color: const Color(0xFF2A2A2A),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Recording status indicator
          _buildStatusIndicator(),
          
          const SizedBox(height: 24),
          
          // Time display
          _buildTimeDisplay(),
          
          const SizedBox(height: 32),
          
          // Transport controls
          _buildTransportControls(),
          
          const SizedBox(height: 24),
          
          // Additional controls
          _buildAdditionalControls(),
        ],
      ),
    );
  }

  Widget _buildStatusIndicator() {
    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        Color statusColor;
        String statusText;
        IconData statusIcon;
        
        switch (widget.state) {
          case RecordingState.recording:
            statusColor = Colors.red;
            statusText = 'KAYIT YAPILIYOR';
            statusIcon = Icons.fiber_manual_record;
            break;
          case RecordingState.paused:
            statusColor = Colors.amber;
            statusText = 'DURAKLATILDI';
            statusIcon = Icons.pause;
            break;
          case RecordingState.reviewing:
            statusColor = Colors.blue;
            statusText = 'İNCELENİYOR';
            statusIcon = Icons.play_arrow;
            break;
          default:
            statusColor = Colors.grey;
            statusText = 'HAZIR';
            statusIcon = Icons.mic_none;
        }

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: statusColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: statusColor.withOpacity(
                widget.state == RecordingState.recording
                    ? 0.3 + _pulseController.value * 0.4
                    : 0.3,
              ),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: statusColor,
                  boxShadow: widget.state == RecordingState.recording
                      ? [
                          BoxShadow(
                            color: statusColor.withOpacity(_pulseController.value * 0.8),
                            blurRadius: 8,
                            spreadRadius: 2,
                          ),
                        ]
                      : null,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                statusText,
                style: GoogleFonts.robotoMono(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                  color: statusColor,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTimeDisplay() {
    return Column(
      children: [
        Text(
          _formattedTime,
          style: GoogleFonts.robotoMono(
            fontSize: 64,
            fontWeight: FontWeight.w200,
            color: widget.state == RecordingState.recording
                ? Colors.red
                : widget.state == RecordingState.paused
                    ? Colors.amber
                    : Colors.white,
            letterSpacing: 4,
          ),
        ),
        if (widget.state == RecordingState.paused)
          Text(
            'Devam etmek için Record\'a basın',
            style: TextStyle(fontSize: 12, color: Colors.amber[600]),
          ),
      ],
    );
  }

  Widget _buildTransportControls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Stop button (when recording or paused)
        if (widget.state == RecordingState.recording ||
            widget.state == RecordingState.paused)
          _buildControlButton(
            icon: Icons.stop,
            color: Colors.white,
            backgroundColor: const Color(0xFF333333),
            size: 56,
            onTap: () {
              HapticFeedback.heavyImpact();
              widget.onStop();
            },
          ),
        
        if (widget.state == RecordingState.recording ||
            widget.state == RecordingState.paused)
          const SizedBox(width: 24),
        
        // Main Record/Pause/Resume button
        _buildMainButton(),
        
        if (widget.state == RecordingState.recording)
          const SizedBox(width: 24),
        
        // Pause button (when recording)
        if (widget.state == RecordingState.recording)
          _buildControlButton(
            icon: Icons.pause,
            color: Colors.amber,
            backgroundColor: Colors.amber.withOpacity(0.2),
            size: 56,
            onTap: () {
              HapticFeedback.mediumImpact();
              widget.onPause();
            },
          ),
      ],
    );
  }

  Widget _buildMainButton() {
    final isRecording = widget.state == RecordingState.recording;
    final isPaused = widget.state == RecordingState.paused;
    
    return GestureDetector(
      onTap: () {
        HapticFeedback.heavyImpact();
        if (isPaused) {
          widget.onResume();
        } else if (isRecording) {
          widget.onStop();
        } else {
          widget.onRecord();
        }
      },
      child: AnimatedBuilder(
        animation: _pulseController,
        builder: (context, child) {
          final double scale = isRecording ? 1.0 + _pulseController.value * 0.05 : 1.0;
          final double glowRadius = isRecording ? 20 + _pulseController.value * 15 : 15;
          
          return Transform.scale(
            scale: scale,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isPaused
                    ? Colors.amber
                    : isRecording
                        ? Colors.red.withOpacity(0.2)
                        : Colors.red,
                border: Border.all(
                  color: isPaused ? Colors.amber : Colors.red,
                  width: 4,
                ),
                boxShadow: [
                  BoxShadow(
                    color: (isPaused ? Colors.amber : Colors.red)
                        .withOpacity(isRecording ? _pulseController.value * 0.6 : 0.3),
                    blurRadius: glowRadius,
                    spreadRadius: isRecording ? 5 : 2,
                  ),
                ],
              ),
              child: Icon(
                isPaused
                    ? Icons.play_arrow
                    : isRecording
                        ? Icons.stop
                        : Icons.mic,
                color: Colors.white,
                size: 48,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required Color color,
    required Color backgroundColor,
    required double size,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: backgroundColor,
          border: Border.all(color: color.withOpacity(0.3), width: 2),
        ),
        child: Icon(icon, color: color, size: size * 0.5),
      ),
    );
  }

  Widget _buildAdditionalControls() {
      final l10n = AppLocalizations.of(context)!;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildSmallButton(
          icon: Icons.tune,
          label: 'Ayarlar',
          onTap: widget.onSettings,
        ),
        _buildSmallButton(
          icon: Icons.bookmark_add,
          label: l10n.isaret,
          onTap: widget.onMarker,
        ),
        _buildSmallButton(
          icon: Icons.music_note,
          label: 'Efektler',
          onTap: widget.onEffects,
        ),
      ],
    );
  }

  Widget _buildSmallButton({
    required IconData icon,
    required String label,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap != null
          ? () {
              HapticFeedback.lightImpact();
              onTap();
            }
          : null,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.grey[400], size: 24),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(fontSize: 10, color: Colors.grey[500]),
            ),
          ],
        ),
      ),
    );
  }
}

/// Compact control bar for review mode
class ReviewControlBar extends StatelessWidget {
  final bool isPlaying;
  final Duration position;
  final Duration duration;
  final VoidCallback onPlayPause;
  final Function(Duration) onSeek;
  final VoidCallback? onRerecord;
  final VoidCallback? onSave;

  const ReviewControlBar({
    super.key,
    required this.isPlaying,
    required this.position,
    required this.duration,
    required this.onPlayPause,
    required this.onSeek,
    this.onRerecord,
    this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2A2A2A)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Progress slider
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 4,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 16),
              activeTrackColor: Colors.redAccent,
              inactiveTrackColor: Colors.white24,
              thumbColor: Colors.white,
            ),
            child: Slider(
              value: position.inMilliseconds.toDouble().clamp(0, duration.inMilliseconds.toDouble()),
              max: duration.inMilliseconds.toDouble().clamp(1, double.infinity),
              onChanged: (value) => onSeek(Duration(milliseconds: value.toInt())),
            ),
          ),
          
          // Time display
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _formatDuration(position),
                  style: GoogleFonts.robotoMono(fontSize: 12, color: Colors.white70),
                ),
                Text(
                  _formatDuration(duration),
                  style: GoogleFonts.robotoMono(fontSize: 12, color: Colors.white70),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Control buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              if (onRerecord != null)
                TextButton.icon(
                  onPressed: onRerecord,
                  icon: const Icon(Icons.refresh, color: Colors.white54),
                  label: const Text('Tekrar', style: TextStyle(color: Colors.white54)),
                ),
              
              GestureDetector(
                onTap: onPlayPause,
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.redAccent,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.red.withOpacity(0.3),
                        blurRadius: 15,
                      ),
                    ],
                  ),
                  child: Icon(
                    isPlaying ? Icons.pause : Icons.play_arrow,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
              ),
              
              if (onSave != null)
                TextButton.icon(
                  onPressed: onSave,
                  icon: const Icon(Icons.check, color: Colors.green),
                  label: Text(l10n.save, style: TextStyle(color: Colors.green)),
                ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}
