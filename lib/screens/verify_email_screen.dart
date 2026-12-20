import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/services/auth_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';

class VerifyEmailScreen extends StatefulWidget {
  final User user;
  final VoidCallback onVerified;

  const VerifyEmailScreen({
    super.key,
    required this.user,
    required this.onVerified,
  });

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  bool _isChecking = false;
  bool _isResending = false;
  int _resendCooldown = 0;
  Timer? _cooldownTimer;

  @override
  void initState() {
    super.initState();
    // Start resend cooldown of 15 seconds initially just to be safe
    _startCooldown(15);
  }

  @override
  void dispose() {
    _cooldownTimer?.cancel();
    super.dispose();
  }

  void _startCooldown(int seconds) {
    setState(() {
      _resendCooldown = seconds;
    });
    _cooldownTimer?.cancel();
    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_resendCooldown <= 1) {
        timer.cancel();
        if (mounted) {
          setState(() {
            _resendCooldown = 0;
          });
        }
      } else {
        if (mounted) {
          setState(() {
            _resendCooldown--;
          });
        }
      }
    });
  }

  Future<void> _checkEmailVerified() async {
    if (_isChecking) return;
    setState(() => _isChecking = true);

    try {
      // Reload user data to get fresh emailVerified status
      await widget.user.reload();
      final freshUser = FirebaseAuth.instance.currentUser;
      
      if (freshUser != null && freshUser.emailVerified) {
        if (mounted) {
          final t = context.folio;
          final l10n = AppLocalizations.of(context)!;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.epostaBasariylaDogrulandi),
              backgroundColor: t.statusSuccess,
            ),
          );
          widget.onVerified();
        }
      } else {
        if (mounted) {
          final t = context.folio;
          final l10n = AppLocalizations.of(context)!;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.epostaHenuzDogrulanmamisLutfen),
              backgroundColor: t.signalCoral,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        final t = context.folio;
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.error(e.toString())),
            backgroundColor: t.statusDanger,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isChecking = false);
      }
    }
  }

  Future<void> _resendVerificationEmail() async {
    if (_isResending || _resendCooldown > 0) return;
    setState(() => _isResending = true);

    try {
      await widget.user.sendEmailVerification();
      if (mounted) {
        final t = context.folio;
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.dogrulamaEpostasiTekrarGonderildi),
            backgroundColor: t.statusSuccess,
          ),
        );
      }
      _startCooldown(60); // 60 seconds cooldown for next resend
    } catch (e) {
      if (mounted) {
        final t = context.folio;
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.error(e.toString())),
            backgroundColor: t.statusDanger,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isResending = false);
      }
    }
  }

  Future<void> _logout() async {
    try {
      await AuthService.instance.signOut();
      if (mounted) {
        Navigator.of(context).popUntil((route) => route.isFirst);
      }
    } catch (e) {
      debugPrint("Çıkış hatası: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: (constraints.maxHeight - 32).clamp(0.0, double.infinity)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: FolioMonoBadge(
                            label: folioUpper(context, l10n.epostaniziDogrulayin),
                            backgroundColor: t.contrastBlock,
                            textColor: t.contrastInk,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: TextButton.icon(
                          onPressed: _logout,
                          icon: Icon(
                            Icons.logout_rounded,
                            size: 16,
                            color: t.statusDanger,
                          ),
                          label: Text(
                            l10n.farkliHesaplaGirisYap,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: FolioTypography.body(
                              fontSize: 12.5,
                              color: t.statusDanger,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
              FolioBentoCard(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 68,
                      height: 68,
                      decoration: BoxDecoration(
                        color: t.petrolTeal.withValues(alpha: 0.12),
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                        border: Border.all(
                          color: t.petrolTeal.withValues(alpha: 0.35),
                          width: FolioMetrics.hairline,
                        ),
                      ),
                      child: Icon(
                        Icons.mark_email_unread_rounded,
                        size: 32,
                        color: t.petrolTeal,
                      ),
                    ),
                    const SizedBox(height: 22),
                    Text(
                      l10n.epostaniziDogrulayin,
                      style: FolioTypography.display(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: t.inkPrimary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      l10n.webVerifyDesc(widget.user.email ?? ""),
                      style: FolioTypography.body(
                        fontSize: 14.5,
                        color: t.inkSecondary,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    // Spam Callout Box
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: t.signalCoral.withValues(alpha: 0.08),
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                        border: Border.all(
                          color: t.signalCoral.withValues(alpha: 0.25),
                          width: FolioMetrics.hairline,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.info_outline_rounded,
                            color: t.signalCoral,
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              l10n.epostayiGelenKutunuzdaGoremiyorsaniz,
                              style: FolioTypography.body(
                                fontSize: 13,
                                color: t.inkSecondary,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Verified check button
                    FolioTactileButton(
                      label: l10n.epostamiDogruladim,
                      expanded: true,
                      height: 52,
                      phase: _isChecking
                          ? FolioButtonPhase.loading
                          : FolioButtonPhase.idle,
                      onPressed: _isChecking ? null : _checkEmailVerified,
                    ),
                    const SizedBox(height: 12),
                    // Resend button
                    FolioTactileButton(
                      label: _resendCooldown > 0
                          ? l10n.webVerifyResendSec(_resendCooldown.toString())
                          : l10n.dogrulamaEpostasiTekrarGonder,
                      expanded: true,
                      height: 50,
                      variant: FolioButtonVariant.outlineHairline,
                      phase: _isResending
                          ? FolioButtonPhase.loading
                          : FolioButtonPhase.idle,
                      onPressed: (_isResending || _resendCooldown > 0)
                          ? null
                          : _resendVerificationEmail,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    ),
  ),
);
  }
}
