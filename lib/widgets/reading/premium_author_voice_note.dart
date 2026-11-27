import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../services/voice_note_service.dart';

/// Premium Author Voice Note Card Widget
/// Displays author's voice note for a chapter with professional player
class PremiumAuthorVoiceNote extends StatefulWidget {
  final String audioUrl;
  final String authorName;
  final String? authorPhoto;
  final String? chapterTitle;
  final Color? backgroundColor;
  final Color? textColor;

  const PremiumAuthorVoiceNote({
    super.key,
    required this.audioUrl,
    required this.authorName,
    this.authorPhoto,
    this.chapterTitle,
    this.backgroundColor,
    this.textColor,
  });

  @override
  State<PremiumAuthorVoiceNote> createState() => _PremiumAuthorVoiceNoteState();
}

class _PremiumAuthorVoiceNoteState extends State<PremiumAuthorVoiceNote>
    with SingleTickerProviderStateMixin {
  final VoiceNoteService _voiceNoteService = VoiceNoteService();
  
  bool _isPlaying = false;
  bool _isExpanded = false;
  Duration _position = Duration.zero;
  Duration _duration = const Duration(seconds: 60); // Default until loaded
  
  late AnimationController _waveController;
  final List<double> _waveValues = List.generate(30, (i) => 0.3 + (i % 3) * 0.2);

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _waveController.dispose();
    _voiceNoteService.stopPlayback();
    super.dispose();
  }

  void _togglePlay() {
    if (_isPlaying) {
      _voiceNoteService.stopPlayback();
      _waveController.stop();
    } else {
      _voiceNoteService.playVoiceNote('author_note', widget.audioUrl);
      _waveController.repeat();
    }
    setState(() => _isPlaying = !_isPlaying);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bgColor = widget.backgroundColor ?? const Color(0xFF1A1A1A);
    final txtColor = widget.textColor ?? Colors.white;
    final isDark = bgColor.computeLuminance() < 0.5;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [
                  const Color(0xFF2A1F3D),
                  const Color(0xFF1A1A2E),
                ]
              : [
                  Colors.orange.shade50,
                  Colors.amber.shade50,
                ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.orange.withOpacity(0.3),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => setState(() => _isExpanded = !_isExpanded),
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header Row
                Row(
                  children: [
                    // Author Avatar with glow
                    Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              if (_isPlaying)
                                BoxShadow(
                                  color: Colors.orange.withOpacity(0.5),
                                  blurRadius: 15,
                                  spreadRadius: 2,
                                ),
                            ],
                          ),
                          child: CircleAvatar(
                            radius: 24,
                            backgroundColor: Colors.orange.shade100,
                            backgroundImage: widget.authorPhoto != null
                                ? CachedNetworkImageProvider(widget.authorPhoto!)
                                : null,
                            child: widget.authorPhoto == null
                                ? Icon(Icons.person, color: Colors.orange.shade700)
                                : null,
                          ),
                        ),
                        // Mic badge
                        Positioned(
                          right: -2,
                          bottom: -2,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.orange,
                              shape: BoxShape.circle,
                              border: Border.all(color: bgColor, width: 2),
                            ),
                            child: const Icon(Icons.mic, size: 10, color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(width: 12),
                    
                    // Title and Author
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.spatial_audio_off,
                                size: 14,
                                color: Colors.orange.shade300,
                              ),
                              const SizedBox(width: 4),
                              Text(l10n.authorNoteTab, style: GoogleFonts.montserrat(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.orange,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            widget.authorName,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Play Button
                    GestureDetector(
                      onTap: _togglePlay,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Colors.orange.shade400,
                              Colors.deepOrange.shade400,
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.orange.withOpacity(_isPlaying ? 0.5 : 0.3),
                              blurRadius: _isPlaying ? 15 : 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Icon(
                          _isPlaying ? Icons.pause : Icons.play_arrow,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                    ),
                  ],
                ),
                
                // Expanded content - Waveform
                if (_isExpanded || _isPlaying) ...[
                  const SizedBox(height: 16),
                  
                  // Waveform visualization
                  AnimatedBuilder(
                    animation: _waveController,
                    builder: (context, child) {
                      final l10n = AppLocalizations.of(context)!;
                      return SizedBox(
                        height: 40,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: List.generate(_waveValues.length, (index) {
                            final animValue = _isPlaying
                                ? 0.3 + 0.7 * ((_waveController.value + index / _waveValues.length) % 1.0)
                                : _waveValues[index];
                            
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 100),
                              width: 3,
                              height: 40 * animValue,
                              decoration: BoxDecoration(
                                color: index / _waveValues.length < (_position.inMilliseconds / _duration.inMilliseconds.clamp(1, double.infinity))
                                    ? Colors.orange
                                    : Colors.orange.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            );
                          }),
                        ),
                      );
                    },
                  ),
                  
                  const SizedBox(height: 8),
                  
                  // Progress info
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _formatDuration(_position),
                        style: TextStyle(
                          fontSize: 11,
                          color: isDark ? Colors.white54 : Colors.black45,
                          fontFamily: 'monospace',
                        ),
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.headphones,
                            size: 12,
                            color: isDark ? Colors.white38 : Colors.black38,
                          ),
                          const SizedBox(width: 4),
                          Text(l10n.audioNote, style: TextStyle(
                              fontSize: 10,
                              color: isDark ? Colors.white38 : Colors.black38,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        _formatDuration(_duration),
                        style: TextStyle(
                          fontSize: 11,
                          color: isDark ? Colors.white54 : Colors.black45,
                          fontFamily: 'monospace',
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}

/// Compact voice note indicator for chapter list
class VoiceNoteIndicator extends StatelessWidget {
  final bool hasVoiceNote;
  final VoidCallback? onTap;

  const VoiceNoteIndicator({
    super.key,
    required this.hasVoiceNote,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (!hasVoiceNote) return const SizedBox.shrink();

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.orange.withOpacity(0.15),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.orange.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.mic, size: 12, color: Colors.orange.shade600),
            const SizedBox(width: 4),
            Text(l10n.authorNoteTab, style: TextStyle(
                fontSize: 10,
                color: Colors.orange.shade700,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
