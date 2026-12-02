import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../theme/mobile_folio_theme.dart';

/// Visual variant for [FolioTactileButton].
enum FolioButtonVariant {
  primaryCoral,
  contrastSolid,
  petrolSecondary,
  outlineHairline,
  tonalSurface,
}

/// Lifecycle state rendered inline by [FolioTactileButton].
enum FolioButtonPhase {
  idle,
  loading,
  completed,
}

/// Mechanical switch-inspired button for Kinetic Folio with spring press scale,
/// subtle inner impulse tint, optional trailing arrow shift, haptic feedback,
/// and inline loading/completed transitions.
class FolioTactileButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final FolioButtonVariant variant;
  final FolioButtonPhase phase;
  final IconData? leadingIcon;
  final String? leadingMonoTag;
  final bool trailingArrow;
  final bool expanded;
  final double height;
  final EdgeInsetsGeometry padding;
  final double borderRadius;

  const FolioTactileButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = FolioButtonVariant.primaryCoral,
    this.phase = FolioButtonPhase.idle,
    this.leadingIcon,
    this.leadingMonoTag,
    this.trailingArrow = false,
    this.expanded = false,
    this.height = 48,
    this.padding = const EdgeInsets.symmetric(horizontal: 18),
    this.borderRadius = FolioMetrics.midRadius,
  });

  @override
  State<FolioTactileButton> createState() => _FolioTactileButtonState();
}

class _FolioTactileButtonState extends State<FolioTactileButton> {
  bool _isPressed = false;

  bool get _isInteractive =>
      widget.onPressed != null && widget.phase == FolioButtonPhase.idle;

  @override
  void didUpdateWidget(covariant FolioTactileButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.phase != FolioButtonPhase.completed &&
        widget.phase == FolioButtonPhase.completed) {
      HapticFeedback.mediumImpact();
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final bool disabled = widget.onPressed == null;
    final bool isDone = widget.phase == FolioButtonPhase.completed;

    late final Color bg;
    late final Color fg;
    late final Color border;

    if (isDone) {
      bg = t.statusSuccess;
      fg = Colors.white;
      border = t.statusSuccess;
    } else {
      switch (widget.variant) {
        case FolioButtonVariant.primaryCoral:
          bg = disabled ? t.surfaceElevated : t.signalCoral;
          fg = disabled
              ? t.inkMuted
              : (context.isDarkFolio ? const Color(0xFF0A0B0D) : Colors.white);
          border = Colors.transparent;
          break;
        case FolioButtonVariant.contrastSolid:
          bg = disabled ? t.surfaceElevated : t.contrastBlock;
          fg = disabled ? t.inkMuted : t.contrastInk;
          border = Colors.transparent;
          break;
        case FolioButtonVariant.petrolSecondary:
          bg = disabled ? t.surfaceElevated : t.petrolTeal;
          fg = disabled
              ? t.inkMuted
              : (context.isDarkFolio ? const Color(0xFF0A0B0D) : Colors.white);
          border = Colors.transparent;
          break;
        case FolioButtonVariant.outlineHairline:
          bg = _isPressed ? t.surfaceElevated : t.surfaceCard;
          fg = disabled ? t.inkMuted : t.inkPrimary;
          border = _isPressed ? t.signalCoral : t.borderSubtle;
          break;
        case FolioButtonVariant.tonalSurface:
          bg = _isPressed
              ? t.borderSubtle
              : t.surfaceElevated;
          fg = disabled ? t.inkMuted : t.inkPrimary;
          border = t.borderSubtle;
          break;
      }
    }

    return Semantics(
      button: true,
      enabled: _isInteractive,
      label: widget.label,
      child: GestureDetector(
        onTapDown: _isInteractive
            ? (_) {
                HapticFeedback.lightImpact();
                setState(() => _isPressed = true);
              }
            : null,
        onTapUp: _isInteractive
            ? (_) => setState(() => _isPressed = false)
            : null,
        onTapCancel: _isInteractive
            ? () => setState(() => _isPressed = false)
            : null,
        onTap: _isInteractive ? widget.onPressed : null,
        behavior: HitTestBehavior.opaque,
        child: AnimatedScale(
          scale: _isPressed ? 0.945 : 1.0,
          duration: Duration(milliseconds: _isPressed ? 90 : 210),
          curve: _isPressed ? Curves.easeOutCubic : Curves.easeOutBack,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            width: widget.expanded ? double.infinity : null,
            height: widget.height,
            padding: widget.padding,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(widget.borderRadius),
              border: border == Colors.transparent
                  ? null
                  : Border.all(
                      color: border,
                      width: _isPressed ? 1.5 : FolioMetrics.hairline,
                    ),
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 180),
              child: _buildContent(fg),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(Color fg) {
    if (widget.phase == FolioButtonPhase.loading) {
      return SizedBox(
        key: const ValueKey('loading'),
        width: 18,
        height: 18,
        child: CircularProgressIndicator(
          strokeWidth: 2.2,
          valueColor: AlwaysStoppedAnimation<Color>(fg),
        ),
      );
    }

    if (widget.phase == FolioButtonPhase.completed) {
      return Icon(
        Icons.check_rounded,
        key: const ValueKey('completed'),
        color: fg,
        size: 20,
      );
    }

    return Row(
      key: const ValueKey('idle'),
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.leadingMonoTag != null) ...[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: fg.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
            ),
            child: Text(
              widget.leadingMonoTag!,
              style: FolioTypography.mono(color: fg, fontSize: 10),
            ),
          ),
          const SizedBox(width: 8),
        ] else if (widget.leadingIcon != null) ...[
          Icon(widget.leadingIcon, color: fg, size: 18),
          const SizedBox(width: 8),
        ],
        Flexible(
          child: Text(
            widget.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: FolioTypography.display(
              color: fg,
              fontSize: 14.5,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.2,
              height: 1.1,
            ),
          ),
        ),
        if (widget.trailingArrow) ...[
          const SizedBox(width: 8),
          AnimatedSlide(
            offset: _isPressed ? const Offset(0.18, 0) : Offset.zero,
            duration: const Duration(milliseconds: 140),
            curve: Curves.easeOutCubic,
            child: Icon(Icons.arrow_forward_rounded, color: fg, size: 17),
          ),
        ],
      ],
    );
  }
}

