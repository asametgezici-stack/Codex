import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Represents a segment of recorded audio
class AudioSegment {
  final String id;
  final int startMs;
  final int endMs;
  final bool isDeleted;
  final String? label;

  AudioSegment({
    required this.id,
    required this.startMs,
    required this.endMs,
    this.isDeleted = false,
    this.label,
  });

  int get durationMs => endMs - startMs;

  AudioSegment copyWith({
    String? id,
    int? startMs,
    int? endMs,
    bool? isDeleted,
    String? label,
  }) {
    return AudioSegment(
      id: id ?? this.id,
      startMs: startMs ?? this.startMs,
      endMs: endMs ?? this.endMs,
      isDeleted: isDeleted ?? this.isDeleted,
      label: label ?? this.label,
    );
  }
}

/// Timeline widget showing audio segments with cut/trim functionality
class AudioSegmentTimeline extends StatefulWidget {
  final List<AudioSegment> segments;
  final int currentPositionMs;
  final int totalDurationMs;
  final bool isRecording;
  final Function(AudioSegment)? onSegmentTap;
  final Function(AudioSegment)? onSegmentDelete;
  final Function(int position)? onSeek;

  const AudioSegmentTimeline({
    super.key,
    required this.segments,
    required this.currentPositionMs,
    required this.totalDurationMs,
    this.isRecording = false,
    this.onSegmentTap,
    this.onSegmentDelete,
    this.onSeek,
  });

  @override
  State<AudioSegmentTimeline> createState() => _AudioSegmentTimelineState();
}

