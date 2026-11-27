import 'package:flutter/material.dart';

class WaveformPainter extends CustomPainter {
  final List<double> amplitudes;
  final Color color;

  WaveformPainter({
    required this.amplitudes,
    this.color = Colors.redAccent,
  });
  
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    final width = size.width;
    final height = size.height;
    
    // Safety check
    if (amplitudes.isEmpty) return;
    
    final gap = width / amplitudes.length;

    for (int i = 0; i < amplitudes.length; i++) {
        // Amplitude is typically -160 (silence) to 0 (max volume).
        // Improved sensitivity: Consider silence floor at -80dB or even -100dB
        double rawDb = amplitudes[i];
        
        // Map -100dB..0dB to 0.0..1.0
        // (rawDb - minDb) / (maxDb - minDb)
        // (rawDb - (-100)) / (0 - (-100)) => (rawDb + 100) / 100
        
        double normalized = (rawDb + 80) / 80; 
        
        // Minimal visual height for connected look
        if (normalized < 0.1) normalized = 0.1; 
        if (normalized > 1.0) normalized = 1.0;
        
        // Add a bit of randomness/noise if it's very quiet but "recording" to show liveness?
        // No, keep it accurate.
        
        final barHeight = height * normalized;
        final x = i * gap;
        final y = (height - barHeight) / 2;
        
        canvas.drawLine(Offset(x, y), Offset(x, y + barHeight), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
