import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../services/auth_service.dart';
import '../services/firestore_helper.dart';
import '../services/founding_author_service.dart';
import '../services/username_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../utils/codex_links.dart';
import '../widgets/common/app_version_badge.dart';
import '../widgets/common/codex_cached_image.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';

enum _Step2UsernameState { idle, checking, available, taken, reserved, invalid }

class CompleteProfileScreen extends StatefulWidget {
  final VoidCallback? onComplete;
  const CompleteProfileScreen({super.key, this.onComplete});

  @override
  State<CompleteProfileScreen> createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends State<CompleteProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _locationController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  // Optional Founding Author (First 100) application controllers
  final _faBooksController = TextEditingController();
  final _faSocialsController = TextEditingController();
  final _faOtherPlatformController = TextEditingController();
  final _faPrintUrlController = TextEditingController();
  final Set<String> _faSelectedPlatforms = {};
  bool _faOtherPlatformSelected = false;
  bool _foundingQuotaOpen = false;
  int _foundingRemaining = 0;
  int _foundingMax = 100;
  bool _applyFoundingAuthor = false;

  bool _isHydrating = true;
  bool _isSaving = false;
  bool _isGettingLocation = false;
  bool _canLinkPassword = false;
  bool _showPasswordSection = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  String? _selectedGender;
  DateTime? _selectedBirthDate;
  String? _photoUrl;
  String? _userEmail;

  // Live username check
  _Step2UsernameState _usernameState = _Step2UsernameState.idle;
  List<String> _usernameSuggestions = const [];
  Timer? _usernameDebounce;
  int _usernameReqId = 0;

