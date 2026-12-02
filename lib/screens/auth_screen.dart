import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:google_fonts/google_fonts.dart';

import 'profile_check_wrapper.dart';
import '../services/auth_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/auth/auth_header.dart';
import '../widgets/auth/social_auth_buttons.dart';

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

  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _usernameController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  bool _isAgeValid(DateTime date) {
    final now = DateTime.now();
    int age = now.year - date.year;
    if (now.month < date.month ||
        (now.month == date.month && now.day < date.day)) {
      age--;
    }
    return age >= 13;
  }

  void _presentDatePicker() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 13)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _selectedBirthDate = picked);
  }

  Future<void> _signInWithGoogle() async {
    setState(() => _isLoading = true);
    final l10n = AppLocalizations.of(context)!;

    try {
      final userCredential = await _authService.signInWithGoogle(context);
      if (userCredential == null) return;

      if (mounted) _navigateToWrapper(userCredential.user!.uid);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(l10n.loginFailed(e.toString())),
          backgroundColor: Colors.red,
        ));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _signInWithApple() async {
    setState(() => _isLoading = true);
    final l10n = AppLocalizations.of(context)!;

    try {
      final userCredential = await _authService.signInWithApple(context);
      if (userCredential == null) return;

      if (mounted) _navigateToWrapper(userCredential.user!.uid);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(l10n.loginFailed(e.toString())),
          backgroundColor: Colors.red,
        ));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _submitAuthForm() async {
    final l10n = AppLocalizations.of(context)!;
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (!_isLogin) {
      if (_selectedGender == null || _selectedBirthDate == null) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.fillAllFields)));
        return;
      }
      if (!_isAgeValid(_selectedBirthDate!)) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.ageRestrictionError),
            backgroundColor: Colors.red));
        return;
      }
    }

    setState(() => _isLoading = true);

    try {
      if (_isLogin) {
        final userCredential = await _authService.signInWithEmail(
            _emailController.text.trim(), _passwordController.text.trim());
        if (mounted) _navigateToWrapper(userCredential.user!.uid);
      } else {
        String username = _usernameController.text.trim().toLowerCase();
        if (!username.startsWith('@')) username = '@$username';

        final enteredName = _nameController.text.trim();
        final profileName = enteredName.isNotEmpty
            ? enteredName
            : (username.length > 1 ? username.substring(1) : 'Okur');

        final userCredential = await _authService.registerWithEmail(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
          name: profileName,
          username: username,
          gender: _selectedGender!,
          birthDate: _selectedBirthDate!.toIso8601String(),
          bio: l10n.defaultBioWriter,
        );

        // Send email verification link automatically on sign up
        try {
          if (mounted) {
            final langCode = Localizations.localeOf(context).languageCode;
            await FirebaseAuth.instance.setLanguageCode(langCode);
          }
          await userCredential.user?.sendEmailVerification();
        } catch (e) {
          debugPrint("Failed to send verification email: $e");
        }

        if (mounted) _navigateToWrapper(userCredential.user!.uid);
      }
    } on FirebaseAuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(_authService.mapFirebaseError(e.code, l10n)),
          backgroundColor: Colors.red,
        ));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(l10n.loginFailed(e.toString())),
          backgroundColor: Colors.red,
        ));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _navigateToWrapper(String userId) {
    if (widget.onLoginSuccess != null) {
      widget.onLoginSuccess!();
    } else if (mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (context) =>
              ProfileCheckWrapper(userId, widget.isDarkMode, widget.toggleTheme),
        ),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDesktop = kIsWeb || MediaQuery.of(context).size.width >= 900;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    if (isDesktop) {
      return _buildWebDesktopLayout(l10n, isDark);
    }

    final t = context.folio;

    InputDecoration folioInput(
      String label,
      IconData icon, {
      String? hint,
      Widget? suffix,
    }) {
      return InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: t.signalCoral, size: 19),
        suffixIcon: suffix,
        filled: true,
        fillColor: t.surfaceElevated,
        labelStyle: FolioTypography.body(fontSize: 13.5, color: t.inkSecondary),
        hintStyle: FolioTypography.body(fontSize: 13.5, color: t.inkMuted),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          borderSide: BorderSide(
            color: t.borderSubtle,
            width: FolioMetrics.hairline,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          borderSide: BorderSide(
            color: t.borderSubtle,
            width: FolioMetrics.hairline,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          borderSide: BorderSide(color: t.signalCoral, width: 1.4),
        ),
      );
    }

    return Scaffold(
      backgroundColor: t.bgCanvas,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Segmented Login / Signup switch
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: t.surfaceCard,
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    border: Border.all(
                      color: t.borderSubtle,
                      width: FolioMetrics.hairline,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _isLogin = true),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: _isLogin
                                  ? t.contrastBlock
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(
                                FolioMetrics.midRadius - 4,
                              ),
                            ),
                            child: Text(
                              l10n.login.toUpperCase(),
                              textAlign: TextAlign.center,
                              style: FolioTypography.mono(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.9,
                                color: _isLogin ? t.contrastInk : t.inkMuted,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _isLogin = false),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: !_isLogin
                                  ? t.contrastBlock
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(
                                FolioMetrics.midRadius - 4,
                              ),
                            ),
                            child: Text(
                              l10n.signup.toUpperCase(),
                              textAlign: TextAlign.center,
                              style: FolioTypography.mono(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.9,
                                color: !_isLogin ? t.contrastInk : t.inkMuted,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),

                AuthHeader(
                  isLogin: _isLogin,
                  loginTitle: l10n.login,
                  signupTitle: l10n.signup,
                  isDark: isDark,
                ),
                const SizedBox(height: 10),

                FolioBentoCard(
                  padding: const EdgeInsets.all(20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (_isLogin) ...[
                          TextFormField(
                            controller: _emailController,
                            focusNode: _emailFocusNode,
                            style: FolioTypography.body(color: t.inkPrimary),
                            decoration: folioInput(
                              l10n.email,
                              Icons.email_outlined,
                            ),
                            keyboardType: TextInputType.emailAddress,
                            validator: (value) =>
                                (value == null || !value.contains('@'))
                                    ? l10n.invalidEmail
                                    : null,
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _passwordController,
                            focusNode: _passwordFocusNode,
                            style: FolioTypography.body(color: t.inkPrimary),
                            decoration: folioInput(
                              l10n.password,
                              Icons.lock_outline,
                              suffix: IconButton(
                                icon: Icon(
                                  _obscurePassword
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                  color: t.inkMuted,
                                ),
                                onPressed: () => setState(
                                    () => _obscurePassword = !_obscurePassword),
                              ),
                            ),
                            obscureText: _obscurePassword,
                            validator: (value) =>
                                (value == null || value.length < 6)
                                    ? l10n.passwordLengthError
                                    : null,
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: _forgotPassword,
                              child: Text(
                                _t('forgotPassword'),
                                style: FolioTypography.body(
                                  fontSize: 13,
                                  color: t.signalCoral,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ] else ...[
                          TextFormField(
                            controller: _nameController,
                            style: FolioTypography.body(color: t.inkPrimary),
                            decoration: folioInput(
                              l10n.fullName,
                              Icons.badge_outlined,
                              hint: 'Ahmet Yılmaz',
                            ),
                            textCapitalization: TextCapitalization.words,
                            validator: (value) =>
                                (value == null || value.trim().length < 2)
                                    ? l10n.fillAllFields
                                    : null,
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _emailController,
                            focusNode: _emailFocusNode,
                            style: FolioTypography.body(color: t.inkPrimary),
                            decoration: folioInput(
                              l10n.email,
                              Icons.email_outlined,
                            ),
                            keyboardType: TextInputType.emailAddress,
                            validator: (value) =>
                                (value == null || !value.contains('@'))
                                    ? l10n.invalidEmail
                                    : null,
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _usernameController,
                            style: FolioTypography.body(color: t.inkPrimary),
                            decoration: folioInput(
                              l10n.username,
                              Icons.alternate_email,
                              hint: '@kullaniciadi',
                            ),
                            validator: (value) =>
                                (value == null || value.isEmpty)
                                    ? l10n.usernameLengthError
                                    : null,
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _passwordController,
                            focusNode: _passwordFocusNode,
                            style: FolioTypography.body(color: t.inkPrimary),
                            decoration: folioInput(
                              l10n.password,
                              Icons.lock_outline,
                              suffix: IconButton(
                                icon: Icon(
                                  _obscurePassword
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                  color: t.inkMuted,
                                ),
                                onPressed: () => setState(
                                    () => _obscurePassword = !_obscurePassword),
                              ),
                            ),
                            obscureText: _obscurePassword,
                            validator: (value) =>
                                (value == null || value.length < 6)
                                    ? l10n.passwordLengthError
                                    : null,
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _confirmPasswordController,
                            style: FolioTypography.body(color: t.inkPrimary),
                            decoration: folioInput(
                              l10n.confirmPassword,
                              Icons.lock_outline,
                              suffix: IconButton(
                                icon: Icon(
                                  _obscureConfirmPassword
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                  color: t.inkMuted,
                                ),
                                onPressed: () => setState(() =>
                                    _obscureConfirmPassword =
                                        !_obscureConfirmPassword),
                              ),
                            ),
                            obscureText: _obscureConfirmPassword,
                            validator: (value) =>
                                value != _passwordController.text
                                    ? l10n.passwordsDoNotMatch
                                    : null,
                          ),
                          const SizedBox(height: 14),
                          DropdownButtonFormField<String>(
                            initialValue: _selectedGender,
                            dropdownColor: t.surfaceCard,
                            style: FolioTypography.body(color: t.inkPrimary),
                            decoration: folioInput(
                              l10n.gender,
                              Icons.person_outline,
                            ),
                            items: [
                              DropdownMenuItem(
                                  value: 'Erkek', child: Text(l10n.male)),
                              DropdownMenuItem(
                                  value: 'Kadın', child: Text(l10n.female)),
                              DropdownMenuItem(
                                  value: l10n.belirtmekIstemiyorum,
                                  child: Text(l10n.preferNotToSay)),
                            ],
                            onChanged: (v) =>
                                setState(() => _selectedGender = v),
                          ),
                          const SizedBox(height: 14),
                          InkWell(
                            onTap: _presentDatePicker,
                            borderRadius:
                                BorderRadius.circular(FolioMetrics.midRadius),
                            child: InputDecorator(
                              decoration: folioInput(
                                l10n.birthDate,
                                Icons.calendar_today_outlined,
                              ),
                              child: Text(
                                _selectedBirthDate != null
                                    ? '${_selectedBirthDate!.day}/${_selectedBirthDate!.month}/${_selectedBirthDate!.year}'
                                    : l10n.select,
                                style: FolioTypography.body(
                                  color: _selectedBirthDate != null
                                      ? t.inkPrimary
                                      : t.inkMuted,
                                ),
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 20),
                        FolioTactileButton(
                          label: _isLogin ? l10n.login : l10n.signup,
                          expanded: true,
                          height: 52,
                          trailingArrow: true,
                          phase: _isLoading
                              ? FolioButtonPhase.loading
                              : FolioButtonPhase.idle,
                          onPressed: _isLoading ? null : _submitAuthForm,
                        ),
                        SocialAuthButtons(
                          onGoogleTap: _signInWithGoogle,
                          onAppleTap: _signInWithApple,
                          isDark: isDark,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                TextButton(
                  onPressed: () => setState(() => _isLogin = !_isLogin),
                  child: Text(
                    _isLogin ? l10n.noAccountSignup : l10n.haveAccountLogin,
                    style: FolioTypography.body(
                      color: t.signalCoral,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWebDesktopLayout(AppLocalizations l10n, bool isDark) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0E17),
      body: Row(
        children: [
          // Left Hero Branding Panel
          Expanded(
            flex: 5,
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF0F0E17),
                    Color(0xFF1E102F),
                    Color(0xFF381546),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 64, vertical: 48),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
                        ),
                        child: Image.asset(
                          'assets/images/logo.png',
                          height: 48,
                          fit: BoxFit.contain,
                          errorBuilder: (c, e, s) => const Icon(Icons.auto_stories_rounded, color: Colors.orange, size: 36),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        'CODEX',
                        style: GoogleFonts.outfit(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 4,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 48),
                  Text(l10n.edebiyatinVeHayalGucunun, style: GoogleFonts.playfairDisplay(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(l10n.binlerceOzgunHikayeOku, style: GoogleFonts.outfit(
                      fontSize: 18,
                      color: Colors.white.withValues(alpha: 0.75),
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 44),
                  Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    children: [
                      _webFeaturePill(Icons.auto_awesome, 'Yapay Zeka Sesli Okuma'),
                      _webFeaturePill(Icons.palette_outlined, 'Estetik Okuma Temaları'),
                      _webFeaturePill(Icons.forum_outlined, 'Codex Tarzı  Yorumlar'),
                      _webFeaturePill(Icons.emoji_events_outlined, 'Haftalık Liderlik Tablosu'),
                    ],
                  ),
                ],
              ),
            ),
          ),
          // Right Form Panel
          Expanded(
            flex: 4,
            child: Container(
              color: isDark ? const Color(0xFF13131F) : Colors.white,
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(48),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 460),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          AuthHeader(
                            isLogin: _isLogin,
                            loginTitle: l10n.login,
                            signupTitle: l10n.signup,
                            isDark: isDark,
                          ),
                          const SizedBox(height: 28),
                          if (_isLogin) ...[
                            TextFormField(
                              controller: _emailController,
                              focusNode: _emailFocusNode,
                              style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                              decoration: InputDecoration(
                                labelText: l10n.email,
                                labelStyle: TextStyle(color: isDark ? Colors.white70 : null),
                                prefixIcon: Icon(Icons.email_outlined, color: isDark ? Colors.white70 : null),
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                              ),
                              keyboardType: TextInputType.emailAddress,
                              validator: (value) =>
                                  (value == null || !value.contains('@'))
                                      ? l10n.invalidEmail
                                      : null,
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _passwordController,
                              focusNode: _passwordFocusNode,
                              style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                              decoration: InputDecoration(
                                labelText: l10n.password,
                                labelStyle: TextStyle(color: isDark ? Colors.white70 : null),
                                prefixIcon: Icon(Icons.lock_outline, color: isDark ? Colors.white70 : null),
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                              ),
                              obscureText: true,
                              validator: (value) => (value == null || value.length < 6)
                                  ? l10n.passwordLengthError
                                  : null,
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: _forgotPassword,
                                child: Text(
                                  _t('forgotPassword'),
                                  style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.w600),
                                ),
                              ),
                            ),
                          ] else ...[
                            TextFormField(
                              controller: _nameController,
                              style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                              decoration: InputDecoration(
                                labelText: l10n.fullName,
                                labelStyle: TextStyle(color: isDark ? Colors.white70 : null),
                                prefixIcon: Icon(Icons.badge_outlined, color: isDark ? Colors.white70 : null),
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                                hintText: 'Ahmet Yılmaz',
                                hintStyle: TextStyle(color: isDark ? Colors.white38 : null),
                              ),
                              textCapitalization: TextCapitalization.words,
                              validator: (value) =>
                                  (value == null || value.trim().length < 2)
                                      ? l10n.fillAllFields
                                      : null,
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _emailController,
                              focusNode: _emailFocusNode,
                              style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                              decoration: InputDecoration(
                                labelText: l10n.email,
                                labelStyle: TextStyle(color: isDark ? Colors.white70 : null),
                                prefixIcon: Icon(Icons.email_outlined, color: isDark ? Colors.white70 : null),
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                              ),
                              keyboardType: TextInputType.emailAddress,
                              validator: (value) =>
                                  (value == null || !value.contains('@'))
                                      ? l10n.invalidEmail
                                      : null,
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _usernameController,
                              style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                              decoration: InputDecoration(
                                labelText: l10n.username,
                                labelStyle: TextStyle(color: isDark ? Colors.white70 : null),
                                prefixIcon: Icon(Icons.person_outline, color: isDark ? Colors.white70 : null),
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                                hintText: '@kullaniciadi',
                                hintStyle: TextStyle(color: isDark ? Colors.white38 : null),
                              ),
                              validator: (value) => (value == null || value.isEmpty)
                                  ? l10n.usernameLengthError
                                  : null,
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _passwordController,
                              focusNode: _passwordFocusNode,
                              style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                              decoration: InputDecoration(
                                labelText: l10n.password,
                                labelStyle: TextStyle(color: isDark ? Colors.white70 : null),
                                prefixIcon: Icon(Icons.lock_outline, color: isDark ? Colors.white70 : null),
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                              ),
                              obscureText: true,
                              validator: (value) => (value == null || value.length < 6)
                                  ? l10n.passwordLengthError
                                  : null,
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _confirmPasswordController,
                              style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                              decoration: InputDecoration(
                                labelText: l10n.confirmPassword,
                                labelStyle: TextStyle(color: isDark ? Colors.white70 : null),
                                prefixIcon: Icon(Icons.lock_outline, color: isDark ? Colors.white70 : null),
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                              ),
                              obscureText: true,
                              validator: (value) => value != _passwordController.text
                                  ? l10n.passwordsDoNotMatch
                                  : null,
                            ),
                            const SizedBox(height: 16),
                            DropdownButtonFormField<String>(
                              initialValue: _selectedGender,
                              dropdownColor: isDark ? const Color(0xFF1E1E2F) : Colors.white,
                              style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                              decoration: InputDecoration(
                                labelText: l10n.gender,
                                labelStyle: TextStyle(color: isDark ? Colors.white70 : null),
                                prefixIcon: Icon(Icons.person, color: isDark ? Colors.white70 : null),
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                              ),
                              items: [
                                DropdownMenuItem(value: 'Erkek', child: Text(l10n.male)),
                                DropdownMenuItem(
                                    value: 'Kadın', child: Text(l10n.female)),
                                DropdownMenuItem(
                                    value: l10n.belirtmekIstemiyorum,
                                    child: Text(l10n.preferNotToSay)),
                              ],
                              onChanged: (v) => setState(() => _selectedGender = v),
                            ),
                            const SizedBox(height: 16),
                            InkWell(
                              onTap: _presentDatePicker,
                              child: InputDecorator(
                                decoration: InputDecoration(
                                  labelText: l10n.birthDate,
                                  labelStyle: TextStyle(color: isDark ? Colors.white70 : null),
                                  prefixIcon: Icon(Icons.calendar_today, color: isDark ? Colors.white70 : null),
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                                ),
                                child: Text(
                                  _selectedBirthDate != null
                                      ? '${_selectedBirthDate!.day}/${_selectedBirthDate!.month}/${_selectedBirthDate!.year}'
                                      : l10n.select,
                                  style: TextStyle(
                                    color: _selectedBirthDate != null
                                        ? (isDark ? Colors.white : Colors.black87)
                                        : (isDark ? Colors.white38 : Colors.grey),
                                  ),
                                ),
                              ),
                            ),
                          ],
                          const SizedBox(height: 24),
                          if (_isLoading)
                            const Center(child: CircularProgressIndicator())
                          else
                            ElevatedButton(
                              onPressed: _submitAuthForm,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                foregroundColor: Colors.white,
                                minimumSize: const Size(double.infinity, 52),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              ),
                              child: Text(_isLogin ? l10n.login : l10n.signup, style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.bold)),
                            ),
                          const SizedBox(height: 16),
                          SocialAuthButtons(
                            onGoogleTap: _signInWithGoogle,
                            onAppleTap: _signInWithApple,
                          ),
                          const SizedBox(height: 24),
                          Center(
                            child: TextButton(
                              onPressed: () => setState(() => _isLogin = !_isLogin),
                              child: Text(
                                _isLogin ? l10n.noAccountSignup : l10n.haveAccountLogin,
                                style: GoogleFonts.outfit(color: Colors.orange, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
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
    );
  }

  Widget _webFeaturePill(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.orangeAccent, size: 20),
          const SizedBox(width: 10),
          Text(label, style: GoogleFonts.outfit(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  static const Map<String, Map<String, String>> _forgotPasswordTranslations = {
    'en': {
      'forgotPassword': 'Forgot Password?',
      'enterEmail': 'Enter your email address to receive a password reset link.',
      'sentEmail': 'Password reset link sent to {email}. Please check your inbox and spam folder.',
      'error': 'Failed to send reset email: ',
    },
    'tr': {
      'forgotPassword': 'Şifremi Unuttum?',
      'enterEmail': 'Şifre sıfırlama bağlantısı almak için e-posta adresinizi girin.',
      'sentEmail': 'Şifre sıfırlama bağlantısı {email} adresine gönderildi. Gelen kutunuzu ve gereksiz (spam) klasörünüzü kontrol edin.',
      'error': 'Sıfırlama maili gönderilemedi: ',
    },
    'es': {
      'forgotPassword': '¿Olvidaste tu contraseña?',
      'enterEmail': 'Introduce tu correo para recibir un enlace de restablecimiento.',
      'sentEmail': 'Enlace de restablecimiento enviado a {email}. Revisa tu bandeja de entrada y spam.',
      'error': 'Error al enviar: ',
    },
    'fr': {
      'forgotPassword': 'Mot de passe oublié ?',
      'enterEmail': 'Saisissez votre e-mail pour recevoir un lien de réinitialisation.',
      'sentEmail': 'Lien de réinitialisation envoyé à {email}. Vérifiez vos indésirables.',
      'error': 'Échec de l\'envoi : ',
    },
    'de': {
      'forgotPassword': 'Passwort vergessen?',
      'enterEmail': 'Geben Sie Ihre E-Mail-Adresse ein, um einen Bestätigungslink zu erhalten.',
      'sentEmail': 'Link zum Zurücksetzen an {email} gesendet. Bitte Spam-Ordner prüfen.',
      'error': 'Senden fehlgeschlagen: ',
    },
    'it': {
      'forgotPassword': 'Password dimenticata?',
      'enterEmail': 'Inserisci la tua email per ricevere un link di ripristino.',
      'sentEmail': 'Link di ripristino inviato a {email}. Controlla lo spam.',
      'error': 'Invio fallito: ',
    },
    'pt': {
      'forgotPassword': 'Esqueceu a senha?',
      'enterEmail': 'Insira seu e-mail para receber um link de redefinição.',
      'sentEmail': 'Link de redefinição enviado para {email}. Verifique o spam.',
      'error': 'Erro ao enviar: ',
    },
    'ru': {
      'forgotPassword': 'Забыли пароль?',
      'enterEmail': 'Введите ваш email, чтобы получить ссылку для сброса.',
      'sentEmail': 'Ссылка для сброса отправлена на {email}. Проверьте спам.',
      'error': 'Ошибка отправки: ',
    },
    'ar': {
      'forgotPassword': 'هل نسيت كلمة المرور؟',
      'enterEmail': 'أدخل بريدك الإلكتروني لتلقي رابط إعادة التعيين.',
      'sentEmail': 'تم إرسال رابط إعادة التعيين إلى {email}. تحقق من البريد المزعج.',
      'error': 'فشل الإرسال: ',
    },
    'hi': {
      'forgotPassword': 'पासवर्ड भूल गए?',
      'enterEmail': 'रीसेट लिंक प्राप्त करने के लिए अपना ईमेल दर्ज करें।',
      'sentEmail': 'पासवर्ड रीसेट लिंक {email} पर भेजा गया। स्पैम देखें।',
      'error': 'भेजने में विफल: ',
    },
    'zh': {
      'forgotPassword': '忘记密码？',
      'enterEmail': '输入您的邮箱地址以接收重置链接。',
      'sentEmail': '重置链接已发送至 {email}。请检查收件箱和垃圾邮件。',
      'error': '发送失败：',
    },
    'ja': {
      'forgotPassword': 'パスワードをお忘れですか？',
      'enterEmail': 'リセットリンクを受信するには、メールアドレスを入力してください。',
      'sentEmail': 'リセットリンクを {email} に送信しました。迷惑メールをご確認ください。',
      'error': '送信失敗：',
    },
    'ko': {
      'forgotPassword': '비밀번호를 잊으셨나요?',
      'enterEmail': '재설정 링크를 받으려면 이메일 주소를 입력하세요.',
      'sentEmail': '재설정 링크가 {email}(으)로 전송되었습니다. 스팸함을 확인해 주세요.',
      'error': '전송 실패: ',
    }
  };

  String _t(String key, {String? param}) {
    final lang = Localizations.localeOf(context).languageCode;
    final dict = _forgotPasswordTranslations[lang] ?? _forgotPasswordTranslations['en']!;
    String value = dict[key] ?? _forgotPasswordTranslations['en']![key] ?? key;
    if (param != null) {
      value = value.replaceAll('{email}', param);
    }
    return value;
  }

  Future<void> _forgotPassword() async {
    final emailController = TextEditingController(text: _emailController.text);
    final formKey = GlobalKey<FormState>();
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (context) {
        if (!kIsWeb) {
          final t = context.folio;
          return AlertDialog(
            backgroundColor: t.surfaceCard,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
              side: BorderSide(
                color: t.borderSubtle,
                width: FolioMetrics.hairline,
              ),
            ),
            title: Text(
              _t('forgotPassword'),
              style: FolioTypography.display(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: t.inkPrimary,
              ),
            ),
            content: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _t('enterEmail'),
                    style: FolioTypography.body(
                      fontSize: 14,
                      color: t.inkSecondary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: emailController,
                    style: FolioTypography.body(color: t.inkPrimary),
                    decoration: InputDecoration(
                      labelText: l10n.email,
                      prefixIcon: Icon(Icons.email_outlined, color: t.signalCoral),
                      filled: true,
                      fillColor: t.surfaceElevated,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                        borderSide: BorderSide(color: t.borderSubtle),
                      ),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) =>
                        (value == null || !value.contains('@'))
                            ? l10n.invalidEmail
                            : null,
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  l10n.localeName == 'tr' ? "İptal" : "Cancel",
                  style: FolioTypography.body(color: t.inkMuted),
                ),
              ),
              FolioTactileButton(
                label: l10n.sendAction,
                height: 38,
                onPressed: () async {
                  if (formKey.currentState!.validate()) {
                    final email = emailController.text.trim();
                    Navigator.pop(context);

                    setState(() => _isLoading = true);
                    try {
                      final langCode =
                          Localizations.localeOf(this.context).languageCode;
                      await FirebaseAuth.instance.setLanguageCode(langCode);
                      await FirebaseAuth.instance
                          .sendPasswordResetEmail(email: email);
                      if (mounted) {
                        ScaffoldMessenger.of(this.context).showSnackBar(
                          SnackBar(
                            content: Text(_t('sentEmail', param: email)),
                            backgroundColor: t.statusSuccess,
                          ),
                        );
                      }
                    } catch (e) {
                      if (mounted) {
                        ScaffoldMessenger.of(this.context).showSnackBar(
                          SnackBar(
                            content: Text("${_t('error')}${e.toString()}"),
                            backgroundColor: t.statusDanger,
                          ),
                        );
                      }
                    } finally {
                      if (mounted) setState(() => _isLoading = false);
                    }
                  }
                },
              ),
            ],
          );
        }

        return AlertDialog(
          backgroundColor: isDark ? const Color(0xFF14142B) : Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(
            _t('forgotPassword'),
            style: GoogleFonts.outfit(
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _t('enterEmail'),
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    color: isDark ? Colors.white60 : Colors.black54,
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: emailController,
                  style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                  decoration: InputDecoration(
                    labelText: l10n.email,
                    prefixIcon: const Icon(Icons.email_outlined),
                    border: const OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) =>
                      (value == null || !value.contains('@'))
                          ? l10n.invalidEmail
                          : null,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                l10n.localeName == 'tr' ? "İptal" : "Cancel",
                style: const TextStyle(color: Colors.grey),
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                if (formKey.currentState!.validate()) {
                  final email = emailController.text.trim();
                  Navigator.pop(context); // close dialog
                  
                  setState(() => _isLoading = true);
                  try {
                    final langCode = Localizations.localeOf(this.context).languageCode;
                    await FirebaseAuth.instance.setLanguageCode(langCode);
                    await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
                    if (mounted) {
                      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(
                        content: Text(_t('sentEmail', param: email)),
                        backgroundColor: Colors.green,
                      ));
                    }
                  } catch (e) {
                    if (mounted) {
                      ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(
                        content: Text("${_t('error')}${e.toString()}"),
                        backgroundColor: Colors.red,
                      ));
                    }
                  } finally {
                    if (mounted) setState(() => _isLoading = false);
                  }
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: Text(l10n.sendAction),
            ),
          ],
        );
      },
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        emailController.dispose();
      });
    });
  }
}
