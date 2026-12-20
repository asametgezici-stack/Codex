import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import 'profile_check_wrapper.dart';
import '../services/auth_service.dart';
import '../services/username_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../utils/codex_links.dart';
import '../widgets/common/app_version_badge.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/auth/social_auth_buttons.dart';

enum _UsernameCheckState { idle, checking, available, taken, reserved, invalid }

class AuthScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback toggleTheme;
  final VoidCallback? onLoginSuccess;

  const AuthScreen({
    super.key,
    required this.isDarkMode,
    required this.toggleTheme,
    this.onLoginSuccess,
  });

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _authService = AuthService.instance;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _usernameController = TextEditingController();
  final _nameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool _isLogin = true;
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  String? _selectedGender;
  DateTime? _selectedBirthDate;
  int? _selectedSignupMinimumAge;

  // Live username availability
  _UsernameCheckState _usernameState = _UsernameCheckState.idle;
  List<String> _usernameSuggestions = const [];
  Timer? _usernameDebounce;
  int _usernameReqId = 0;

  // Password strength (0..4)
  int _passwordStrength = 0;

  @override
  void initState() {
    super.initState();
    _usernameController.addListener(_onUsernameChanged);
    _passwordController.addListener(_onPasswordChanged);
  }

  @override
  void dispose() {
    _usernameDebounce?.cancel();
    _usernameController.removeListener(_onUsernameChanged);
    _passwordController.removeListener(_onPasswordChanged);
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _usernameController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  void _onPasswordChanged() {
    if (_isLogin) return;
    final next =
        UsernameService.computePasswordStrength(_passwordController.text);
    if (next != _passwordStrength && mounted) {
      setState(() => _passwordStrength = next);
    }
  }

  void _onUsernameChanged() {
    if (_isLogin) return;
    _usernameDebounce?.cancel();
    final raw = _usernameController.text.trim();
    if (raw.isEmpty) {
      setState(() {
        _usernameState = _UsernameCheckState.idle;
        _usernameSuggestions = const [];
      });
      return;
    }

    final fmt = UsernameService.validateFormat(raw);
    if (!fmt.valid && fmt.reason != 'reserved') {
      setState(() {
        _usernameState = _UsernameCheckState.invalid;
        _usernameSuggestions = const [];
      });
      return;
    }

    final reqId = ++_usernameReqId;
    setState(() => _usernameState = _UsernameCheckState.checking);
    _usernameDebounce = Timer(const Duration(milliseconds: 360), () async {
      final res = await UsernameService.instance.checkAvailability(raw);
      if (!mounted || _usernameReqId != reqId) return;
      setState(() {
        if (res.available) {
          _usernameState = _UsernameCheckState.available;
          _usernameSuggestions = const [];
        } else if (res.reason == 'reserved') {
          _usernameState = _UsernameCheckState.reserved;
          _usernameSuggestions = res.suggestions;
        } else if (res.reason == 'taken') {
          _usernameState = _UsernameCheckState.taken;
          _usernameSuggestions = res.suggestions;
        } else {
          _usernameState = _UsernameCheckState.invalid;
          _usernameSuggestions = const [];
        }
      });
    });
  }

  bool _isAgeAtLeast13(DateTime birthDate) {
    final now = DateTime.now();
    int age = now.year - birthDate.year;
    if (now.month < birthDate.month ||
        (now.month == birthDate.month && now.day < birthDate.day)) {
      age--;
    }
    return age >= 13 && age <= 125;
  }

  int _calculateAge(DateTime birthDate) {
    final now = DateTime.now();
    int age = now.year - birthDate.year;
    if (now.month < birthDate.month ||
        (now.month == birthDate.month && now.day < birthDate.day)) {
      age--;
    }
    return age;
  }

  Future<void> _pickBirthDate() async {
    final now = DateTime.now();
    // Exact calendar 13-year cutoff (avoids leap-year off-by-3-days bug!)
    final maxAllowedDate = DateTime(now.year - 13, now.month, now.day);
    final minAllowedDate = DateTime(1900, 1, 1);
    DateTime initial =
        _selectedBirthDate ?? DateTime(now.year - 20, now.month, now.day);
    if (initial.isAfter(maxAllowedDate)) initial = maxAllowedDate;
    if (initial.isBefore(minAllowedDate)) initial = minAllowedDate;

    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: minAllowedDate,
      lastDate: maxAllowedDate,
    );
    if (picked != null && mounted) {
      setState(() => _selectedBirthDate = picked);
    }
  }

  void _navigateToWrapper() {
    if (widget.onLoginSuccess != null) {
      widget.onLoginSuccess!();
      return;
    }
    final uid = FirebaseAuth.instance.currentUser?.uid;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => ProfileCheckWrapper(
          uid,
          widget.isDarkMode,
          widget.toggleTheme,
        ),
      ),
    );
  }

  void _showSnack(String message, {bool isError = true}) {
    if (!mounted) return;
    final t = context.folio;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? t.statusDanger : t.statusSuccess,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _signInWithGoogle() async {
    if (_isLoading) return;
    final selectedMinimumAge = _selectedSignupMinimumAge;
    setState(() => _isLoading = true);
    try {
      final cred = await _authService.signInWithGoogle(context);
      if (cred != null && mounted) {
        if (!_isLogin && selectedMinimumAge != null) {
          try {
            await _authService.recordAgeDeclaration(
              cred.user!.uid,
              minimumAge: selectedMinimumAge,
            );
          } catch (e) {
            debugPrint('Age declaration save after Google sign-in failed: $e');
          }
        }
        _navigateToWrapper();
      }
    } on FirebaseAuthException catch (e) {
      if (mounted) {
        _showSnack(_authService.mapFirebaseError(
            e.code, AppLocalizations.of(context)!));
      }
    } catch (_) {
      if (mounted) {
        _showSnack(AppLocalizations.of(context)!.unknownError);
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _signInWithApple() async {
    if (_isLoading) return;
    final selectedMinimumAge = _selectedSignupMinimumAge;
    setState(() => _isLoading = true);
    try {
      final cred = await _authService.signInWithApple(context);
      if (cred != null && mounted) {
        if (!_isLogin && selectedMinimumAge != null) {
          try {
            await _authService.recordAgeDeclaration(
              cred.user!.uid,
              minimumAge: selectedMinimumAge,
            );
          } catch (e) {
            debugPrint('Age declaration save after Apple sign-in failed: $e');
          }
        }
        _navigateToWrapper();
      }
    } on FirebaseAuthException catch (e) {
      if (mounted) {
        _showSnack(_authService.mapFirebaseError(
            e.code, AppLocalizations.of(context)!));
      }
    } catch (_) {
      if (mounted) {
        _showSnack(AppLocalizations.of(context)!.unknownError);
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _submitEmailForm() async {
    if (_isLoading) return;
    final l10n = AppLocalizations.of(context)!;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final selectedMinimumAge = _selectedSignupMinimumAge;

    if (!_isLogin) {
      if (selectedMinimumAge == null) {
        _showSnack(l10n.ageDeclarationIntro);
        return;
      }
      final uCheck = UsernameService.validateFormat(_usernameController.text);
      if (!uCheck.valid) {
        _showSnack(
          uCheck.reason == 'reserved'
              ? l10n.usernameReserved
              : l10n.usernameFormatHint,
        );
        return;
      }
      if (password != _confirmPasswordController.text) {
        _showSnack(l10n.passwordsDoNotMatch);
        return;
      }
      if (_selectedBirthDate != null && !_isAgeAtLeast13(_selectedBirthDate!)) {
        _showSnack(l10n.ageRestrictionError);
        return;
      }
    }

    setState(() => _isLoading = true);
    try {
      if (_isLogin) {
        await _authService.signInWithEmail(email, password);
        if (mounted) _navigateToWrapper();
      } else {
        final slug = UsernameService.normalizeSlug(_usernameController.text);
        final bd = _selectedBirthDate;
        final birthIso = bd?.toIso8601String().substring(0, 10);
        int effectiveMinimumAge = selectedMinimumAge!;
        if (bd != null) {
          final now = DateTime.now();
          int age = now.year - bd.year;
          if (now.month < bd.month ||
              (now.month == bd.month && now.day < bd.day)) {
            age--;
          }
          if (age < 18) {
            effectiveMinimumAge = 13;
          }
        }

        final cred = await _authService.registerWithEmail(
          email: email,
          password: password,
          name: _nameController.text.trim(),
          username: slug,
          gender: _selectedGender,
          birthDate: birthIso,
          bio: '',
        );

        if (cred.user != null) {
          try {
            await _authService.recordAgeDeclaration(
              cred.user!.uid,
              minimumAge: effectiveMinimumAge,
            );
          } catch (e) {
            debugPrint('Age declaration save after email signup failed: $e');
          }
        }

        try {
          await cred.user?.sendEmailVerification();
        } catch (_) {}

        if (mounted) _navigateToWrapper();
      }
    } on FirebaseAuthException catch (e) {
      if (mounted) {
        if (e.code == 'username-taken') {
          setState(() => _usernameState = _UsernameCheckState.taken);
        } else if (e.code == 'username-reserved') {
          setState(() => _usernameState = _UsernameCheckState.reserved);
        }
        _showSnack(_authService.mapFirebaseError(e.code, l10n));
      }
    } catch (_) {
      if (mounted) _showSnack(l10n.unknownError);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _showForgotPasswordDialog() async {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final resetCtrl = TextEditingController(text: _emailController.text.trim());
    String? dialogError;
    bool sending = false;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          backgroundColor: t.surfaceCard,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
            side:
                BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
          ),
          title: Text(
            l10n.webForgotPasswordTitle,
            style: FolioTypography.display(fontSize: 18, color: t.inkPrimary),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.authResetPasswordDesc,
                style:
                    FolioTypography.body(fontSize: 13, color: t.inkSecondary),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: resetCtrl,
                keyboardType: TextInputType.emailAddress,
                style: FolioTypography.body(color: t.inkPrimary),
                decoration: _inputDecoration(
                  t: t,
                  hint: 'name@example.com',
                  icon: Icons.mail_outline_rounded,
                ),
              ),
              if (dialogError != null) ...[
                const SizedBox(height: 10),
                Text(
                  dialogError!,
                  style: FolioTypography.body(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: t.statusDanger,
                  ),
                ),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: sending ? null : () => Navigator.pop(ctx),
              child: Text(l10n.cancel, style: TextStyle(color: t.inkSecondary)),
            ),
            FolioTactileButton(
              label: l10n.authSendResetLink,
              variant: FolioButtonVariant.primaryCoral,
              height: 40,
              phase: sending ? FolioButtonPhase.loading : FolioButtonPhase.idle,
              onPressed: () async {
                final target = resetCtrl.text.trim();
                if (target.isEmpty || !target.contains('@')) {
                  setDialogState(() => dialogError = l10n.invalidEmail);
                  return;
                }
                setDialogState(() {
                  sending = true;
                  dialogError = null;
                });
                try {
                  await FirebaseAuth.instance
                      .sendPasswordResetEmail(email: target);
                  if (ctx.mounted) Navigator.pop(ctx);
                  _showSnack(l10n.authResetPasswordSent, isError: false);
                } on FirebaseAuthException catch (e) {
                  setDialogState(() {
                    sending = false;
                    dialogError = _authService.mapFirebaseError(e.code, l10n);
                  });
                } catch (_) {
                  setDialogState(() {
                    sending = false;
                    dialogError = l10n.unknownError;
                  });
                }
              },
            ),
          ],
        ),
      ),
    );
    resetCtrl.dispose();
  }

  InputDecoration _inputDecoration({
    required FolioTokens t,
    required String hint,
    required IconData icon,
    Widget? suffix,
    Color? borderOverride,
  }) {
    final borderColor = borderOverride ?? t.borderSubtle;
    return InputDecoration(
      hintText: hint,
      hintStyle: FolioTypography.body(fontSize: 13.5, color: t.inkMuted),
      prefixIcon: Icon(icon, size: 19, color: t.inkMuted),
      suffixIcon: suffix,
      filled: true,
      fillColor: t.surfaceElevated,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        borderSide:
            BorderSide(color: borderColor, width: FolioMetrics.hairline),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        borderSide:
            BorderSide(color: borderColor, width: FolioMetrics.hairline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        borderSide: BorderSide(
          color: borderOverride ?? t.signalCoral,
          width: 1.5,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final strengthColors = [
      t.borderSubtle,
      t.statusDanger,
      const Color(0xFFD97706),
      t.petrolTeal,
      t.statusSuccess,
    ];
    final strengthLabels = [
      '',
      l10n.authPasswordStrengthWeak,
      l10n.authPasswordStrengthFair,
      l10n.authPasswordStrengthGood,
      l10n.authPasswordStrengthStrong,
    ];

    final genderOptions = [
      ('Erkek', l10n.male),
      ('Kadın', l10n.female),
      ('Belirtmek İstemiyorum', l10n.preferNotToSay),
    ];

    return Scaffold(
      backgroundColor: t.bgCanvas,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // 1. Atmospheric Dark Editorial Hero Banner
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: const Color(0xFF141312),
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.outerRadius),
                      border: Border.all(
                        color: t.signalCoral.withValues(alpha: 0.28),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black
                              .withValues(alpha: isDark ? 0.35 : 0.14),
                          blurRadius: 28,
                          offset: const Offset(0, 12),
                        ),
                      ],
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          top: -40,
                          right: -30,
                          child: Container(
                            width: 130,
                            height: 130,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(
                                colors: [
                                  t.signalCoral.withValues(alpha: 0.30),
                                  t.signalCoral.withValues(alpha: 0.0),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 44,
                                  height: 44,
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.10),
                                    borderRadius: BorderRadius.circular(13),
                                    border: Border.all(
                                      color:
                                          Colors.white.withValues(alpha: 0.16),
                                    ),
                                  ),
                                  child: Image.asset(
                                    'assets/images/logo1.png',
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'CODEX',
                                        style: FolioTypography.display(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w800,
                                          color: Colors.white,
                                          letterSpacing: 1.6,
                                        ),
                                      ),
                                      Text(
                                        l10n.authEditorialBadge,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: FolioTypography.mono(
                                          fontSize: 9,
                                          color: const Color(0xFFFF8C66),
                                          letterSpacing: 1.1,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  onPressed: widget.toggleTheme,
                                  icon: Icon(
                                    isDark
                                        ? Icons.light_mode_rounded
                                        : Icons.dark_mode_rounded,
                                    color: Colors.white70,
                                    size: 20,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 18),
                            Text(
                              _isLogin
                                  ? l10n.authWelcomeBackTitle
                                  : l10n.authCreateAccountTitle,
                              style: FolioTypography.display(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                height: 1.2,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              _isLogin
                                  ? l10n.authWelcomeBackSub
                                  : l10n.authCreateAccountSub,
                              style: FolioTypography.body(
                                fontSize: 12.5,
                                color: Colors.white.withValues(alpha: 0.72),
                                height: 1.45,
                              ),
                            ),
                            const SizedBox(height: 12),
                            GestureDetector(
                              onTap: () =>
                                  CodexLinks.openExternal(CodexLinks.baseUrl),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.08),
                                  borderRadius: BorderRadius.circular(99),
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.14),
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.language_rounded,
                                      size: 13,
                                      color: Color(0xFFFF8C66),
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      CodexLinks.domain,
                                      style: FolioTypography.mono(
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w700,
                                        color:
                                            Colors.white.withValues(alpha: 0.9),
                                        letterSpacing: 0.6,
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    Icon(
                                      Icons.open_in_new_rounded,
                                      size: 11,
                                      color:
                                          Colors.white.withValues(alpha: 0.6),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // 2. Main Editorial Form Card
                  FolioBentoCard(
                    padding: const EdgeInsets.all(20),
                    borderRadius: FolioMetrics.outerRadius,
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Segmented Login / Register Switcher
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: t.surfaceElevated,
                              borderRadius:
                                  BorderRadius.circular(FolioMetrics.midRadius),
                              border: Border.all(
                                color: t.borderSubtle,
                                width: FolioMetrics.hairline,
                              ),
                            ),
                            child: Row(
                              children: [
                                _buildModeTab(
                                  t: t,
                                  label: l10n.login,
                                  selected: _isLogin,
                                  onTap: () => setState(() => _isLogin = true),
                                ),
                                _buildModeTab(
                                  t: t,
                                  label: l10n.signup,
                                  selected: !_isLogin,
                                  onTap: () => setState(() => _isLogin = false),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 18),

                          if (!_isLogin) ...[
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: t.surfaceElevated,
                                borderRadius: BorderRadius.circular(
                                  FolioMetrics.midRadius,
                                ),
                                border: Border.all(color: t.borderSubtle),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n.ageDeclarationTitle,
                                    style: FolioTypography.body(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: t.inkPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    l10n.ageDeclarationIntro,
                                    style: FolioTypography.body(
                                      fontSize: 12,
                                      color: t.inkSecondary,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  CheckboxListTile(
                                    value: _selectedSignupMinimumAge == 13,
                                    onChanged: _isLoading
                                        ? null
                                        : (value) => setState(() {
                                            _selectedSignupMinimumAge =
                                                value == true ? 13 : null;
                                          }),
                                    activeColor: t.signalCoral,
                                    controlAffinity:
                                        ListTileControlAffinity.leading,
                                    contentPadding: EdgeInsets.zero,
                                    title: Text(
                                      l10n.ageDeclaration13Plus,
                                      style: FolioTypography.body(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: t.inkPrimary,
                                      ),
                                    ),
                                    subtitle: Text(
                                      l10n.ageDeclaration13Description,
                                      style: FolioTypography.body(
                                        fontSize: 11,
                                        color: t.inkSecondary,
                                      ),
                                    ),
                                  ),
                                  CheckboxListTile(
                                    value: _selectedSignupMinimumAge == 18,
                                    onChanged: _isLoading
                                        ? null
                                        : (value) => setState(() {
                                            _selectedSignupMinimumAge =
                                                value == true ? 18 : null;
                                          }),
                                    activeColor: t.signalCoral,
                                    controlAffinity:
                                        ListTileControlAffinity.leading,
                                    contentPadding: EdgeInsets.zero,
                                    title: Text(
                                      l10n.ageDeclaration18Plus,
                                      style: FolioTypography.body(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: t.inkPrimary,
                                      ),
                                    ),
                                    subtitle: Text(
                                      l10n.ageDeclaration18Description,
                                      style: FolioTypography.body(
                                        fontSize: 11,
                                        color: t.inkSecondary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 18),
                          ],

                          // Google & Apple Social Auth Buttons
                          SocialAuthButtons(
                            onGoogleTap: _signInWithGoogle,
                            onAppleTap: _signInWithApple,
                            isDark: isDark,
                            isLoading: _isLoading,
                          ),

                          const SizedBox(height: 18),

                          // Register-only Identity Fields
                          if (!_isLogin) ...[
                            TextFormField(
                              controller: _nameController,
                              textCapitalization: TextCapitalization.words,
                              maxLength: 48,
                              buildCounter: (_,
                                      {required currentLength,
                                      required isFocused,
                                      maxLength}) =>
                                  null,
                              style: FolioTypography.body(color: t.inkPrimary),
                              decoration: _inputDecoration(
                                t: t,
                                hint: l10n.fullName,
                                icon: Icons.person_outline_rounded,
                              ),
                              validator: (v) {
                                if (v == null || v.trim().length < 2) {
                                  return l10n.authNameMinError;
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 12),

                            // Unique Username with live availability check
                            TextFormField(
                              controller: _usernameController,
                              autocorrect: false,
                              maxLength: 24,
                              buildCounter: (_,
                                      {required currentLength,
                                      required isFocused,
                                      maxLength}) =>
                                  null,
                              style: FolioTypography.body(color: t.inkPrimary),
                              decoration: _inputDecoration(
                                t: t,
                                hint: l10n.usernameLabel,
                                icon: Icons.alternate_email_rounded,
                                borderOverride: _usernameState ==
                                        _UsernameCheckState.available
                                    ? t.statusSuccess
                                    : (_usernameState ==
                                                _UsernameCheckState.taken ||
                                            _usernameState ==
                                                _UsernameCheckState.reserved ||
                                            _usernameState ==
                                                _UsernameCheckState.invalid
                                        ? t.statusDanger
                                        : null),
                                suffix: _buildUsernameStatusIcon(t),
                              ),
                              validator: (v) {
                                final fmt =
                                    UsernameService.validateFormat(v ?? '');
                                if (!fmt.valid) {
                                  return fmt.reason == 'reserved'
                                      ? l10n.usernameReserved
                                      : l10n.usernameFormatHint;
                                }
                                return null;
                              },
                            ),

                            if (_usernameState != _UsernameCheckState.idle) ...[
                              const SizedBox(height: 6),
                              Text(
                                switch (_usernameState) {
                                  _UsernameCheckState.checking =>
                                    l10n.usernameChecking,
                                  _UsernameCheckState.available =>
                                    l10n.usernameAvailable,
                                  _UsernameCheckState.taken =>
                                    l10n.usernameTaken,
                                  _UsernameCheckState.reserved =>
                                    l10n.usernameReserved,
                                  _ => l10n.usernameFormatHint,
                                },
                                style: FolioTypography.body(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: _usernameState ==
                                          _UsernameCheckState.available
                                      ? t.statusSuccess
                                      : (_usernameState ==
                                              _UsernameCheckState.checking
                                          ? t.inkMuted
                                          : t.statusDanger),
                                ),
                              ),
                            ],

                            if (_usernameSuggestions.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 6,
                                runSpacing: 6,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Text(
                                    l10n.usernameSuggestionsLabel,
                                    style: FolioTypography.body(
                                      fontSize: 11,
                                      color: t.inkMuted,
                                    ),
                                  ),
                                  ..._usernameSuggestions.map(
                                    (sug) => GestureDetector(
                                      onTap: () {
                                        _usernameController.text = sug;
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: t.signalCoral
                                              .withValues(alpha: 0.12),
                                          borderRadius:
                                              BorderRadius.circular(99),
                                          border: Border.all(
                                            color: t.signalCoral
                                                .withValues(alpha: 0.35),
                                          ),
                                        ),
                                        child: Text(
                                          '@$sug',
                                          style: FolioTypography.mono(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w700,
                                            color: t.signalCoral,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],

                            const SizedBox(height: 12),
                          ],

                          // Email
                          TextFormField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            autocorrect: false,
                            style: FolioTypography.body(color: t.inkPrimary),
                            decoration: _inputDecoration(
                              t: t,
                              hint: l10n.email,
                              icon: Icons.mail_outline_rounded,
                            ),
                            validator: (v) {
                              if (v == null ||
                                  v.trim().isEmpty ||
                                  !v.contains('@')) {
                                return l10n.invalidEmail;
                              }
                              return null;
                            },
                          ),

                          const SizedBox(height: 12),

                          // Password
                          TextFormField(
                            controller: _passwordController,
                            obscureText: _obscurePassword,
                            style: FolioTypography.body(color: t.inkPrimary),
                            decoration: _inputDecoration(
                              t: t,
                              hint: l10n.password,
                              icon: Icons.lock_outline_rounded,
                              suffix: IconButton(
                                onPressed: () => setState(
                                    () => _obscurePassword = !_obscurePassword),
                                icon: Icon(
                                  _obscurePassword
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  size: 19,
                                  color: t.inkMuted,
                                ),
                              ),
                            ),
                            validator: (v) {
                              if (v == null || v.length < 6) {
                                return l10n.passwordLengthError;
                              }
                              return null;
                            },
                          ),

                          if (_isLogin)
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: _showForgotPasswordDialog,
                                child: Text(
                                  l10n.webForgotPasswordTitle,
                                  style: FolioTypography.body(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: t.signalCoral,
                                  ),
                                ),
                              ),
                            ),

                          if (!_isLogin) ...[
                            if (_passwordController.text.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              Row(
                                children: List.generate(4, (idx) {
                                  final filled = _passwordStrength > idx;
                                  return Expanded(
                                    child: Container(
                                      height: 4,
                                      margin: EdgeInsets.only(
                                          right: idx < 3 ? 6 : 0),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(99),
                                        color: filled
                                            ? strengthColors[_passwordStrength]
                                            : t.borderSubtle,
                                      ),
                                    ),
                                  );
                                }),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                strengthLabels[_passwordStrength],
                                style: FolioTypography.body(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: t.inkMuted,
                                ),
                              ),
                            ],

                            const SizedBox(height: 12),

                            // Confirm Password
                            TextFormField(
                              controller: _confirmPasswordController,
                              obscureText: _obscureConfirmPassword,
                              style: FolioTypography.body(color: t.inkPrimary),
                              decoration: _inputDecoration(
                                t: t,
                                hint: l10n.authConfirmPasswordLabel,
                                icon: Icons.lock_reset_rounded,
                                suffix: IconButton(
                                  onPressed: () => setState(() =>
                                      _obscureConfirmPassword =
                                          !_obscureConfirmPassword),
                                  icon: Icon(
                                    _obscureConfirmPassword
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    size: 19,
                                    color: t.inkMuted,
                                  ),
                                ),
                              ),
                              validator: (v) {
                                if (v != _passwordController.text) {
                                  return l10n.passwordsDoNotMatch;
                                }
                                return null;
                              },
                            ),

                            const SizedBox(height: 12),

                            // Birth Date Picker
                            InkWell(
                              onTap: _pickBirthDate,
                              borderRadius:
                                  BorderRadius.circular(FolioMetrics.midRadius),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 14,
                                ),
                                decoration: BoxDecoration(
                                  color: t.surfaceElevated,
                                  borderRadius: BorderRadius.circular(
                                      FolioMetrics.midRadius),
                                  border: Border.all(
                                    color: t.borderSubtle,
                                    width: FolioMetrics.hairline,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Icon(Icons.cake_outlined,
                                        size: 19, color: t.inkMuted),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        _selectedBirthDate == null
                                            ? l10n.birthDateLabel
                                            : '${_selectedBirthDate!.day.toString().padLeft(2, '0')}.${_selectedBirthDate!.month.toString().padLeft(2, '0')}.${_selectedBirthDate!.year}',
                                        style: FolioTypography.body(
                                          fontSize: 13.5,
                                          color: _selectedBirthDate == null
                                              ? t.inkMuted
                                              : t.inkPrimary,
                                          fontWeight: _selectedBirthDate == null
                                              ? FontWeight.w400
                                              : FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: t.surfaceElevated,
                                        borderRadius: BorderRadius.circular(
                                          FolioMetrics.innerRadius,
                                        ),
                                        border: Border.all(
                                          color: t.borderSubtle,
                                          width: FolioMetrics.hairline,
                                        ),
                                      ),
                                      child: Text(
                                        l10n.optionalFieldLabel,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: FolioTypography.body(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                          color: t.inkMuted,
                                        ),
                                      ),
                                    ),
                                    if (_selectedBirthDate != null)
                                      const SizedBox(width: 6),
                                    if (_selectedBirthDate != null)
                                      FolioMonoBadge(
                                        label:
                                            '${_calculateAge(_selectedBirthDate!)}',
                                        backgroundColor: t.statusSuccess
                                            .withValues(alpha: 0.14),
                                        textColor: t.statusSuccess,
                                        borderColor: t.statusSuccess
                                            .withValues(alpha: 0.35),
                                        fontSize: 10.5,
                                      ),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 14),

                            // Canonical Gender Pills
                            Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(text: l10n.gender),
                                  TextSpan(
                                    text: ' (${l10n.optionalFieldLabel})',
                                    style: FolioTypography.body(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w500,
                                      color: t.inkMuted,
                                    ),
                                  ),
                                ],
                              ),
                              style: FolioTypography.body(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: t.inkSecondary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: genderOptions.map((opt) {
                                final canonical = opt.$1;
                                final label = opt.$2;
                                final active =
                                    canonical == 'Belirtmek İstemiyorum'
                                        ? _selectedGender == null
                                        : _selectedGender == canonical;
                                return Expanded(
                                  child: Padding(
                                    padding: EdgeInsets.only(
                                      right: opt == genderOptions.last ? 0 : 6,
                                    ),
                                    child: GestureDetector(
                                      onTap: () => setState(() {
                                        _selectedGender =
                                            canonical == 'Belirtmek İstemiyorum'
                                                ? null
                                                : canonical;
                                      }),
                                      child: AnimatedContainer(
                                        duration:
                                            const Duration(milliseconds: 160),
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 6,
                                          vertical: 10,
                                        ),
                                        decoration: BoxDecoration(
                                          color: active
                                              ? t.signalCoral
                                                  .withValues(alpha: 0.14)
                                              : t.surfaceElevated,
                                          borderRadius:
                                              BorderRadius.circular(11),
                                          border: Border.all(
                                            color: active
                                                ? t.signalCoral
                                                : t.borderSubtle,
                                            width: active ? 1.2 : 0.8,
                                          ),
                                        ),
                                        child: Text(
                                          label,
                                          textAlign: TextAlign.center,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: FolioTypography.body(
                                            fontSize: 11.5,
                                            fontWeight: FontWeight.w700,
                                            color: active
                                                ? t.signalCoral
                                                : t.inkSecondary,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 18),
                          ],

                          // Submit Button
                          FolioTactileButton(
                            label: _isLogin ? l10n.login : l10n.signup,
                            trailingArrow: true,
                            expanded: true,
                            height: 50,
                            phase: _isLoading
                                ? FolioButtonPhase.loading
                                : FolioButtonPhase.idle,
                            variant: FolioButtonVariant.primaryCoral,
                            onPressed: (!_isLogin &&
                                    (_usernameState ==
                                            _UsernameCheckState.taken ||
                                        _usernameState ==
                                            _UsernameCheckState.reserved ||
                                        _usernameState ==
                                            _UsernameCheckState.checking))
                                ? null
                                : _submitEmailForm,
                          ),

                          const SizedBox(height: 12),

                          Text(
                            l10n.authAgreeLegalNotice,
                            textAlign: TextAlign.center,
                            style: FolioTypography.body(
                              fontSize: 11,
                              color: t.inkMuted,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            alignment: WrapAlignment.center,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 8,
                            runSpacing: 4,
                            children: [
                              GestureDetector(
                                onTap: () => CodexLinks.openExternal(
                                    CodexLinks.termsUrl),
                                child: Text(
                                  l10n.termsOfUseTitle,
                                  style: FolioTypography.body(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: t.signalCoral,
                                  ),
                                ),
                              ),
                              Text('·',
                                  style: TextStyle(
                                      color: t.inkMuted, fontSize: 12)),
                              GestureDetector(
                                onTap: () => CodexLinks.openExternal(
                                    CodexLinks.privacyUrl),
                                child: Text(
                                  l10n.privacyPolicyTitle,
                                  style: FolioTypography.body(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: t.signalCoral,
                                  ),
                                ),
                              ),
                              Text('·',
                                  style: TextStyle(
                                      color: t.inkMuted, fontSize: 12)),
                              GestureDetector(
                                onTap: () => CodexLinks.openExternal(
                                    CodexLinks.rulesUrl),
                                child: Text(
                                  l10n.webRules,
                                  style: FolioTypography.body(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: t.inkSecondary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // 3. Official Web Domain + Subtle Dynamic Version Footer
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () =>
                            CodexLinks.openExternal(CodexLinks.baseUrl),
                        child: Text(
                          CodexLinks.domain,
                          style: FolioTypography.mono(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            color: t.inkMuted.withValues(alpha: 0.78),
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          '·',
                          style: TextStyle(
                            color: t.inkMuted.withValues(alpha: 0.5),
                          ),
                        ),
                      ),
                      const AppVersionBadge(
                        alignment: Alignment.center,
                        padding: EdgeInsets.zero,
                        fontSize: 10.5,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildModeTab({
    required FolioTokens t,
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
            color: selected ? t.surfaceCard : Colors.transparent,
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius - 3),
            border: selected
                ? Border.all(
                    color: t.borderSubtle, width: FolioMetrics.hairline)
                : null,
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: FolioTypography.body(
              fontSize: 12.5,
              fontWeight: FontWeight.w800,
              color: selected ? t.inkPrimary : t.inkMuted,
            ),
          ),
        ),
      ),
    );
  }

  Widget? _buildUsernameStatusIcon(FolioTokens t) {
    return switch (_usernameState) {
      _UsernameCheckState.checking => Padding(
          padding: const EdgeInsets.all(13),
          child: SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: t.inkMuted,
            ),
          ),
        ),
      _UsernameCheckState.available =>
        Icon(Icons.check_circle_rounded, color: t.statusSuccess, size: 20),
      _UsernameCheckState.taken ||
      _UsernameCheckState.reserved ||
      _UsernameCheckState.invalid =>
        Icon(Icons.cancel_rounded, color: t.statusDanger, size: 20),
      _ => null,
    };
  }
}
