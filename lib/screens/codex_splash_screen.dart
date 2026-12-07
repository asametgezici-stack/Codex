import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/theme/mobile_folio_theme.dart';
import 'package:codex_app/utils/codex_links.dart';
import 'package:codex_app/widgets/common/app_version_badge.dart';

/// 3-second animated editorial splash screen ("Kinetic Editorial Curtain").
/// Runs smoothly for 3000ms while Firebase/Hive/Auth initialize in parallel,
/// then invokes [onFinished] for a seamless fade transition into the app.
class CodexSplashScreen extends StatefulWidget {
  final VoidCallback onFinished;
  final bool isReady;

  const CodexSplashScreen({
    super.key,
    required this.onFinished,
    required this.isReady,
  });

  @override
  State<CodexSplashScreen> createState() => _CodexSplashScreenState();
}

class _CodexSplashScreenState extends State<CodexSplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _notified = false;

  late final Animation<double> _auraFade;
  late final Animation<double> _frameReveal;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoFade;
  late final Animation<double> _ringExpand;
  late final Animation<double> _shimmerSlide;
  late final Animation<double> _titleFade;
  late final Animation<double> _titleSpacing;
  late final Animation<double> _ruleWidth;
  late final Animation<double> _taglineFade;
  late final Animation<double> _progress;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );

    _auraFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.30, curve: Curves.easeOut),
    );
    _frameReveal = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.05, 0.32, curve: Curves.easeOutCubic),
    );
    _logoScale = Tween<double>(begin: 0.72, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.08, 0.42, curve: Curves.easeOutBack),
      ),
    );
    _logoFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.06, 0.28, curve: Curves.easeOut),
    );
    _ringExpand = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.16, 0.62, curve: Curves.easeOutCubic),
    );
    _shimmerSlide = Tween<double>(begin: -1.4, end: 1.6).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.32, 0.66, curve: Curves.easeInOutCubic),
      ),
    );
    _titleFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.32, 0.60, curve: Curves.easeOutCubic),
    );
    _titleSpacing = Tween<double>(begin: 9.0, end: 4.2).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.32, 0.64, curve: Curves.easeOutCubic),
      ),
    );
    _ruleWidth = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.46, 0.68, curve: Curves.easeOutCubic),
    );
    _taglineFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.52, 0.76, curve: Curves.easeOut),
    );
    _progress = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.12, 0.96, curve: Curves.easeInOutCubic),
    );

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && !_notified) {
        _notified = true;
        widget.onFinished();
      }
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final tagline =
        l10n?.splashTagline ?? 'Where Every Story Comes Alive';
    final preparingText =
        l10n?.splashPreparingWorld ?? 'Opening your literary world...';

    return Scaffold(
      backgroundColor: t.bgCanvas,
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final breath = math.sin(_controller.value * math.pi * 2) * 0.04;
          return Stack(
            fit: StackFit.expand,
            children: [
              // 1. Ambient Editorial Radial Glow (Coral + Petrol Teal)
              Opacity(
                opacity: _auraFade.value,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Positioned(
                      top: -110,
                      right: -90,
                      child: Transform.scale(
                        scale: 1.0 + breath,
                        child: Container(
                          width: 340,
                          height: 340,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                t.signalCoral.withValues(
                                  alpha: isDark ? 0.22 : 0.16,
                                ),
                                t.signalCoral.withValues(alpha: 0.0),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: -120,
                      left: -100,
                      child: Transform.scale(
                        scale: 1.0 - breath,
                        child: Container(
                          width: 360,
                          height: 360,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                t.petrolTeal.withValues(
                                  alpha: isDark ? 0.20 : 0.12,
                                ),
                                t.petrolTeal.withValues(alpha: 0.0),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // 2. Subtle Editorial Inset Border Frame
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Opacity(
                    opacity: _frameReveal.value * (isDark ? 0.45 : 0.65),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.outerRadius),
                        border: Border.all(
                          color: t.borderSubtle,
                          width: FolioMetrics.hairline,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // 3. Center Emblem + Editorial Typography Choreography
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Column(
                    children: [
                      const Spacer(flex: 3),

                      // Emblem Stack with Expanding Halo + Shimmer Sweep
                      SizedBox(
                        width: 176,
                        height: 176,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Expanding soft ring pulse
                            Transform.scale(
                              scale: 0.72 + (_ringExpand.value * 0.52),
                              child: Opacity(
                                opacity: (1.0 - _ringExpand.value) * 0.55,
                                child: Container(
                                  width: 136,
                                  height: 136,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: t.signalCoral,
                                      width: 1.5,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            // Logo Card + Shimmer
                            Opacity(
                              opacity: _logoFade.value,
                              child: Transform.scale(
                                scale: _logoScale.value,
                                child: Container(
                                  width: 132,
                                  height: 132,
                                  decoration: BoxDecoration(
                                    color: t.surfaceCard,
                                    borderRadius: BorderRadius.circular(34),
                                    border: Border.all(
                                      color: t.signalCoral.withValues(
                                        alpha: isDark ? 0.35 : 0.25,
                                      ),
                                      width: 1.2,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: t.signalCoral.withValues(
                                          alpha: isDark ? 0.22 : 0.14,
                                        ),
                                        blurRadius: 36,
                                        offset: const Offset(0, 14),
                                      ),
                                    ],
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(33),
                                    child: Stack(
                                      fit: StackFit.expand,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(20),
                                          child: Image.asset(
                                            'assets/images/logo1.png',
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                        // Soft diagonal shimmer sweep
                                        Positioned.fill(
                                          child: IgnorePointer(
                                            child: Transform.translate(
                                              offset: Offset(
                                                _shimmerSlide.value * 140,
                                                0,
                                              ),
                                              child: Transform.rotate(
                                                angle: -0.35,
                                                child: Container(
                                                  width: 48,
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        Colors.white.withValues(
                                                            alpha: 0.0),
                                                        Colors.white.withValues(
                                                            alpha: isDark
                                                                ? 0.16
                                                                : 0.45),
                                                        Colors.white.withValues(
                                                            alpha: 0.0),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 22),

                      // CODEX Display Wordmark
                      Opacity(
                        opacity: _titleFade.value,
                        child: Transform.translate(
                          offset: Offset(0, (1.0 - _titleFade.value) * 14),
                          child: Text(
                            'CODEX',
                            style: FolioTypography.display(
                              fontSize: 32,
                              fontWeight: FontWeight.w800,
                              color: t.inkPrimary,
                              letterSpacing: _titleSpacing.value,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      // Coral Accent Rule
                      Container(
                        width: 64 * _ruleWidth.value,
                        height: 2.5,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(99),
                          gradient: LinearGradient(
                            colors: [
                              t.signalCoral,
                              t.petrolTeal,
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 14),

                      // Localized Tagline
                      Opacity(
                        opacity: _taglineFade.value,
                        child: Transform.translate(
                          offset: Offset(0, (1.0 - _taglineFade.value) * 10),
                          child: Text(
                            tagline,
                            textAlign: TextAlign.center,
                            style: FolioTypography.body(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: t.inkSecondary,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ),

                      const Spacer(flex: 3),

                      // Slim Progress Track + Preparing Caption
                      Opacity(
                        opacity: _taglineFade.value,
                        child: Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(99),
                              child: Container(
                                width: 156,
                                height: 3,
                                color: t.borderSubtle,
                                alignment: Alignment.centerLeft,
                                child: FractionallySizedBox(
                                  widthFactor: _progress.value.clamp(0.04, 1.0),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(99),
                                      gradient: LinearGradient(
                                        colors: [t.signalCoral, t.petrolTeal],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              preparingText,
                              style: FolioTypography.mono(
                                fontSize: 10,
                                color: t.inkMuted,
                                letterSpacing: 0.4,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 22),

                      // Official Website Brand Pill + Subtle Version Watermark
                      Opacity(
                        opacity: _taglineFade.value,
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: t.surfaceCard.withValues(alpha: 0.72),
                                  borderRadius: BorderRadius.circular(99),
                                  border: Border.all(
                                    color: t.borderSubtle,
                                    width: FolioMetrics.hairline,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.language_rounded,
                                      size: 12.5,
                                      color: t.signalCoral,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      CodexLinks.domain,
                                      style: FolioTypography.mono(
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w700,
                                        color: t.inkSecondary,
                                        letterSpacing: 0.8,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 6),
                              const AppVersionBadge(
                                alignment: Alignment.center,
                                padding: EdgeInsets.zero,
                                fontSize: 10,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
