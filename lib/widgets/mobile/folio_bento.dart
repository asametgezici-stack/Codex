import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../theme/mobile_folio_theme.dart';

/// Core Bento module container implementing Kinetic Folio's `22dp` outer radius
/// and `1dp` hairline grid border with optional spring touch response.
class FolioBentoCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final EdgeInsetsGeometry padding;
  final Color? backgroundColor;
  final Color? borderColor;
  final double borderRadius;
  final Gradient? gradient;
  final bool enableHaptics;

  const FolioBentoCard({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.padding = const EdgeInsets.all(14),
    this.backgroundColor,
    this.borderColor,
    this.borderRadius = FolioMetrics.outerRadius,
    this.gradient,
    this.enableHaptics = true,
  });

  @override
  State<FolioBentoCard> createState() => _FolioBentoCardState();
}

class _FolioBentoCardState extends State<FolioBentoCard> {
  bool _isPressed = false;

  bool get _interactive => widget.onTap != null || widget.onLongPress != null;

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final box = AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOutCubic,
      padding: widget.padding,
      decoration: BoxDecoration(
        color: widget.gradient == null
            ? (widget.backgroundColor ?? t.surfaceCard)
            : null,
        gradient: widget.gradient,
        borderRadius: BorderRadius.circular(widget.borderRadius),
        border: Border.all(
          color: _isPressed
              ? t.signalCoral.withValues(alpha: 0.7)
              : (widget.borderColor ?? t.borderSubtle),
          width: FolioMetrics.hairline,
        ),
      ),
      child: widget.child,
    );

    if (!_interactive) return box;

    return GestureDetector(
      onTapDown: (_) {
        if (widget.enableHaptics) HapticFeedback.selectionClick();
        setState(() => _isPressed = true);
      },
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onTap,
      onLongPress: widget.onLongPress,
      behavior: HitTestBehavior.opaque,
      child: AnimatedScale(
        scale: _isPressed ? 0.972 : 1.0,
        duration: Duration(milliseconds: _isPressed ? 90 : 200),
        curve: _isPressed ? Curves.easeOutCubic : Curves.easeOutBack,
        child: box,
      ),
    );
  }
}

/// Crisp `6dp` technical tag badge using monospace tabular typography.
class FolioMonoBadge extends StatelessWidget {
  final String label;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? borderColor;
  final IconData? icon;
  final double fontSize;
  final EdgeInsetsGeometry padding;

  const FolioMonoBadge({
    super.key,
    required this.label,
    this.backgroundColor,
    this.textColor,
    this.borderColor,
    this.icon,
    this.fontSize = 10,
    this.padding = const EdgeInsets.symmetric(horizontal: 7, vertical: 3.5),
  });

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final fg = textColor ?? t.inkPrimary;
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor ?? t.surfaceElevated,
        borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
        border: borderColor != null
            ? Border.all(color: borderColor!, width: FolioMetrics.hairline)
            : Border.all(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: fontSize + 2, color: fg),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: FolioTypography.mono(
                color: fg,
                fontSize: fontSize,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Locale-aware uppercase helper so Turkish dotted/dotless I characters
/// transform accurately instead of falling back to ASCII rules.
String folioUpper(BuildContext context, String text) {
  final lang = Localizations.maybeLocaleOf(context)?.languageCode;
  if (lang == 'tr' || lang == 'az') {
    return text.replaceAll('i', 'İ').replaceAll('ı', 'I').toUpperCase();
  }
  return text.toUpperCase();
}

/// Editorial section header supporting boxed monospace titles (matching the
/// Folio badge typography), clean accent-bar headings, or optional tags.
class FolioSectionHeader extends StatelessWidget {
  final String? indexTag;
  final String title;
  final String? actionLabel;
  final VoidCallback? onActionTap;
  final Color? accentColor;
  final EdgeInsetsGeometry padding;
  final bool boxedTitle;

  const FolioSectionHeader({
    super.key,
    this.indexTag,
    required this.title,
    this.actionLabel,
    this.onActionTap,
    this.accentColor,
    this.padding = const EdgeInsets.symmetric(horizontal: 16),
    this.boxedTitle = true,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final tagColor = accentColor ?? t.signalCoral;
    final cleanTag = indexTag?.trim() ?? '';
    final hasTag = cleanTag.isNotEmpty;

    return Padding(
      padding: padding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (!hasTag && boxedTitle)
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: tagColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
                    border: Border.all(
                      color: tagColor.withValues(alpha: 0.34),
                      width: FolioMetrics.hairline,
                    ),
                  ),
                  child: Text(
                    folioUpper(context, title),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: FolioTypography.mono(
                      color: tagColor,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.45,
                    ),
                  ),
                ),
              ),
            )
          else ...[
            if (hasTag) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  color: tagColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
                  border: Border.all(
                    color: tagColor.withValues(alpha: 0.32),
                    width: FolioMetrics.hairline,
                  ),
                ),
                child: Text(
                  folioUpper(context, cleanTag),
                  style: FolioTypography.mono(
                    color: tagColor,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 10),
            ] else ...[
              Container(
                width: 3.5,
                height: 18,
                decoration: BoxDecoration(
                  color: tagColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 10),
            ],
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: FolioTypography.display(
                  color: t.inkPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.45,
                ),
              ),
            ),
          ],
          if (actionLabel != null && onActionTap != null) ...[
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () {
                HapticFeedback.selectionClick();
                onActionTap!();
              },
              behavior: HitTestBehavior.opaque,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: t.surfaceCard,
                  borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
                  border: Border.all(
                    color: t.borderSubtle,
                    width: FolioMetrics.hairline,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      folioUpper(context, actionLabel!),
                      style: FolioTypography.mono(
                        color: t.inkPrimary,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.3,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(Icons.arrow_forward_rounded, size: 12, color: tagColor),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
