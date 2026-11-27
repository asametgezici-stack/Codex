import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:io' show Platform;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../../services/app_config_service.dart';
import '../../services/auth_service.dart';
import '../../screens/auth_screen.dart';

class LoginDialog extends StatefulWidget {
  const LoginDialog({super.key});

  static Future<void> show(BuildContext context) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withValues(alpha: 0.75),
      builder: (context) => const LoginDialog(),
    );
  }

  @override
  State<LoginDialog> createState() => _LoginDialogState();
}

class _LoginDialogState extends State<LoginDialog> {
  bool _isGoogleLoading = false;
  bool _isAppleLoading = false;

  bool _isAppleSupportedOnPlatform() {
    if (kIsWeb) return true;
    try {
      return Platform.isIOS || Platform.isMacOS || Platform.isAndroid;
    } catch (_) {
      return true;
    }
  }

  Future<void> _handleGoogleSignIn(AuthService authService, BuildContext context) async {
    if (_isGoogleLoading || _isAppleLoading) return;
    setState(() => _isGoogleLoading = true);
    try {
      final user = await authService.signInWithGoogle(context);
      if (user != null && mounted) {
        Navigator.of(context, rootNavigator: true).pop();
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.loginFailed(e.toString())),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isGoogleLoading = false);
    }
  }

  Future<void> _handleAppleSignIn(AuthService authService, BuildContext context) async {
    if (_isGoogleLoading || _isAppleLoading) return;
    setState(() => _isAppleLoading = true);
    try {
      final user = await authService.signInWithApple(context);
      if (user != null && mounted) {
        Navigator.of(context, rootNavigator: true).pop();
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.appleGirisHatasiE),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isAppleLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final authService = AuthService.instance;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      elevation: 0,
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance.collection('app_config').doc('general').snapshots(),
        builder: (context, snapshot) {
          final l10n = AppLocalizations.of(context)!;
          final bool isApplePlatform = !kIsWeb && (Platform.isIOS || Platform.isMacOS);
          bool isAppleEnabled = isApplePlatform || AppConfig.isAppleAuthEnabled;
          if (!isApplePlatform && snapshot.hasData && snapshot.data!.exists) {
            final data = snapshot.data!.data() as Map<String, dynamic>?;
            if (data != null && data['isAppleAuthEnabled'] != null) {
              isAppleEnabled = data['isAppleAuthEnabled'] == true;
            }
          }

          final showApple = isAppleEnabled && _isAppleSupportedOnPlatform();

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF10141E),
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.12),
                    width: 1.2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFF8C00).withValues(alpha: 0.12),
                      blurRadius: 40,
                      offset: const Offset(0, -5),
                    ),
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.8),
                      blurRadius: 30,
                      offset: const Offset(0, 15),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    // Ambient Top Glow
                    Positioned(
                      top: 0,
                      left: 40,
                      right: 40,
                      child: Container(
                        height: 2,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              const Color(0xFFFF8C00).withValues(alpha: 0.8),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ),

                    // Top-right Close Button
                    Positioned(
                      top: 14,
                      right: 14,
                      child: IconButton(
                        icon: const Icon(Icons.close_rounded, color: Colors.white54, size: 22),
                        tooltip: l10n.cancel,
                        onPressed: () => Navigator.of(context, rootNavigator: true).pop(),
                        splashRadius: 20,
                      ),
                    ),

                    // Content
                    Padding(
                      padding: const EdgeInsets.fromLTRB(28, 36, 28, 28),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Codex Official Logo
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withValues(alpha: 0.05),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.12),
                                width: 1.2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFFFF8C00).withValues(alpha: 0.25),
                                  blurRadius: 28,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Image.asset(
                              'assets/images/logo.png',
                              height: 80,
                              fit: BoxFit.contain,
                              errorBuilder: (c, e, s) => const Icon(
                                Icons.auto_stories_rounded,
                                color: Color(0xFFFF8C00),
                                size: 56,
                              ),
                            ),
                          ),
                          const SizedBox(height: 22),

                          // Title
                          Text(
                            l10n.loginNeededTitle,
                            style: GoogleFonts.outfit(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              letterSpacing: -0.3,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),

                          // Subtitle
                          Text(
                            l10n.loginNeededSubtitle,
                            style: GoogleFonts.outfit(
                              fontSize: 13.5,
                              color: Colors.white.withValues(alpha: 0.7),
                              height: 1.45,
                              fontWeight: FontWeight.w400,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 28),

                          // 1. Google Sign In Button
                          _buildSocialButton(
                            label: l10n.signInWithGoogle,
                            iconWidget: Image.network(
                              'https://upload.wikimedia.org/wikipedia/commons/c/c1/Google_Logo.png',
                              height: 20,
                              width: 20,
                              errorBuilder: (c, e, s) => const Icon(Icons.g_mobiledata_rounded, color: Colors.white, size: 24),
                            ),
                            bgColor: Colors.white,
                            textColor: const Color(0xFF141923),
                            isLoading: _isGoogleLoading,
                            onPressed: () => _handleGoogleSignIn(authService, context),
                          ),

                          // 2. Apple Sign In Button (Shown only if enabled in Admin Panel)
                          if (showApple) ...[
                            const SizedBox(height: 12),
                            _buildSocialButton(
                              label: l10n.signInWithApple,
                              iconWidget: const Icon(
                                Icons.apple_rounded,
                                size: 24,
                                color: Colors.white,
                              ),
                              bgColor: const Color(0xFF1D2230),
                              textColor: Colors.white,
                              borderColor: Colors.white.withValues(alpha: 0.18),
                              isLoading: _isAppleLoading,
                              onPressed: () => _handleAppleSignIn(authService, context),
                            ),
                          ],

                          const SizedBox(height: 20),

                          // Divider with "Or"
                          Row(
                            children: [
                              Expanded(
                                child: Divider(
                                  color: Colors.white.withValues(alpha: 0.12),
                                  thickness: 1,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 14),
                                child: Text(
                                  l10n.or,
                                  style: GoogleFonts.outfit(
                                    color: Colors.white38,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Divider(
                                  color: Colors.white.withValues(alpha: 0.12),
                                  thickness: 1,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),

                          // 3. Email & Password / Full Auth Navigation Button
                          OutlinedButton(
                            onPressed: () {
                              Navigator.of(context, rootNavigator: true).pop();
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => AuthScreen(
                                    isDarkMode: true,
                                    toggleTheme: () {},
                                  ),
                                ),
                              );
                            },
                            style: OutlinedButton.styleFrom(
                              foregroundColor: const Color(0xFFFF9E00),
                              side: BorderSide(
                                color: const Color(0xFFFF8C00).withValues(alpha: 0.4),
                                width: 1.2,
                              ),
                              minimumSize: const Size(double.infinity, 50),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              backgroundColor: const Color(0xFFFF8C00).withValues(alpha: 0.06),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.mail_outline_rounded, size: 19),
                                const SizedBox(width: 10),
                                Text(
                                  l10n.otherLoginOptions,
                                  style: GoogleFonts.outfit(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                    letterSpacing: 0.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 18),

                          // Trust Badge
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.shield_outlined,
                                size: 13,
                                color: Colors.white.withValues(alpha: 0.35),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                l10n.secureAuthNote,
                                style: GoogleFonts.outfit(
                                  color: Colors.white.withValues(alpha: 0.35),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSocialButton({
    required String label,
    required Widget iconWidget,
    required Color bgColor,
    required Color textColor,
    Color? borderColor,
    required bool isLoading,
    required VoidCallback onPressed,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          if (bgColor == Colors.white)
            BoxShadow(
              color: Colors.white.withValues(alpha: 0.1),
              blurRadius: 12,
              offset: const Offset(0, 3),
            ),
        ],
      ),
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          foregroundColor: textColor,
          disabledBackgroundColor: bgColor.withValues(alpha: 0.6),
          elevation: 0,
          minimumSize: const Size(double.infinity, 52),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          side: borderColor != null ? BorderSide(color: borderColor, width: 1.2) : BorderSide.none,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: isLoading
            ? SizedBox(
                height: 22,
                width: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.2,
                  valueColor: AlwaysStoppedAnimation<Color>(textColor),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  iconWidget,
                  const SizedBox(width: 12),
                  Text(
                    label,
                    style: GoogleFonts.outfit(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      color: textColor,
                      letterSpacing: 0.2,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

