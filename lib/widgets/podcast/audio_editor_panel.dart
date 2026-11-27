import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/audio_processing_service.dart';

/// Audio Editor Panel for post-recording editing
/// Includes trim, effects, and background music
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

  final String audioPath;
  final Duration audioDuration;
  final Function(String) onProcessed;
  final Function(
    double pitch, 
    double speed, 
    double volume, 
    double bass, 
    double mid, 
    double treble,
    bool noiseReduction,
    bool voiceClarity,
    bool reverb,
    double reverbLevel,
  )? onSettingsChanged;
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
  });

  @override
  State<AudioEditorPanel> createState() => _AudioEditorPanelState();
}

class _AudioEditorPanelState extends State<AudioEditorPanel> {
  final AudioProcessingService _processor = AudioProcessingService();
  
  // Professional Effects
  late double _pitch;
  late double _speed;
  late double _volume;
  late double _bass;
  late double _mid;
  late double _treble;
  
  // Toggles
  late bool _noiseReduction;
  late bool _voiceClarity;
  late bool _reverb;
  late double _reverbLevel;
  
  // State
  bool _isProcessing = false;
  String? _processingStatus;

  @override
  void initState() {
    super.initState();
    _pitch = widget.initialPitch;
    _speed = widget.initialSpeed;
    _volume = widget.initialVolume;
    _bass = widget.initialBass;
    _mid = widget.initialMid;
    _treble = widget.initialTreble;
    _noiseReduction = widget.initialNoiseReduction;
    _voiceClarity = widget.initialVoiceClarity;
    _reverb = widget.initialReverb;
    _reverbLevel = widget.initialReverbLevel;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0D0D12),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Elegant Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.deepPurpleAccent.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.tune_rounded, color: Colors.deepPurpleAccent, size: 20),
                ),
                const SizedBox(width: 16),
                Text(
                  l10n.audioEditor ?? 'Stüdyo Mikseri',
                  style: GoogleFonts.poppins(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                if (widget.onCancel != null)
                  _buildHeaderCloseBtn(),
              ],
            ),
          ),
          
          const Divider(color: Colors.white10, height: 1),
          
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   // Master Controls (Pitch & Speed)
                  _buildSectionTitle('Temel Kontroller', Icons.settings_input_component),
                  const SizedBox(height: 16),
                  _buildMasterControls(),
                  
                  const SizedBox(height: 32),
                  
                  // Professional Equalizer
                  _buildSectionTitle('Profesyonel EQ (3-Bant)', Icons.equalizer),
                  const SizedBox(height: 16),
                  _buildEqualizerControls(),
                  
                  const SizedBox(height: 32),
                  
                  // Professional Tools
                  _buildSectionTitle('Stüdyo Araçları', Icons.auto_fix_high),
                  const SizedBox(height: 16),
                  _buildProfessionalTools(l10n),
                  
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
          
          // Process Button
          Padding(
            padding: const EdgeInsets.all(20),
            child: _buildProcessButton(l10n),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderCloseBtn() {
    return GestureDetector(
      onTap: widget.onCancel,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: Colors.white10, shape: BoxShape.circle),
        child: const Icon(Icons.close, color: Colors.white70, size: 18),
      ),
    );
  }

  void _notifyChanges() {
    widget.onSettingsChanged?.call(
      _pitch, _speed, _volume, _bass, _mid, _treble,
      _noiseReduction, _voiceClarity, _reverb, _reverbLevel
    );
  }

  Widget _buildMasterControls() {
      final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        _buildSliderTile(
          icon: Icons.height, 
          label: l10n.perdePitch, 
          value: _pitch, 
          min: 0.5, 
          max: 1.5, 
          color: Colors.blueAccent,
          displayValue: '${((_pitch - 1.0) * 100).toInt()}%',
          onChanged: (v) {
            setState(() => _pitch = v);
            _notifyChanges();
          }
        ),
        const SizedBox(height: 16),
        _buildSliderTile(
          icon: Icons.speed, 
          label: l10n.hizSpeed, 
          value: _speed, 
          min: 0.5, 
          max: 2.0, 
          color: Colors.orangeAccent,
          displayValue: '${_speed.toStringAsFixed(1)}x',
          onChanged: (v) {
            setState(() => _speed = v);
            _notifyChanges();
          }
        ),
      ],
    );
  }

  Widget _buildEqualizerControls() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        children: [
          _buildEQSlider('Bass', _bass, Colors.redAccent, (v) => setState(() { _bass = v; _notifyChanges(); })),
          const SizedBox(height: 12),
          _buildEQSlider('Mid', _mid, Colors.greenAccent, (v) => setState(() { _mid = v; _notifyChanges(); })),
          const SizedBox(height: 12),
          _buildEQSlider('Treble', _treble, Colors.lightBlueAccent, (v) => setState(() { _treble = v; _notifyChanges(); })),
        ],
      ),
    );
  }

  Widget _buildEQSlider(String label, double value, Color color, Function(double) onChanged) {
    return Row(
      children: [
        SizedBox(width: 45, child: Text(label, style: const TextStyle(color: Colors.white54, fontSize: 11))),
        Expanded(
          child: SliderTheme(
            data: SliderTheme.of(context).copyWith(trackHeight: 2, thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6)),
            child: Slider(value: value, min: -10, max: 10, onChanged: onChanged, activeColor: color, inactiveColor: Colors.white12),
          ),
        ),
        SizedBox(width: 40, child: Text('${value.toInt()} dB', style: GoogleFonts.robotoMono(color: Colors.white38, fontSize: 10))),
      ],
    );
  }

  Widget _buildSliderTile({
    required IconData icon, 
    required String label, 
    required double value, 
    required double min, 
    required double max, 
    required Color color,
    required String displayValue,
    required Function(double) onChanged
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.04), borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 16),
              const SizedBox(width: 12),
              Text(label, style: const TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500)),
              const Spacer(),
              Text(displayValue, style: GoogleFonts.robotoMono(color: color, fontSize: 13)),
            ],
          ),
          Slider(value: value, min: min, max: max, onChanged: onChanged, activeColor: color, inactiveColor: Colors.white12),
        ],
      ),
    );
  }

  Widget _buildProfessionalTools(AppLocalizations l10n) {
    return Column(
      children: [
        _buildPowerTool(
          Icons.record_voice_over, 
          'Ses Netleştirme', 
          'İnsan sesini ön plana çıkarır', 
          _voiceClarity, 
          (v) { 
            setState(() => _voiceClarity = v);
            _notifyChanges();
          }
        ),
        const SizedBox(height: 12),
        _buildPowerTool(
          Icons.noise_control_off, 
          'Parazit Filtresi', 
          'Arka plan dip sesini temizler', 
          _noiseReduction, 
          (v) {
             setState(() => _noiseReduction = v);
             _notifyChanges();
          }
        ),
        const SizedBox(height: 12),
         _buildPowerTool(
          Icons.waves_rounded, 
          'Stüdyo Yankısı', 
          'Derinlik ve dolgunluk katar', 
          _reverb, 
          (v) {
             setState(() => _reverb = v);
             _notifyChanges();
          },
          hasSlider: true,
          sliderValue: _reverbLevel,
          onSliderChanged: (v) {
             setState(() => _reverbLevel = v);
             _notifyChanges();
          }
        ),
      ],
    );
  }

  Widget _buildPowerTool(IconData icon, String title, String subtitle, bool isActive, Function(bool) onChanged, {bool hasSlider = false, double? sliderValue, Function(double)? onSliderChanged}) {
    return Container(
      decoration: BoxDecoration(
        color: isActive ? Colors.deepPurpleAccent.withOpacity(0.08) : Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isActive ? Colors.deepPurpleAccent.withOpacity(0.3) : Colors.transparent),
      ),
      child: Column(
        children: [
          SwitchListTile(
            secondary: Icon(icon, color: isActive ? Colors.deepPurpleAccent : Colors.white38, size: 20),
            title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
            subtitle: Text(subtitle, style: const TextStyle(color: Colors.white38, fontSize: 11)),
            value: isActive,
            onChanged: onChanged,
            activeColor: Colors.deepPurpleAccent,
          ),
          if (hasSlider && isActive)
            Padding(
              padding: const EdgeInsets.fromLTRB(60, 0, 20, 16),
              child: Slider(value: sliderValue ?? 0, min: 0, max: 0.7, onChanged: onSliderChanged, activeColor: Colors.deepPurpleAccent, inactiveColor: Colors.white10),
            ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: Colors.white38, size: 18),
        const SizedBox(width: 8),
        Text(
          title,
          style: GoogleFonts.poppins(
            color: Colors.white70,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }


  Widget _buildProcessButton(AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _isProcessing ? null : _processAudio,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.deepPurpleAccent,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          disabledBackgroundColor: Colors.deepPurple.withOpacity(0.3),
        ),
        child: _isProcessing
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  Text(_processingStatus ?? l10n.processing ?? 'İşleniyor...'),
                ],
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.check_circle_outline),
                  const SizedBox(width: 8),
                  Text(l10n.applyChanges ?? 'Değişiklikleri Uygula', 
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ],
              ),
      ),
    );
  }

  Future<void> _processAudio() async {
    setState(() {
      _isProcessing = true;
      _processingStatus = 'Hazırlanıyor...';
    });

    try {
      String currentPath = widget.audioPath;
      
      setState(() => _processingStatus = 'Efektler uygulanıyor...');
      
      final result = await _processor.applyMultipleEffects(
        inputPath: currentPath,
        noiseReduction: _noiseReduction,
        voiceClarity: _voiceClarity,
        bass: _bass,
        mid: _mid,
        treble: _treble,
        pitch: _pitch,
        speed: _speed,
        reverb: _reverb,
        reverbLevel: _reverbLevel,
      );
      
      if (result.success && result.outputPath != null) {
        currentPath = result.outputPath!;
      }
      
      setState(() => _processingStatus = 'Tamamlandı!');
      await Future.delayed(const Duration(milliseconds: 500));
      
      widget.onProcessed(currentPath);
    } catch (e) {
      setState(() => _processingStatus = 'Hata: $e');
      await Future.delayed(const Duration(seconds: 2));
    } finally {
      if (mounted) {
        setState(() {
          _isProcessing = false;
          _processingStatus = null;
        });
      }
    }
  }

  String _formatDuration(Duration duration) {
    final m = duration.inMinutes.toString().padLeft(2, '0');
    final s = (duration.inSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

}
