import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// SoundCloud-style ephemeral floating reactions that drift next to paragraphs
class FloatingParagraphReactions extends StatefulWidget {
  final int paragraphIndex;
  final bool isDark;

  const FloatingParagraphReactions({
    super.key,
    required this.paragraphIndex,
    required this.isDark,
  });

  @override
  State<FloatingParagraphReactions> createState() =>
      _FloatingParagraphReactionsState();
}

class _FloatingParagraphReactionsState extends State<FloatingParagraphReactions>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  String? _reactionText;
  String? _reactionEmoji;
  bool _isVisible = false;
  Timer? _timer;

  // Curated list of reader reactions mapped deterministically to paragraphs
  static const List<Map<String, String>> _sampleReactions = [
    {'emoji': '🔥', 'text': 'Tüyler diken diken!'},
    {'emoji': '😱', 'text': 'Bunu hiç beklemiyordum'},
    {'emoji': '💔', 'text': 'Ah be...'},
    {'emoji': '⚡', 'text': 'Müthiş olay örgüsü'},
    {'emoji': '🕵️', 'text': 'Katili şimdi anladım'},
    {'emoji': '❤️', 'text': 'Favori repliğim oldu'},
  ];

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );

    _fadeAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.0), weight: 30),
      TweenSequenceItem(tween: ConstantTween(1.0), weight: 40),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.0), weight: 30),
    ]).animate(CurvedAnimation(parent: _animController, curve: Curves.easeInOut));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.3, 0.1),
      end: const Offset(0.0, -0.3),
    ).animate(CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic));

    // Show reaction periodically for select paragraphs
    if (widget.paragraphIndex % 2 == 1) {
      final sample = _sampleReactions[widget.paragraphIndex % _sampleReactions.length];
      _reactionEmoji = sample['emoji'];
      _reactionText = sample['text'];

      _timer = Timer(Duration(milliseconds: 600 + (widget.paragraphIndex * 400) % 2000), () {
        if (mounted) {
          setState(() => _isVisible = true);
          _animController.forward().then((_) {
            if (mounted) setState(() => _isVisible = false);
          });
        }
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isVisible || _reactionText == null) {
      return const SizedBox.shrink();
    }

    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Container(
          margin: const EdgeInsets.only(left: 8, bottom: 4),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: widget.isDark
                ? const Color(0xFF252542).withValues(alpha: 0.85)
                : Colors.white.withValues(alpha: 0.95),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: widget.isDark
                  ? Colors.white.withValues(alpha: 0.15)
                  : Colors.black.withValues(alpha: 0.08),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.12),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_reactionEmoji ?? '💬', style: const TextStyle(fontSize: 13)),
              const SizedBox(width: 5),
              Text(
                _reactionText!,
                style: GoogleFonts.outfit(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: widget.isDark ? Colors.white : Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