/// 48x48dp ergonomic tactile icon button adhering to Kinetic Folio geometry
/// (crisp inner border, spring scale, light haptic impulse, optional badge).
class FolioIconButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final String? tooltip;
  final Color? iconColor;
  final Color? backgroundColor;
  final Color? borderColor;
  final int badgeCount;
  final bool showCoralDot;
  final double size;
  final double borderRadius;

  const FolioIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.tooltip,
    this.iconColor,
    this.backgroundColor,
    this.borderColor,
    this.badgeCount = 0,
    this.showCoralDot = false,
    this.size = 44,
    this.borderRadius = 12,
  });

  @override
  State<FolioIconButton> createState() => _FolioIconButtonState();
}

class _FolioIconButtonState extends State<FolioIconButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final Color bg = widget.backgroundColor ?? t.surfaceCard;
    final Color fg = widget.iconColor ?? t.inkPrimary;
    final Color border = widget.borderColor ?? t.borderSubtle;

    final button = GestureDetector(
      onTapDown: widget.onPressed != null
          ? (_) {
              HapticFeedback.selectionClick();
              setState(() => _isPressed = true);
            }
          : null,
      onTapUp: widget.onPressed != null
          ? (_) => setState(() => _isPressed = false)
          : null,
      onTapCancel: widget.onPressed != null
          ? () => setState(() => _isPressed = false)
          : null,
      onTap: widget.onPressed,
      behavior: HitTestBehavior.opaque,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
        child: Center(
          child: AnimatedScale(
            scale: _isPressed ? 0.90 : 1.0,
            duration: Duration(milliseconds: _isPressed ? 80 : 190),
            curve: _isPressed ? Curves.easeOutCubic : Curves.easeOutBack,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  width: widget.size,
                  height: widget.size,
                  decoration: BoxDecoration(
                    color: _isPressed ? t.surfaceElevated : bg,
                    borderRadius: BorderRadius.circular(widget.borderRadius),
                    border: Border.all(
                      color: _isPressed ? t.signalCoral : border,
                      width: FolioMetrics.hairline,
                    ),
                  ),
                  child: Icon(widget.icon, color: fg, size: 20),
                ),
                if (widget.badgeCount > 0)
                  Positioned(
                    right: -4,
                    top: -4,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
                      decoration: BoxDecoration(
                        color: t.signalCoral,
                        borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
                        border: Border.all(color: t.bgCanvas, width: 1.5),
                      ),
                      child: Text(
                        widget.badgeCount > 99 ? '99+' : '${widget.badgeCount}',
                        style: FolioTypography.mono(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0,
                        ),
                      ),
                    ),
                  )
                else if (widget.showCoralDot)
                  Positioned(
                    right: -2,
                    top: -2,
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: t.signalCoral,
                        shape: BoxShape.circle,
                        border: Border.all(color: t.bgCanvas, width: 1.5),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );

    if (widget.tooltip != null) {
      return Tooltip(message: widget.tooltip!, child: button);
    }
    return button;
  }
}
