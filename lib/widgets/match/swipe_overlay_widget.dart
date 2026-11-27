import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class SwipeOverlayWidget extends StatelessWidget {
  final double x;
  final double y;

  const SwipeOverlayWidget({super.key, required this.x, required this.y});

  @override
  Widget build(BuildContext context) {
    double angle = 0;
    String? text;
    Color? color;

    final l10n = AppLocalizations.of(context)!;

    if (y < -10) {
        final l10n = AppLocalizations.of(context)!;
      angle = 0;
      text = l10n.superLike;
      color = Colors.cyanAccent;
    } else if (x > 10) {
      angle = -0.3;
      text = l10n.like;
      color = Colors.greenAccent;
    } else if (x < -10) {
      angle = 0.3;
      text = l10n.nope;
      color = Colors.redAccent;
    }

    if (text == null) return const SizedBox.shrink();

    double opacity = (x.abs() / 100).clamp(0.0, 1.0);
    if (y.abs() > x.abs()) {
      opacity = (y.abs() / 100).clamp(0.0, 1.0);
    }

    return Align(
      alignment: y < -10
          ? Alignment.center
          : (x > 0 ? Alignment.topLeft : Alignment.topRight),
      child: Padding(
        padding: const EdgeInsets.all(40.0),
        child: Transform.rotate(
          angle: angle,
          child: Opacity(
            opacity: opacity,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
              decoration: BoxDecoration(
                border: Border.all(color: color!, width: 6.0),
                borderRadius: BorderRadius.circular(15.0),
              ),
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: color,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