  // Password strength
  int _passwordStrength = 0;

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_onNameChanged);
    _usernameController.addListener(_onUsernameChanged);
    _passwordController.addListener(_onPasswordChanged);
    _hydrateProfile();
    _loadFoundingAuthorQuota();
  }

  Future<void> _loadFoundingAuthorQuota() async {
    try {
      final quota = await FoundingAuthorService.instance.fetchQuotaFast();
      if (!mounted) return;
      setState(() {
        _foundingMax = quota.maxSlots;
        _foundingRemaining = quota.remainingSlots;
        _foundingQuotaOpen = quota.isOpen && quota.remainingSlots > 0;
      });
    } catch (_) {
      // Fail-safe: never block onboarding if quota fetch fails.
    }
  }

  List<String> _collectFoundingPlatforms() {
    final out = <String>[..._faSelectedPlatforms];
    final custom = _faOtherPlatformController.text
        .split(RegExp(r'[\r\n,]+'))
        .map((s) => s.trim())
        .where((s) => s.length >= 2);
    for (final c in custom) {
      if (!out.any((e) => e.toLowerCase() == c.toLowerCase())) {
        out.add(c);
      }
    }
    return out;
  }

  @override
  void dispose() {
    _usernameDebounce?.cancel();
    _nameController.removeListener(_onNameChanged);
    _usernameController.removeListener(_onUsernameChanged);
    _passwordController.removeListener(_onPasswordChanged);
    _nameController.dispose();
    _usernameController.dispose();
    _locationController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _faBooksController.dispose();
    _faSocialsController.dispose();
    _faOtherPlatformController.dispose();
    _faPrintUrlController.dispose();
    super.dispose();
  }

  void _onNameChanged() {
    if (mounted) setState(() {});
  }

  void _onPasswordChanged() {
    final next =
        UsernameService.computePasswordStrength(_passwordController.text);
    if (next != _passwordStrength && mounted) {
      setState(() => _passwordStrength = next);
    }
  }

  void _onUsernameChanged() {
    if (_isHydrating) return;
    _usernameDebounce?.cancel();
    final raw = _usernameController.text.trim();
    if (raw.isEmpty) {
      setState(() {
        _usernameState = _Step2UsernameState.idle;
        _usernameSuggestions = const [];
      });
      return;
    }

    final fmt = UsernameService.validateFormat(raw);
    if (!fmt.valid && fmt.reason != 'reserved') {
      setState(() {
        _usernameState = _Step2UsernameState.invalid;
        _usernameSuggestions = const [];
      });
      return;
    }

    final reqId = ++_usernameReqId;
    final uid = FirebaseAuth.instance.currentUser?.uid;
    setState(() => _usernameState = _Step2UsernameState.checking);
    _usernameDebounce = Timer(const Duration(milliseconds: 340), () async {
      final res = await UsernameService.instance.checkAvailability(
        raw,
        requesterUid: uid,
      );
      if (!mounted || _usernameReqId != reqId) return;
      setState(() {
        if (res.available) {
          _usernameState = _Step2UsernameState.available;
          _usernameSuggestions = const [];
        } else if (res.reason == 'reserved') {
          _usernameState = _Step2UsernameState.reserved;
          _usernameSuggestions = res.suggestions;
        } else if (res.reason == 'taken') {
          _usernameState = _Step2UsernameState.taken;
          _usernameSuggestions = res.suggestions;
        } else {
          _usernameState = _Step2UsernameState.invalid;
          _usernameSuggestions = const [];
        }
      });
    });
  }

  DateTime? _parseStoredBirthDate(dynamic raw) {
    if (raw == null) return null;
    if (raw is Timestamp) return raw.toDate();
    if (raw is DateTime) return raw;
    final str = raw.toString().trim();
    if (str.isEmpty) return null;
    final iso = DateTime.tryParse(str);
    if (iso != null) return iso;
    final dmy = str.split('/');
    if (dmy.length == 3) {
      return DateTime.tryParse(
        '${dmy[2]}-${dmy[1].padLeft(2, '0')}-${dmy[0].padLeft(2, '0')}',
      );
    }
    return null;
  }

  Future<void> _hydrateProfile() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      if (mounted) setState(() => _isHydrating = false);
      return;
    }

    try {
      final hasPwd = user.providerData.any((p) => p.providerId == 'password');
      final email = (user.email ?? '').trim();
      final hasUsableEmail = email.contains('@') &&
          !email.toLowerCase().endsWith('@privaterelay.appleid.com');

      DocumentSnapshot<Map<String, dynamic>>? userDoc;
      DocumentSnapshot<Map<String, dynamic>>? privDoc;

      await Future.wait([
        FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .get()
            .timeout(const Duration(seconds: 6))
            .then<void>((d) => userDoc = d)
            .catchError((Object _) {}),
        FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .collection('private')
            .doc('account')
            .get()
            .timeout(const Duration(seconds: 4))
            .then<void>((d) => privDoc = d)
            .catchError((Object _) {}),
      ]);

      if (!mounted) return;
      final data = userDoc?.data() ?? <String, dynamic>{};
      final priv = privDoc?.data() ?? <String, dynamic>{};

      final storedName =
          (data['name'] ?? user.displayName ?? '').toString().trim();
      if (storedName.isNotEmpty &&
          storedName.toLowerCase() != 'user' &&
          !storedName.toLowerCase().startsWith('user_') &&
          storedName != 'Okur' &&
          storedName != 'Codex Üyesi') {
        _nameController.text = storedName;
      }

      final storedSlug = UsernameService.normalizeSlug(
        (data['username_lowercase'] ?? data['username'] ?? '').toString(),
      );
      if (storedSlug.isNotEmpty &&
          storedSlug != 'okur' &&
          storedSlug != 'new_user' &&
          !storedSlug.contains('user_')) {
        _usernameController.text = storedSlug;
      }

      final storedGender = (data['gender'] ?? '').toString().trim();
      if (storedGender == 'Erkek' || storedGender == 'Kadın') {
        _selectedGender = storedGender;
      } else {
        _selectedGender = null;
      }

      _selectedBirthDate =
          _parseStoredBirthDate(priv['birthDate'] ?? data['birthDate']);

      final storedLoc = (data['location'] ?? '').toString().trim();
      if (storedLoc.isNotEmpty &&
          storedLoc != 'Dünya' &&
          storedLoc != 'World') {
        _locationController.text = storedLoc;
      }

      final storedPhoto =
          (data['profilePic'] ?? user.photoURL ?? '').toString().trim();
      if (storedPhoto.isNotEmpty && !storedPhoto.contains('picsum.photos')) {
        _photoUrl = storedPhoto;
      }

      _userEmail = email.isNotEmpty ? email : null;
      _canLinkPassword = !hasPwd && hasUsableEmail;
    } catch (e) {
      debugPrint('Step2 hydrate warning: $e');
    } finally {
      if (mounted) {
        setState(() => _isHydrating = false);
        if (_usernameController.text.trim().isNotEmpty) {
          _onUsernameChanged();
        }
      }
    }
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

  bool _isAgeAtLeast13(DateTime birthDate) {
    final age = _calculateAge(birthDate);
    return age >= 13 && age <= 125;
  }

  Future<void> _pickBirthDate() async {
    final now = DateTime.now();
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

  Future<void> _detectLocation() async {
    if (_isGettingLocation) return;
    setState(() => _isGettingLocation = true);
    try {
      final enabled = await Geolocator.isLocationServiceEnabled();
      if (!enabled) return;

      LocationPermission perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.denied ||
          perm == LocationPermission.deniedForever) {
        return;
      }

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.low,
          timeLimit: Duration(seconds: 8),
        ),
      );
      final placemarks =
          await placemarkFromCoordinates(pos.latitude, pos.longitude);
      if (placemarks.isNotEmpty && mounted) {
        final p = placemarks.first;
        final city = (p.administrativeArea ?? p.locality ?? '').trim();
        final country = (p.country ?? '').trim();
        final combined = [city, country].where((s) => s.isNotEmpty).join(', ');
        if (combined.isNotEmpty) {
          setState(() => _locationController.text = combined);
        }
      }
    } catch (e) {
      debugPrint('Step2 GPS detect warning: $e');
    } finally {
      if (mounted) setState(() => _isGettingLocation = false);
    }
  }

  void _showSnack(String msg, {bool isError = true}) {
    if (!mounted) return;
    final t = context.folio;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: isError ? t.statusDanger : t.statusSuccess,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _switchAccount() async {
    await AuthService.instance.signOut();
    if (mounted && Navigator.of(context).canPop()) {
      Navigator.of(context).popUntil((route) => route.isFirst);
    }
  }

  Future<void> _saveProfile() async {
    if (_isSaving) return;
    final l10n = AppLocalizations.of(context)!;
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    if (!(_formKey.currentState?.validate() ?? false)) return;

    final cleanName = _nameController.text.trim();
    if (cleanName.length < 2 ||
        cleanName.toLowerCase() == 'user' ||
        cleanName.toLowerCase().startsWith('user_') ||
        cleanName == 'Okur' ||
        cleanName == 'Codex Üyesi') {
      _showSnack(l10n.authNameMinError);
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

    if (_selectedBirthDate != null && !_isAgeAtLeast13(_selectedBirthDate!)) {
      _showSnack(l10n.ageRestrictionError);
      return;
    }

    final wantsPassword = _canLinkPassword &&
        (_passwordController.text.isNotEmpty ||
            _confirmPasswordController.text.isNotEmpty);
    if (wantsPassword) {
      if (_passwordController.text.length < 6) {
        _showSnack(l10n.passwordLengthError);
        return;
      }
      if (_passwordController.text != _confirmPasswordController.text) {
        _showSnack(l10n.passwordsDoNotMatch);
        return;
      }
    }

    // Validate Founding Author application inputs BEFORE saving if toggled ON
    final bool shouldApplyFounding =
        _foundingQuotaOpen && _foundingRemaining > 0 && _applyFoundingAuthor;
    final String faBooks = _faBooksController.text.trim();
    final List<String> faSocials =
        FoundingAuthorService.parseSocialLinks(_faSocialsController.text);
    final List<String> faPlatforms = _collectFoundingPlatforms();
    final String faPrintUrl = _faPrintUrlController.text.trim();
    if (shouldApplyFounding) {
      if (faBooks.length < 3) {
        _showSnack(l10n.foundingAuthorValidationBooks);
        return;
      }
      if (faSocials.isEmpty) {
        _showSnack(l10n.foundingAuthorValidationSocials);
        return;
      }
      if (faPlatforms.isEmpty) {
        _showSnack(l10n.foundingAuthorValidationPlatforms);
        return;
      }
      if (faPrintUrl.isNotEmpty &&
          !FoundingAuthorService.isValidHttpUrl(faPrintUrl)) {
        _showSnack(l10n.foundingAuthorValidationUrl);
        return;
      }
    }

    setState(() => _isSaving = true);
    try {
      // 1. Optional password linking (only if user opted in and has a valid email)
      if (wantsPassword && _userEmail != null && _userEmail!.isNotEmpty) {
        try {
          final cred = EmailAuthProvider.credential(
            email: _userEmail!,
            password: _passwordController.text,
          );
          await user.linkWithCredential(cred);
        } on FirebaseAuthException catch (e) {
          if (e.code != 'provider-already-linked') {
            _showSnack(AuthService.instance.mapFirebaseError(e.code, l10n));
            if (mounted) setState(() => _isSaving = false);
            return;
          }
        }
      }

      // 2. Atomically claim globally unique username (`usernames/{slug}` + `users/{uid}` + `user_stats/{uid}`)
      final claim = await UsernameService.instance.claimUsername(uCheck.slug);
      if (!claim.ok) {
        if (mounted) {
          if (claim.reason == 'taken') {
            setState(() => _usernameState = _Step2UsernameState.taken);
            _showSnack(l10n.usernameTaken);
          } else if (claim.reason == 'reserved') {
            setState(() => _usernameState = _Step2UsernameState.reserved);
            _showSnack(l10n.usernameReserved);
          } else {
            _showSnack(l10n.usernameFormatHint);
          }
          setState(() => _isSaving = false);
        }
        return;
      }

      // 3. Persist private/account (`birthDate`, `email`) BEFORE setting `isProfileSetupDone: true`
      final bd = _selectedBirthDate;
      final birthIso = bd?.toIso8601String().substring(0, 10);

      final userRef =
          FirebaseFirestore.instance.collection('users').doc(user.uid);
      await userRef.collection('private').doc('account').set({
        if (birthIso != null) 'birthDate': birthIso,
        if (_userEmail != null && _userEmail!.isNotEmpty) 'email': _userEmail,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      // 4. Parse optional location cleanly ("City, Country") — never hardcode 'Türkiye'
      final locTrimmed = _locationController.text.trim();
      String city = '';
      String country = '';
      if (locTrimmed.contains(',')) {
        final parts = locTrimmed
            .split(',')
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .toList();
        if (parts.isNotEmpty) city = parts.first;
        if (parts.length > 1) country = parts.last;
      } else {
        city = locTrimmed;
      }

      // 5. Update user profile doc & mark setup complete
      final bool? isMinorAccount =
          bd != null ? _calculateAge(bd) < 18 : null;
      await userRef.set({
        'name': cleanName,
        'name_lowercase': cleanName.toLowerCase(),
        'keywords': FirestoreHelper.generateKeywords(cleanName),
        'gender': _selectedGender ?? FieldValue.delete(),
        'location': locTrimmed.isEmpty ? FieldValue.delete() : locTrimmed,
        'city': city.isEmpty ? FieldValue.delete() : city,
        'country': country.isEmpty ? FieldValue.delete() : country,
        if (isMinorAccount != null) 'hideFollowLists': isMinorAccount,
        if (_photoUrl != null && _photoUrl!.isNotEmpty) 'profilePic': _photoUrl,
        'isProfileSetupDone': true,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      // Mirror public profile onto user_stats/{uid}
      await FirebaseFirestore.instance
          .collection('user_stats')
          .doc(user.uid)
          .set({
        'name': cleanName,
        'username': claim.slug,
        'username_lowercase': claim.slug,
        'location': locTrimmed.isEmpty ? FieldValue.delete() : locTrimmed,
        if (_photoUrl != null && _photoUrl!.isNotEmpty) 'profilePic': _photoUrl,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true)).catchError((_) {});

      // Best-effort Firebase Auth displayName + joinIndex allocation
      try {
        await user.updateDisplayName(cleanName);
      } catch (_) {}
      try {
        await FirebaseFunctions.instanceFor(region: 'us-central1')
            .httpsCallable('allocateJoinIndex')
            .call();
      } catch (_) {}

      // Best-effort Founding Author onboarding application (never blocks login)
      if (shouldApplyFounding) {
        try {
          final res = await FoundingAuthorService.instance.submitApplication(
            previousBooks: faBooks,
            socialLinks: faSocials,
            publishedPlatforms: faPlatforms,
            printBookSalesUrl: faPrintUrl,
            appliedFrom: 'onboarding',
          );
          if (mounted) {
            if (res.success) {
              _showSnack(l10n.foundingAuthorSubmittedSuccess, isError: false);
            } else if (res.error == 'SLOTS_FULL') {
              _showSnack(l10n.foundingAuthorSlotsFullTitle);
            }
          }
        } catch (e) {
          if (mounted) {
            _showSnack(l10n.error(e.toString()));
          }
        }
      }

      if (mounted) {
        if (widget.onComplete != null) {
          widget.onComplete!();
        } else if (Navigator.of(context).canPop()) {
          Navigator.of(context).pop();
        }
      }
    } catch (_) {
      if (mounted) _showSnack(l10n.unknownError);
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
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

    if (_isHydrating) {
      return Scaffold(
        backgroundColor: t.bgCanvas,
        body: Center(
          child: CircularProgressIndicator(color: t.signalCoral),
        ),
      );
    }

    final displaySource = _nameController.text.trim().isNotEmpty
        ? _nameController.text.trim()
        : (_userEmail ?? 'C');
    final initials = displaySource
        .substring(0, displaySource.length >= 2 ? 2 : 1)
        .toUpperCase();

    final genderOptions = [
      ('Erkek', l10n.male),
      ('Kadın', l10n.female),
      ('Belirtmek İstemiyorum', l10n.preferNotToSay),
    ];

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

    return Scaffold(
      backgroundColor: t.bgCanvas,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // 1. Dark Editorial Step 2 Banner + Switch Account Escape Hatch
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF141312),
                      borderRadius:
                          BorderRadius.circular(FolioMetrics.outerRadius),
                      border: Border.all(
                        color: t.signalCoral.withValues(alpha: 0.30),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: t.signalCoral.withValues(alpha: 0.20),
                                  borderRadius: BorderRadius.circular(99),
                                  border: Border.all(
                                    color: t.signalCoral.withValues(alpha: 0.45),
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.auto_awesome_rounded,
                                        size: 12, color: Color(0xFFFF8C66)),
                                    const SizedBox(width: 5),
                                    Flexible(
                                      child: Text(
                                        l10n.step2ProgressBadge,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: FolioTypography.mono(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w800,
                                          color: const Color(0xFFFF8C66),
                                          letterSpacing: 1.0,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Flexible(
                              child: TextButton.icon(
                                onPressed: _isSaving ? null : _switchAccount,
                                style: TextButton.styleFrom(
                                  foregroundColor: Colors.white70,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 6),
                                ),
                                icon: const Icon(Icons.logout_rounded, size: 15),
                                label: Text(
                                  l10n.step2SwitchAccountBtn,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: FolioTypography.body(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white70,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        // 2-step progress bar
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 3.5,
                                decoration: BoxDecoration(
                                  color: t.signalCoral,
                                  borderRadius: BorderRadius.circular(99),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Container(
                                height: 3.5,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [t.signalCoral, t.petrolTeal],
                                  ),
                                  borderRadius: BorderRadius.circular(99),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          l10n.step2HeroTitle,
                          style: FolioTypography.display(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l10n.step2HeroSubtitle,
                          style: FolioTypography.body(
                            fontSize: 12.5,
                            color: Colors.white.withValues(alpha: 0.72),
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // 2. Step 2 Form Card
                  FolioBentoCard(
                    padding: const EdgeInsets.all(20),
                    borderRadius: FolioMetrics.outerRadius,
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Live Initials / Social Avatar
                          Center(
                            child: Container(
                              width: 78,
                              height: 78,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: t.surfaceElevated,
                                border: Border.all(
                                  color: t.signalCoral.withValues(alpha: 0.45),
                                  width: 2,
                                ),
                              ),
                              child: ClipOval(
                                child:
                                    (_photoUrl != null && _photoUrl!.isNotEmpty)
                                        ? CodexCachedImage(
                                            imageUrl: _photoUrl!,
                                            fit: BoxFit.cover,
                                          )
                                        : Center(
                                            child: Text(
                                              initials,
                                              style: FolioTypography.display(
                                                fontSize: 24,
                                                fontWeight: FontWeight.w800,
                                                color: t.signalCoral,
                                              ),
                                            ),
                                          ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),

                          // Full Name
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

                          // Live Unique Username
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
                                      _Step2UsernameState.available
                                  ? t.statusSuccess
                                  : (_usernameState ==
                                              _Step2UsernameState.taken ||
                                          _usernameState ==
                                              _Step2UsernameState.reserved ||
                                          _usernameState ==
                                              _Step2UsernameState.invalid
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

                          if (_usernameState != _Step2UsernameState.idle) ...[
                            const SizedBox(height: 6),
                            Text(
                              switch (_usernameState) {
                                _Step2UsernameState.checking =>
                                  l10n.usernameChecking,
                                _Step2UsernameState.available =>
                                  l10n.usernameAvailable,
                                _Step2UsernameState.taken => l10n.usernameTaken,
                                _Step2UsernameState.reserved =>
                                  l10n.usernameReserved,
                                _ => l10n.usernameFormatHint,
                              },
                              style: FolioTypography.body(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color: _usernameState ==
                                        _Step2UsernameState.available
                                    ? t.statusSuccess
                                    : (_usernameState ==
                                            _Step2UsernameState.checking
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
                                    onTap: () => _usernameController.text = sug,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: t.signalCoral
                                            .withValues(alpha: 0.12),
                                        borderRadius: BorderRadius.circular(99),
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

                          const SizedBox(height: 14),

                          // Birth Date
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

                          // Canonical Gender Selector Pills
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
                                        vertical: 11,
                                      ),
                                      decoration: BoxDecoration(
                                        color: active
                                            ? t.signalCoral
                                                .withValues(alpha: 0.14)
                                            : t.surfaceElevated,
                                        borderRadius: BorderRadius.circular(11),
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

                          const SizedBox(height: 14),

                          // Optional Location with Safe GPS Button
                          TextFormField(
                            controller: _locationController,
                            maxLength: 60,
                            buildCounter: (_,
                                    {required currentLength,
                                    required isFocused,
                                    maxLength}) =>
                                null,
                            style: FolioTypography.body(color: t.inkPrimary),
                            decoration: _inputDecoration(
                              t: t,
                              hint: l10n.step2LocationOptionalHint,
                              icon: Icons.location_on_outlined,
                              suffix: IconButton(
                                onPressed:
                                    _isGettingLocation ? null : _detectLocation,
                                icon: _isGettingLocation
                                    ? SizedBox(
                                        width: 16,
                                        height: 16,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: t.signalCoral,
                                        ),
                                      )
                                    : Icon(Icons.my_location_rounded,
                                        size: 18, color: t.petrolTeal),
                              ),
                            ),
                          ),

                          // Optional Email Password Section for Google / Apple Sign-In
                          if (_canLinkPassword) ...[
                            const SizedBox(height: 14),
                            Container(
                              decoration: BoxDecoration(
                                color: t.surfaceElevated.withValues(alpha: 0.7),
                                borderRadius: BorderRadius.circular(
                                    FolioMetrics.midRadius),
                                border: Border.all(
                                  color: t.borderSubtle,
                                  width: FolioMetrics.hairline,
                                ),
                              ),
                              child: Column(
                                children: [
                                  InkWell(
                                    onTap: () => setState(() =>
                                        _showPasswordSection =
                                            !_showPasswordSection),
                                    borderRadius: BorderRadius.circular(
                                        FolioMetrics.midRadius),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 14, vertical: 12),
                                      child: Row(
                                        children: [
                                          Container(
                                            width: 32,
                                            height: 32,
                                            decoration: BoxDecoration(
                                              color: t.petrolTeal
                                                  .withValues(alpha: 0.12),
                                              borderRadius:
                                                  BorderRadius.circular(9),
                                            ),
                                            child: Icon(
                                                Icons.lock_outline_rounded,
                                                size: 16,
                                                color: t.petrolTeal),
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  l10n.step2OptionalPasswordTitle,
                                                  style: FolioTypography.body(
                                                    fontSize: 12.5,
                                                    fontWeight: FontWeight.w700,
                                                    color: t.inkPrimary,
                                                  ),
                                                ),
                                                Text(
                                                  l10n.step2OptionalPasswordDesc,
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: FolioTypography.body(
                                                    fontSize: 11,
                                                    color: t.inkMuted,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Icon(
                                            _showPasswordSection
                                                ? Icons
                                                    .keyboard_arrow_up_rounded
                                                : Icons
                                                    .keyboard_arrow_down_rounded,
                                            color: t.inkMuted,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  if (_showPasswordSection)
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                          14, 0, 14, 14),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Divider(
                                              color: t.borderSubtle,
                                              height: 14),
                                          TextFormField(
                                            controller: _passwordController,
                                            obscureText: _obscurePassword,
                                            style: FolioTypography.body(
                                                color: t.inkPrimary),
                                            decoration: _inputDecoration(
                                              t: t,
                                              hint: l10n.password,
                                              icon: Icons.lock_outline_rounded,
                                              suffix: IconButton(
                                                onPressed: () => setState(() =>
                                                    _obscurePassword =
                                                        !_obscurePassword),
                                                icon: Icon(
                                                  _obscurePassword
                                                      ? Icons
                                                          .visibility_outlined
                                                      : Icons
                                                          .visibility_off_outlined,
                                                  size: 18,
                                                  color: t.inkMuted,
                                                ),
                                              ),
                                            ),
                                          ),
                                          if (_passwordController
                                              .text.isNotEmpty) ...[
                                            const SizedBox(height: 8),
                                            Row(
                                              children: List.generate(4, (idx) {
                                                return Expanded(
                                                  child: Container(
                                                    height: 4,
                                                    margin: EdgeInsets.only(
                                                        right: idx < 3 ? 6 : 0),
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              99),
                                                      color: _passwordStrength >
                                                              idx
                                                          ? strengthColors[
                                                              _passwordStrength]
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
                                          const SizedBox(height: 10),
                                          TextFormField(
                                            controller:
                                                _confirmPasswordController,
                                            obscureText:
                                                _obscureConfirmPassword,
                                            style: FolioTypography.body(
                                                color: t.inkPrimary),
                                            decoration: _inputDecoration(
                                              t: t,
                                              hint:
                                                  l10n.authConfirmPasswordLabel,
                                              icon: Icons.lock_reset_rounded,
                                              suffix: IconButton(
                                                onPressed: () => setState(() =>
                                                    _obscureConfirmPassword =
                                                        !_obscureConfirmPassword),
                                                icon: Icon(
                                                  _obscureConfirmPassword
                                                      ? Icons
                                                          .visibility_outlined
                                                      : Icons
                                                          .visibility_off_outlined,
                                                  size: 18,
                                                  color: t.inkMuted,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ],

                          // Optional Founding Author (First 100) Collapsible Card
                          if (_foundingQuotaOpen && _foundingRemaining > 0) ...[
                            const SizedBox(height: 14),
                            _buildFoundingAuthorOnboardingCard(l10n, t),
                          ],

                          const SizedBox(height: 20),

                          FolioTactileButton(
                            label: l10n.step2FinishBtn,
                            trailingArrow: true,
                            expanded: true,
                            height: 50,
                            phase: _isSaving
                                ? FolioButtonPhase.loading
                                : FolioButtonPhase.idle,
                            variant: FolioButtonVariant.primaryCoral,
                            onPressed:
                                (_usernameState == _Step2UsernameState.taken ||
                                        _usernameState ==
                                            _Step2UsernameState.reserved ||
                                        _usernameState ==
                                            _Step2UsernameState.checking)
                                    ? null
                                    : _saveProfile,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),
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

  Widget _buildFoundingAuthorOnboardingCard(
    AppLocalizations l10n,
    FolioTokens t,
  ) {
    const Color goldAccent = Color(0xFFF59E0B);
    const Color codexOrange = Color(0xFFF97316);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        color: _applyFoundingAuthor
            ? goldAccent.withValues(alpha: 0.08)
            : t.surfaceElevated.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        border: Border.all(
          color: _applyFoundingAuthor
              ? goldAccent.withValues(alpha: 0.65)
              : goldAccent.withValues(alpha: 0.35),
          width: _applyFoundingAuthor ? 1.3 : FolioMetrics.hairline,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: () =>
                setState(() => _applyFoundingAuthor = !_applyFoundingAuthor),
            borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0E1017),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: goldAccent.withValues(alpha: 0.6),
                      ),
                    ),
                    child: const Icon(
                      Icons.workspace_premium_rounded,
                      size: 19,
                      color: goldAccent,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FolioMonoBadge(
                          label: l10n.foundingAuthorSlotsLeft(
                            '$_foundingRemaining',
                            '$_foundingMax',
                          ),
                          backgroundColor: const Color(0xFF0E1017),
                          textColor: const Color(0xFFFDE68A),
                          borderColor: goldAccent.withValues(alpha: 0.55),
                          fontSize: 9.5,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 2.5,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          l10n.foundingAuthorStepToggleTitle,
                          style: FolioTypography.body(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: t.inkPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.foundingAuthorStepToggleSub,
                          style: FolioTypography.body(
                            fontSize: 11.5,
                            color: t.inkSecondary,
                            height: 1.38,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Switch.adaptive(
                    value: _applyFoundingAuthor,
                    activeTrackColor: codexOrange.withValues(alpha: 0.5),
                    activeThumbColor: codexOrange,
                    onChanged: (v) =>
                        setState(() => _applyFoundingAuthor = v),
                  ),
                ],
              ),
            ),
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Divider(color: t.borderSubtle, height: 14),
                  Text(
                    l10n.foundingAuthorFieldBooksLabel,
                    style: FolioTypography.body(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: t.inkSecondary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _faBooksController,
                    minLines: 2,
                    maxLines: 4,
                    maxLength: 2000,
                    buildCounter: (_,
                            {required currentLength,
                            required isFocused,
                            maxLength}) =>
                        null,
                    style: FolioTypography.body(color: t.inkPrimary),
                    decoration: _inputDecoration(
                      t: t,
                      hint: l10n.foundingAuthorFieldBooksHint,
                      icon: Icons.menu_book_rounded,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.foundingAuthorFieldSocialsLabel,
                    style: FolioTypography.body(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: t.inkSecondary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _faSocialsController,
                    minLines: 2,
                    maxLines: 3,
                    maxLength: 1000,
                    buildCounter: (_,
                            {required currentLength,
                            required isFocused,
                            maxLength}) =>
                        null,
                    style: FolioTypography.body(color: t.inkPrimary),
                    decoration: _inputDecoration(
                      t: t,
                      hint: l10n.foundingAuthorFieldSocialsHint,
                      icon: Icons.alternate_email_rounded,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.foundingAuthorFieldPlatformsLabel,
                    style: FolioTypography.body(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: t.inkSecondary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      ...FoundingAuthorService.publishingPlatformChoices
                          .map((p) {
                        final selected = _faSelectedPlatforms.contains(p);
                        return FilterChip(
                          selected: selected,
                          showCheckmark: false,
                          visualDensity: VisualDensity.compact,
                          label: Text(
                            p,
                            style: FolioTypography.body(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              color: selected ? Colors.white : t.inkPrimary,
                            ),
                          ),
                          selectedColor: codexOrange,
                          backgroundColor: t.surfaceCard,
                          side: BorderSide(
                            color: selected ? codexOrange : t.borderSubtle,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(9),
                          ),
                          onSelected: (val) => setState(() {
                            if (val) {
                              _faSelectedPlatforms.add(p);
                            } else {
                              _faSelectedPlatforms.remove(p);
                            }
                          }),
                        );
                      }),
                      FilterChip(
                        selected: _faOtherPlatformSelected,
                        showCheckmark: false,
                        visualDensity: VisualDensity.compact,
                        label: Text(
                          l10n.other,
                          style: FolioTypography.body(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: _faOtherPlatformSelected
                                ? Colors.white
                                : t.inkPrimary,
                          ),
                        ),
                        selectedColor: codexOrange,
                        backgroundColor: t.surfaceCard,
                        side: BorderSide(
                          color: _faOtherPlatformSelected
                              ? codexOrange
                              : t.borderSubtle,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(9),
                        ),
                        onSelected: (val) =>
                            setState(() => _faOtherPlatformSelected = val),
                      ),
                    ],
                  ),
                  if (_faOtherPlatformSelected ||
                      _faOtherPlatformController.text.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _faOtherPlatformController,
                      maxLength: 160,
                      buildCounter: (_,
                              {required currentLength,
                              required isFocused,
                              maxLength}) =>
                          null,
                      style: FolioTypography.body(color: t.inkPrimary),
                      decoration: _inputDecoration(
                        t: t,
                        hint: l10n.foundingAuthorFieldPlatformsOtherHint,
                        icon: Icons.public_rounded,
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  Text(
                    l10n.foundingAuthorFieldPrintUrlLabel,
                    style: FolioTypography.body(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: t.inkSecondary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _faPrintUrlController,
                    keyboardType: TextInputType.url,
                    maxLength: 500,
                    buildCounter: (_,
                            {required currentLength,
                            required isFocused,
                            maxLength}) =>
                        null,
                    style: FolioTypography.body(color: t.inkPrimary),
                    decoration: _inputDecoration(
                      t: t,
                      hint: l10n.foundingAuthorFieldPrintUrlHint,
                      icon: Icons.shopping_bag_outlined,
                    ),
                  ),
                ],
              ),
            ),
            crossFadeState: _applyFoundingAuthor
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 220),
          ),
        ],
      ),
    );
  }

  Widget? _buildUsernameStatusIcon(FolioTokens t) {
    return switch (_usernameState) {
      _Step2UsernameState.checking => Padding(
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
      _Step2UsernameState.available =>
        Icon(Icons.check_circle_rounded, color: t.statusSuccess, size: 20),
      _Step2UsernameState.taken ||
      _Step2UsernameState.reserved ||
      _Step2UsernameState.invalid =>
        Icon(Icons.cancel_rounded, color: t.statusDanger, size: 20),
      _ => null,
    };
  }
}
