import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

/// A widget that hides spoiler content behind a blurred overlay.
/// Tap to reveal. Supports customizable blur intensity and labels.
class SpoilerText extends StatefulWidget {
  final String text;
  final TextStyle? style;
  final String? label;
  final double blurRadius;

  const SpoilerText({
    super.key,
    required this.text,
    this.style,
    this.label,
    this.blurRadius = 10.0,
  });

  @override
  State<SpoilerText> createState() => _SpoilerTextState();
}

class _SpoilerTextState extends State<SpoilerText>
    with SingleTickerProviderStateMixin {
  bool _revealed = false;
  late AnimationController _animController;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _fadeAnim = CurvedAnimation(
      parent: _animController,
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() => _revealed = !_revealed);
    if (_revealed) {
      _animController.forward();
    } else {
      _animController.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final effectiveLabel = widget.label ?? l10n.spoilerLabel;
    final defaultStyle = widget.style ??
        TextStyle(
          color: isDark ? Colors.white : Colors.black87,
          fontSize: 14,
          height: 1.5,
        );

    return GestureDetector(
      onTap: _toggle,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: _revealed
              ? Colors.transparent
              : (isDark
                  ? Colors.white.withOpacity(0.05)
                  : Colors.grey.shade200),
          borderRadius: BorderRadius.circular(8),
          border: _revealed
              ? null
              : Border.all(
                  color: isDark
                      ? Colors.orange.withOpacity(0.3)
                      : Colors.orange.withOpacity(0.4),
                ),
        ),
        child: _revealed
            ? FadeTransition(
                opacity: _fadeAnim,
                child: Text(widget.text, style: defaultStyle),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.visibility_off,
                      size: 16, color: Colors.orange),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      effectiveLabel,
                      style: GoogleFonts.outfit(
                        color: Colors.orange,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

/// A container that wraps any widget with a spoiler blur effect.
/// Use for images, cards, or complex content.
class SpoilerContainer extends StatefulWidget {
  final Widget child;
  final String? label;

  const SpoilerContainer({
    super.key,
    required this.child,
    this.label,
  });

  @override
  State<SpoilerContainer> createState() => _SpoilerContainerState();
}

class _SpoilerContainerState extends State<SpoilerContainer> {
  bool _revealed = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final effectiveLabel = widget.label ?? l10n.spoilerLabel;

    return GestureDetector(
      onTap: () => setState(() => _revealed = !_revealed),
      child: Stack(
        children: [
          // Actual content
          AnimatedOpacity(
            opacity: _revealed ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 400),
            child: widget.child,
          ),
          // Spoiler overlay
          if (!_revealed)
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF1A1A2E)
                      : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.visibility_off,
                          color: Colors.orange.withOpacity(0.7), size: 32),
                      const SizedBox(height: 8),
                      Text(
                        effectiveLabel,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.outfit(
                          color: Colors.orange,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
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
}
