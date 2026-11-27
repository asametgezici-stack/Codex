import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

/// Equalizer Panel with Bass and Treble controls
class EqualizerPanel extends StatefulWidget {
  final double initialBass;
  final double initialTreble;
  final Function(double bass, double treble) onChanged;
  final VoidCallback? onClose;

  const EqualizerPanel({
    super.key,
    this.initialBass = 0,
    this.initialTreble = 0,
    required this.onChanged,
    this.onClose,
  });

  @override
  State<EqualizerPanel> createState() => _EqualizerPanelState();
}

class _EqualizerPanelState extends State<EqualizerPanel> {
  late double _bass;
  late double _treble;

  // Preset configurations
  final List<_EQPreset> _presets = [
    _EQPreset(name: 'Normal', bass: 0, treble: 0, icon: Icons.equalizer),
    _EQPreset(name: 'Bass Boost', bass: 6, treble: -2, icon: Icons.speaker),
    _EQPreset(name: 'Treble Boost', bass: -2, treble: 6, icon: Icons.graphic_eq),
    _EQPreset(name: 'Podcast', bass: 2, treble: 4, icon: Icons.mic),
    _EQPreset(name: 'Audiobook', bass: 3, treble: 2, icon: Icons.menu_book),
    _EQPreset(name: 'Vocal', bass: -4, treble: 5, icon: Icons.record_voice_over),
  ];

  @override
  void initState() {
    super.initState();
    _bass = widget.initialBass;
    _treble = widget.initialTreble;
  }

  void _applyPreset(_EQPreset preset) {
    HapticFeedback.lightImpact();
    setState(() {
      _bass = preset.bass;
      _treble = preset.treble;
    });
    widget.onChanged(_bass, _treble);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E24),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          Row(
            children: [
              const Icon(Icons.equalizer, color: Colors.deepPurpleAccent, size: 24),
              const SizedBox(width: 12),
              Text(
                l10n.equalizer ?? 'Ekolayzır',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              if (widget.onClose != null)
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.white54),
                  onPressed: widget.onClose,
                ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Presets
          SizedBox(
            height: 80,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _presets.length,
              itemBuilder: (context, index) {
                final preset = _presets[index];
                final isActive = _bass == preset.bass && _treble == preset.treble;
                
                return GestureDetector(
                  onTap: () => _applyPreset(preset),
                  child: Container(
                    width: 80,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      color: isActive 
                          ? Colors.deepPurpleAccent.withOpacity(0.2)
                          : Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(16),
                      border: isActive 
                          ? Border.all(color: Colors.deepPurpleAccent)
                          : null,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          preset.icon,
                          color: isActive ? Colors.deepPurpleAccent : Colors.white54,
                          size: 24,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          preset.name,
                          style: GoogleFonts.poppins(
                            color: isActive ? Colors.deepPurpleAccent : Colors.white54,
                            fontSize: 10,
                            fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          
          const SizedBox(height: 32),
          
          // Bass slider
          _buildSlider(
            label: l10n.bass ?? 'Bas',
            value: _bass,
            icon: Icons.speaker,
            color: Colors.orangeAccent,
            onChanged: (v) {
              setState(() => _bass = v);
              widget.onChanged(_bass, _treble);
            },
          ),
          
          const SizedBox(height: 24),
          
          // Treble slider
          _buildSlider(
            label: l10n.treble ?? 'Tiz',
            value: _treble,
            icon: Icons.graphic_eq,
            color: Colors.cyanAccent,
            onChanged: (v) {
              setState(() => _treble = v);
              widget.onChanged(_bass, _treble);
            },
          ),
          
          const SizedBox(height: 24),
          
          // Reset button
          TextButton.icon(
            onPressed: () {
              setState(() {
                _bass = 0;
                _treble = 0;
              });
              widget.onChanged(0, 0);
            },
            icon: const Icon(Icons.refresh, size: 18),
            label: Text(l10n.reset ?? 'Sıfırla'),
            style: TextButton.styleFrom(foregroundColor: Colors.white54),
          ),
        ],
      ),
    );
  }

  Widget _buildSlider({
    required String label,
    required double value,
    required IconData icon,
    required Color color,
    required Function(double) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: GoogleFonts.poppins(color: Colors.white70, fontSize: 14),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${value >= 0 ? '+' : ''}${value.toStringAsFixed(1)} dB',
                style: GoogleFonts.robotoMono(
                  color: color,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: color,
            inactiveTrackColor: color.withOpacity(0.2),
            thumbColor: Colors.white,
            trackHeight: 6,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 20),
          ),
          child: Slider(
            value: value,
            min: -10,
            max: 10,
            divisions: 40,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

class _EQPreset {
  final String name;
  final double bass;
  final double treble;
  final IconData icon;

  const _EQPreset({
    required this.name,
    required this.bass,
    required this.treble,
    required this.icon,
  });
}