class _AudioSegmentTimelineState extends State<AudioSegmentTimeline> {
  AudioSegment? _selectedSegment;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: const Color(0xFF0D0D0D),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF2A2A2A)),
      ),
      child: Column(
        children: [
          // Time markers
          _buildTimeMarkers(),
          
          // Segments track
          Expanded(
            child: GestureDetector(
              onTapDown: (details) {
                if (widget.onSeek != null && widget.totalDurationMs > 0) {
                  final RenderBox box = context.findRenderObject() as RenderBox;
                  final localPosition = box.globalToLocal(details.globalPosition);
                  final progress = localPosition.dx / box.size.width;
                  final seekPosition = (progress * widget.totalDurationMs).toInt();
                  widget.onSeek!(seekPosition);
                }
              },
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final l10n = AppLocalizations.of(context)!;
                    return Stack(
                      children: [
                        // Background track
                        Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFF1A1A1A),
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        
                        // Segments
                        ...widget.segments.map((segment) {
                          return _buildSegment(segment, constraints.maxWidth);
                        }),
                        
                        // Playhead
                        if (widget.totalDurationMs > 0)
                          Positioned(
                            left: (widget.currentPositionMs / widget.totalDurationMs) * constraints.maxWidth - 1,
                            top: 0,
                            bottom: 0,
                            child: Container(
                              width: 2,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.white.withOpacity(0.5),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        
                        // Recording indicator (pulsing right edge)
                        if (widget.isRecording)
                          Positioned(
                            right: 0,
                            top: 0,
                            bottom: 0,
                            child: Container(
                              width: 4,
                              decoration: BoxDecoration(
                                color: Colors.red,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.red.withOpacity(0.8),
                                    blurRadius: 8,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
          
          // Selected segment info
          if (_selectedSegment != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: Row(
                children: [
                  Icon(
                    _selectedSegment!.isDeleted ? Icons.content_cut : Icons.mic,
                    size: 14,
                    color: _selectedSegment!.isDeleted ? Colors.red : Colors.green,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${_formatTime(_selectedSegment!.startMs)} - ${_formatTime(_selectedSegment!.endMs)}',
                    style: GoogleFonts.robotoMono(fontSize: 11, color: Colors.white70),
                  ),
                  const Spacer(),
                  if (_selectedSegment!.isDeleted)
                    Text(l10n.silinecek, style: TextStyle(color: Colors.red[400], fontSize: 11))
                  else
                    TextButton(
                      onPressed: () {
                        if (widget.onSegmentDelete != null) {
                          widget.onSegmentDelete!(_selectedSegment!);
                        }
                      },
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: const Size(50, 24),
                      ),
                      child: Text(l10n.deleteAction, style: TextStyle(color: Colors.red[400], fontSize: 11)),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTimeMarkers() {
    return Container(
      height: 20,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final markerCount = 5;
          final markers = <Widget>[];
          
          for (int i = 0; i <= markerCount; i++) {
            final time = (widget.totalDurationMs * i / markerCount).toInt();
            markers.add(
              Positioned(
                left: (i / markerCount) * constraints.maxWidth - 15,
                child: Text(
                  _formatTime(time),
                  style: GoogleFonts.robotoMono(fontSize: 9, color: Colors.grey[600]),
                ),
              ),
            );
          }
          
          return Stack(children: markers);
        },
      ),
    );
  }

  Widget _buildSegment(AudioSegment segment, double totalWidth) {
    if (widget.totalDurationMs == 0) return const SizedBox.shrink();
    
    final left = (segment.startMs / widget.totalDurationMs) * totalWidth;
    final width = (segment.durationMs / widget.totalDurationMs) * totalWidth;
    final isSelected = _selectedSegment?.id == segment.id;
    
    return Positioned(
      left: left,
      top: 4,
      bottom: 4,
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedSegment = isSelected ? null : segment;
          });
          if (widget.onSegmentTap != null) {
            widget.onSegmentTap!(segment);
          }
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: width.clamp(4.0, double.infinity),
          decoration: BoxDecoration(
            color: segment.isDeleted
                ? Colors.red.withOpacity(0.3)
                : isSelected
                    ? Colors.green.withOpacity(0.6)
                    : Colors.green.withOpacity(0.4),
            borderRadius: BorderRadius.circular(4),
            border: isSelected
                ? Border.all(color: Colors.white, width: 2)
                : segment.isDeleted
                    ? Border.all(color: Colors.red, width: 1)
                    : null,
          ),
          child: segment.isDeleted
              ? Center(
                  child: Icon(
                    Icons.content_cut,
                    size: 12,
                    color: Colors.red[300],
                  ),
                )
              : null,
        ),
      ),
    );
  }

  String _formatTime(int ms) {
    final duration = Duration(milliseconds: ms);
    final minutes = duration.inMinutes.toString().padLeft(2, '0');
    final seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}

/// Compact segment list for showing cut regions
class CutRegionsList extends StatelessWidget {
  final List<AudioSegment> cutRegions;
  final Function(AudioSegment)? onRemoveCut;

  const CutRegionsList({
    super.key,
    required this.cutRegions,
    this.onRemoveCut,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (cutRegions.isEmpty) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.content_cut, size: 14, color: Colors.red[400]),
              const SizedBox(width: 8),
              Text(l10n.cutRegions, style: TextStyle(color: Colors.red[400], fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: cutRegions.map((cut) {
              return Chip(
                backgroundColor: Colors.red.withOpacity(0.2),
                side: BorderSide(color: Colors.red.withOpacity(0.3)),
                padding: EdgeInsets.zero,
                labelPadding: const EdgeInsets.symmetric(horizontal: 8),
                label: Text(
                  '${_formatTime(cut.startMs)} - ${_formatTime(cut.endMs)}',
                  style: GoogleFonts.robotoMono(fontSize: 10, color: Colors.red[300]),
                ),
                deleteIcon: Icon(Icons.close, size: 14, color: Colors.red[300]),
                onDeleted: onRemoveCut != null ? () => onRemoveCut!(cut) : null,
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  String _formatTime(int ms) {
    final duration = Duration(milliseconds: ms);
    final minutes = duration.inMinutes.toString().padLeft(2, '0');
    final seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}
